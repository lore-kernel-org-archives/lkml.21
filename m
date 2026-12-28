Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416223;
	b=y/2vHFTNXDPvnuTpnpKyky2odIylldwC+S9BD7/XWbujVfD4pd4ZkhXl8KHPpq6eg7F0
	 tmOnbvy48SQ7DtE8Y3VuCU1/dWzFnsCjHvDWDXrAZ4FiGqNoLwZ3BA5QbZw8F5/3xbQXQ
	 bsdLQCW2BI0YbAd1LqWWuJVNiV/pvqyIOMinLjH+OBDUCIldQj+jN3e27SHg2K3LVSnin
	 tiACl6wQUtgViyWnzlQECeoUtRJO62seBiBgIXr7Kj7rKrZpNoCZG8vQgFti7F1Df+NDw
	 al4Uuxm9yW/l2k+jnEiSMNxHtNKhCAL+SxUe1/RE8Rv75SUMqeNLIcb9CNgfcLMjucA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IuFzAW8HpqjWP6b39yq9aZdgC7EUrkDFonl2n8hANzk=;
	b=OAM9uBn2gkS7oyYOq9jFt19Ptxfvth++/YzmfbNxbkC38/xzaA84j/CZuVjoK6/ZltKe
	 CRJJI50EKASe5oP4PyIy3SBAp04ZoFHWuhmmdOsM1CFYJo0L/1WgW0Mg9ZI9mjs5qBYGh
	 Tv1YyR404lqKqDGkX4/Atw/RPd/q5nR4rMO9nsu5YgzfefV9RqRTcLdDzFiZ6sWfZvTsj
	 BNuhEk2bP2/2Gw7S+zm7P4CQdfHzta7nBYPYUMGkifwH99kUSnb2xvLneYk20Unies8D0
	 4wMH9AedIUswzCvCZsytO2bINL0PM9aoXyZxBIm9J00C4pNd3N+YshbFHzKIgmVNVpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSRgZfQW;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707D2606A331
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 707D2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSRgZfQW
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9c28596b3so892910a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798416223; x=1799021023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IuFzAW8HpqjWP6b39yq9aZdgC7EUrkDFonl2n8hANzk=;
        b=uSRgZfQWVvg/ZmqyLlO9ReMgKwQp0MBIN9zQrsxb6wV8dhu7RwTsT765QrMLuSylrC
         f403JNdj5qI4aSQZRRcGVfAtC+VMCqCnXt/XC7yzZRUZohRuSigKRIa2n4NhCBdiKiLB
         pMThtBIONheF0MAiBbaLvndUqjmjNnAA40kMJv0d2+wBkVA5+02rMGfJcsXqtrSDSDU8
         ETAcpSDDdoWYuh/Jsenrxe7vQ110FDgUgUGVlqJV8UlVM1e1PENh7N9I2H/bhdLBFeIA
         JyQT62+ZUKsB3Z4grsoaq3WftfRoMdzu9lMvt7rEcttU6WOiPR0wTuI+QnU4sIXM122D
         BhbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416223; x=1799021023;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IuFzAW8HpqjWP6b39yq9aZdgC7EUrkDFonl2n8hANzk=;
        b=pLk2sdrrLQ+PdYLjUCIMGcJh2ATwfd6cAApA8TYp1BSEqDw5P3UXxuTPKabPV25MlV
         avJbhbgemDSHfd9mYRSG9/pztVRgisWlKJ5p5d1YfXWnkp0NfSLyqMzBpG2GsJgxVH5E
         TgUkzYqKJBN73IDbRCbyQK6hV/g+EELs4xJcgGQsB3PemRmxSLLbWkaLwmNpevwEYC2e
         IKrWP3FpupvTMFiosW3LamtOKp0h929AHDTIwWuo7uPe5hnDV3MXAGASwzv/aL1JiN9s
         z2MDmFi6AAyU3vrqkOj5dkXujkWl3NhMQT2mAhmwxqWAYD1XW+jJ9nXbErItGlvfLC9O
         QJew==
