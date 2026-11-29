# Seed gitstatus's start counter so its lock/fifo path stays unique even if this
# process was exec'd from another zsh (same PID) within the same second, as Zed's
# terminal does. Otherwise the previous image's watchdog deletes our lock and
# gitstatus fails with "zf_rm: ...lock: no such file or directory".
zmodload zsh/datetime && typeset -gi _GITSTATUS_START_COUNTER=10#${${EPOCHREALTIME#*.}[1,6]}

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Set up the prompt
## Continuation prompt
PROMPT2="%F{${SEGMENT_COLOR_PROMPT_CONTINUATION_FG}}❯%f "
