Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907896;
	b=yA5G8LW+joIv+5VfsENkD3OAaCVSTcG8Mykvhv3Tp5FYpec/kDjzayBodFejqrc6/rhQ
	 /xRKv3Qf9/HJVDkqyqA+4XzS7pxY0tQHJTNzBHFE4IrmAnZZrZqzOvg7bRn2qHsLVOJ8R
	 Axi9VDEvu1qVqgzMfuEFRimTsyWRoiEFuV3PH1nrkPw827uEjrmV3qflt+v/8isOqwIdJ
	 vXu1EPWArZKqCslcODrul8fbrbrZ1rYNNg3pwhJcrtFCSBa4ubh2PjLFFF5CU6VbMxg70
	 JjqeUi9c8FIsRLrA/3BLZFGzWgV8l/8ulqQVhzOtKsX+9AJTSlSteWKhU37o4XuYNOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907896;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HYqwl4e/Fl8eVulCbGSecQuH7R9VwBkJAk6UN0Owq/A=;
	b=ZJ50KjUwFrVMTWe4ZCRkO29oAJyEttAVW/wIPs5yGuo0AH67eA//yk83s5K4X+t0Tt0P
	 a35cekCCij7YQfJRMiyuDggQnhwGS2R1k/iIoikK0jSOwCxrE0SpGfFjpKXmuHNqXH1B9
	 ith6fc/PKqCGE+NwiJUc87kq+Uz6XMs1i0g6zNW1fXlfvZKgS5fGzF53lLnQy+jeulCYC
	 aNY38UyN2xjIe7TnF1nQmmGmulsIZwEd40TGfZ0x6AqaNciRNlLC0LBQEx5dkWTulkR9q
	 sfwAQzXA1w0xN/PIh+lBeiY0mqSHtiJ2xjj+vhGA2uTc5BhFDCRupjQOrDmAyWsxGkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wy4D7xQj;
	arc=none smtp.remote-ip=95.215.58.232
Received: from mta1.migadu.com (out-232.mta1.migadu.com [95.215.58.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F06606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F06606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wy4D7xQj
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pSBQZ9EEXidm/Oi33yZVQ+CL56u3hpvISW18y2ham/g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797907894; v=1; x=1798512694;
 b=wy4D7xQjk0f891cpe8IDEyHg3c1Ch5BBOyq9Ikk225mM8eCYR1gir4Mbfxq19lQTdJOsAo5+
 ob6BvUlhWPxxirjtedE4op+n1eummyhsJXnmM0u4RgVefDXEDSs+Jp6nEaUCf9+JmO7zXjh2k7Z
 zYxpdMk9j5UeBodr5SLS4gu0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 34fa83d3c4135e38;
	Tue, 22 Dec 2026 02:51:33 +0000
X-Mizu-Trace-ID: 34fa83d3c4135e38
X-Migadu-Flow: FLOW_OUT
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
To: printk@lists.linux.dev,
	Petr Mladek <pmladek@suse.com>
Cc: John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Joel Granados <joel.granados@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Subject: [PATCH v2 0/2] printk: replace saved_console_loglevel with force_minimum_loglevel
Date: Tue, 22 Dec 2026 11:51:15 +0900
Message-ID: <20261222025117.1129131-1-xuanqiang.luo@linux.dev>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

When console logging is temporarily disabled via syslog(2)
SYSLOG_ACTION_CONSOLE_OFF (e.g., "dmesg -D" or Plymouth during boot),
do_syslog() saves console_loglevel in saved_console_loglevel and restores
it on SYSLOG_ACTION_CONSOLE_ON.

Paths that update console_loglevel outside SYSLOG_ACTION_CONSOLE_LEVEL --
such as /proc/sys/kernel/printk, console_verbose(), and SysRq -- leave
saved_console_loglevel stale, so a later SYSLOG_ACTION_CONSOLE_ON silently
overwrites console_loglevel back to the old saved value.

This series replaces saved_console_loglevel with a lockless
force_minimum_loglevel flag and annotates the lockless console loglevel
accesses.

Patch 1 replaces saved_console_loglevel with force_minimum_loglevel and
set_console_loglevel_force(), updates SYSLOG_ACTION_CONSOLE_LEVEL,
console_verbose(), and SysRq to use it, and wraps /proc/sys/kernel/printk
in printk_sysctl_set_loglvl().

Patch 2 annotates the lockless console loglevel reads and writes in
kernel/printk/printk.c with READ_ONCE()/WRITE_ONCE().

Note on proc_dointvec(): it has been about two weeks since the
proc_dointvec() discussion [1], and Chris Down is also preparing
per-console loglevel v10 touching the same do_syslog() paths, so I am
sending v2 now with the (!err && *lenp) check in
printk_sysctl_set_loglvl() without modifying kernel/sysctl.c. If Joel
has any concerns or prefers a different approach, I can update it.

[1] https://lore.kernel.org/all/axlAOu2qgckvwWHi@pathway/
---
Changes:
v2:
  Patch 1:
  - Replace saved_console_loglevel and the mutex with a lockless
    force_minimum_loglevel flag and set_console_loglevel_force(),
    converting SYSLOG_ACTION_CONSOLE_LEVEL, console_verbose(), and SysRq
    handlers to use it. (Suggested by Petr Mladek.)
  - Report minimum_console_loglevel on /proc/sys/kernel/printk reads
    while force_minimum_loglevel is set to preserve existing read
    behavior.
  - Simplify the write check in printk_sysctl_set_loglvl() to
    (!err && *lenp). (Petr Mladek)
  - Simplify the commit message. (Petr Mladek)

  Patch 2 (new):
  - Split READ_ONCE()/WRITE_ONCE() annotations for lockless console
    loglevel accesses into a separate patch with the lockless-reader
    rationale. (Petr Mladek)

v1: https://lore.kernel.org/all/20261127071548.333115-1-xuanqiang.luo@linux.dev/

Xuanqiang Luo (2):
  printk: replace saved_console_loglevel with force_minimum_loglevel
  printk: use READ_ONCE()/WRITE_ONCE() for console loglevel

 drivers/tty/sysrq.c      |   8 ++--
 include/linux/printk.h   |   1 +
 kernel/printk/internal.h |   2 +
 kernel/printk/printk.c   | 100 ++++++++++++++++++++++++++++++++-------
 kernel/printk/sysctl.c   |   2 +-
 5 files changed, 92 insertions(+), 21 deletions(-)


base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0
