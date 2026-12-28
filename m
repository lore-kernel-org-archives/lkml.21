Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416203;
	b=Qd+E8oipZIVhPl+48sTNjs0umw/mFQ6ICitlX0IgNph6etlDhjKkhCGNqdFQsWU/HXnG
	 AB0RKggG6jauMoJN+VtAWYNObh1f/zLV5so6y5znbT3QtVko1V8sd8SKK+kMCfe/k0ui2
	 9rRPggkp7wxGFJFvlkLDcuahrX77ZWvWh6wZAp8y3yU87QfOXz0LzQvsstFY95mXZxx1H
	 Py2PUbNbikjhm5TkSY63nNzz9NnA4Lg2Xcs0mj+vXVO/aBR0luK1AZf5SwnUW0ckPSRpD
	 4Lr4Z+xZkgn2oAYF7kW7KgooJexKS3OZCk5bW85wFqNvt1cMPcm4GCitB5iu/o4/Azg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zz0+dWZC9qU4nNF0qTmnNCmCDsCFuBk4N2d7cueXupA=;
	b=XxccJpq8bqu4ybzPJP7v+GMHDcnMN/K/7QrnJVpy8eJ1MM13sS5CqfTkH/3vY+XVV1YD
	 FmG62xKbYKlY8S8hU54pEvOCl6wFAn6iOjm0w1fShBpG28B0JK/FJfpGeN4n8JQkLVfab
	 3vG4Hat1BeZZSRbcykzBvaFI/N5F6hWFkykRQOuh/ssxEixCySr558YKuUj+2cPZ5QAhN
	 fRVclCfc+QSFvIeWZ3WZpc5h2XL1Chlcn0K9Ne+tbWtbhf2Ik6e3E68aFDFXr8LqJj/jr
	 u/1Jdn3UOaSU8qTUMNyAzhk5gNZNzFl7NYuSSD0p/KhPyCKHYg0oqXMSLwPgiTDIpPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsK2ItkR;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCC1606A331
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCC1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsK2ItkR
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bc686a79fcso335690a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798416201; x=1799021001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zz0+dWZC9qU4nNF0qTmnNCmCDsCFuBk4N2d7cueXupA=;
        b=DsK2ItkR+P5m4OYJerhU18Byk26uO7U/8O8sozDJJQ/FqVAgpqqcoERfPLFm9WgcF+
         D8QTgAMGcgmsFLdU2ptCY7w9WEQVuo1MVDhmS7fDwIdNB4ZcmHLWdpWa9mhrU/ZDoesK
         wshwgF3dQG7SfrVRuXFysB1/qx36malhQgT76ibBYvbMZMzIQINAxtYfe0Q3Bx+My5+T
         ZeGWPTDTXq3W+hsUttVm8fdRxV7DwI/XFvki9S5WnxTPv2Nkocp3J4RfrAsBZao/r4B7
         Et8PAEdtZz1TgMQ8s+0Cps4bkl0zxIn07SDBKDxUrqDfyzrlWfyEFMLkHqrD0Adum2Vi
         CFFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416201; x=1799021001;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zz0+dWZC9qU4nNF0qTmnNCmCDsCFuBk4N2d7cueXupA=;
        b=OIWV/qku6hwt/obOTuLDAfVZ+poxwrGM9xGoq5oEdwpXHvdWnZ2Tj1kqr9ndauxpMi
         JVEzUvAtDjZYSaV4dcLWaa6cjtd1Mybfw4JtXPmPcrKxvEiWjlc8bxYGIbyGina5O2ub
         PcjrqGLMWeRY4yXtFvSk3EGK3Tl8rzowHe4VANTHx1vsfjFQi+01QNPsn5OeNhYa2NwJ
         Z1FglugLtBxw4H6wgrsGo4rVaZDJjyrA3Dv1TqKiyyY7x2Sq9qqG0MDzXWau8v3kaTsR
         2Q6eyIf4ATUKo8mHJY/T1mCcAHXCYHQWLrFqh9hBYrk2XmJs3d9gQ+Ns3Z3WkBIlU5+4
         f0xA==
X-Forwarded-Encrypted: i=1; AL+hErEIhseUOfgVs9q3nSjg7tM+h3kdUdEBK8vCLDARrHuWOClLEmUrjUC6aBCphMCQkbLhGGY/BnDuorGf1kA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCpS2lRniFGK3Cvr3r14+CZkfg0Md8Bdf97d68R6ZPeJxPYckD
	eRCezGpyiVEqjTqTdpPvh/aypQaGTuz6pTQtDjtv14Ux3bRZfEUPUCo8VUCmv4KD
