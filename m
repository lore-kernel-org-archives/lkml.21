Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416210;
	b=M0UJN/cYx3sszj45zW9z9nNHL4a3SCNxoX93sPjN5KpuGnN8KyerbT/b36fwoV0gu+5f
	 sPLgfXPnISICiuRbtz+IIopmhDnlGFqshCEo+1Iapb34W5hQhmoYgLAZJDLYxzSPU34Th
	 eQd9yAkNp1B3u9436LCJmGTFWCSIPWsf39056F792PuEv6qH0YZ5r3HpWMe1Us4nE0Pua
	 Gv5mnk5A4Xi6gFgQHNZMrsZDI5j+yyYvt+FNuhFmkx5TER2/IJs3+nClCCyAwbJm/aVm2
	 kAHucrEhzILEL+G3ZLIN07LUzg2eyXUV7APDzbklCiWbz/ihPk3fzSIZoK03G36RMYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O+n01MnaorAhZw5GdujYTh5a2ehx7PHS6riOYE7QLJM=;
	b=nJodZ7DpaJXoi3q4qON1h2fNZr95yGn0Dzd+h7knIy5LnEyeaQEEbUv7we6zmFr1NOqX
	 5LsxdDylmXPT/HzuJ5pCtokK0RhaCtDLuRhKcpPGrBu2gBvaWnYIklzUu++dpKQ3zKGNu
	 y2Ybl+yj8+015fmLF/LpRQZaovaeDbTRASPNQcfI+EoXR/1PPsqexrfW6udTrZQ9hydsY
	 w79/UyHCOYF3hUyZ3Yk34aWZKEH4l8a+BBQ81hvF6Jff/vveaFVsgTyEw4sViMrgFn2+f
	 u1n5W0Yb1S+5uqpyukehkdZG0SYc8VaO3UQr0VOZugIoAz0GjG15pJ4guB5TMcTa2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GsuHF3CL;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1E3606A334
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E1E3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GsuHF3CL
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f402a8ae66so8679545ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798416209; x=1799021009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O+n01MnaorAhZw5GdujYTh5a2ehx7PHS6riOYE7QLJM=;
        b=GsuHF3CL2MPn6XfH+2Xrj8CGme7eoBqqDXox0iQl1Y8/dmC8M979HUqB28ZAtDQdrT
         L5qDQ+BtrPayu/om7lhqV01jh7S9Q5ktRiFJZZM6kDxHRfTGaaBtRoZRAyVsuZYaLF9y
         8NFh/ll/UaGRPFzttSMig/QMsV61eLQTm2cLct5G+SVXndovDlNFPTyAyqpAP3acW6DF
         TvLCG5Dpe6y3fAJqRYAUAzJhQMAlVgb+WQquBWhkwkhtuJ8MsEkSA4vS+tn3zX+UiyDN
         f3Wp5unHfzdPzz4KfAGoYbr6+UMUY6Ag4S3x+XIaSiq5JaCYKHowK/QzkOu5cWWtcEzR
         Eaag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416209; x=1799021009;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+n01MnaorAhZw5GdujYTh5a2ehx7PHS6riOYE7QLJM=;
        b=dBGhjTZPpSEqIIYv+b+PuBvRVEPMiAN8LArbw8QFp7m2ZO+XRgI9jUMdy1XnJI7MEO
         opG4LxinbanVzACJjyhe2hgitn9hy5iQFDSdSbQEyJTb+3+nCGpnlFHXu5+Sjv48WuxI
         OqjrNMk0V/MrhXX5TVPtzRVsRMn4LeHJyqm6R2rayCFoOWnl0ChSQ/+ijv46D8yBsodc
         qQSeoFv/BM1F4KwMHSN01YA3ZnJmAejfknHqfNDrGbP1yQ2KeX8LB0HnEHGjy05/CRgi
         BA4IM+oyTpK9JQpyPdnt7TqyRQWlvC+VMMMEErVZ1cGClzgkLt2R8/bXVZFfSDby/yxi
         rKAA==
X-Forwarded-Encrypted: i=1; AL+hErHLzESe0n4tafF28dWmWUI7mjZQTMjWCze9x2uhW0VPKl80PjUQ4EuiRZUq0klP7Xr1rVvjEeSbtLLl9Uo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEolNHcIoA3JquI9iKF0+CBxKtzlOCgLz+R2Sl8Ths5wlufh/OM
	7+up/T+7eQTHtP3XVNW4fRkiT3NB+9buqaFenWLrl4w9b2uiDfRSUd+7
