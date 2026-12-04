#!/usr/bin/env bash
# Manual browser gate; start an isolated WebUI on 127.0.0.1:18816 first.
set -eu
a(){ agent-browser --session hermes-unfolding-test "$@"; }
trap 'a close >/dev/null' EXIT
a open http://127.0.0.1:18816/
for width in 1440 820 390; do
  a set viewport "$width" 850
  a eval 'document.activeElement.blur()' >/dev/null
  a wait 400 >/dev/null
  point=$(a eval "(()=>{const r=document.querySelector('#btnComposerPlus').getBoundingClientRect();if(!r.width||document.querySelector('#composerBox').hasAttribute('data-unfolded'))throw Error('expected folded composer');return [Math.round(r.x+r.width/2),Math.round(r.y+r.height/2)].join(' ')})()" | tr -d '"')
  read -r x y <<< "$point"
  a mouse move "$x" "$y"; a mouse down; a wait 350; a mouse up
  a eval "(()=>{if(!document.querySelector('#composerPlusMenu').contains(document.activeElement)||document.querySelector('#btnComposerPlus').getAttribute('aria-expanded')!=='true')throw Error('first click missed')})()"
  a press Escape
  a eval "(()=>{if(document.activeElement.id!=='btnComposerPlus')throw Error('focus not restored')})()"
done
# In-memory fixture, no message is sent to a model.
a eval "(async()=>{if(!S.session)await newSession();S.messages=[0,1].map((exit_code,i)=>({role:'user',_source:'process_wakeup',content:'Background wakeup',_wakeup_meta:{type:'completion',task_id:'fixture_'+i,command:'check '+i,exit_code}}));S.messages.push({role:'assistant',content:'Both checks completed.',_turnDuration:2});renderMessages();const b=document.querySelector('#titlebarBgStatus');b.click();if(!b.textContent.includes('1 failed')||document.querySelector('#bgLedgerPanel').dataset.rawIdx!=='1')throw Error('incorrect failure summary or latest event');document.querySelector('[data-ledger-close]').click();document.querySelector('[data-ledger-open=\\\"0\\\"]').click();if(document.querySelector('#bgLedgerPanel').dataset.rawIdx!=='0')throw Error('wrong marker');document.querySelector('[data-ledger-close]').click();const receipt=document.querySelector('.turn-outcome');receipt.querySelector('summary').click();if(!receipt.open)throw Error('receipt not opened')})()"
