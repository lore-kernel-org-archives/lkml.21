Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416214;
	b=pCauLN2ibz1UpCNINqXIJBq5ZVrKDAOuefyrCvX8Rm9TVfaJib89Tk5EpjGX4AtJasYC
	 b8wPsVHJmL3VLNHTN3n7+0AgMsZ6UxjkB5cMsZOqbRkqtzex4U9yM7j9FpOorpvsA8yeC
	 5ciM96HqH3IlfHTxbMJQF5scMXP44RY2I+FGwdKDPkAmpQU5XP/ehVIA2DVWAXpxJ996F
	 8g1gfAsRJrBgIcdzcupAPmxWHHrVSZ+4kE8jviLz2QUOJX0WvTOltV81kkBPHSdzLJQGA
	 JnOdIQbsApdT/sjw257Z7H1nXgeuHqw+axK2fkETaDE3a18ivjBdbF+cyPh1sC29hVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=djjf0oyICTwuinnmp56xrqAUSSllj35cnw4h//+TyrM=;
	b=cvdL6/Ej8XEOg4uCPOlzXo84xXa5EcCM6LtfHDw2Sotu445dJy81J/OHH3nNAc3nKwze
	 nh+w4kxtgHJ7hFZcxKBInf6J8h4oakcU886zbizyZq0UM8OwU+9vMegZPYdTt8K0hOXOR
	 QdgmBnl9mDo6PpqgQ+Q1vO2xfmNkiYRSsC6cjgQCFQNqWtiJqyQn8Wkae3u1l4bm/ntrb
	 BI5jqyXMA6Ej53yLb05Rbf09JhFEsgjCvmUyPYIUsB+EekI0ZD6OYj7pk9NAJgORM5zqZ
	 HcI1FBTw5E2HjW3Y8MEVvdW7vYE0TkQb8zjVbviN9czhfEbtip/tbIvB8Adh9AgggrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVDBIRiV;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3074606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3074606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVDBIRiV
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bb7a9e2d1bso905870a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798416213; x=1799021013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=djjf0oyICTwuinnmp56xrqAUSSllj35cnw4h//+TyrM=;
        b=bVDBIRiVDWyrMm+QOpPDyl6Q2VGSd3fJKJIPW0s9RtoGeEpbp5JjJQGJV+Zj9MKpgt
         WlofLEngb6zUnwodA1E6L1A+C2NluYBOujCHLTJEAhhximhFd8sldkwJ1anaaX608CBE
         nM+aQXO3ow1hgP2F4HmRzZk1xt0rymZ9xj5vPLFHiWGipAV7YzH0ih/cYXIs6wJ4MO81
         xe3m0xxOEge6IbGFvfW89j1FOJDRAJSWMP+hvXU9B8UE6zZ3p1GRRzwtTW5pVvJWGYz5
         NR1p+Sj3Mq7ZN4eHzsRVXSf98J/gg9cfKgIyAreBnMeIM6axkmZNLXCFvtcX93HiYjfU
         I5ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416213; x=1799021013;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=djjf0oyICTwuinnmp56xrqAUSSllj35cnw4h//+TyrM=;
        b=AhFxk4RcwQKPLhNDJyk32MNEVCNePAtLtVf8zrbOHgMX+XrytnRT3vSKQ9x4yoMeVG
         ZibJ500HopeHtCZwXlZCct2pwFXlCxa/leSlE3nr8BXBp4umTt/ntL38U5NUBEsaA4xg
         ekmNLDAYLRqfxJhp316JU1r8qGmAawl4PZ5t4hbaGXXpWGr6XYN7Ai8nlZOtNkN55GN3
         c268exe+LGFvlW2hKPD27vYVtVUG8E3T3gX/kk0hrnOoemfSfxWIcb9XicbfzrxPYJUq
         42imujjnbVIGhyToytIDlCic5HE48ZhayXphb8Y+55695M0sARP3owUZzOwbA7qHq3oR
         Hkgw==