X-Gm-Gg: AZFdTZfx6VC5zms+2RQXeMF2fdedktEtXPIVi/aLqzpUmo+4zvm6jasp/1MCDYxkDZo
	ZEdYx1+8uYUTVFdv6T0FTGSgtf3pwfMtCBGGKzA74rCo33rXj14MuR6+munJB4lHKxEZppMYUn5
	VbpS3c5nGcjOysKyjrqGM+oUujaM5bcWUMwLR7dNJ9tUafBNIrVn8/ovFQV09BgH7E2ZIF+xhwR
	Bvw9W6kyOwyhBhuFqIUYGeZko3AOpzdFKyoubQ5diRvX8LuJ4kwOWSPxUjZnusp6NSqXbJ4t8tg
	jQazkL1tcKKExJ1mQu/Ml/gz/bFIhHsCnzTB5u4Ia1gxjuIDAhnqlxIDVzMA1F5+8TjyI0jVh5M
	1qJPD80OLl7qiRsg0PC4BUEE8dsPxmTFXywEad/gXrltyNtx7KTR98MO55yZq8CBxAl6YwSiCdR
	U8CXSANpFpd83sf2GeZKFZVXyQHnEMJFFyL+/pB+kPGtmAMM/t2mX1GSBpD4jyoIp5CSnlc6P/H
	E8mh8tSi5OOp7g+t3XXMk3NITLnN5lDhK93L21zUknf4bArPPZyVsVKeH+vND6+4iJFEJKvlgnK
	CurFKRrK+JOE5xu6GaWqHZOUBNfdjTHiJQNdDRcifJ4emILRwl2yq+se5swpGxAlnPOATvQ8hhp
	m6e4pc2qEVG+z7MEALpsKMWBYQdfj1GOs7ubXXksHKRMciN0zUx4lqDG4KCQs7rS9WliX385PRP
	6jrJ8W
X-Received: by 2002:a17:90b:4a01:b0:3b9:7f98:ba06 with SMTP id 98e67ed59e1d1-3bbbb47ccccmr25424685a91.3.1798416208848;
        Sun, 27 Dec 2026 16:03:28 -0800 (PST)
