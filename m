Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796081101;
	b=tyPPFFirWBEYyDEFJFim0etJpTJrATkKkNVK+kD4gx9rKDArgJSHdOihRQvhjR5IdHt9
	 JDQ4YKuRJqNmIRe2584eP6pv0i6YwrvoQTsEIqm/HrZoBhtHzSSSiUDtIyvu95SWgwQxv
	 RYPFtTG0uy6Z5tQQyf28emg0fnJaK8GNmqO+dHmiAibOoj9l9SwFLGHYRAd00HrIS8bNo
	 RZiUegbMnVtHS0SNwcBhJOM/ttwMzbtkt3grVGeKo0Lwk+qVLkxWtAZuN3GKuj9c9wFbZ
	 C84BM4AkZfxWAzV7dKs8MSLVhKRtwPH8utbsVVsXwtK6wWS/xDSrQrf0D/vinrT3dmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GM/fpkwKFWY6iEtr1j6zpv//GMpP6a+L0/52JNo64K8=;
	b=iThad5sWRRxKaXHpyL6WU1XI9D7eZOHq9QEEIebedvJDaUNRjo4u6kT8evfOeUwmPpSg
	 HApfbSUmJOu4vQFDZjgKUNRjxtWqjQ4j+xlsVcSqTjb2/EeGtepaV24Ays7od6WXSnlNq
	 b4k6HZ06KLq+tutBG33HJcLKSjGcpayJJm0/pH9gJXlTUZL6YiMRVQtDSEznb4FwFIUUK
	 KvmcHWTPaDdqpLT7092/ZsQlt3N3RDpeTA1g6YxKlGSFIjUXL+AsFzIoJ+5F1lE3w2bl+
	 iiBFnJmeGwElzf8jLJgQM5zU4HpT4qFYcXvcvf2P/m2UjWOKfaPd6BjEMqBkonoavuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LlLBBIzs;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF866606A337
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF866606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LlLBBIzs
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so16123691eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796081100; x=1796685900; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GM/fpkwKFWY6iEtr1j6zpv//GMpP6a+L0/52JNo64K8=;
        b=LlLBBIzs5RErxc/Hi8XkiDWutxTpi5mPSV4qbnGV160Bh/7ZiB8Cf+d01ZiaAJJ3gY
         gdNxD6D9Lj6PKSc9cPPHcGGQB1r3MiUSbbESBU1lqc6NzOdZ+1b49/NnxJwnkoG0rgeG
         Hx5HOOdfT18YQ3SdkZP+giLydhaxO00owhkbKh9Rz4YUCxNGENX8FwGaIXQoQyOr3C9f
         bD/AczJDawhmFg88ZWMFLZ83Ck0yR+szAXrpdlpUWB619HBraeBqaZX0ErHO/S+3vF2S
         m8L6W0bb13acBhLLx87/+Rj9sUCF0x8d6hY7bizUeIuma26HYmojlcm/v0RcntCx5y5g
         nmCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796081100; x=1796685900;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GM/fpkwKFWY6iEtr1j6zpv//GMpP6a+L0/52JNo64K8=;
        b=Ji472z3G6yLp6XbcXQwCcTXfQIMtDyFrEUpweSqxTt4WNBUmZqHfl2JKpUDUqKhKY4
         hovGbLfC85FmJ5FuJ8U3nUuXO04DrieiaQOFii5iDA1wCYEtuyLxlYVo34Uwe50rBCp/
         lQpPiAySLCDYyI03WHhliGLbOlvBm6ljFmpfq+H3dyw09DfO0Li5/37AFdJsUMLgvq5x
         wpHb+YJVs3iPsl9vw5ybRkwIM46TtLQi18eTZjli4JI4KQewaoJj2rHDiymqECtpMwWP
         xrw/6+YF165XFxzi9XvD9ec+tqh4U8MidJNi7I09CCmpKzh8OsCg7+SQzDwrWu5vVNLD
         4mMQ==