X-Forwarded-Encrypted: i=1; AL+hErG3d1sVj1SNH3emF53dS92G+jgPkMHHHs7aYfQ5y2TH6I42TEJVQ0yutTdEDq2YETX8jfl0g4ft2J8EbT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7U4X/XSKzr5hkvYLicpbOupQcmu6NfueqU4Caxm9VZpRBkecv
	hmxrmDOJcACyc7WAjeeXYiNX/RyJP4H8GUB1zKj/KTHlmqJjUTrsGQyr
X-Gm-Gg: AZFdTZezfWBr1IaCuejjTYie0kcFY7+Fm4am2LLScFkIconmX2ABXGTSNSok66sWXLc
	AzuCGXmwewh4lRCZlxWkXKtLlmOGMlj/7UGS62VpY+Md3JCTVnhH4m0kfF6EQEv7QWSQb1ZDxyf
	ZSZwnhVTo0EcSeluCxsClyLyS8h8thi8B0Z6YU+zY49ltCSis+W5AHDf26WWoodocPxpzo5KnNE
	bgE5t3V8di0dlMKIiO9EG7PFGrykFSB2GDtRgdi01tzI8ODbgneYkDMWC8OCLAWv4lL86tlTtNo
	cFCMOfuykc92vQVNtmH+V61m1VP0ZdVpa5Vw/jTqRSHx7/cqDM2WcdU6Pjz9uCWgbtCOZ+rtXwX
	qDA4lDbrnJ9OOcmB24l4YnEm1NsCS/5VSWKWk8ZX7INGh4rnnH2r0XUfNn6sbAQrDzPBAjnZ0C4
	1GT2FREBt6IoozB0uPpSdaSC5KQ6hiqigjPBaFr85BFwOizq2n06HW9ZCbMnLMVL5qJnbv/5vg6
	O6Zy3xxdv0bY+pjBydzIAj6UoDAQRJUajPzS95Yb53pPVVtD7jppXh6Jq0ug51Mo6aw7LHzBcR3
	GxEp6Vm6K7KdEYQFfIyT7B7xDfsBSZvawRbonuBPvIh4ezJ/ao1S6ZuxEi7XkDiZtLHm2fZLamY
	0WrnhonipHBrpdoF5KGOQHYQ8I3ndNxFuM2b0j0e7ayOubOigzf6w3iICylrhcNoXX4P4WRvbUa
	g9dBt2
X-Received: by 2002:a17:90b:4b0d:b0:3bb:885b:cdde with SMTP id 98e67ed59e1d1-3bbbb459400mr24532023a91.4.1798416212520;
        Sun, 27 Dec 2026 16:03:32 -0800 (PST)
