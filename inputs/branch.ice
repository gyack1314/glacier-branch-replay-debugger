proc main() {
  spawn wait_long();
  spawn wait_short();
  sleep 6;
  send tip observe surface;
}
proc wait_long() { receive tip where value >= 0 until 10 as v; record long v; }
proc wait_short() { receive tip where value > 0 until 6 as v; record short v; }