Received: from chenyou.. (112-104-168-131.adsl.dynamic.seed.net.tw. [112.104.168.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm39834478a91.17.2026.12.27.16.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:03:28 -0800 (PST)
From: Chen-Yu Yeh <chenyou910331@gmail.com>
To: alexs@kernel.org,
	corbet@lwn.net
Cc: wy@wyuan.org,
	dzm91@hust.edu.cn,
	si.yanteng@linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chen-Yu Yeh <chenyou910331@gmail.com>
Subject: [PATCH 4/7] docs/zh_TW: process: add userspace_debugging_guide.rst translation
Date: Mon, 28 Dec 2026 08:02:56 +0800
Message-ID: <20261228000300.3179771-5-chenyou910331@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228000300.3179771-1-chenyou910331@gmail.com>
References: <20261228000300.3179771-1-chenyou910331@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Translate Documentation/process/debugging/userspace_debugging_guide.rst
into Traditional Chinese from the current English text.  There is no
zh_CN translation of this file to consult.

The driver development guide is not translated yet, so link to the
English original for now.

List the new file in the toctree of process/debugging/index.rst as in
the English index, drop it from the TODOList, and point the reference
in the index text to the translation.

update to commit a037699da0a1 ("docs: Add debugging section to process")

Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
---
 .../zh_TW/process/debugging/index.rst         |   8 +-
 .../debugging/userspace_debugging_guide.rst   | 259 ++++++++++++++++++
 2 files changed, 263 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst

diff --git a/Documentation/translations/zh_TW/process/debugging/index.rst b/Documentation/translations/zh_TW/process/debugging/index.rst
index 4440aa6a97e2..8edf23ac54f9 100644
--- a/Documentation/translations/zh_TW/process/debugging/index.rst
+++ b/Documentation/translations/zh_TW/process/debugging/index.rst
@@ -15,12 +15,12 @@
    :maxdepth: 1
 
    gdb-kernel-debugging
+   userspace_debugging_guide
 
 TODOList:
 
 * driver_development_debugging_guide
 * kgdb
-* userspace_debugging_guide
 
 特定子系統指南
 --------------
@@ -43,9 +43,9 @@ TODOList:
 你對機器的存取是否受到限制，或是無法中斷正在進行的執行？
 
 在這種情況下，你的除錯能力取決於發行版所提供的核心內建的除錯支援。
-Documentation/process/debugging/userspace_debugging_guide.rst 簡要介紹了在
-這種情況下可用的各種除錯工具。在大多數情況下，你可以查看/boot目錄中的
-設定檔，來確認你的核心具備哪些功能。
+Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst
+簡要介紹了在這種情況下可用的各種除錯工具。在大多數情況下，你可以查看/boot
+目錄中的設定檔，來確認你的核心具備哪些功能。
 
 我是否擁有系統的root存取權限？
 ------------------------------
diff --git a/Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst b/Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst
new file mode 100644
index 000000000000..581907a0744d
--- /dev/null
+++ b/Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst
@@ -0,0 +1,259 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. include:: ../../disclaimer-zh_TW.rst
+
+:Original: Documentation/process/debugging/userspace_debugging_guide.rst
+
+==================
+使用者空間除錯建議
+==================
+
+本文件簡要介紹從使用者空間對 Linux 核心除錯的常用工具。
+針對驅動程式開發者的除錯建議，請見
+Documentation/process/debugging/driver_development_debugging_guide.rst
+一文。
+一般除錯建議請見 Documentation/translations/zh_TW/process/debugging/index.rst 。
+
+.. contents::
+    :depth: 3
+
+以下各節介紹你可以使用的工具。
+
+動態除錯
+--------
+
+藉由停用或啟用日誌訊息，篩選哪些內容會進入核心日誌的機制。
+
+先決條件：``CONFIG_DYNAMIC_DEBUG``
+
+動態除錯只能針對：
+
+- pr_debug()
+- dev_dbg()
+- print_hex_dump_debug()
+- print_hex_dump_bytes()
+
+因此，這個工具目前的可用性相當有限，因為在程式碼庫中加入除錯列印並沒有統一的規
+則，導致這些列印有各式各樣的實作方式。
+
+另外請注意，大多數除錯敘述是以 dprintk() 的某種變體實作的，必須透過各模組中的
+參數來啟用，動態除錯無法替你完成這個步驟。
+
+以下是一個範例，它會啟用該檔案中所有可用的 pr_debug()::
+
+  $ alias ddcmd='echo $* > /proc/dynamic_debug/control'
+  $ ddcmd '-p; file v4l2-h264.c +p'
+  $ grep =p /proc/dynamic_debug/control
+   drivers/media/v4l2-core/v4l2-h264.c:372 [v4l2_h264]print_ref_list_b =p
+   "ref_pic_list_b%u (cur_poc %u%c) %s"
+   drivers/media/v4l2-core/v4l2-h264.c:333 [v4l2_h264]print_ref_list_p =p
+   "ref_pic_list_p (cur_poc %u%c) %s\n"
+
+**什麼時候應該用它而不是 Ftrace？**
+
+- 當程式碼中含有上述有效的列印敘述之一，或者你在開發期間加入了多個 pr_debug()
+  敘述時
+- 當時序不是問題時，也就是程式碼中的多個 pr_debug() 敘述不會造成延遲時
+- 當你更在意收到特定的日誌訊息，而不是追蹤函式被呼叫的模式時
+
+完整文件請見 :doc:`/admin-guide/dynamic-debug-howto`
+
+Ftrace
+------
+
+先決條件：``CONFIG_DYNAMIC_FTRACE``
+
+這個工具使用 tracefs 檔案系統來存放控制檔和輸出檔。該檔案系統會掛載為
+``tracing`` 目錄，可以在 ``/sys/kernel/`` 或 ``/sys/debug/kernel/`` 中找到。
+
+除錯時最重要的一些操作包括：
+
+- 你可以把函式名稱加入 ``set_ftrace_filter`` 檔案來進行函式追蹤（它接受
+  ``available_filter_functions`` 檔案中的任何函式名稱），也可以把函式名稱加入
+  ``set_ftrace_notrace`` 檔案，明確停用某些函式（更多資訊請見
+  :ref:`trace/ftrace:dynamic ftrace`）。
+- 為了找出呼叫來自哪裡，你可以啟用 ``options/func_stack_trace`` 下的
+  ``func_stack_trace`` 選項。
+- 把想要的函式加入 ``set_graph_function`` 檔案，就可以追蹤函式呼叫的子呼叫並顯
+  示回傳值（需要設定 ``FUNCTION_GRAPH_RETVAL``）；更多資訊請見
+  :ref:`trace/ftrace:dynamic ftrace with the function graph tracer`。
+
+完整的 Ftrace 文件請見 :doc:`/trace/ftrace`
+
+你也可以追蹤特定的事件，方法請見
+:ref:`使用事件追蹤 <trace/events:2. using event tracing>`。事件可以依照這裡的
+說明來定義：:ref:`建立自訂的 Ftrace 追蹤點
+<process/debugging/driver_development_debugging_guide:ftrace>`。
+
+完整的 Ftrace 事件追蹤文件請見 :doc:`/trace/events`
+
+.. _tw_read_ftrace_log:
+
+讀取 ftrace 日誌
+~~~~~~~~~~~~~~~~
+
+``trace`` 檔案可以像任何其他檔案一樣讀取（``cat``、``tail``、``head``、``vim``
+等），檔案大小受 ``buffer_size_kb`` 限制
+（``echo 1000 > buffer_size_kb``）。:ref:`trace/ftrace:trace_pipe` 的行為與
+``trace`` 檔案類似，但每當你從該檔案讀取時，內容就會被消耗掉。
+
+Kernelshark
+~~~~~~~~~~~
+
+一個 GUI 介面，可以把 `trace-cmd
+<https://git.kernel.org/pub/scm/utils/trace-cmd/trace-cmd.git/>`__
+應用程式輸出的追蹤紀錄，以圖形和清單檢視的方式視覺化。
+
+完整文件請見 `<https://kernelshark.org/Documentation.html>`__
+
+Perf 與替代工具
+---------------
+
+上述工具提供了檢查核心程式碼、結果、變數值等的方法。有時候，你必須先找出該從哪
+裡看起，在這種情況下，一整套效能追蹤工具可以幫助你界定問題。
+
+為什麼應該進行效能分析？
+~~~~~~~~~~~~~~~~~~~~~~~~
+
+在下列（以及其他）情況下，效能分析是很好的第一步：
+
+- 你無法界定問題
+- 你不知道問題發生在哪裡
+- 不應中斷正在執行的系統，或者它是一個遠端系統，你無法在上面安裝新的模組或核心
+
+如何用 Linux 工具進行簡單的分析？
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+開始進行效能分析時，可以先使用常見的工具，例如：
+
+- ``top`` / ``htop`` / ``atop`` （*概覽系統負載，查看特定行程的尖峰*）
+- ``mpstat -P ALL`` （*查看 CPU 之間的負載分布*）
+- ``iostat -x`` （*觀察輸入與輸出裝置的使用率和效能*）
+- ``vmstat`` （*系統記憶體使用情況的概覽*）
+- ``pidstat`` （*類似* ``vmstat`` *，但以行程為單位，可以縮小到目標行程*）
+- ``strace -tp $PID`` （*知道是哪個行程之後，就可以弄清楚它如何與核心溝通*）
+
+這些工具應該足以縮小需要查看的範圍。
+
+用 perf 深入探究
+~~~~~~~~~~~~~~~~
+
+**perf** 工具提供了一系列指標和事件，可以進一步縮小問題範圍。
+
+先決條件：在你的系統上建置或安裝 perf
+
+收集在 ``/usr`` 中尋找所有以 ``gcc`` 開頭之檔案的統計資料::
+
+  # perf stat -d find /usr -name 'gcc*' | wc -l
+
+   Performance counter stats for 'find /usr -name gcc*':
+
+     1277.81 msec    task-clock             #    0.997 CPUs utilized
+     9               context-switches       #    7.043 /sec
+     1               cpu-migrations         #    0.783 /sec
+     704             page-faults            #  550.943 /sec
+     766548897       cycles                 #    0.600 GHz                         (97.15%)
+     798285467       instructions           #    1.04  insn per cycle              (97.15%)
+     57582731        branches               #   45.064 M/sec                       (2.85%)
+     3842573         branch-misses          #    6.67% of all branches             (97.15%)
+     281616097       L1-dcache-loads        #  220.390 M/sec                       (97.15%)
+     4220975         L1-dcache-load-misses  #    1.50% of all L1-dcache accesses   (97.15%)
+     <not supported> LLC-loads
+     <not supported> LLC-load-misses
+
+   1.281746009 seconds time elapsed
+
+   0.508796000 seconds user
+   0.773209000 seconds sys
+
+
+  52
+
+可用的事件和指標取決於你所執行的系統。
+
+完整文件請見 `<https://perf.wiki.kernel.org/index.php/Main_Page>`__
+
+Perfetto
+~~~~~~~~
+
+一套用來測量和分析應用程式與系統執行效能的工具。你可以用它來：
+
+* 找出瓶頸
+* 最佳化程式碼
+* 讓軟體執行得更快、更有效率。
+
+**perfetto 和 perf 有什麼不同？**
+
+* perf 是 Linux 核心的一部分，專門用於 Linux 核心，具有 CLI 使用者介面。
+* perfetto 是跨平台的效能分析堆疊，功能延伸到使用者空間，並提供 WEB 使用者介面。
+
+完整文件請見 `<https://perfetto.dev/docs/>`__
+
+核心 panic 分析工具
+-------------------
+
+  要擷取當機傾印，請使用 ``Kdump`` 和 ``Kexec``。以下是一些分析資料的建議。
+
+  完整文件請見 :doc:`/admin-guide/kdump/kdump`
+
+  為了找到程式碼中對應的行，你可以使用 `faddr2line
+  <https://elixir.bootlin.com/linux/v6.11.6/source/scripts/faddr2line>`__；
+  請注意，你需要啟用 ``CONFIG_DEBUG_INFO`` 才能讓它運作。
+
+  除了使用 ``faddr2line`` 以外，另一種選擇是使用 ``objdump`` （以及它在不同平台
+  上的衍生版本，例如 ``aarch64-linux-gnu-objdump``）。以這一行為例：
+
+  ``[  +0.000240]  rkvdec_device_run+0x50/0x138 [rockchip_vdec]``。
+
+  我們可以執行下列命令，找到對應的程式碼行::
+
+    aarch64-linux-gnu-objdump -dS drivers/staging/media/rkvdec/rockchip-vdec.ko | grep rkvdec_device_run\>: -A 40
+    0000000000000ac8 <rkvdec_device_run>:
+     ac8:	d503201f 	nop
+     acc:	d503201f 	nop
+    {
+     ad0:	d503233f 	paciasp
+     ad4:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
+     ad8:	910003fd 	mov	x29, sp
+     adc:	a90153f3 	stp	x19, x20, [sp, #16]
+     ae0:	a9025bf5 	stp	x21, x22, [sp, #32]
+        const struct rkvdec_coded_fmt_desc *desc = ctx->coded_fmt_desc;
+     ae4:	f9411814 	ldr	x20, [x0, #560]
+        struct rkvdec_dev *rkvdec = ctx->dev;
+     ae8:	f9418015 	ldr	x21, [x0, #768]
+        if (WARN_ON(!desc))
+     aec:	b4000654 	cbz	x20, bb4 <rkvdec_device_run+0xec>
+        ret = pm_runtime_resume_and_get(rkvdec->dev);
+     af0:	f943d2b6 	ldr	x22, [x21, #1952]
+        ret = __pm_runtime_resume(dev, RPM_GET_PUT);
+     af4:	aa0003f3 	mov	x19, x0
+     af8:	52800081 	mov	w1, #0x4                   	// #4
+     afc:	aa1603e0 	mov	x0, x22
+     b00:	94000000 	bl	0 <__pm_runtime_resume>
+        if (ret < 0) {
+     b04:	37f80340 	tbnz	w0, #31, b6c <rkvdec_device_run+0xa4>
+        dev_warn(rkvdec->dev, "Not good\n");
+     b08:	f943d2a0 	ldr	x0, [x21, #1952]
+     b0c:	90000001 	adrp	x1, 0 <rkvdec_try_ctrl-0x8>
+     b10:	91000021 	add	x1, x1, #0x0
+     b14:	94000000 	bl	0 <_dev_warn>
+        *bad = 1;
+     b18:	d2800001 	mov	x1, #0x0                   	// #0
+     ...
+
+  也就是說，在當機傾印的這一行中::
+
+    [  +0.000240]  rkvdec_device_run+0x50/0x138 [rockchip_vdec]
+
+  我可以把 ``0x50`` 當作偏移量，把它加到對應函式的基底位址上，而基底位址可以在
+  這一行中找到::
+
+    0000000000000ac8 <rkvdec_device_run>:
+
+  計算結果為 ``0xac8 + 0x50 = 0xb18``
+  當我在該函式中搜尋這個位址時，就會得到下面這一行::
+
+    *bad = 1;
+    b18:      d2800001        mov     x1, #0x0
+
+**Copyright** ©2024 : Collabora
-- 
2.43.0