Received: from chenyou.. (112-104-168-131.adsl.dynamic.seed.net.tw. [112.104.168.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm39834478a91.17.2026.12.27.16.03.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:03:31 -0800 (PST)
From: Chen-Yu Yeh <chenyou910331@gmail.com>
To: alexs@kernel.org,
	corbet@lwn.net
Cc: wy@wyuan.org,
	dzm91@hust.edu.cn,
	si.yanteng@linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chen-Yu Yeh <chenyou910331@gmail.com>
Subject: [PATCH 5/7] docs/zh_TW: process: add driver_development_debugging_guide.rst translation
Date: Mon, 28 Dec 2026 08:02:57 +0800
Message-ID: <20261228000300.3179771-6-chenyou910331@gmail.com>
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

Translate
Documentation/process/debugging/driver_development_debugging_guide.rst
into Traditional Chinese from the current English text.  There is no
zh_CN translation of this file to consult.

Differences from the English original:

 - The kernel-doc directives for devcoredump are replaced by the names
   of the source files, since repeating them would declare the same
   functions twice.
 - The DebugFS prerequisite has unbalanced backquotes in the English
   text, which render as one broken literal.  Write it as two literals.

List the new file in the toctree of process/debugging/index.rst as in
the English index, drop it from the TODOList, and point the references
in the index and in userspace_debugging_guide.rst to the translation.

update to commit e99efa8ac8fd ("docs: debugfs: do not recommend
debugfs_remove_recursive")

Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
---
 .../driver_development_debugging_guide.rst    | 213 ++++++++++++++++++
 .../zh_TW/process/debugging/index.rst         |   5 +-
 .../debugging/userspace_debugging_guide.rst   |   7 +-
 3 files changed, 220 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/translations/zh_TW/process/debugging/driver_development_debugging_guide.rst

diff --git a/Documentation/translations/zh_TW/process/debugging/driver_development_debugging_guide.rst b/Documentation/translations/zh_TW/process/debugging/driver_development_debugging_guide.rst
new file mode 100644
index 000000000000..c6f0b26aabe5
--- /dev/null
+++ b/Documentation/translations/zh_TW/process/debugging/driver_development_debugging_guide.rst
@@ -0,0 +1,213 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. include:: ../../disclaimer-zh_TW.rst
+
+:Original: Documentation/process/debugging/driver_development_debugging_guide.rst
+
+======================
+驅動程式開發的除錯建議
+======================
+
+本文件是對裝置驅動程式除錯的一般起點和查閱資料。
+本指南著重於需要重新編譯模組或核心的除錯方式，而
+Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst
+則會帶你了解動態除錯、ftrace 等工具，以及其他有助於對問題和行為除錯的工具。
+一般除錯建議請見 Documentation/translations/zh_TW/process/debugging/index.rst 。
+
+.. contents::
+    :depth: 3
+
+以下各節介紹你可以使用的工具。
+
+printk() 及其相關函式
+---------------------
+
+這些是 printf() 的衍生函式，它們的輸出目的地各不相同，有些支援動態開啟或關閉，
+有些則不支援。
+
+簡單的 printk()
+~~~~~~~~~~~~~~~
+
+經典的方法，對於快速而粗略地開發新模組，或是擷取疑難排解所需的任意資料，都非常
+有效。
+
+先決條件：``CONFIG_PRINTK`` （通常預設啟用）
+
+**優點**：
+
+- 不需要學習任何東西，使用簡單
+- 容易依你的需求精確修改（例如資料的格式化，請見
+  :doc:`/core-api/printk-formats`，以及在日誌中的可見度）
+- 可能造成程式碼執行延遲（有助於確認時序是否是影響因素）
+
+**缺點**：
+
+- 需要重新建置核心或模組
+- 可能造成程式碼執行延遲（這可能導致問題無法重現）
+
+完整文件請見 :doc:`/core-api/printk-basics`
+
+Trace_printk
+~~~~~~~~~~~~
+
+先決條件：``CONFIG_DYNAMIC_FTRACE`` 和 ``#include <linux/ftrace.h>``
+
+它使用起來比 printk() 稍微不方便一點，因為你必須從追蹤檔案而不是核心日誌中讀取
+訊息（請見 :ref:`tw_read_ftrace_log`），但當 printk() 為程式碼執行增加了不想
+要的延遲，導致問題時有時無或被隱藏時，它就非常有用。
+
+如果這樣的處理仍然造成時序問題，你可以試試 trace_puts()。
+
+完整文件請見 trace_printk()
+
+dev_dbg
+~~~~~~~
+
+列印敘述，可以用動態除錯（請見
+Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst
+的「動態除錯」一節）來控制，並包含在該情境中所使用的裝置的額外資訊。
+
+**什麼時候適合把除錯列印留在程式碼中？**
+
+永久保留的除錯敘述，必須對開發者排解驅動程式的異常行為有所幫助。判斷這一點與其
+說是科學，不如說是一門藝術，不過
+Documentation/translations/zh_TW/process/coding-style.rst 的「13) 列印核心訊
+息」一節提供了一些準則。幾乎在所有情況下，除錯敘述都不應送進上游，因為正常運作
+的驅動程式應該是安靜的。
+
+自訂 printk
+~~~~~~~~~~~
+
+範例::
+
+  #define core_dbg(fmt, arg...) do { \
+	  if (core_debug) \
+		  printk(KERN_DEBUG pr_fmt("core: " fmt), ## arg); \
+	  } while (0)
+
+**什麼時候應該這麼做？**
+
+最好直接使用 pr_debug()，之後可以用動態除錯來開啟或關閉。此外，許多驅動程式會
+透過由模組參數設定的變數（例如 ``core_debug``）來啟用這些列印。不過，模組參數
+`已經不再建議使用 <https://lore.kernel.org/all/2024032757-surcharge-grime-d3dd@gregkh>`_。
+
+Ftrace
+------
+
+建立自訂的 Ftrace 追蹤點
+~~~~~~~~~~~~~~~~~~~~~~~~
+
+追蹤點會在你的程式碼中加入一個掛鉤（hook），當該追蹤點啟用時，這個掛鉤就會被呼
+叫並記錄下來。例如，在除錯過程中，它可以用來追蹤是否執行到某個條件分支，或是在
+程式碼流程的特定位置傾印內部狀態。
+
+這裡有一份關於 :ref:`如何實作新的追蹤點 <trace/tracepoints:usage>` 的基本說明。
+
+完整的事件追蹤文件請見 :doc:`/trace/events`
+
+完整的 Ftrace 文件請見 :doc:`/trace/ftrace`
+
+DebugFS
+-------
+
+先決條件：``CONFIG_DEBUG_FS`` 和 ``#include <linux/debugfs.h>``
+
+DebugFS 與其他除錯方法不同，它不會把訊息寫入核心日誌，也不會在程式碼中加入追
+蹤。相反地，它讓開發者可以操作一組檔案。你可以用這些檔案儲存變數的值，或產生暫
+存器或記憶體的傾印；你也可以讓這些檔案可寫入，用來修改驅動程式中的值或設定。
+
+可能的使用情境包括：
+
+- 儲存暫存器的值
+- 追蹤變數
+- 儲存錯誤
+- 儲存設定
+- 切換某項設定，例如開啟或關閉除錯
+- 錯誤注入
+
+當資料傾印的大小難以在一般核心日誌中消化時（例如傾印原始位元流資料時），或者當
+你不需要隨時關注所有的值、但希望能夠檢視它們時，這特別有用。
+
+一般的做法是：
+
+- 在 probe 期間建立目錄（``struct dentry *parent =
+  debugfs_create_dir("my_driver", NULL);``）
+- 建立檔案（``debugfs_create_u32("my_value", 444, parent, &my_variable);``）
+
+  - 在這個範例中，該檔案位於 ``/sys/kernel/debug/my_driver/my_value`` （使用
+    者、群組和所有人都具有讀取權限）
+  - 對該檔案的任何讀取，都會回傳變數 ``my_variable`` 目前的內容
+
+- 移除裝置時清理目錄（``debugfs_remove(parent);``）
+
+完整文件請見 :doc:`/filesystems/debugfs`。
+
+KASAN、UBSAN、lockdep 與其他錯誤檢查工具
+----------------------------------------
+
+KASAN（Kernel Address Sanitizer）
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+先決條件：``CONFIG_KASAN``
+
+KASAN 是一個動態記憶體錯誤偵測工具，有助於找出釋放後使用（use-after-free）和越
+界（out-of-bounds）的缺陷。它使用編譯期插樁（instrumentation）來檢查每一次記憶
+體存取。
+
+完整文件請見 :doc:`/dev-tools/kasan`。
+
+UBSAN（Undefined Behavior Sanitizer）
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+先決條件：``CONFIG_UBSAN``
+
+UBSAN 依靠編譯器插樁和執行期檢查來偵測未定義行為。它的設計目標是找出各式各樣的
+問題，包括有號整數溢位、陣列索引越界等。
+
+完整文件請見 :doc:`/dev-tools/ubsan`
+
+lockdep（Lock Dependency Validator）
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+先決條件：``CONFIG_DEBUG_LOCKDEP``
+
+lockdep 是一個執行期的鎖相依性驗證工具，可以偵測核心中潛在的死結，以及其他與上
+鎖相關的問題。它會追蹤鎖的取得與釋放，建立相依關係圖，並分析其中是否有潛在的死
+結。lockdep 對於驗證核心中取鎖順序的正確性特別有用。
+
+PSI（Pressure stall information tracking）
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+先決條件：``CONFIG_PSI``
+
+PSI 是一種測量工具，用來找出硬體資源過度超額使用（overcommit）的情況；這種情況
+可能造成效能中斷，甚至導致 OOM 終止行程。
+
+裝置 coredump
+-------------
+
+先決條件：``CONFIG_DEV_COREDUMP`` 和 ``#include <linux/devcoredump.h>``
+
+提供基礎設施，讓驅動程式能把任意資料提供給使用者空間。它最常與 udev 或類似的使
+用者空間應用程式搭配使用，由這些程式監聽表示傾印已就緒的核心 uevent。Udev 有規
+則可以把該檔案複製到某處，以供長期儲存和分析，因為在預設情況下，傾印的資料會在
+預設的 5 分鐘後自動清理。這些資料可以用驅動程式專屬的工具或 GDB 來分析。
+
+裝置 coredump 可以用 vmalloc 區域、讀取與釋放方法，或是 scatter/gather 清單來
+建立。
+
+你可以在下列位置找到實作範例：
+`drivers/media/platform/qcom/venus/core.c
+<https://elixir.bootlin.com/linux/v6.11.6/source/drivers/media/platform/qcom/venus/core.c#L30>`__、
+藍牙 HCI 層、幾個無線驅動程式，以及幾個 DRM 驅動程式。
+
+devcoredump 介面
+~~~~~~~~~~~~~~~~
+
+該 API 在以下核心程式碼中：
+
+include/linux/devcoredump.h
+
+drivers/base/devcoredump.c
+
+**Copyright** ©2024 : Collabora
diff --git a/Documentation/translations/zh_TW/process/debugging/index.rst b/Documentation/translations/zh_TW/process/debugging/index.rst
index 8edf23ac54f9..ea597c2a1081 100644
--- a/Documentation/translations/zh_TW/process/debugging/index.rst
+++ b/Documentation/translations/zh_TW/process/debugging/index.rst
@@ -14,12 +14,12 @@
 .. toctree::
    :maxdepth: 1
 
+   driver_development_debugging_guide
    gdb-kernel-debugging
    userspace_debugging_guide
 
 TODOList:
 
-* driver_development_debugging_guide
 * kgdb
 
 特定子系統指南
@@ -53,7 +53,8 @@ Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst
 你能否輕易地替換有問題的模組，或安裝新的核心？
 
 若是如此，你可用的工具就多得多，相關工具請參見
-Documentation/process/debugging/driver_development_debugging_guide.rst 。
+Documentation/translations/zh_TW/process/debugging/driver_development_debugging_guide.rst
+一文。
 
 時序是否是影響因素？
 --------------------
diff --git a/Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst b/Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst
index 581907a0744d..5e1493f2c88a 100644
--- a/Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst
+++ b/Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst
@@ -10,7 +10,7 @@
 
 本文件簡要介紹從使用者空間對 Linux 核心除錯的常用工具。
 針對驅動程式開發者的除錯建議，請見
-Documentation/process/debugging/driver_development_debugging_guide.rst
+Documentation/translations/zh_TW/process/debugging/driver_development_debugging_guide.rst
 一文。
 一般除錯建議請見 Documentation/translations/zh_TW/process/debugging/index.rst 。
 
@@ -82,8 +82,9 @@ Ftrace
 
 你也可以追蹤特定的事件，方法請見
 :ref:`使用事件追蹤 <trace/events:2. using event tracing>`。事件可以依照這裡的
-說明來定義：:ref:`建立自訂的 Ftrace 追蹤點
-<process/debugging/driver_development_debugging_guide:ftrace>`。
+說明來定義：
+Documentation/translations/zh_TW/process/debugging/driver_development_debugging_guide.rst
+的「建立自訂的 Ftrace 追蹤點」一節。
 
 完整的 Ftrace 事件追蹤文件請見 :doc:`/trace/events`
 
-- 
2.43.0

