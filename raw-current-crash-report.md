# Raw current tmux crash report

Source: `/Users/antonhristov/Library/Logs/DiagnosticReports/tmux-2026-06-27-195150.ips`

```json
{"app_name":"tmux","timestamp":"2026-06-27 19:51:50.00 +0200","app_version":"","slice_uuid":"d84068c8-8afc-3654-b30f-a2248617a026","build_version":"","platform":1,"share_with_app_devs":1,"is_first_party":1,"bug_type":"309","os_version":"macOS 26.5.1 (25F80)","roots_installed":0,"incident_id":"3EE096B0-7C48-4262-8B38-E6A1F9081DD5","name":"tmux"}
{
  "uptime" : 200000,
  "procRole" : "Unspecified",
  "version" : 2,
  "userID" : 501,
  "deployVersion" : 210,
  "modelCode" : "Mac16,10",
  "coalitionID" : 2021,
  "osVersion" : {
    "train" : "macOS 26.5.1",
    "build" : "25F80",
    "releaseType" : "User"
  },
  "captureTime" : "2026-06-27 19:51:49.9303 +0200",
  "codeSigningMonitor" : 2,
  "incident" : "3EE096B0-7C48-4262-8B38-E6A1F9081DD5",
  "pid" : 8240,
  "translated" : false,
  "cpuType" : "ARM-64",
  "procLaunch" : "2026-06-25 13:13:34.1018 +0200",
  "procStartAbsTime" : 111021590595,
  "procExitAbsTime" : 4831716444806,
  "procName" : "tmux",
  "procPath" : "\/opt\/homebrew\/*\/tmux",
  "parentProc" : "launchd",
  "parentPid" : 1,
  "coalitionName" : "com.openssh.sshd.792E8D88-838C-4238-94E4-C79364FBB448",
  "crashReporterKey" : "5FF119B0-4A1B-854E-7818-BCC41BC6FCB2",
  "appleIntelligenceStatus" : {"state":"available"},
  "developerMode" : 1,
  "responsiblePid" : 7827,
  "codeSigningID" : "tmux-55554944d84068c88afc3654b30fa2248617a026",
  "codeSigningTeamID" : "",
  "codeSigningFlags" : 570425857,
  "codeSigningValidationCategory" : 10,
  "codeSigningTrustLevel" : 4294967295,
  "codeSigningAuxiliaryInfo" : 0,
  "instructionByteStream" : {"beforePC":"fyMD1f17v6n9AwCRCuD\/l78DAJH9e8Go\/w9f1sADX9YQKYDSARAA1A==","atPC":"AwEAVH8jA9X9e7+p\/QMAkf\/f\/5e\/AwCR\/XvBqP8PX9bAA1\/WcAqA0g=="},
  "bootSessionUUID" : "7F83AAF8-C1B0-473E-80F9-F72F4107C5D6",
  "sip" : "enabled",
  "exception" : {"codes":"0x0000000000000000, 0x0000000000000000","rawCodes":[0,0],"type":"EXC_CRASH","signal":"SIGABRT"},
  "termination" : {"flags":0,"code":6,"namespace":"SIGNAL","indicator":"Abort trap: 6","byProc":"tmux","byPid":8240},
  "asi" : {"libsystem_c.dylib":["crashed on child side of fork pre-exec"]},
  "extMods" : {"caller":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"system":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"targeted":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"warnings":0},
  "faultingThread" : 0,
  "threads" : [{"triggered":true,"id":91882,"threadState":{"x":[{"value":0},{"value":0},{"value":0},{"value":0},{"value":115},{"value":46},{"value":1},{"value":18446726482597246976},{"value":5881109147698990038},{"value":5881109153961006422},{"value":2},{"value":4294967293},{"value":0},{"value":0},{"value":0},{"value":0},{"value":328},{"value":8458252288},{"value":0},{"value":6},{"value":515},{"value":8434933600,"symbolLocation":224,"symbol":"_main_thread"},{"value":6619549191},{"value":6098348944},{"value":0},{"value":0},{"value":6098352802},{"value":8434933376,"symbolLocation":0,"symbol":"_main_thread"},{"value":0}],"flavor":"ARM_THREAD_STATE64","lr":{"value":6621419736},"cpsr":{"value":1073741824},"fp":{"value":6098347232},"sp":{"value":6098347200},"esr":{"value":1442840704,"description":"(Syscall)"},"pc":{"value":6621177320,"matchesCrashFrame":1},"far":{"value":0}},"queue":"com.apple.main-thread","frames":[{"imageOffset":38376,"symbol":"__pthread_kill","symbolLocation":8,"imageIndex":4},{"imageOffset":26840,"symbol":"pthread_kill","symbolLocation":296,"imageIndex":5},{"imageOffset":493124,"symbol":"abort","symbolLocation":148,"imageIndex":6},{"imageOffset":55872,"symbol":"malloc_vreport","symbolLocation":892,"imageIndex":7},{"imageOffset":70284,"symbol":"malloc_report","symbolLocation":64,"imageIndex":7},{"imageOffset":91720,"symbol":"___BUG_IN_CLIENT_OF_LIBMALLOC_POINTER_BEING_FREED_WAS_NOT_ALLOCATED","symbolLocation":76,"imageIndex":7},{"imageOffset":193208,"symbol":"grid_free_line","symbolLocation":44,"imageIndex":0},{"imageOffset":196068,"symbol":"grid_clear_lines","symbolLocation":120,"imageIndex":0},{"imageOffset":325816,"symbol":"screen_reinit","symbolLocation":164,"imageIndex":0},{"imageOffset":464976,"symbol":"window_copy_clone_screen","symbolLocation":216,"imageIndex":0},{"imageOffset":458624,"symbol":"window_copy_init","symbolLocation":72,"imageIndex":0},{"imageOffset":529120,"symbol":"window_pane_set_mode","symbolLocation":196,"imageIndex":0},{"imageOffset":32296,"symbol":"cmd_copy_mode_exec","symbolLocation":284,"imageIndex":0},{"imageOffset":78404,"symbol":"cmdq_next","symbolLocation":844,"imageIndex":0},{"imageOffset":366208,"symbol":"server_loop","symbolLocation":80,"imageIndex":0},{"imageOffset":294276,"symbol":"proc_loop","symbolLocation":68,"imageIndex":0},{"imageOffset":364808,"symbol":"server_start","symbolLocation":568,"imageIndex":0},{"imageOffset":20924,"symbol":"client_main","symbolLocation":1040,"imageIndex":0},{"imageOffset":401308,"symbol":"main","symbolLocation":2032,"imageIndex":0},{"imageOffset":130560,"symbol":"start","symbolLocation":6992,"imageIndex":8}]}],
  "usedImages" : [
  {
    "source" : "P",
    "arch" : "arm64",
    "base" : 4368531456,
    "size" : 688128,
    "uuid" : "d84068c8-8afc-3654-b30f-a2248617a026",
    "path" : "\/opt\/homebrew\/*\/tmux",
    "name" : "tmux"
  },
  {
    "source" : "P",
    "arch" : "arm64",
    "base" : 4369924096,
    "size" : 360448,
    "uuid" : "2e491b06-22d6-3b98-84f9-d80fa293ebb6",
    "path" : "\/opt\/homebrew\/*\/libutf8proc.3.2.3.dylib",
    "name" : "libutf8proc.3.2.3.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64",
    "base" : 4370333696,
    "size" : 245760,
    "uuid" : "31b2cd1e-1df5-33a3-beb6-5f6711631e10",
    "path" : "\/opt\/homebrew\/*\/libncursesw.6.dylib",
    "name" : "libncursesw.6.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64",
    "base" : 4370694144,
    "size" : 114688,
    "uuid" : "5e1d8437-16fa-362b-a86c-ae128a38a900",
    "path" : "\/opt\/homebrew\/*\/libevent_core-2.1.7.dylib",
    "name" : "libevent_core-2.1.7.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6621138944,
    "size" : 250544,
    "uuid" : "cc1cf985-bc65-3725-809f-4c1e36b8f4ba",
    "path" : "\/usr\/lib\/system\/libsystem_kernel.dylib",
    "name" : "libsystem_kernel.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6621392896,
    "size" : 52028,
    "uuid" : "4f33683c-18c8-39a1-800b-2e3bd43bcc13",
    "path" : "\/usr\/lib\/system\/libsystem_pthread.dylib",
    "name" : "libsystem_pthread.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6619906048,
    "size" : 527776,
    "uuid" : "694b7881-1bf3-3d0f-8f19-b50ae4e8ef8a",
    "path" : "\/usr\/lib\/system\/libsystem_c.dylib",
    "name" : "libsystem_c.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6619267072,
    "size" : 328152,
    "uuid" : "5fae4807-4d2b-3a95-a63a-dd96d3da11b4",
    "path" : "\/usr\/lib\/system\/libsystem_malloc.dylib",
    "name" : "libsystem_malloc.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6617366528,
    "size" : 680472,
    "uuid" : "a237ef81-b68b-37ba-a165-92c965529534",
    "path" : "\/usr\/lib\/dyld",
    "name" : "dyld"
  },
  {
    "size" : 0,
    "source" : "A",
    "base" : 0,
    "uuid" : "00000000-0000-0000-0000-000000000000"
  }
],
  "sharedCache" : {
  "base" : 6616236032,
  "size" : 5990596608,
  "uuid" : "ff7119a7-f64d-305d-8135-7e6eb1c207d1"
},
  "vmSummary" : "ReadOnly portion of Libraries: Total=580.7M resident=0K(0%) swapped_out_or_unallocated=580.7M(100%)\nWritable regions: Total=627.7M written=449K(0%) resident=449K(0%) swapped_out=0K(0%) unallocated=627.2M(100%)\n\n                                VIRTUAL   REGION \nREGION TYPE                        SIZE    COUNT (non-coalesced) \n===========                     =======  ======= \nActivity Tracing                   256K        1 \nKernel Alloc Once                   32K        1 \nMALLOC                           554.9M      147 \nMALLOC guard page                   32K        2 \nMemory Tag 22                     64.0M        1 \nSTACK GUARD                       56.0M        1 \nStack                             8176K        1 \nVM_ALLOCATE                         16K        1 \n__AUTH                              35K       12 \n__AUTH_CONST                       225K       46 \n__DATA                             274K       38 \n__DATA_CONST                       221K       47 \n__DATA_DIRTY                       154K       36 \n__LINKEDIT                       573.3M        5 \n__OBJC_RO                         79.1M        1 \n__OBJC_RW                         2599K        1 \n__TEXT                            7588K       50 \n__TPRO_CONST                       128K        2 \npage table in kernel               449K        1 \nshared memory                       48K        2 \n===========                     =======  ======= \nTOTAL                              1.3G      396 \n",
  "legacyInfo" : {
  "threadTriggered" : {
    "queue" : "com.apple.main-thread"
  }
},
  "logWritingSignature" : "3887b7735c678ceb914891445627a5c0d067ddd8",
  "bug_type" : "309",
  "roots_installed" : 0,
  "trmStatus" : 8192,
  "trialInfo" : {
  "rollouts" : [
    {
      "rolloutId" : "652eff3d1bce5442b8d753c9",
      "factorPackIds" : [

      ],
      "deploymentId" : 240000009
    },
    {
      "rolloutId" : "644114de41e7236e6177f9bd",
      "factorPackIds" : [

      ],
      "deploymentId" : 240000013
    }
  ],
  "experiments" : [

  ]
}
}

```