X-Gm-Gg: AZFdTZcdsYlsJRH6IWk+MWPS63lv9Wo4vzULftwaUj/3dpyEFSRXwkGOx1qjv2XWQRP
	JanYpnmW5pa84Bx5so4iQUSfyjn6MKklPyQ9RPoVHX2WsZkfn6EN5esEzX+Fx428YZO8jJEX5Kb
	w8rkXZ69ccnrevOueiAEekeQs492lJs+uaAQLz7NQD4z7XAT2vGHWRcDN8qm4vhYehu9i/c3+x5
	8K4z0l1T4/WMWM9xq/rDc5ub44MaNuAu0qBl5lSTKzS29xUOp7BqdNbx5qLqfARDjKDU5kKhg19
	LkEK9uRUHzTOck3DrrEStesPz2EDH1LIv140YyhEaSllTKR1EptEC9fJRhPm5/J7Dw0Y8v6sizh
	6OMEuRgGVnu1KYffOpotUCgKkE0HUWrmFbrbOg3Z25fMXtG+DTOLxIxU/6H5VkB/o9dlJiCZA9w
	Y7arPnsZt7/YHNhjq8SD74QjCHkZ97rbzNYn/X2j5L3g1EdNJoexbZQ5o7HZG979RFGN682LtHs
	1jhwW3DNHImWnRjGLHSV4UcJLnOY9rQ9dv9KUN2PdC0vjNGgWk4SdI5jI3q9oDmUIfq75Uu0lsj
	jN1bf1TUicEa287uJh075b95TpLI2Lm5dQU8ONxpr4V0xzLQhgo3QAbUTp0R1a7op26nlLIWY4x
	+HPCh8GxC6BdEnpjrRbgemH1KCjYPGZ0PoW6M1kDNdPdVac6vMl14xJGWDd95c5ObFcY/ILWXbZ
	BOdhO+
X-Received: by 2002:a17:90b:2f05:b0:3bb:fce3:dce0 with SMTP id 98e67ed59e1d1-3bbfce3de19mr18039988a91.2.1798416200513;
        Sun, 27 Dec 2026 16:03:20 -0800 (PST)
