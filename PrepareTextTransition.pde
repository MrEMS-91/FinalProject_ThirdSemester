void PrepareTextTransition()
{
  if(roundState == 0)
  {
    timerTrans = 120;
  }
  if(roundState == 1 || roundState == 2)
  {
    timerTrans = 180;
  }
}