X-Forwarded-Encrypted: i=1; AL+hErHxtdKcfov5YbPa89viGrcOHX/GWwvFZyW4bmM0jJ05UtcJn4CoE+HPqWvtW5oS/ADwQG9SX1GFWaTxQZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw8vVzN5pbwL6lq66RQuAEWm4BBBEruk1Ikjkh34wyEtJk5Vcg
	6etsUus8EITZ0s5OK0bFQrhGfXWwVtFyeBWzjbldZlPkMF+t4/yTBE1L
X-Gm-Gg: AZFdTZd0ExxPjmcDvLj0ujJgyNjPqG5E5hOVWEPAJligxQDUA2LzCSy9brBN3gRIhUI
	VN2A7frsfsgMkqH+RqEaURv1vUOPv7HDQt/kGIyoYgfi2gC4Zwlme/NYxbo+TBmUy9Gvi615Ytr
	PGKWv9+wDM8kK7BbP/NPqtgjyPFgx9UrGsU/GPn5iOo6P3GCJhgxpLEvB+hQ5hfpXpL/Oxc8c5f
	3ZdGMM+QYMzYqjGzCB1wq/1fMY3tk43cz3OqcqbxDQmb6TogWHXpgPj/pPqa156oXNUK8kBjqkH
	dLb71E/gwu5ISPD54gKAWXvUQ+/bGgfPvGYYhqtZ+wUR/sTQaJYS2dNTGYav5jHGmBcQa7N8ngY
	IzJ028tjKq13vawZfXj8eYTX4UfI7w0HZL7B02ulaLYK/F0fMXCNJNf7rzWkROnpOOCiqpGHlFR
	X38hnrte9egqCE+/Ala8sp8GGfc/8VeScrH9l2OUjMJy8f5Bbwd34lvXY6VIRGsrF2l4QyAiui+
	no3WqAdIpzAkDI6mao2CeC2ICDAw0PW8DB9tTgPm0mJ76UxPdcEF4MFcAD133qZvKmhS+yG43N/
	nTYqvxrGYnJSdk6Rk68gnRHshgDodbnC/xgOcXdhTX/ptlfPTxysO0Gdq2b37VSCwzkCPASPrNR
	iRaNLR+ROAyx+4Ju2shnAa9cVPN23saQqtq+u2kyvt75rt6L+7lLkbWeJsMetTJZp9eAUmbM2Hq
	ofPmYYw7WiHl3y3sQHUF1B6UJytw==
X-Received: by 2002:a17:90a:c2c5:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3bbbb4a2391mr26673314a91.5.1798416222601;
        Sun, 27 Dec 2026 16:03:42 -0800 (PST)