Received: from chenyou.. (112-104-168-131.adsl.dynamic.seed.net.tw. [112.104.168.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm39834478a91.17.2026.12.27.16.03.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:03:19 -0800 (PST)
From: Chen-Yu Yeh <chenyou910331@gmail.com>
To: alexs@kernel.org,
	corbet@lwn.net
Cc: wy@wyuan.org,
	dzm91@hust.edu.cn,
	si.yanteng@linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chen-Yu Yeh <chenyou910331@gmail.com>
Subject: [PATCH 2/7] docs/zh_TW: process: add adding-syscalls.rst translation
Date: Mon, 28 Dec 2026 08:02:54 +0800
Message-ID: <20261228000300.3179771-3-chenyou910331@gmail.com>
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

Translate Documentation/process/adding-syscalls.rst into Traditional
Chinese from the current English text, including the "Since 6.11"
sections on scripts/syscall.tbl.  There is no zh_CN translation of this
file to consult.

The English original has no SPDX line, so use the kernel default
GPL-2.0, as the other zh_TW translations do.

List the new file in the toctree of process/index.rst, before
volatile-considered-harmful as in the English index, and drop it from
the TODOList.

update to commit 78a00cac1e96 ("docs: fix 're-use' -> 'reuse' in
documentation")

Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
---
 .../zh_TW/process/adding-syscalls.rst         | 570 ++++++++++++++++++
 .../translations/zh_TW/process/index.rst      |   2 +-
 2 files changed, 571 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/translations/zh_TW/process/adding-syscalls.rst

diff --git a/Documentation/translations/zh_TW/process/adding-syscalls.rst b/Documentation/translations/zh_TW/process/adding-syscalls.rst
new file mode 100644
index 000000000000..05b2f55af323
--- /dev/null
+++ b/Documentation/translations/zh_TW/process/adding-syscalls.rst
@@ -0,0 +1,570 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. include:: ../disclaimer-zh_TW.rst
+
+:Original: Documentation/process/adding-syscalls.rst
+
+新增系統呼叫
+============
+
+本文件說明在 Linux 核心中新增一個系統呼叫所涉及的工作，這些是除了
+:ref:`Documentation/translations/zh_TW/process/submitting-patches.rst
+<tw_submittingpatches>` 中一般提交建議以外的部分。
+
+
+系統呼叫的替代方案
+------------------
+
+新增系統呼叫時，首先要考慮的是有沒有更合適的替代方案。雖然系統呼叫是使用者
+空間與核心之間最傳統、也最顯而易見的互動點，但還有其他可能性——請選擇最適合
+你的介面的方式。
+
+ - 如果所涉及的操作可以做得像是類似檔案系統的物件，那麼建立新的檔案系統或
+   裝置可能更合理。這也讓新功能更容易封裝在核心模組裡，而不必編進核心主體。
+
+     - 如果新功能涉及由核心通知使用者空間某件事已經發生的操作，那麼為相關
+       物件回傳一個新的檔案描述符，就能讓使用者空間用
+       ``poll``/``select``/``epoll`` 接收該通知。
+     - 然而，無法對應到類似 :manpage:`read(2)`/:manpage:`write(2)` 的操作，
+       就必須以 :manpage:`ioctl(2)` 請求來實作，這可能會導致 API 有些不透明。
+
+ - 如果你只是要公開執行期的系統資訊，那麼在 sysfs（見
+   ``Documentation/filesystems/sysfs.rst``）或 ``/proc`` 檔案系統中新增一個
+   節點可能更合適。不過，存取這些機制需要先掛載相關的檔案系統，而情況未必
+   總是如此（例如在使用命名空間、沙盒或 chroot 的環境中）。避免在 debugfs
+   中新增任何 API，因為它不被視為面向使用者空間的「正式」介面。
+ - 如果操作是針對特定的檔案或檔案描述符，那麼新增一個 :manpage:`fcntl(2)`
+   命令選項可能更合適。不過，:manpage:`fcntl(2)` 是一個隱藏了大量複雜度的
+   多工系統呼叫，所以這個選項最適合的情況是：新功能與既有的
+   :manpage:`fcntl(2)` 功能非常類似，或者新功能非常簡單（例如取得或設定與
+   檔案描述符相關的簡單旗標）。
+ - 如果操作是針對特定的工作或行程，那麼新增一個 :manpage:`prctl(2)` 命令選項
+   可能更合適。和 :manpage:`fcntl(2)` 一樣，這個系統呼叫是個複雜的多工器，
+   所以最好只用於與既有 ``prctl()`` 命令非常相近的功能，或用於取得或設定與
+   行程相關的簡單旗標。
+
+
+設計 API：為擴充預作規劃
+------------------------
+
+新的系統呼叫會成為核心 API 的一部分，必須無限期地支援下去。因此，在核心郵件
+列表上明確討論這個介面是非常好的做法，而為介面未來的擴充預作規劃也很重要。
+
+（系統呼叫表裡到處都是當初沒有這麼做的歷史案例，以及相應的後續系統呼叫——
+``eventfd``/``eventfd2``、``dup2``/``dup3``、
+``inotify_init``/``inotify_init1``、``pipe``/``pipe2``、
+``renameat``/``renameat2``——所以請從核心的歷史中學習，從一開始就為擴充做好
+規劃。）
+
+對於只接受幾個參數的較簡單系統呼叫，要保留未來的擴充性，首選的方式是在系統
+呼叫中加入一個旗標參數。為了確保使用者空間程式能在不同核心版本之間安全地
+使用旗標，請檢查旗標值是否含有任何未知的旗標，如果有，就拒絕該系統呼叫
+（回傳 ``EINVAL``）::
+
+    if (flags & ~(THING_FLAG1 | THING_FLAG2 | THING_FLAG3))
+        return -EINVAL;
+
+（如果還沒有使用任何旗標值，就檢查旗標參數是否為零。）
+
+對於涉及較多參數、較為複雜的系統呼叫，建議把大部分參數封裝到一個結構中，再以
+指標傳入。這種結構只要包含一個大小參數，就能因應未來的擴充::
+
+    struct xyzzy_params {
+        u32 size; /* userspace sets p->size = sizeof(struct xyzzy_params) */
+        u32 param_1;
+        u64 param_2;
+        u64 param_3;
+    };
+
+只要後續新增的任何欄位（例如 ``param_4``）在設計上以零值代表先前的行為，就能
+同時因應兩個方向的版本不一致：
+
+ - 為了因應較新的使用者空間程式呼叫較舊的核心，核心程式碼應檢查超出它所預期的
+   結構大小的記憶體是否全為零（實際上就是檢查 ``param_4 == 0``）。
+ - 為了因應較舊的使用者空間程式呼叫較新的核心，核心程式碼可以把較小的結構實例
+   補零擴充（實際上就是設定 ``param_4 = 0``）。
+
+這種做法的範例請見 :manpage:`perf_event_open(2)` 以及 ``perf_copy_attr()``
+函式（位於 ``kernel/events/core.c``）。
+
+
+設計 API：其他考量
+------------------
+
+如果你的新系統呼叫允許使用者空間參照某個核心物件，就應該使用檔案描述符作為該
+物件的控制代碼——核心既然已經有使用檔案描述符的機制和定義明確的語意，就不要
+再發明新類型的使用者空間物件控制代碼。
+
+如果你的新 xyzzy(2) 系統呼叫確實會回傳新的檔案描述符，那麼旗標參數應該包含一個
+等同於在新的 FD 上設定 ``O_CLOEXEC`` 的值。這讓使用者空間得以消除 ``xyzzy()``
+與呼叫 ``fcntl(fd, F_SETFD, FD_CLOEXEC)`` 之間的時間空檔；在這段空檔中，另一個
+執行緒裡非預期的 ``fork()`` 和 ``execve()`` 可能會把描述符洩漏給被執行的程式。
+（不過，請克制住直接重用 ``O_CLOEXEC`` 常數實際值的衝動，因為它與架構相關，而且
+屬於已經相當擁擠的 ``O_*`` 旗標編號空間。）
+
+如果你的系統呼叫會回傳新的檔案描述符，你也應該考慮對該檔案描述符使用
+:manpage:`poll(2)` 系列系統呼叫代表什麼意義。讓檔案描述符變成可讀或可寫，是核心
+向使用者空間表示對應的核心物件上發生了事件的一般方式。
+
+如果你的新 xyzzy(2) 系統呼叫涉及檔名參數::
+
+    int sys_xyzzy(const char __user *path, ..., unsigned int flags);
+
+你也應該考慮 xyzzyat(2) 版本是否更合適::
+
+    int sys_xyzzyat(int dfd, const char __user *path, ..., unsigned int flags);
+
+這讓使用者空間在指定目標檔案時更有彈性；特別是，它讓使用者空間能以
+``AT_EMPTY_PATH`` 旗標，對已經開啟的檔案描述符要求這項功能，等於免費得到了
+fxyzzy(3) 操作::
+
+ - xyzzyat(AT_FDCWD, path, ..., 0) is equivalent to xyzzy(path,...)
+ - xyzzyat(fd, "", ..., AT_EMPTY_PATH) is equivalent to fxyzzy(fd, ...)
+
+（關於 \*at() 系列呼叫的設計理由，詳見 :manpage:`openat(2)` 手冊頁；
+AT_EMPTY_PATH 的範例請見 :manpage:`fstatat(2)` 手冊頁。）
+
+如果你的新 xyzzy(2) 系統呼叫涉及描述檔案內偏移量的參數，請將其型別設為
+``loff_t``，這樣即使在 32 位元架構上也能支援 64 位元的偏移量。
+
+如果你的新 xyzzy(2) 系統呼叫涉及特權功能，它就需要由適當的 Linux capability
+位元控管（以呼叫 ``capable()`` 來檢查），如 :manpage:`capabilities(7)` 手冊頁
+所述。請選擇控管相關功能的既有 capability 位元，但要盡量避免把許多只有些微關聯的
+功能合併到同一個位元之下，因為這違背了 capability 拆分 root 權力的目的。特別是，
+避免為已經過於籠統的 ``CAP_SYS_ADMIN`` capability 增加新的用途。
+
+如果你的新 xyzzy(2) 系統呼叫會操作呼叫者行程以外的行程，就應該（以呼叫
+``ptrace_may_access()`` 的方式）加以限制，只有與目標行程具有相同權限、或具備
+必要 capability 的呼叫者行程，才能操作目標行程。
+
+最後請注意，對某些非 x86 架構來說，如果明確為 64 位元的系統呼叫參數落在奇數位置
+（即第 1、3、5 個參數），處理起來會比較容易，因為這樣可以使用連續成對的
+32 位元暫存器。（如果這些參數屬於以指標傳入的結構，就沒有這個顧慮。）
+
+
+提出 API
+--------
+
+為了讓新的系統呼叫容易審閱，最好把修補程式集劃分成獨立的幾個部分。其中至少應包含
+下列項目，各自作為獨立的提交（每一項都會在下文進一步說明）：
+
+ - 系統呼叫的主體實作，連同函式原型、通用編號、Kconfig 變更以及備援 stub 實作。
+ - 在某一個特定架構上接通新的系統呼叫，通常是 x86（包含 x86_64、x86_32 和 x32
+   全部）。
+ - 透過 ``tools/testing/selftests/`` 中的自我測試，示範在使用者空間中如何使用
+   新的系統呼叫。
+ - 新系統呼叫的手冊頁草稿，可以是封面郵件（cover letter）中的純文字，也可以是
+   針對（獨立的）man-pages 儲存庫的修補程式。
+
+和核心 API 的任何變更一樣，新系統呼叫的提案一律應抄送
+linux-api@vger.kernel.org。
+
+
+通用的系統呼叫實作
+------------------
+
+你的新 xyzzy(2) 系統呼叫的主要進入點會命名為 ``sys_xyzzy()``，但加入這個進入點
+時應使用適當的 ``SYSCALL_DEFINEn()`` 巨集，而不是直接寫出來。其中的「n」表示系
+統呼叫的參數個數，而這個巨集的參數是系統呼叫名稱，後面接著各參數的（型別, 名
+稱）對。使用這個巨集，可以讓其他工具取得新系統呼叫的中繼資料。
+
+新的進入點還需要在 ``include/linux/syscalls.h`` 中有對應的函式原型，並標記為
+asmlinkage，以符合系統呼叫被叫用的方式::
+
+    asmlinkage long sys_xyzzy(...);
+
+有些架構（例如 x86）有自己專屬的系統呼叫表，但其他幾個架構則共用一份通用的系統
+呼叫表。請在 ``include/uapi/asm-generic/unistd.h`` 的清單中新增一個項目，把你的
+新系統呼叫加入通用清單::
+
+    #define __NR_xyzzy 292
+    __SYSCALL(__NR_xyzzy, sys_xyzzy)
+
+同時也要更新 __NR_syscalls 計數，以反映新增的系統呼叫。另外請注意，如果同一個
+合併視窗中新增了多個系統呼叫，你的新系統呼叫編號可能會為了解決衝突而被調整。
+
+``kernel/sys_ni.c`` 檔案為每個系統呼叫提供一個備援的 stub 實作，回傳
+``-ENOSYS``。也請把你的新系統呼叫加到這裡::
+
+    COND_SYSCALL(xyzzy);
+
+你的新核心功能以及控制它的系統呼叫，通常應該是可選的，所以請為它新增一個
+``CONFIG`` 選項（通常加在 ``init/Kconfig``）。和一般新增 ``CONFIG`` 選項時一樣：
+
+ - 加入對新功能以及該選項所控制之系統呼叫的說明。
+ - 如果該選項應對一般使用者隱藏，就讓它相依於 EXPERT。
+ - 在 Makefile 中，讓任何實作該功能的新原始檔相依於該 CONFIG 選項（例如
+   ``obj-$(CONFIG_XYZZY_SYSCALL) += xyzzy.o``）。
+ - 再次確認關閉新的 CONFIG 選項時，核心仍然可以建置。
+
+總結來說，你需要一個包含下列內容的提交：
+
+ - 新功能的 ``CONFIG`` 選項，通常放在 ``init/Kconfig``
+ - 用於進入點的 ``SYSCALL_DEFINEn(xyzzy, ...)``
+ - ``include/linux/syscalls.h`` 中對應的原型
+ - ``include/uapi/asm-generic/unistd.h`` 中的通用表項目
+ - ``kernel/sys_ni.c`` 中的備援 stub
+
+
+.. _tw_syscall_generic_6_11:
+
+自 6.11 起
+~~~~~~~~~~
+
+從核心 6.11 版開始，下列架構的通用系統呼叫實作不再需要修改
+``include/uapi/asm-generic/unistd.h``：
+
+ - arc
+ - arm64
+ - csky
+ - hexagon
+ - loongarch
+ - nios2
+ - openrisc
+ - riscv
+
+取而代之的是，你需要更新 ``scripts/syscall.tbl``，並在適用時調整
+``arch/*/kernel/Makefile.syscalls``。
+
+由於 ``scripts/syscall.tbl`` 是多個架構共用的系統呼叫表，因此需要在這個表中新增
+一個項目::
+
+    468   common   xyzzy     sys_xyzzy
+
+請注意，在 ``scripts/syscall.tbl`` 中以「common」ABI 新增項目，也會影響所有共用
+這個表的架構。若是範圍較有限或架構專屬的變更，請考慮使用架構專屬的 ABI，或定義
+一個新的 ABI。
+
+如果引入了新的 ABI，例如 ``xyz``，也應該對 ``arch/*/kernel/Makefile.syscalls``
+做相應的更新::
+
+    syscall_abis_{32,64} += xyz (...)
+
+總結來說，你需要一個包含下列內容的提交：
+
+ - 新功能的 ``CONFIG`` 選項，通常放在 ``init/Kconfig``
+ - 用於進入點的 ``SYSCALL_DEFINEn(xyzzy, ...)``
+ - ``include/linux/syscalls.h`` 中對應的原型
+ - ``scripts/syscall.tbl`` 中的新項目
+ - （如有需要） ``arch/*/kernel/Makefile.syscalls`` 中的 Makefile 更新
+ - ``kernel/sys_ni.c`` 中的備援 stub
+
+
+x86 系統呼叫實作
+----------------
+
+要在 x86 平台上接通你的新系統呼叫，你需要更新主系統呼叫表。假設你的新系統呼叫
+沒有什麼特殊之處（見下文），這就包括在 arch/x86/entry/syscalls/syscall_64.tbl
+中新增一個「common」項目（供 x86_64 和 x32 使用）::
+
+    333   common   xyzzy     sys_xyzzy
+
+以及在 ``arch/x86/entry/syscalls/syscall_32.tbl`` 中新增一個「i386」項目::
+
+    380   i386     xyzzy     sys_xyzzy
+
+同樣地，如果在相關的合併視窗中發生衝突，這些編號可能會被更改。
+
+
+相容性系統呼叫（通用）
+----------------------
+
+對大多數系統呼叫來說，即使使用者空間程式本身是 32 位元的，也可以叫用同一份 64
+位元實作；就算系統呼叫的參數包含明確的指標，也會被透明地處理。
+
+不過，有幾種情況需要相容層來處理 32 位元與 64 位元之間的大小差異。
+
+第一種情況是，64 位元核心同時支援 32 位元的使用者空間程式，因此需要解析可能存放
+32 位元或 64 位元值的（``__user``）記憶體區域。具體來說，只要系統呼叫的參數是
+下列任一種，就需要相容層：
+
+ - 指向指標的指標
+ - 指向含有指標之結構的指標（例如 ``struct iovec __user *``）
+ - 指向大小不固定之整數型別的指標（``time_t``、``off_t``、``long``……）
+ - 指向含有大小不固定之整數型別的結構的指標。
+
+第二種需要相容層的情況是，系統呼叫的某個參數即使在 32 位元架構上，型別也明確是
+64 位元的，例如 ``loff_t`` 或 ``__u64``。在這種情況下，從 32 位元應用程式傳到
+64 位元核心的值會被拆成兩個 32 位元值，之後需要在相容層中重新組合。
+
+（請注意，如果系統呼叫的參數是指向明確 64 位元型別的指標，則 **不** 需要相容層；
+例如，:manpage:`splice(2)` 中型別為 ``loff_t __user *`` 的參數並不會導致需要
+``compat_`` 系統呼叫。）
+
+系統呼叫的相容版本稱為 ``compat_sys_xyzzy()``，以 ``COMPAT_SYSCALL_DEFINEn()``
+巨集加入，用法類似 SYSCALL_DEFINEn。這個版本的實作作為 64 位元核心的一部分執
+行，但預期收到的是 32 位元的參數值，並進行處理這些值所需的一切工作。（通常，
+``compat_sys_`` 版本會把這些值轉換成 64 位元版本，然後呼叫 ``sys_`` 版本，或者
+兩者都呼叫一個共同的內部實作函式。）
+
+相容進入點還需要在 ``include/linux/compat.h`` 中有對應的函式原型，並標記為
+asmlinkage，以符合系統呼叫被叫用的方式::
+
+    asmlinkage long compat_sys_xyzzy(...);
+
+如果系統呼叫涉及在 32 位元和 64 位元系統上佈局不同的結構，例如
+``struct xyzzy_args``，那麼 include/linux/compat.h 標頭檔也應該包含該結構的相容
+版本（``struct compat_xyzzy_args``），其中每個大小可變的欄位都使用與
+``struct xyzzy_args`` 中的型別對應的適當 ``compat_`` 型別。這樣
+``compat_sys_xyzzy()`` 常式就能使用這個 ``compat_`` 結構，解析來自 32 位元叫用的
+參數。
+
+例如，如果 struct xyzzy_args 中有下列欄位::
+
+    struct xyzzy_args {
+        const char __user *ptr;
+        __kernel_long_t varying_val;
+        u64 fixed_val;
+        /* ... */
+    };
+
+那麼 struct compat_xyzzy_args 會是::
+
+    struct compat_xyzzy_args {
+        compat_uptr_t ptr;
+        compat_long_t varying_val;
+        u64 fixed_val;
+        /* ... */
+    };
+
+通用系統呼叫清單也需要調整以容納相容版本；
+``include/uapi/asm-generic/unistd.h`` 中的項目應使用 ``__SC_COMP``，而不是
+``__SYSCALL`` ::
+
+    #define __NR_xyzzy 292
+    __SC_COMP(__NR_xyzzy, sys_xyzzy, compat_sys_xyzzy)
+
+總結來說，你需要：
+
+ - 用於相容進入點的 ``COMPAT_SYSCALL_DEFINEn(xyzzy, ...)``
+ - ``include/linux/compat.h`` 中對應的原型
+ - （如有需要） ``include/linux/compat.h`` 中的 32 位元對應結構
+ - 在 ``include/uapi/asm-generic/unistd.h`` 中使用 ``__SC_COMP`` 而不是
+   ``__SYSCALL``
+
+
+自 6.11 起
+~~~~~~~~~~
+
+這適用於「通用的系統呼叫實作」一節中
+:ref:`自 6.11 起 <tw_syscall_generic_6_11>` 所列的所有架構，但 arm64 除外。更多
+資訊請見 :ref:`相容性系統呼叫（arm64） <tw_compat_arm64>`。
+
+你需要擴充 ``scripts/syscall.tbl`` 中的項目，多加一欄，以表示在 64 位元核心上
+執行的 32 位元使用者空間程式應該進入相容進入點::
+
+    468   common     xyzzy     sys_xyzzy    compat_sys_xyzzy
+
+總結來說，你需要：
+
+ - 用於相容進入點的 ``COMPAT_SYSCALL_DEFINEn(xyzzy, ...)``
+ - ``include/linux/compat.h`` 中對應的原型
+ - 修改 ``scripts/syscall.tbl`` 中的項目，加入額外的「compat」欄
+ - （如有需要） ``include/linux/compat.h`` 中的 32 位元對應結構
+
+
+.. _tw_compat_arm64:
+
+相容性系統呼叫（arm64）
+^^^^^^^^^^^^^^^^^^^^^^^
+
+在 arm64 上，針對 32 位元（AArch32）使用者空間的相容性系統呼叫有一份專用的系統
+呼叫表：``arch/arm64/tools/syscall_32.tbl``。你需要在這個表中多加一行，指定相容
+進入點::
+
+    468   common     xyzzy     sys_xyzzy    compat_sys_xyzzy
+
+
+相容性系統呼叫（x86）
+---------------------
+
+要在 x86 架構上接通具有相容版本的系統呼叫，就需要調整系統呼叫表中的項目。
+
+首先，``arch/x86/entry/syscalls/syscall_32.tbl`` 中的項目要多加一欄，以表示在
+64 位元核心上執行的 32 位元使用者空間程式應該進入相容進入點::
+
+    380   i386     xyzzy     sys_xyzzy    __ia32_compat_sys_xyzzy
+
+其次，你需要弄清楚新系統呼叫的 x32 ABI 版本應該如何處理。這裡有一個選擇：參數的
+佈局應該與 64 位元版本或 32 位元版本其中之一相符。
+
+如果涉及指向指標的指標，決定就很容易：x32 是 ILP32，所以佈局應該與 32 位元版本
+相符，並把 ``arch/x86/entry/syscalls/syscall_64.tbl`` 中的項目拆開，讓 x32 程
+式進入相容包裝函式::
+
+    333   64       xyzzy     sys_xyzzy
+    ...
+    555   x32      xyzzy     __x32_compat_sys_xyzzy
+
+如果不涉及指標，那麼最好在 x32 ABI 上重用 64 位元系統呼叫（因此
+arch/x86/entry/syscalls/syscall_64.tbl 中的項目維持不變）。
+
+無論哪種情況，你都應該檢查參數佈局中所涉及的型別，確實能從 x32（-mx32）精確對
+應到 32 位元（-m32）或 64 位元（-m64）的等價型別。
+
+
+返回到其他位置的系統呼叫
+------------------------
+
+對大多數系統呼叫來說，一旦系統呼叫完成，使用者程式就會從它原本停下的地方繼續執
+行——從下一條指令開始，堆疊與系統呼叫之前相同，大多數暫存器也相同，並且使用相同
+的虛擬記憶體空間。
+
+不過，有少數系統呼叫的做法不同。它們可能會返回到不同的位置（``rt_sigreturn``），
+或者改變程式的記憶體空間（``fork``/``vfork``/``clone``），甚至改變程式的架構
+（``execve``/``execveat``）。
+
+為了允許這種行為，系統呼叫的核心實作可能需要把額外的暫存器儲存到核心堆疊並從中
+還原，以便完全控制系統呼叫之後從哪裡、以何種方式繼續執行。
+
+這與架構相關，但通常需要定義組合語言進入點，由它儲存及還原額外的暫存器，並叫用
+真正的系統呼叫進入點。
+
+在 x86_64 上，這是以 ``arch/x86/entry/entry_64.S`` 中的 ``stub_xyzzy`` 進入點
+實作的，系統呼叫表（``arch/x86/entry/syscalls/syscall_64.tbl``）中的項目也要相
+應調整::
+
+    333   common   xyzzy     stub_xyzzy
+
+在 64 位元核心上執行的 32 位元程式所用的對應進入點，通常稱為
+``stub32_xyzzy``，並實作於 ``arch/x86/entry/entry_64_compat.S``，而
+``arch/x86/entry/syscalls/syscall_32.tbl`` 中的系統呼叫表也要做相應的調整::
+
+    380   i386     xyzzy     sys_xyzzy    stub32_xyzzy
+
+如果系統呼叫需要相容層（如上一節所述），那麼 ``stub32_`` 版本需要呼叫系統呼叫的
+``compat_sys_`` 版本，而不是原生的 64 位元版本。此外，如果 x32 ABI 的實作不與
+x86_64 版本共用，那麼它的系統呼叫表也需要叫用一個會呼叫 ``compat_sys_`` 版本的
+stub。
+
+為求完整，最好也設定一個對應關係，讓 user-mode Linux 仍能運作——它的系統呼叫表
+會參照 stub_xyzzy，但 UML 建置並不包含 ``arch/x86/entry/entry_64.S`` 的實作
+（因為 UML 會模擬暫存器等）。要修正這個問題，只需在
+``arch/x86/um/sys_call_table_64.c`` 中加入一個 #define::
+
+    #define stub_xyzzy sys_xyzzy
+
+
+其他細節
+--------
+
+核心的大部分都以通用的方式處理系統呼叫，但偶爾也有例外，可能需要針對你的特定系統
+呼叫進行更新。
+
+稽核子系統就是這樣的特例之一；它包含一些（架構專屬的）函式，用來為某些特殊類型的
+系統呼叫分類——具體來說是開啟檔案（``open``/``openat``）、執行程式
+（``execve``/``exeveat``）或 socket 多工器（``socketcall``）操作。如果你的新系統
+呼叫與其中之一類似，就應該更新稽核系統。
+
+更廣泛地說，如果有某個既有的系統呼叫與你的新系統呼叫類似，就值得在整個核心中
+grep 那個既有的系統呼叫，以確認沒有其他特例。
+
+
+測試
+----
+
+新的系統呼叫顯然應該經過測試；向審閱者示範使用者空間程式將如何使用該系統呼叫，
+也很有用。同時達成這兩個目標的好方法，是在 ``tools/testing/selftests/`` 下的新
+目錄中加入一個簡單的自我測試程式。
+
+對新的系統呼叫來說，顯然不會有 libc 包裝函式，所以測試需要用 ``syscall()`` 來
+叫用它；另外，如果該系統呼叫涉及使用者空間可見的新結構，就需要安裝對應的標頭檔
+才能編譯測試。
+
+請確保自我測試在所有支援的架構上都能成功執行。例如，檢查它編譯成 x86_64
+（-m64）、x86_32（-m32）和 x32（-mx32）ABI 程式時是否都能運作。
+
+若要對新功能進行更廣泛、更徹底的測試，你也應該考慮在 Linux Test Project 中加入
+測試，或者對於與檔案系統相關的變更，在 xfstests 專案中加入測試。
+
+ - https://linux-test-project.github.io/
+ - git://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git
+
+
+手冊頁
+------
+
+所有新的系統呼叫都應該附上完整的手冊頁，最好使用 groff 標記，但純文字也可以。
+如果使用 groff，在修補程式集的封面郵件中附上手冊頁預先轉譯好的 ASCII 版本會很
+有幫助，可以方便審閱者閱讀。
+
+手冊頁應抄送 linux-man@vger.kernel.org
+更多細節請見 https://www.kernel.org/doc/man-pages/patches.html
+
+
+不要在核心中呼叫系統呼叫
+------------------------
+
+如上所述，系統呼叫是使用者空間與核心之間的互動點。因此，``sys_xyzzy()`` 或
+``compat_sys_xyzzy()`` 這類系統呼叫函式，只應由使用者空間透過系統呼叫表呼叫，
+而不應從核心的其他地方呼叫。如果系統呼叫的功能在核心內部使用也很有用、需要由新
+舊兩個系統呼叫共用，或者需要由系統呼叫與其相容變體共用，就應該以「輔助」函式
+（例如 ``ksys_xyzzy()``）的方式來實作。之後就可以在系統呼叫 stub
+（``sys_xyzzy()``）、相容性系統呼叫 stub（``compat_sys_xyzzy()``）和／或其他核
+心程式碼中呼叫這個核心函式。
+
+至少在 64 位元 x86 上，從 v4.17 開始，不在核心中呼叫系統呼叫函式將是硬性要求。
+它對系統呼叫使用不同的呼叫慣例，在系統呼叫包裝函式中即時解碼
+``struct pt_regs``，再把處理工作交給真正的系統呼叫函式。這表示在進入系統呼叫
+時，只會傳遞特定系統呼叫實際需要的參數，而不是每次都用隨機的使用者空間內容填滿
+六個 CPU 暫存器（這可能會在呼叫鏈的下游造成嚴重問題）。
+
+此外，核心資料與使用者資料的存取規則可能不同。這是呼叫 ``sys_xyzzy()`` 通常不
+是好主意的另一個原因。
+
+只有在架構專屬的覆寫、架構專屬的相容包裝函式，或 arch/ 中的其他程式碼裡，才允
+許這條規則的例外。
+
+
+參考資料與來源
+--------------
+
+ - Michael Kerrisk 關於在系統呼叫中使用旗標參數的 LWN 文章：
+   https://lwn.net/Articles/585415/
+ - Michael Kerrisk 關於如何處理系統呼叫中未知旗標的 LWN 文章：
+   https://lwn.net/Articles/588444/
+ - Jake Edge 說明 64 位元系統呼叫參數之限制的 LWN 文章：
+   https://lwn.net/Articles/311630/
+ - David Drysdale 詳細說明 v3.14 系統呼叫實作路徑的兩篇 LWN 文章：
+
+    - https://lwn.net/Articles/604287/
+    - https://lwn.net/Articles/604515/
+
+ - :manpage:`syscall(2)` 手冊頁中討論了系統呼叫的架構專屬需求：
+   http://man7.org/linux/man-pages/man2/syscall.2.html#NOTES
+ - Linus Torvalds 討論 ``ioctl()`` 問題的郵件彙整：
+   https://yarchive.net/comp/linux/ioctl.html
+ - "How to not invent kernel interfaces", Arnd Bergmann,
+   https://www.ukuug.org/events/linux2007/2007/papers/Bergmann.pdf
+ - Michael Kerrisk 關於避免新增 CAP_SYS_ADMIN 用途的 LWN 文章：
+   https://lwn.net/Articles/486306/
+ - Andrew Morton 建議，新系統呼叫的所有相關資訊應放在同一個郵件討論串中：
+   https://lore.kernel.org/r/20140724144747.3041b208832bbdf9fbce5d96@linux-foundation.org
+ - Michael Kerrisk 建議，新的系統呼叫應附上手冊頁：
+   https://lore.kernel.org/r/CAKgNAkgMA39AfoSoA5Pe1r9N+ZzfYQNvNPvcRN7tOvRb8+v06Q@mail.gmail.com
+ - Thomas Gleixner 建議，x86 的接通工作應放在獨立的提交中：
+   https://lore.kernel.org/r/alpine.DEB.2.11.1411191249560.3909@nanos
+ - Greg Kroah-Hartman 建議，新的系統呼叫最好附上手冊頁和自我測試：
+   https://lore.kernel.org/r/20140320025530.GA25469@kroah.com
+ - Michael Kerrisk 關於新增系統呼叫與擴充 :manpage:`prctl(2)` 兩者取捨的討論：
+   https://lore.kernel.org/r/CAHO5Pa3F2MjfTtfNxa8LbnkeeU8=YJ+9tDqxZpw7Gz59E-4AUg@mail.gmail.com
+ - Ingo Molnar 建議，涉及多個參數的系統呼叫應把這些參數封裝到一個結構中，並包含
+   一個大小欄位以利未來擴充：
+   https://lore.kernel.org/r/20150730083831.GA22182@gmail.com
+ - 因（重複）使用 O_* 編號空間的旗標而產生的編號怪象：
+
+    - commit 75069f2b5bfb ("vfs: renumber FMODE_NONOTIFY and add to uniqueness
+      check")
+    - commit 12ed2e36c98a ("fanotify: FMODE_NONOTIFY and __O_SYNC in sparc
+      conflict")
+    - commit bb458c644a59 ("Safer ABI for O_TMPFILE")
+
+ - Matthew Wilcox 關於 64 位元參數限制的討論：
+   https://lore.kernel.org/r/20081212152929.GM26095@parisc-linux.org
+ - Greg Kroah-Hartman 建議，應嚴格管制未知的旗標：
+   https://lore.kernel.org/r/20140717193330.GB4703@kroah.com
+ - Linus Torvalds 建議，x32 系統呼叫應優先與 64 位元版本相容，而不是與 32 位元
+   版本相容：
+   https://lore.kernel.org/r/CA+55aFxfmwfB7jbbrXxa=K7VBYPfAvmu3XOkGrLbB1UFjX1+Ew@mail.gmail.com
+ - 修改系統呼叫表基礎設施，讓多個架構使用 scripts/syscall.tbl 的修補程式系列：
+   https://lore.kernel.org/lkml/20240704143611.2979589-1-arnd@kernel.org
diff --git a/Documentation/translations/zh_TW/process/index.rst b/Documentation/translations/zh_TW/process/index.rst
index 99d7b9b394ce..2bf4831812e2 100644
--- a/Documentation/translations/zh_TW/process/index.rst
+++ b/Documentation/translations/zh_TW/process/index.rst
@@ -46,13 +46,13 @@
    maintainer-pgp-guide
    email-clients
    applying-patches
+   adding-syscalls
    volatile-considered-harmful
    botching-up-ioctls
 
 TODOList:
 
 * backporting
-* adding-syscalls
 
 政策指南與開發者聲明
 --------------------
-- 
2.43.0