X-Forwarded-Encrypted: i=1; AL+hErGx3VmHzzJJMEJ0L6qWO5ksje579vsi9viv8LTsSqRxBSWQ3eGTzX9yu4qW3kVyLW/BYpRXlDtplgEQdSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Gu40F2BF8pLpx20c86eRFDDnD28M6n7XKn/lzHCoct7NpanI2
	8IZ0hNAb9PIFZZW/XKsYMD88JnM2olgjGNtaLW9EWvs7RtToUkFkfGvQrJJYSlj9GYkQa4TTC8J
	yXmZa0Q==
X-Received: from dyp12.prod.google.com ([2002:a05:693c:65cc:b0:381:fb4c:34e1])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:62d4:b0:386:ad86:21a9
 with SMTP id 5a478bee46e88-386ad862c8emr24383989eec.13.1796081099598; Mon, 30
 Nov 2026 15:24:59 -0800 (PST)
Date: Mon, 30 Nov 2026 23:24:54 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130232454.176395-1-weihsu@google.com>
Subject: [PATCH] ARM: stacktrace: Fix Clang frame pointer upper bound and
 alignment check
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>
Cc: Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Wei-chung Hsu <weihsu@google.com>
Content-Type: text/plain; charset="UTF-8"

When built with Clang (CONFIG_CC_IS_CLANG) and frame pointers
(CONFIG_FRAME_POINTER), unwind_frame() reads two 32-bit words starting
at fp: *(unsigned long *)(fp) and *(unsigned long *)(fp + 4), i.e. 8
bytes [fp, fp + 7].

However, frame_pointer_check() copied the GCC upper-bound check
(fp > high - 4), which assumes accesses stay below fp (fp - 12 .. fp - 4).
It also does not verify 4-byte alignment of fp.

With CONFIG_VMAP_STACK=y, if an interrupt or lockdep trace_hardirqs_on()
unwinds through hand-written assembly that uses r11 (fp) as a scratch
pointer (such as __aes_arm_encrypt / __aes_arm_decrypt), an unaligned or
top-of-stack fp value in (high - 8, high - 4] (e.g. 0xf554bffb or
0xf6733ff9, 5-7 bytes below high) passes frame_pointer_check(), and the
subsequent read of *(unsigned long *)(fp + 4) faults into the unmapped
VMAP_STACK guard page:

  Unable to handle kernel paging request at virtual address f554c000
  Internal error: Oops: 207 [#1] SMP ARM
  PC is at walk_stackframe+0x11c/0x17c
   walk_stackframe from return_address+0x6c/0xa8
   return_address from trace_hardirqs_on+0x158/0x1e8
   trace_hardirqs_on from __aes_arm_encrypt+0x4b8/0x500

Reject unaligned frame pointers via !IS_ALIGNED(fp, 4) and tighten the
Clang upper bound to fp > high - 8 so both *(fp) and *(fp + 4) stay
strictly within [low, high).

Fixes: b4d5ec9b39f8 ("ARM: 8992/1: Fix unwind_frame for clang-built kernels")
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
 arch/arm/kernel/stacktrace.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm/kernel/stacktrace.c b/arch/arm/kernel/stacktrace.c
index 620aa82e3bdd..3cbab5286f10 100644
--- a/arch/arm/kernel/stacktrace.c
+++ b/arch/arm/kernel/stacktrace.c
@@ -64,8 +64,10 @@ static int frame_pointer_check(struct stackframe *frame)
 	high = ALIGN(low, THREAD_SIZE);
 
 	/* check current frame pointer is within bounds */
+	if (!IS_ALIGNED(fp, 4))
+		return -EINVAL;
 #ifdef CONFIG_CC_IS_CLANG
-	if (fp < low + 4 || fp > high - 4)
+	if (fp < low + 4 || fp > high - 8)
 		return -EINVAL;
 #else
 	if (fp < low + 12 || fp > high - 4)
-- 
2.56.1.839.g22a8290db9-goog

