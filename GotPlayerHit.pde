void GotPlayerHit(){
  if (invulnerable == 0)
  {
    healthPlayer -= 3;
    invulnerable = 90;
  }
}
