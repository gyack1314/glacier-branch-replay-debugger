proc main() {
  spawn lower();
  spawn upper();
  let reading = observe melt;
  send sample reading;
  sleep 4;
  send sample 0;
}
proc lower() {
  repeat 2 {
    receive sample where value > 0 until 8 as measured;
    record lower measured;
  }
}
proc upper() {
  receive sample where value >= 0 until 10 as measured;
  record upper measured;
}
