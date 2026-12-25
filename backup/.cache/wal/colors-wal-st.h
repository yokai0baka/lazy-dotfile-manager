const char *colorname[] = {

  /* 8 normal colors */
  [0] = "#0f1822", /* black   */
  [1] = "#364D45", /* red     */
  [2] = "#566D53", /* green   */
  [3] = "#66803F", /* yellow  */
  [4] = "#73896C", /* blue    */
  [5] = "#86926E", /* magenta */
  [6] = "#7C9383", /* cyan    */
  [7] = "#c3c5c7", /* white   */

  /* 8 bright colors */
  [8]  = "#5e6773",  /* black   */
  [9]  = "#364D45",  /* red     */
  [10] = "#566D53", /* green   */
  [11] = "#66803F", /* yellow  */
  [12] = "#73896C", /* blue    */
  [13] = "#86926E", /* magenta */
  [14] = "#7C9383", /* cyan    */
  [15] = "#c3c5c7", /* white   */

  /* special colors */
  [256] = "#0f1822", /* background */
  [257] = "#c3c5c7", /* foreground */
  [258] = "#c3c5c7",     /* cursor */
};

/* Default colors (colorname index)
 * foreground, background, cursor */
 unsigned int defaultbg = 0;
 unsigned int defaultfg = 257;
 unsigned int defaultcs = 258;
 unsigned int defaultrcs= 258;
