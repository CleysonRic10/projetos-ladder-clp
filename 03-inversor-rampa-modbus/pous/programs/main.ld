PROGRAM main
  VAR
    Referencia : INT := 50;
    Tmr : TON;
    Tmr2 : TON;
    Zero : INT;
  END_VAR
  VAR_INPUT
  END_VAR
  VAR_OUTPUT
  END_VAR
  VAR_EXTERNAL
    Start : BOOL;
    Stop : BOOL;
    Vel : INT;
    Emergencia : BOOL;
    Motor : BOOL;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_82f361b6-cd94-44f2-8346-6c3135f71e82",
      "comment": "",
      "defaultBounds": [
        284,
        130
      ],
      "reactFlowViewport": [
        284,
        150
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_82f361b6-cd94-44f2-8346-6c3135f71e82",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "5482146",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "PARALLEL_OPEN_021484b6-8e4f-4777-ad9e-b96b0beef048",
          "type": "parallel",
          "position": {
            "x": 0,
            "y": 47
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "left": 3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "right": 3
              }
            },
            "numericId": "10737867",
            "parallelInputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "input-top",
              "position": "top",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 1
              }
            },
            "parallelOutputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "output-down",
              "position": "bottom",
              "type": "source",
              "isConnectable": false,
              "style": {
                "bottom": 1
              }
            },
            "parallelCloseReference": "PARALLEL_CLOSE_edd09de5-2f1c-460a-8265-538c0d6113c7",
            "type": "open",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 0,
          "measured": {
            "width": 0,
            "height": 0
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_02ca60c7-773a-4f59-8d80-04adf3eb746f",
          "type": "contact",
          "position": {
            "x": 27,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 27,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 49,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 27,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 49,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 27,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 49,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "10084848",
            "variable": {
              "id": "",
              "name": "Start",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_ece70209-56a9-49a3-9cab-476401edaf02",
          "type": "contact",
          "position": {
            "x": 27,
            "y": 101
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 27,
                  "y": 108
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 49,
                  "y": 108
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 27,
                  "y": 108
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 49,
                  "y": 108
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 27,
                "y": 108
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 49,
                "y": 108
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3798327",
            "variable": {
              "id": "",
              "name": "Motor",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "PARALLEL_CLOSE_edd09de5-2f1c-460a-8265-538c0d6113c7",
          "type": "parallel",
          "position": {
            "x": 68,
            "y": 47
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 68,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 68,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 68,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              },
              {
                "glbPosition": {
                  "x": 68,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 68,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 68,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 68,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 68,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 68,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "left": 3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 68,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "right": 3
              }
            },
            "numericId": "1667754",
            "parallelInputConnector": {
              "glbPosition": {
                "x": 68,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "input-down",
              "position": "bottom",
              "type": "target",
              "isConnectable": false,
              "style": {
                "bottom": 1
              }
            },
            "parallelOutputConnector": {
              "glbPosition": {
                "x": 68,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "output-top",
              "position": "top",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 1
              }
            },
            "parallelOpenReference": "PARALLEL_OPEN_021484b6-8e4f-4777-ad9e-b96b0beef048",
            "type": "close",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 0,
          "measured": {
            "width": 0,
            "height": 0
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_c8ecf6ac-7912-445f-a923-4793c4eba2e0",
          "type": "contact",
          "position": {
            "x": 87,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 87,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 109,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "negated",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 87,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 109,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 87,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 109,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5195584",
            "variable": {
              "id": "",
              "name": "Stop",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_0c7a9ec5-d7af-41b1-a34b-196babf8e2c1",
          "type": "contact",
          "position": {
            "x": 165,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 165,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 187,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "negated",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 165,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 187,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 165,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 187,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "10155196",
            "variable": {
              "id": "",
              "name": "Emergencia",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_a7ac0097-96fb-4faf-a002-468b70d32b0a",
          "type": "coil",
          "position": {
            "x": 243,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 243,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 265,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 243,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 265,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 243,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 265,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "7681540",
            "variable": {
              "id": "",
              "name": "Motor",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_82f361b6-cd94-44f2-8346-6c3135f71e82",
          "type": "powerRail",
          "position": {
            "x": 284,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 284,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 284,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 284,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "5574084",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_COIL_a7ac0097-96fb-4faf-a002-468b70d32b0a_right-rail-rung_main_82f361b6-cd94-44f2-8346-6c3135f71e82__output_right-rail",
          "source": "COIL_a7ac0097-96fb-4faf-a002-468b70d32b0a",
          "target": "right-rail-rung_main_82f361b6-cd94-44f2-8346-6c3135f71e82",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_CONTACT_c8ecf6ac-7912-445f-a923-4793c4eba2e0_CONTACT_0c7a9ec5-d7af-41b1-a34b-196babf8e2c1__output_input",
          "source": "CONTACT_c8ecf6ac-7912-445f-a923-4793c4eba2e0",
          "target": "CONTACT_0c7a9ec5-d7af-41b1-a34b-196babf8e2c1",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_0c7a9ec5-d7af-41b1-a34b-196babf8e2c1_COIL_a7ac0097-96fb-4faf-a002-468b70d32b0a__output_input",
          "source": "CONTACT_0c7a9ec5-d7af-41b1-a34b-196babf8e2c1",
          "target": "COIL_a7ac0097-96fb-4faf-a002-468b70d32b0a",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_left-rail-rung_main_82f361b6-cd94-44f2-8346-6c3135f71e82_PARALLEL_OPEN_021484b6-8e4f-4777-ad9e-b96b0beef048__left-rail_input",
          "source": "left-rail-rung_main_82f361b6-cd94-44f2-8346-6c3135f71e82",
          "target": "PARALLEL_OPEN_021484b6-8e4f-4777-ad9e-b96b0beef048",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_PARALLEL_OPEN_021484b6-8e4f-4777-ad9e-b96b0beef048_CONTACT_02ca60c7-773a-4f59-8d80-04adf3eb746f__output-right_input",
          "source": "PARALLEL_OPEN_021484b6-8e4f-4777-ad9e-b96b0beef048",
          "target": "CONTACT_02ca60c7-773a-4f59-8d80-04adf3eb746f",
          "sourceHandle": "output-right",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_02ca60c7-773a-4f59-8d80-04adf3eb746f_PARALLEL_CLOSE_edd09de5-2f1c-460a-8265-538c0d6113c7__output_input",
          "source": "CONTACT_02ca60c7-773a-4f59-8d80-04adf3eb746f",
          "target": "PARALLEL_CLOSE_edd09de5-2f1c-460a-8265-538c0d6113c7",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_PARALLEL_OPEN_021484b6-8e4f-4777-ad9e-b96b0beef048_CONTACT_ece70209-56a9-49a3-9cab-476401edaf02__output-down_input",
          "source": "PARALLEL_OPEN_021484b6-8e4f-4777-ad9e-b96b0beef048",
          "target": "CONTACT_ece70209-56a9-49a3-9cab-476401edaf02",
          "sourceHandle": "output-down",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_ece70209-56a9-49a3-9cab-476401edaf02_PARALLEL_CLOSE_edd09de5-2f1c-460a-8265-538c0d6113c7__output_input-down",
          "source": "CONTACT_ece70209-56a9-49a3-9cab-476401edaf02",
          "target": "PARALLEL_CLOSE_edd09de5-2f1c-460a-8265-538c0d6113c7",
          "sourceHandle": "output",
          "targetHandle": "input-down"
        },
        {
          "id": "e_PARALLEL_CLOSE_edd09de5-2f1c-460a-8265-538c0d6113c7_CONTACT_c8ecf6ac-7912-445f-a923-4793c4eba2e0__output-right_input",
          "source": "PARALLEL_CLOSE_edd09de5-2f1c-460a-8265-538c0d6113c7",
          "target": "CONTACT_c8ecf6ac-7912-445f-a923-4793c4eba2e0",
          "sourceHandle": "output-right",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_main_c9184fd5-2a1a-46d0-b909-4830ebd9489a",
      "comment": "",
      "defaultBounds": [
        419.6,
        95.2
      ],
      "reactFlowViewport": [
        419.6,
        115.2
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_c9184fd5-2a1a-46d0-b909-4830ebd9489a",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "2095334",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_6364daa6-ade8-4eb7-b72d-d634f445008c",
          "type": "contact",
          "position": {
            "x": 19,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 19,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 41,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 19,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 41,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 19,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 41,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5580590",
            "variable": {
              "id": "",
              "name": "Motor",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_f064827c-acee-4bdd-8b28-ef3a1712d129",
          "type": "contact",
          "position": {
            "x": 79,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 79,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 101,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "negated",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 79,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 101,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 79,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 101,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "7126551",
            "variable": {
              "id": "",
              "name": "Tmr.Q",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_52932843-ce11-4d4d-b3e9-dc53fd5d6449",
          "type": "contact",
          "position": {
            "x": 157,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 157,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 179,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "negated",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 157,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 179,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 157,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 179,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "10167075",
            "variable": {
              "id": "",
              "name": "Emergencia",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_cb40ea75-7e34-42d7-87ed-bac9e5e3bc32",
          "type": "block",
          "position": {
            "x": 304.6,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 304.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 304.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 367,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 367,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 304.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 304.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 367,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 367,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 304.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "IN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 367,
                "y": 52.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              },
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "2645913",
            "variant": {
              "name": "TON",
              "type": "function-block",
              "variables": [
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "PT",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  }
                },
                {
                  "name": "Q",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ET",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  }
                }
              ],
              "documentation": "The on-delay timer can be used to delay setting an output true, for fixed period after an input becomes true.",
              "extensible": false
            },
            "variable": {
              "name": "Tmr",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "TON"
              },
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": ""
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PT",
                "type": "input",
                "variable": {
                  "name": "T#1000ms"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 62.400000000000006,
          "height": 59,
          "measured": {
            "width": 62.400000000000006,
            "height": 59
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_c9184fd5-2a1a-46d0-b909-4830ebd9489a",
          "type": "powerRail",
          "position": {
            "x": 419.6,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 419.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 419.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 419.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "7312781",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_4a1fcf6f-b7c6-4bf3-b3f6-74d9bfaf6173",
          "type": "variable",
          "position": {
            "x": 230.00000000000003,
            "y": 61.2
          },
          "width": 62.599999999999994,
          "height": 18,
          "measured": {
            "width": 62.599999999999994,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 292.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 292.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 292.6,
                "y": 70.2
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "10401939",
            "variable": {
              "name": "T#1000ms"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_cb40ea75-7e34-42d7-87ed-bac9e5e3bc32",
              "handleId": "PT",
              "variableType": {
                "name": "PT",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_954917b3-2421-41db-88f2-c4e62ef0fc62",
          "type": "variable",
          "position": {
            "x": 379,
            "y": 61.2
          },
          "width": 26.599999999999994,
          "height": 18,
          "measured": {
            "width": 26.599999999999994,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 379,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 379,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 379,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "10431490",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_cb40ea75-7e34-42d7-87ed-bac9e5e3bc32",
              "handleId": "ET",
              "variableType": {
                "name": "ET",
                "class": "output",
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_c9184fd5-2a1a-46d0-b909-4830ebd9489a_CONTACT_6364daa6-ade8-4eb7-b72d-d634f445008c__left-rail_input",
          "source": "left-rail-rung_main_c9184fd5-2a1a-46d0-b909-4830ebd9489a",
          "target": "CONTACT_6364daa6-ade8-4eb7-b72d-d634f445008c",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_6364daa6-ade8-4eb7-b72d-d634f445008c_CONTACT_f064827c-acee-4bdd-8b28-ef3a1712d129__output_input",
          "source": "CONTACT_6364daa6-ade8-4eb7-b72d-d634f445008c",
          "target": "CONTACT_f064827c-acee-4bdd-8b28-ef3a1712d129",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_cb40ea75-7e34-42d7-87ed-bac9e5e3bc32_right-rail-rung_main_c9184fd5-2a1a-46d0-b909-4830ebd9489a__Q_right-rail",
          "source": "BLOCK_cb40ea75-7e34-42d7-87ed-bac9e5e3bc32",
          "target": "right-rail-rung_main_c9184fd5-2a1a-46d0-b909-4830ebd9489a",
          "sourceHandle": "Q",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_CONTACT_f064827c-acee-4bdd-8b28-ef3a1712d129_CONTACT_52932843-ce11-4d4d-b3e9-dc53fd5d6449__output_input",
          "source": "CONTACT_f064827c-acee-4bdd-8b28-ef3a1712d129",
          "target": "CONTACT_52932843-ce11-4d4d-b3e9-dc53fd5d6449",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_52932843-ce11-4d4d-b3e9-dc53fd5d6449_BLOCK_cb40ea75-7e34-42d7-87ed-bac9e5e3bc32__output_IN",
          "source": "CONTACT_52932843-ce11-4d4d-b3e9-dc53fd5d6449",
          "target": "BLOCK_cb40ea75-7e34-42d7-87ed-bac9e5e3bc32",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_VARIABLE_4a1fcf6f-b7c6-4bf3-b3f6-74d9bfaf6173_BLOCK_cb40ea75-7e34-42d7-87ed-bac9e5e3bc32__output_PT",
          "source": "VARIABLE_4a1fcf6f-b7c6-4bf3-b3f6-74d9bfaf6173",
          "target": "BLOCK_cb40ea75-7e34-42d7-87ed-bac9e5e3bc32",
          "sourceHandle": "output",
          "targetHandle": "PT"
        },
        {
          "id": "e_BLOCK_cb40ea75-7e34-42d7-87ed-bac9e5e3bc32_VARIABLE_954917b3-2421-41db-88f2-c4e62ef0fc62__ET_input",
          "source": "BLOCK_cb40ea75-7e34-42d7-87ed-bac9e5e3bc32",
          "target": "VARIABLE_954917b3-2421-41db-88f2-c4e62ef0fc62",
          "sourceHandle": "ET",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_main_1361896b-b326-4526-b3da-534fbd22dd08",
      "comment": "",
      "defaultBounds": [
        450.2,
        161
      ],
      "reactFlowViewport": [
        450.2,
        181
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_1361896b-b326-4526-b3da-534fbd22dd08",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "1546282",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 161,
          "measured": {
            "width": 0,
            "height": 161
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_664d17eb-20bb-446d-b6de-339dc0c6967b",
          "type": "contact",
          "position": {
            "x": 19,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 19,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 41,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 19,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 41,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 19,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 41,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "7759297",
            "variable": {
              "id": "",
              "name": "Tmr.Q",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1",
          "type": "block",
          "position": {
            "x": 163,
            "y": 19
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 163,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 163,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 68
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 163,
                  "y": 118
                },
                "relPosition": {
                  "x": 0,
                  "y": 99
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 238.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 238.6,
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 68
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 163,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 163,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 68
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 163,
                  "y": 118
                },
                "relPosition": {
                  "x": 0,
                  "y": 99
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 238.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 238.6,
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 68
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 163,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 238.6,
                "y": 47
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "5524924",
            "variant": {
              "name": "LT",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                }
              ],
              "documentation": "",
              "extensible": true
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "Vel",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "Referencia",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 112,
          "measured": {
            "width": 75.6,
            "height": 112
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_1361896b-b326-4526-b3da-534fbd22dd08",
          "type": "powerRail",
          "position": {
            "x": 450.2,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 450.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 450.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 65,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 450.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 450.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 65,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 450.2,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "5163265",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 161,
          "measured": {
            "width": 0,
            "height": 161
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408",
          "type": "block",
          "position": {
            "x": 305.6,
            "y": 59
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 305.6,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 305.6,
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 305.6,
                  "y": 136
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 381.20000000000005,
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 381.20000000000005,
                  "y": 105
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 305.6,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 305.6,
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 305.6,
                  "y": 136
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 381.20000000000005,
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 381.20000000000005,
                  "y": 105
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 305.6,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 381.20000000000005,
                "y": 87
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "10485683",
            "variant": {
              "name": "ADD",
              "type": "function",
              "language": "st",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "body": "",
              "documentation": "",
              "extensible": true,
              "category": "Arithmetic"
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "Vel",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "1"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": "Vel",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 90,
          "measured": {
            "width": 75.6,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_2bc495a9-4764-41e2-ae69-a6b489b94e59",
          "type": "variable",
          "position": {
            "x": 74,
            "y": 78
          },
          "width": 77,
          "height": 31,
          "measured": {
            "width": 77,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 151,
                  "y": 87
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 151,
                  "y": 87
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 151,
                "y": 87
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "3745615",
            "variable": {
              "name": "Vel",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_331695a4-b7a4-4e7f-b46f-731c6206ecfe",
          "type": "variable",
          "position": {
            "x": 74,
            "y": 109
          },
          "width": 77,
          "height": 18,
          "measured": {
            "width": 77,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 151,
                  "y": 118
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 151,
                  "y": 118
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 151,
                "y": 118
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "9411252",
            "variable": {
              "name": "Referencia",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_1052cb92-db84-4f29-9b2a-88e8735a0bf3",
          "type": "variable",
          "position": {
            "x": 264.6,
            "y": 96
          },
          "width": 29,
          "height": 31,
          "measured": {
            "width": 29,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 293.6,
                  "y": 105
                },
                "relPosition": {
                  "x": 29,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 293.6,
                  "y": 105
                },
                "relPosition": {
                  "x": 29,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 293.6,
                "y": 105
              },
              "relPosition": {
                "x": 29,
                "y": 9
              }
            },
            "numericId": "8514870",
            "variable": {
              "name": "Vel",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_b7ed4f7e-851e-4247-8cb1-b7c7d052c39f",
          "type": "variable",
          "position": {
            "x": 264.6,
            "y": 127
          },
          "width": 29,
          "height": 18,
          "measured": {
            "width": 29,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 293.6,
                  "y": 136
                },
                "relPosition": {
                  "x": 29,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 293.6,
                  "y": 136
                },
                "relPosition": {
                  "x": 29,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 293.6,
                "y": 136
              },
              "relPosition": {
                "x": 29,
                "y": 9
              }
            },
            "numericId": "4455781",
            "variable": {
              "name": "1"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_e41ff343-7309-4543-8ff9-a1084c309a8c",
          "type": "variable",
          "position": {
            "x": 393.20000000000005,
            "y": 96
          },
          "width": 29,
          "height": 31,
          "measured": {
            "width": 29,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 393.20000000000005,
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 393.20000000000005,
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 393.20000000000005,
                "y": 105
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "8311534",
            "variable": {
              "id": "",
              "name": "Vel",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_1361896b-b326-4526-b3da-534fbd22dd08_CONTACT_664d17eb-20bb-446d-b6de-339dc0c6967b__left-rail_input",
          "source": "left-rail-rung_main_1361896b-b326-4526-b3da-534fbd22dd08",
          "target": "CONTACT_664d17eb-20bb-446d-b6de-339dc0c6967b",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_664d17eb-20bb-446d-b6de-339dc0c6967b_BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1__output_EN",
          "source": "CONTACT_664d17eb-20bb-446d-b6de-339dc0c6967b",
          "target": "BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1",
          "sourceHandle": "output",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1_right-rail-rung_main_1361896b-b326-4526-b3da-534fbd22dd08__ENO_right-rail",
          "source": "BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1",
          "target": "right-rail-rung_main_1361896b-b326-4526-b3da-534fbd22dd08",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1_BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408__OUT_???",
          "source": "BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1",
          "target": "BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408",
          "sourceHandle": "OUT",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408_right-rail-rung_main_1361896b-b326-4526-b3da-534fbd22dd08__???_branch_BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1_OUT",
          "source": "BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408",
          "target": "right-rail-rung_main_1361896b-b326-4526-b3da-534fbd22dd08",
          "sourceHandle": "ENO",
          "targetHandle": "branch_BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1_OUT"
        },
        {
          "id": "e_VARIABLE_2bc495a9-4764-41e2-ae69-a6b489b94e59_BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1__output_IN1",
          "source": "VARIABLE_2bc495a9-4764-41e2-ae69-a6b489b94e59",
          "target": "BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_331695a4-b7a4-4e7f-b46f-731c6206ecfe_BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1__output_IN2",
          "source": "VARIABLE_331695a4-b7a4-4e7f-b46f-731c6206ecfe",
          "target": "BLOCK_1a3542fd-771c-46a8-9305-43e6d10bb3e1",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_VARIABLE_1052cb92-db84-4f29-9b2a-88e8735a0bf3_BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408__output_IN1",
          "source": "VARIABLE_1052cb92-db84-4f29-9b2a-88e8735a0bf3",
          "target": "BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_b7ed4f7e-851e-4247-8cb1-b7c7d052c39f_BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408__output_IN2",
          "source": "VARIABLE_b7ed4f7e-851e-4247-8cb1-b7c7d052c39f",
          "target": "BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408_VARIABLE_e41ff343-7309-4543-8ff9-a1084c309a8c__OUT_input",
          "source": "BLOCK_2a886a8d-5fa8-4304-a15d-6d7aa5387408",
          "target": "VARIABLE_e41ff343-7309-4543-8ff9-a1084c309a8c",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_main_22ff60b1-e085-4add-920e-dbb038f81b32",
      "comment": "",
      "defaultBounds": [
        272.6,
        103
      ],
      "reactFlowViewport": [
        272.6,
        123
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_22ff60b1-e085-4add-920e-dbb038f81b32",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "282097",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 103,
          "measured": {
            "width": 0,
            "height": 103
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_012b7dee-d1dd-44c0-85c5-2a6f58aba7b7",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "8489772",
            "variable": {
              "id": "",
              "name": "Emergencia",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_72dd36ca-f6be-41ab-bd24-b8bdd97b0136",
          "type": "block",
          "position": {
            "x": 148.6,
            "y": 19
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 148.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 148.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 217.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 217.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 148.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 148.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 217.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 217.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 148.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 217.6,
                "y": 47
              },
              "relPosition": {
                "x": 69,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "1550949",
            "variant": {
              "name": "MOVE",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
                  }
                },
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN",
                "type": "input",
                "variable": {
                  "name": "0"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "Vel",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": "0"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 69,
          "height": 72,
          "measured": {
            "width": 69,
            "height": 72
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_22ff60b1-e085-4add-920e-dbb038f81b32",
          "type": "powerRail",
          "position": {
            "x": 272.6,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 272.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 272.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 272.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "9005908",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 103,
          "measured": {
            "width": 0,
            "height": 103
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_ac911fb1-abfc-4445-a55b-6d7546fb448a",
          "type": "variable",
          "position": {
            "x": 110,
            "y": 56
          },
          "width": 26.599999999999994,
          "height": 18,
          "measured": {
            "width": 26.599999999999994,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 136.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 136.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 136.6,
                "y": 65
              },
              "relPosition": {
                "x": 26.599999999999994,
                "y": 9
              }
            },
            "numericId": "5309092",
            "variable": {
              "name": "0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_72dd36ca-f6be-41ab-bd24-b8bdd97b0136",
              "handleId": "IN",
              "variableType": {
                "name": "IN",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_54845b01-d159-49f4-b0a7-3ba048605f87",
          "type": "variable",
          "position": {
            "x": 229.6,
            "y": 56
          },
          "width": 29,
          "height": 31,
          "measured": {
            "width": 29,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 229.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 229.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 229.6,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "6353815",
            "variable": {
              "name": "Vel",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": "0"
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_72dd36ca-f6be-41ab-bd24-b8bdd97b0136",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_22ff60b1-e085-4add-920e-dbb038f81b32_CONTACT_012b7dee-d1dd-44c0-85c5-2a6f58aba7b7__left-rail_input",
          "source": "left-rail-rung_main_22ff60b1-e085-4add-920e-dbb038f81b32",
          "target": "CONTACT_012b7dee-d1dd-44c0-85c5-2a6f58aba7b7",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_012b7dee-d1dd-44c0-85c5-2a6f58aba7b7_BLOCK_72dd36ca-f6be-41ab-bd24-b8bdd97b0136__output_EN",
          "source": "CONTACT_012b7dee-d1dd-44c0-85c5-2a6f58aba7b7",
          "target": "BLOCK_72dd36ca-f6be-41ab-bd24-b8bdd97b0136",
          "sourceHandle": "output",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_72dd36ca-f6be-41ab-bd24-b8bdd97b0136_right-rail-rung_main_22ff60b1-e085-4add-920e-dbb038f81b32__ENO_right-rail",
          "source": "BLOCK_72dd36ca-f6be-41ab-bd24-b8bdd97b0136",
          "target": "right-rail-rung_main_22ff60b1-e085-4add-920e-dbb038f81b32",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_ac911fb1-abfc-4445-a55b-6d7546fb448a_BLOCK_72dd36ca-f6be-41ab-bd24-b8bdd97b0136__output_IN",
          "source": "VARIABLE_ac911fb1-abfc-4445-a55b-6d7546fb448a",
          "target": "BLOCK_72dd36ca-f6be-41ab-bd24-b8bdd97b0136",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_BLOCK_72dd36ca-f6be-41ab-bd24-b8bdd97b0136_VARIABLE_54845b01-d159-49f4-b0a7-3ba048605f87__OUT_input",
          "source": "BLOCK_72dd36ca-f6be-41ab-bd24-b8bdd97b0136",
          "target": "VARIABLE_54845b01-d159-49f4-b0a7-3ba048605f87",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_main_407bd783-bd37-4293-811d-95ed41b45f26",
      "comment": "",
      "defaultBounds": [
        484.99999999999994,
        159.2
      ],
      "reactFlowViewport": [
        484.99999999999994,
        179.2
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_407bd783-bd37-4293-811d-95ed41b45f26",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "9281031",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 159.2,
          "measured": {
            "width": 0,
            "height": 159.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_d868780a-7d13-4544-8e74-50c7e1ee3957",
          "type": "contact",
          "position": {
            "x": 19,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 19,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 41,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "negated",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 19,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 41,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 19,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 41,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5595723",
            "variable": {
              "id": "",
              "name": "Motor",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_8aa32f8c-2d4f-45e7-8d05-65d5f0be4b93",
          "type": "contact",
          "position": {
            "x": 82.6,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 82.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 104.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "negated",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 82.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 104.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 82.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 104.6,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9889612",
            "variable": {
              "name": "Tmr2.Q"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd",
          "type": "block",
          "position": {
            "x": 187,
            "y": 19
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 187,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 187,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 84.2
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 187,
                  "y": 121.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 102.2
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 262.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 262.6,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 84.2
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 187,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 187,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 84.2
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 187,
                  "y": 121.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 102.2
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 262.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 262.6,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 84.2
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 187,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 262.6,
                "y": 47
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "6291440",
            "variant": {
              "name": "LT",
              "type": "function",
              "language": "st",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                }
              ],
              "body": "",
              "documentation": "",
              "extensible": true,
              "category": "Comparison"
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "Vel",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": true,
                  "initialValue": "0"
                }
              },
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "Zero",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 128.2,
          "measured": {
            "width": 75.6,
            "height": 128.2
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_407bd783-bd37-4293-811d-95ed41b45f26",
          "type": "powerRail",
          "position": {
            "x": 484.99999999999994,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 484.99999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 484.99999999999994,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 484.99999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 484.99999999999994,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 484.99999999999994,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "5436961",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 159.2,
          "measured": {
            "width": 0,
            "height": 159.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_b063ba78-3cf9-4d2f-8b04-7b722305a048",
          "type": "block",
          "position": {
            "x": 356,
            "y": 75.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 356,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 356,
                  "y": 121.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 418.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 418.4,
                  "y": 121.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 356,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 356,
                  "y": 121.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 418.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 418.4,
                  "y": 121.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 356,
                "y": 103.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "IN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 418.4,
                "y": 103.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              },
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "8277797",
            "variant": {
              "name": "TON",
              "type": "function-block",
              "language": "st",
              "variables": [
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "PT",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  }
                },
                {
                  "name": "Q",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ET",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  }
                }
              ],
              "body": "",
              "documentation": "The on-delay timer can be used to delay setting an output true, for fixed period after an input becomes true."
            },
            "variable": {
              "name": "Tmr2",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "TON"
              },
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": ""
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PT",
                "type": "input",
                "variable": {
                  "name": "T#500ms"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 62.400000000000006,
          "height": 59,
          "measured": {
            "width": 62.400000000000006,
            "height": 59
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_714c958a-6e99-4663-ba55-9759664c58b6",
          "type": "variable",
          "position": {
            "x": 141.2,
            "y": 94.2
          },
          "width": 33.8,
          "height": 18,
          "measured": {
            "width": 33.8,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 175,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 33.8,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 175,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 33.8,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 175,
                "y": 103.2
              },
              "relPosition": {
                "x": 33.8,
                "y": 9
              }
            },
            "numericId": "2468084",
            "variable": {
              "name": "Zero",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "initialValue": null,
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_c58cf059-40d6-41fe-b86e-b7d93f38fcac",
          "type": "variable",
          "position": {
            "x": 141.2,
            "y": 112.2
          },
          "width": 33.8,
          "height": 31,
          "measured": {
            "width": 33.8,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 175,
                  "y": 121.2
                },
                "relPosition": {
                  "x": 33.8,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 175,
                  "y": 121.2
                },
                "relPosition": {
                  "x": 33.8,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 175,
                "y": 121.2
              },
              "relPosition": {
                "x": 33.8,
                "y": 9
              }
            },
            "numericId": "7583750",
            "variable": {
              "name": "Vel",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "documentation": "",
              "debug": true,
              "initialValue": "0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_9c838c97-c6cb-4936-bf4f-4619c4f6177b",
          "type": "variable",
          "position": {
            "x": 288.6,
            "y": 112.2
          },
          "width": 55.400000000000006,
          "height": 18,
          "measured": {
            "width": 55.400000000000006,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 344,
                  "y": 121.2
                },
                "relPosition": {
                  "x": 55.400000000000006,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 344,
                  "y": 121.2
                },
                "relPosition": {
                  "x": 55.400000000000006,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 344,
                "y": 121.2
              },
              "relPosition": {
                "x": 55.400000000000006,
                "y": 9
              }
            },
            "numericId": "2942021",
            "variable": {
              "name": "T#500ms"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_b063ba78-3cf9-4d2f-8b04-7b722305a048",
              "handleId": "PT",
              "variableType": {
                "name": "PT",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_4d8f4bfe-6753-4388-84c6-56e34f50fd11",
          "type": "variable",
          "position": {
            "x": 430.4,
            "y": 112.2
          },
          "width": 26.599999999999994,
          "height": 18,
          "measured": {
            "width": 26.599999999999994,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 430.4,
                  "y": 121.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 430.4,
                  "y": 121.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 430.4,
                "y": 121.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1173515",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_b063ba78-3cf9-4d2f-8b04-7b722305a048",
              "handleId": "ET",
              "variableType": {
                "name": "ET",
                "class": "output",
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_407bd783-bd37-4293-811d-95ed41b45f26_CONTACT_d868780a-7d13-4544-8e74-50c7e1ee3957__left-rail_input",
          "source": "left-rail-rung_main_407bd783-bd37-4293-811d-95ed41b45f26",
          "target": "CONTACT_d868780a-7d13-4544-8e74-50c7e1ee3957",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_d868780a-7d13-4544-8e74-50c7e1ee3957_CONTACT_8aa32f8c-2d4f-45e7-8d05-65d5f0be4b93__output_input",
          "source": "CONTACT_d868780a-7d13-4544-8e74-50c7e1ee3957",
          "target": "CONTACT_8aa32f8c-2d4f-45e7-8d05-65d5f0be4b93",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_8aa32f8c-2d4f-45e7-8d05-65d5f0be4b93_BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd__output_EN",
          "source": "CONTACT_8aa32f8c-2d4f-45e7-8d05-65d5f0be4b93",
          "target": "BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd",
          "sourceHandle": "output",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd_right-rail-rung_main_407bd783-bd37-4293-811d-95ed41b45f26__ENO_right-rail",
          "source": "BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd",
          "target": "right-rail-rung_main_407bd783-bd37-4293-811d-95ed41b45f26",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "reactflow__edge-BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bdOUT-BLOCK_b063ba78-3cf9-4d2f-8b04-7b722305a048IN",
          "source": "BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd",
          "target": "BLOCK_b063ba78-3cf9-4d2f-8b04-7b722305a048",
          "sourceHandle": "OUT",
          "targetHandle": "IN"
        },
        {
          "id": "reactflow__edge-BLOCK_b063ba78-3cf9-4d2f-8b04-7b722305a048Q-right-rail-rung_main_407bd783-bd37-4293-811d-95ed41b45f26branch_BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd_OUT",
          "source": "BLOCK_b063ba78-3cf9-4d2f-8b04-7b722305a048",
          "target": "right-rail-rung_main_407bd783-bd37-4293-811d-95ed41b45f26",
          "sourceHandle": "Q",
          "targetHandle": "branch_BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd_OUT"
        },
        {
          "id": "e_VARIABLE_714c958a-6e99-4663-ba55-9759664c58b6_BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd__output_IN1",
          "source": "VARIABLE_714c958a-6e99-4663-ba55-9759664c58b6",
          "target": "BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_c58cf059-40d6-41fe-b86e-b7d93f38fcac_BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd__output_IN2",
          "source": "VARIABLE_c58cf059-40d6-41fe-b86e-b7d93f38fcac",
          "target": "BLOCK_9862643c-00b2-4fed-8d7e-6127f01891bd",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_VARIABLE_9c838c97-c6cb-4936-bf4f-4619c4f6177b_BLOCK_b063ba78-3cf9-4d2f-8b04-7b722305a048__output_PT",
          "source": "VARIABLE_9c838c97-c6cb-4936-bf4f-4619c4f6177b",
          "target": "BLOCK_b063ba78-3cf9-4d2f-8b04-7b722305a048",
          "sourceHandle": "output",
          "targetHandle": "PT"
        },
        {
          "id": "e_BLOCK_b063ba78-3cf9-4d2f-8b04-7b722305a048_VARIABLE_4d8f4bfe-6753-4388-84c6-56e34f50fd11__ET_input",
          "source": "BLOCK_b063ba78-3cf9-4d2f-8b04-7b722305a048",
          "target": "VARIABLE_4d8f4bfe-6753-4388-84c6-56e34f50fd11",
          "sourceHandle": "ET",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_main_fc499fa1-a53e-4cab-b9a9-341f03b9e49a",
      "comment": "",
      "defaultBounds": [
        312.79999999999995,
        121
      ],
      "reactFlowViewport": [
        312.79999999999995,
        141
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_fc499fa1-a53e-4cab-b9a9-341f03b9e49a",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "501571",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 121,
          "measured": {
            "width": 0,
            "height": 121
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_a24ea8d5-a592-4c1c-8af9-31163a3eb16f",
          "type": "contact",
          "position": {
            "x": 22.599999999999994,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 22.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 44.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 22.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 44.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 22.599999999999994,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 44.599999999999994,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9603609",
            "variable": {
              "name": "Tmr2.Q"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_00f296ef-abf9-411b-af5a-cf49669b2bf5",
          "type": "contact",
          "position": {
            "x": 86.19999999999999,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 86.19999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 108.19999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "negated",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 86.19999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 108.19999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 86.19999999999999,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 108.19999999999999,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5832572",
            "variable": {
              "id": "",
              "name": "Motor",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62",
          "type": "block",
          "position": {
            "x": 182.2,
            "y": 19
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 182.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 182.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 182.2,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 257.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 257.79999999999995,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 182.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 182.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 182.2,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 257.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 257.79999999999995,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 182.2,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 257.79999999999995,
                "y": 47
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "4752433",
            "variant": {
              "name": "SUB",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "1"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "Vel",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": true,
                  "initialValue": "0"
                }
              },
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "Vel",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "initialValue": "0",
                  "documentation": "",
                  "debug": true
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 90,
          "measured": {
            "width": 75.6,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_fc499fa1-a53e-4cab-b9a9-341f03b9e49a",
          "type": "powerRail",
          "position": {
            "x": 312.79999999999995,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 312.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 312.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 312.79999999999995,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "7324037",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 121,
          "measured": {
            "width": 0,
            "height": 121
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_a4564bba-fae8-4216-a908-9f82f874254e",
          "type": "variable",
          "position": {
            "x": 141.2,
            "y": 56
          },
          "width": 29,
          "height": 31,
          "measured": {
            "width": 29,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 170.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 29,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 170.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 29,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 170.2,
                "y": 65
              },
              "relPosition": {
                "x": 29,
                "y": 9
              }
            },
            "numericId": "2255933",
            "variable": {
              "name": "Vel",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "initialValue": "0",
              "documentation": "",
              "debug": true
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_41b82666-a9c9-4618-b993-23721b5e1a4c",
          "type": "variable",
          "position": {
            "x": 141.2,
            "y": 87
          },
          "width": 29,
          "height": 18,
          "measured": {
            "width": 29,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 170.2,
                  "y": 96
                },
                "relPosition": {
                  "x": 29,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 170.2,
                  "y": 96
                },
                "relPosition": {
                  "x": 29,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 170.2,
                "y": 96
              },
              "relPosition": {
                "x": 29,
                "y": 9
              }
            },
            "numericId": "5987360",
            "variable": {
              "name": "1"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_3662144c-ddd2-4d5c-9bb7-33559ea89823",
          "type": "variable",
          "position": {
            "x": 269.79999999999995,
            "y": 56
          },
          "width": 29,
          "height": 31,
          "measured": {
            "width": 29,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 269.79999999999995,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 269.79999999999995,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 269.79999999999995,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "7715768",
            "variable": {
              "name": "Vel",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "documentation": "",
              "debug": true,
              "initialValue": "0"
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_fc499fa1-a53e-4cab-b9a9-341f03b9e49a_CONTACT_a24ea8d5-a592-4c1c-8af9-31163a3eb16f__left-rail_input",
          "source": "left-rail-rung_main_fc499fa1-a53e-4cab-b9a9-341f03b9e49a",
          "target": "CONTACT_a24ea8d5-a592-4c1c-8af9-31163a3eb16f",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62_right-rail-rung_main_fc499fa1-a53e-4cab-b9a9-341f03b9e49a__ENO_right-rail",
          "source": "BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62",
          "target": "right-rail-rung_main_fc499fa1-a53e-4cab-b9a9-341f03b9e49a",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_CONTACT_a24ea8d5-a592-4c1c-8af9-31163a3eb16f_CONTACT_00f296ef-abf9-411b-af5a-cf49669b2bf5__output_input",
          "source": "CONTACT_a24ea8d5-a592-4c1c-8af9-31163a3eb16f",
          "target": "CONTACT_00f296ef-abf9-411b-af5a-cf49669b2bf5",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_00f296ef-abf9-411b-af5a-cf49669b2bf5_BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62__output_EN",
          "source": "CONTACT_00f296ef-abf9-411b-af5a-cf49669b2bf5",
          "target": "BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62",
          "sourceHandle": "output",
          "targetHandle": "EN"
        },
        {
          "id": "e_VARIABLE_a4564bba-fae8-4216-a908-9f82f874254e_BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62__output_IN1",
          "source": "VARIABLE_a4564bba-fae8-4216-a908-9f82f874254e",
          "target": "BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_41b82666-a9c9-4618-b993-23721b5e1a4c_BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62__output_IN2",
          "source": "VARIABLE_41b82666-a9c9-4618-b993-23721b5e1a4c",
          "target": "BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62_VARIABLE_3662144c-ddd2-4d5c-9bb7-33559ea89823__OUT_input",
          "source": "BLOCK_b0aee0fd-703f-431f-8c49-384b29f39e62",
          "target": "VARIABLE_3662144c-ddd2-4d5c-9bb7-33559ea89823",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_main_98dcfc00-7ed7-4be5-be29-ddcede825e0c",
      "comment": "",
      "defaultBounds": [
        227,
        141
      ],
      "reactFlowViewport": [
        227,
        161
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_98dcfc00-7ed7-4be5-be29-ddcede825e0c",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "10360655",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 141,
          "measured": {
            "width": 0,
            "height": 141
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b",
          "type": "block",
          "position": {
            "x": 103,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 103,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 103,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "MN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 103,
                  "y": 85
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 103,
                  "y": 116
                },
                "relPosition": {
                  "x": 0,
                  "y": 108
                },
                "id": "MX",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 172,
                  "y": 36
                },
                "relPosition": {
                  "x": 69,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 172,
                  "y": 54
                },
                "relPosition": {
                  "x": 69,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 103,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 103,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "MN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 103,
                  "y": 85
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 103,
                  "y": 116
                },
                "relPosition": {
                  "x": 0,
                  "y": 108
                },
                "id": "MX",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 172,
                  "y": 36
                },
                "relPosition": {
                  "x": 69,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 172,
                  "y": 54
                },
                "relPosition": {
                  "x": 69,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 103,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 172,
                "y": 36
              },
              "relPosition": {
                "x": 69,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "8843880",
            "variant": {
              "name": "LIMIT",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "MN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "MX",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "MN",
                "type": "input",
                "variable": {
                  "name": "Zero",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN",
                "type": "input",
                "variable": {
                  "name": "Vel",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "initialValue": "0",
                  "documentation": "",
                  "debug": true
                }
              },
              {
                "handleId": "MX",
                "type": "input",
                "variable": {
                  "name": "Referencia",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "initialValue": "50",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "Vel",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "initialValue": "0",
                  "documentation": "",
                  "debug": true
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 69,
          "height": 121,
          "measured": {
            "width": 69,
            "height": 121
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_98dcfc00-7ed7-4be5-be29-ddcede825e0c",
          "type": "powerRail",
          "position": {
            "x": 227,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 227,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 227,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 227,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "4925901",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 141,
          "measured": {
            "width": 0,
            "height": 141
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_ab8f74d4-0505-4fd3-97f5-69fc241b6a6c",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 77,
          "height": 18,
          "measured": {
            "width": 77,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 91,
                  "y": 54
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 91,
                  "y": 54
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 91,
                "y": 54
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "3696263",
            "variable": {
              "name": "Zero",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "initialValue": null,
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b",
              "handleId": "MN",
              "variableType": {
                "name": "MN",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_ef486907-8da9-43e8-b136-b56efb40a9c6",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 76
          },
          "width": 77,
          "height": 31,
          "measured": {
            "width": 77,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 91,
                  "y": 85
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 91,
                  "y": 85
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 91,
                "y": 85
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "8377619",
            "variable": {
              "name": "Vel",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "initialValue": "0",
              "documentation": "",
              "debug": true
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b",
              "handleId": "IN",
              "variableType": {
                "name": "IN",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_aa8e7ac1-6154-4530-9c89-1893cae6da34",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 107
          },
          "width": 77,
          "height": 18,
          "measured": {
            "width": 77,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 91,
                  "y": 116
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 91,
                  "y": 116
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 91,
                "y": 116
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "4709276",
            "variable": {
              "name": "Referencia",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "initialValue": "50",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b",
              "handleId": "MX",
              "variableType": {
                "name": "MX",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_94edbffc-ebd4-468a-aa8c-45fa67964802",
          "type": "variable",
          "position": {
            "x": 184,
            "y": 45
          },
          "width": 29,
          "height": 31,
          "measured": {
            "width": 29,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 184,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 184,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 184,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "10090041",
            "variable": {
              "name": "Vel",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "initialValue": "0",
              "documentation": "",
              "debug": true
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_98dcfc00-7ed7-4be5-be29-ddcede825e0c_BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b__left-rail_EN",
          "source": "left-rail-rung_main_98dcfc00-7ed7-4be5-be29-ddcede825e0c",
          "target": "BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b_right-rail-rung_main_98dcfc00-7ed7-4be5-be29-ddcede825e0c__ENO_right-rail",
          "source": "BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b",
          "target": "right-rail-rung_main_98dcfc00-7ed7-4be5-be29-ddcede825e0c",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_ab8f74d4-0505-4fd3-97f5-69fc241b6a6c_BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b__output_MN",
          "source": "VARIABLE_ab8f74d4-0505-4fd3-97f5-69fc241b6a6c",
          "target": "BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b",
          "sourceHandle": "output",
          "targetHandle": "MN"
        },
        {
          "id": "e_VARIABLE_ef486907-8da9-43e8-b136-b56efb40a9c6_BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b__output_IN",
          "source": "VARIABLE_ef486907-8da9-43e8-b136-b56efb40a9c6",
          "target": "BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_VARIABLE_aa8e7ac1-6154-4530-9c89-1893cae6da34_BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b__output_MX",
          "source": "VARIABLE_aa8e7ac1-6154-4530-9c89-1893cae6da34",
          "target": "BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b",
          "sourceHandle": "output",
          "targetHandle": "MX"
        },
        {
          "id": "e_BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b_VARIABLE_94edbffc-ebd4-468a-aa8c-45fa67964802__OUT_input",
          "source": "BLOCK_31303c6d-5621-4615-b90f-3a341eeb0a0b",
          "target": "VARIABLE_94edbffc-ebd4-468a-aa8c-45fa67964802",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    }
  ]
}
END_PROGRAM