Received: from chenyou.. (112-104-168-131.adsl.dynamic.seed.net.tw. [112.104.168.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm39834478a91.17.2026.12.27.16.03.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:03:40 -0800 (PST)
From: Chen-Yu Yeh <chenyou910331@gmail.com>
To: alexs@kernel.org,
	corbet@lwn.net
Cc: wy@wyuan.org,
	dzm91@hust.edu.cn,
	si.yanteng@linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chen-Yu Yeh <chenyou910331@gmail.com>
Subject: [PATCH 7/7] docs/zh_TW: process: add media_specific_debugging_guide.rst translation
Date: Mon, 28 Dec 2026 08:02:59 +0800
Message-ID: <20261228000300.3179771-8-chenyou910331@gmail.com>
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
Documentation/process/debugging/media_specific_debugging_guide.rst into
Traditional Chinese from the current English text.  There is no zh_CN
translation of this file to consult.

List the new file in the toctree of process/debugging/index.rst as in
the English index, and drop it from the TODOList, which is now empty and
goes away.

update to commit 83a474c11e8c ("docs: Add debugging guide for the media
subsystem")

Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
---
 .../zh_TW/process/debugging/index.rst         |   5 +-
 .../media_specific_debugging_guide.rst        | 180 ++++++++++++++++++
 2 files changed, 183 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/translations/zh_TW/process/debugging/media_specific_debugging_guide.rst

diff --git a/Documentation/translations/zh_TW/process/debugging/index.rst b/Documentation/translations/zh_TW/process/debugging/index.rst
index deceb62b6d74..21faab5d29b4 100644
--- a/Documentation/translations/zh_TW/process/debugging/index.rst
+++ b/Documentation/translations/zh_TW/process/debugging/index.rst
@@ -22,9 +22,10 @@
 特定子系統指南
 --------------
 
-TODOList:
+.. toctree::
+   :maxdepth: 1
 
-* media_specific_debugging_guide
+   media_specific_debugging_guide
 
 一般除錯建議
 ============
diff --git a/Documentation/translations/zh_TW/process/debugging/media_specific_debugging_guide.rst b/Documentation/translations/zh_TW/process/debugging/media_specific_debugging_guide.rst
new file mode 100644
index 000000000000..2d4dcd0bf596
--- /dev/null
+++ b/Documentation/translations/zh_TW/process/debugging/media_specific_debugging_guide.rst
@@ -0,0 +1,180 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. include:: ../../disclaimer-zh_TW.rst
+
+:Original: Documentation/process/debugging/media_specific_debugging_guide.rst
+
+========================
+媒體子系統中的除錯與追蹤
+========================
+
+本文件是對媒體子系統中的裝置驅動程式除錯，以及從使用者空間對這些驅動程式除錯的
+起點和查閱資料。
+
+.. contents::
+    :depth: 3
+
+一般除錯建議
+------------
+
+一般建議請見 Documentation/translations/zh_TW/process/debugging/index.rst 。
+
+以下各節介紹其中一些你可以使用的工具。
+
+dev_debug 模組參數
+------------------
+
+每個視訊裝置都提供 ``dev_debug`` 參數，可以讓你更深入了解背後的 IOCTL::
+
+  # cat /sys/class/video4linux/video3/name
+  rkvdec
+  # echo 0xff > /sys/class/video4linux/video3/dev_debug
+  # dmesg -wH
+  [...] videodev: v4l2_open: video3: open (0)
+  [  +0.000036] video3: VIDIOC_QUERYCAP: driver=rkvdec, card=rkvdec,
+  bus=platform:rkvdec, version=0x00060900, capabilities=0x84204000,
+  device_caps=0x04204000
+
+完整文件請見
+:ref:`driver-api/media/v4l2-dev:video device debugging`
+
+dev_dbg() / v4l2_dbg()
+----------------------
+
+這是兩種除錯列印敘述，分別專用於裝置和 v4l2 子系統。除非它們對問題調查具有長期
+價值，否則請避免把它們加入你最終提交的版本中。
+
+一般性的概覽請見
+Documentation/translations/zh_TW/process/debugging/driver_development_debugging_guide.rst
+的「printk() 及其相關函式」一節。
+
+- 兩者有什麼不同？
+
+  - v4l2_dbg() 在底層使用 v4l2_printk()，而後者又直接使用 printk()，因此無法用
+    動態除錯來控制
+  - dev_dbg() 可以用動態除錯來控制
+  - v4l2_dbg() 具有更專屬於媒體子系統的前綴格式，而 dev_dbg 只標示驅動程式名稱
+    和該日誌的位置
+
+動態除錯
+--------
+
+一種依你的需求精簡除錯輸出的方法。
+
+一般建議請見
+Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst
+的「動態除錯」一節。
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
+Ftrace
+------
+
+核心內部的追蹤器，可以追蹤靜態預先定義的事件、函式呼叫等。對於在不更改核心的情
+況下對問題除錯，以及理解子系統的行為，都非常有用。
+
+一般建議請見
+Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst
+的「Ftrace」一節。
+
+DebugFS
+-------
+
+這個工具讓你可以把驅動程式的內部值傾印到自訂檔案系統中的檔案，或透過這些檔案修
+改內部值。
+
+一般建議請見
+Documentation/translations/zh_TW/process/debugging/driver_development_debugging_guide.rst
+的「DebugFS」一節。
+
+Perf 與替代工具
+---------------
+
+用來在執行中的系統上測量各種統計資料，以診斷問題的工具。
+
+一般建議請見
+Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst
+的「Perf 與替代工具」一節。
+
+媒體裝置的範例：
+
+收集某個解碼工作的統計資料：（這個範例是在使用 rkvdec 編解碼器驅動程式的
+RK3399 SoC 上，搭配 `fluster 測試套件 <https://github.com/fluendo/fluster>`__
+執行的）::
+
+  perf stat -d python3 fluster.py run -d GStreamer-H.264-V4L2SL-Gst1.0 -ts
+  JVT-AVC_V1 -tv AUD_MW_E -j1
+  ...
+  Performance counter stats for 'python3 fluster.py run -d
+  GStreamer-H.264-V4L2SL-Gst1.0 -ts JVT-AVC_V1 -tv AUD_MW_E -j1 -v':
+
+         7794.23 msec task-clock:u                     #    0.697 CPUs utilized
+               0      context-switches:u               #    0.000 /sec
+               0      cpu-migrations:u                 #    0.000 /sec
+           11901      page-faults:u                    #    1.527 K/sec
+       882671556      cycles:u                         #    0.113 GHz                         (95.79%)
+       711708695      instructions:u                   #    0.81  insn per cycle              (95.79%)
+        10581935      branches:u                       #    1.358 M/sec                       (15.13%)
+         6871144      branch-misses:u                  #   64.93% of all branches             (95.79%)
+       281716547      L1-dcache-loads:u                #   36.144 M/sec                       (95.79%)
+         9019581      L1-dcache-load-misses:u          #    3.20% of all L1-dcache accesses   (95.79%)
+ <not supported>      LLC-loads:u
+ <not supported>      LLC-load-misses:u
+
+    11.180830431 seconds time elapsed
+
+     1.502318000 seconds user
+     6.377221000 seconds sys
+
+可用的事件和指標取決於你所執行的系統。
+
+錯誤檢查與 panic 分析
+---------------------
+
+各種核心設定選項，可以增強 Linux 核心的錯誤偵測能力，代價是效能降低。
+
+一般建議請見
+Documentation/translations/zh_TW/process/debugging/driver_development_debugging_guide.rst
+的「KASAN、UBSAN、lockdep 與其他錯誤檢查工具」一節。
+
+用 v4l2-compliance 驗證驅動程式
+-------------------------------
+
+要驗證驅動程式是否遵循 v4l2 API，可以使用 v4l2-compliance 工具，它是 `v4l_utils
+<https://git.linuxtv.org/v4l-utils.git>`__
+的一部分；v4l_utils 是一套用來與媒體子系統搭配運作的使用者空間工具。
+
+要查看（並檢查）詳細的媒體拓撲，請使用::
+
+  v4l2-compliance -M /dev/mediaX --verbose
+
+你也可以用下列命令，對媒體拓撲中參照的所有裝置進行完整的相容性檢查::
+
+  v4l2-compliance -m /dev/mediaX
+
+對視訊接收問題除錯
+------------------
+
+在驅動程式中實作 vidioc_log_status：它可以把目前的狀態記錄到核心日誌中。它由
+v4l2-ctl --log-status 呼叫。由於視訊訊號來自外部（因此無法預測），這對視訊接收
+（TV/S-Video/HDMI 等）的問題除錯非常有用。對攝影機感測器輸入則比較沒那麼有用，
+因為你可以控制攝影機感測器的行為。
+
+通常你可以直接指派預設值::
+
+  .vidioc_log_status  = v4l2_ctrl_log_status,
+
+但你也可以建立自己的回呼函式，來產生自訂的狀態日誌。
+
+你可以在 cobalt 驅動程式中找到範例
+（`drivers/media/pci/cobalt/cobalt-v4l2.c <https://elixir.bootlin.com/linux/v6.11.6/source/drivers/media/pci/cobalt/cobalt-v4l2.c#L567>`__）。
+
+**Copyright** ©2024 : Collabora
-- 
2.43.0

