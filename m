Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812466;
	b=tkhP16I63Bl9Ha2noywy2stjaZdY7HEMjV9AdNkWFDYrQnalBDuh7eFUN0nSENBieCxb
	 l80ui+z86cye9eqKUsbao+lOJoAJq2RvVZHfmSUleFYgHPObOmasBjpuwdYW3k0BfZUPA
	 rqkUUbY92sBJUvIQYOXOuRidZJG6xAAUhkZ97+3GbfUVSFgafh6onvds7gOFNUcHj/Nsk
	 Mo0p79nV7m/uyBuCyNv1KUL7BePoh6v6bDgqhIHWa7vrAUlNLiGphm7cgjB7QRNGVFW4t
	 SHGjy45KSFauOu3FsZMq0sMA9PZiuZFM+Y2d/PpFsOitysKbr2qtEf4jvg0TZwYq72Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hsKRwo43Ek8Opmz0yy6ie/vvKo0EQL5ANreERweKCJc=;
	b=3QQW715ukoZyyt3jr8ph3/F2gFdAIFygV1PFTkfNWr70x5OhtPobNJ++hSS6o0YMNA0I
	 gxaKh9B24Fsv+s9xCgVdzA7FZ81GGqDVcMQZZbgS2+PgkWtlfnGzy/6TnvrelJG02bBMw
	 BKCl8andp/k3FyyeBFe+V22hm1unpUCfo3YAX7VryLEc1ZdOsVYBkmBe5YqPUeOwCNDI5
	 t7Uuy/6VXQronOeeMkhsD/GiPgwFFNQ+MrDjgDsjpiHl2wWnZqBpxdpx1U4/NDPgs3uym
	 mNzc4Lnh+7yFAGkxZdzXjr6kt5lzJtMwTui6qRzung6t2eoaW19hTR3oNDdZLwrNvJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exein.io;
	spf=pass smtp.mailfrom=exein.io;
	dkim=pass header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=hfCuYRyY;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA19606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA19606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exein.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=exein.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=hfCuYRyY
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so3856925e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=exein.io; s=google; t=1796812464; x=1797417264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hsKRwo43Ek8Opmz0yy6ie/vvKo0EQL5ANreERweKCJc=;
        b=hfCuYRyYlS8VqwGBB/MJctB4U6g+sEQp0+uP4/2yayRjveL2HD62HxD1KgAxVOFQis
         blsBMesRU21C/GVNo37iLA4TpBxlfO5Mwx4DAfz7wF8tGHVVeXGuVAJGc5G6yskhvlAx
         02g5rWjGQWztne31TCWxcY64XZf/Zn7J1+EJQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812464; x=1797417264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsKRwo43Ek8Opmz0yy6ie/vvKo0EQL5ANreERweKCJc=;
        b=f1H2jrg32a/NYZLChdCXJ8BOpIudIlXe2znbzPnybpg6G+wWkDr1OVS8p2QZxXSo8T
         hudm0VZ8Rz+SBBhdKCrjjgqsy3WvSaZ2AeKvZ0SMi2y5WHWxmJyJGeDNhFYYb/pHJ6+E
         z28+KXRcrP5ctRalAfVRik0H9Wt6a8fl0Dt1emwKxrgl4H1GD802QTzexmkMQOs/YQFq
         XTD8vkazQxP/wPvCUDE+DaoQByk8ugv2VyAXm/ci2qwm8upXWpDyoa4lV8972qjjcpLK
         OELW1yOQsTzN/VwvAehvPIPdCGDyXx/hjLscpJjHQkiXnlefVmPb91L4TXCq3JVoNKsT
         MTcA==
X-Forwarded-Encrypted: i=1; AL+hErEnZWvY4R2PT7wor+d8kA9K+N7liPT4E1OP8i86xydtbEbvQk8Q6wCkfMiDw3vPR82Rqx5U9nX3nXDqq0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1QbKW4Dj5P/xqfW46ptFMVy8OrMkadUgx6Y+zypj+AQjIjrzq
	kbVATebTeXghPRG5NRoyVy30XLufsp6AGyF84lp9vJvhrt8LqiEsIyBFmGCBTyMwy1o=
X-Gm-Gg: AZFdTZdfPrzJ2nO4wrlLmo4UEQJcQqOStfHn9Wj9HG1apEWYi5QcrAyThtmlSK8hphH
	Nsma+Ct4EjFtZk9eeJXqj8I54aMymx1ez0pK1EJiiEiIK9hDPVqxx3qnWOd15jXSzR0q4poN6wP
	hDqidvZC0O1RtI0CoZVoDuA6L3XbzNSKcGIKddsjriNcWL9AyMZ8GTStblupNFGHOWjWF+VF8zp
	cCVWvXGME+OGhgq2+OKI/Mkt5KSA1VODJKU9bCV3CNF2IZDhYuI2vUCkdeND/V/5AXGfBKnd2YU
	I28qQBmiyLmN1biclfp59FQGw73/u1oLI9XOO78agiXACXdJExJBGPHbLuB5s9Ue4qAFhPDAaUK
	OUOZv0ZlrP231r0R5AYUbMgIeDqfkvp05AHYreWQSs9Gd60g03GfxIv8Ten9lemW11Eo6F7AoQJ
	C3V0D1ibllsjkpZyj784EErTBLwetQ1dHXSx/D3BrklQR0efmjhdoIHZGo9IzOnMg30iMLN6LiG
	izcHJc865dFT+HxV8PNscfpQxYUONloCGM1EJl3PCdLSOgWVrIvbEx6vXWxN26mbDxnbxtRHLWb
	Nlfex7oLSnJOylzETtFQ7AJAU52qx3XzsJi7bHHk2rPbYjCXtA==
X-Received: by 2002:a05:600c:45c3:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc0ed3bff5mr38543825e9.33.1796812463885;
        Wed, 09 Dec 2026 02:34:23 -0800 (PST)
Received: from fedora ([213.233.3.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11cfa356sm22195955e9.10.2026.12.09.02.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:34:23 -0800 (PST)
From: Lorenzo Colombini <lorenzo@exein.io>
To: Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Richard Weinberger <richard@nod.at>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lorenzo Colombini <lorenzo@exein.io>,
	stable@vger.kernel.org
Subject: [PATCH] ARM: ftrace: fix frame pointer slot in return_to_handler for Thumb-2
Date: Wed,  9 Dec 2026 11:33:15 +0100
Message-ID: <20261209103315.792266-1-lorenzo@exein.io>
X-Mailer: git-send-email 2.56.1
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

Since commit 9aa791c8d7bf ("ARM: 9457/1: ftrace: Implement
HAVE_FUNCTION_GRAPH_FREGS"), return_to_handler stores the stack pointer
at function exit in the ARM_fp slot of the pt_regs regardless of the
assembly dialect. Whenever the function returns, it gets the value back
with ftrace_regs_get_frame_pointer() which then calls
frame_pointer(regs), and on Thumb-2 kernels that macro reads ARM_r7,
because GCC uses r7 as the frame pointer in Thumb-2 code. The code puts
it in the FP register slot thus the return_to_handler reads whatever
uninitialized garbage is found in the R7 slot. Compiling the kernel with
the FTRACE_STARTUP_TEST and booting makes the tracer go through the
integrity checks for ftrace, one of which being
HAVE_FUNCTION_GRAPH_FP_TEST which detects the stale frame pointer and
returns into this panic():

  WARNING: kernel/trace/fgraph.c:747 at ftrace_return_to_handler+0x23a/0x378, CPU#0: swapper/0/1
  Bad frame pointer: expected f0825e38, received 0
    from func mutex_unlock return to c041edc1
  Call trace:
    warn_slowpath_fmt from ftrace_return_to_handler+0x23a/0x378
    ftrace_return_to_handler from return_to_handler+0x16/0x24
  ...
  Kernel panic - not syncing:

Store the value in the slot that frame_pointer() reads which is
CONFIG_THUMB2_KERNEL dependent. ARM (non-Thumb-2) kernels are not
affected, as frame_pointer() is ARM_fp there like before.

Reproduced on v7.4-rc5 with multi_v7_defconfig + THUMB2_KERNEL +
FUNCTION_GRAPH_TRACER + FTRACE_STARTUP_TEST, booted in QEMU (virt,
cortex-a15): the function_graph selftest panics as above without this
patch and passes with it.

Fixes: 9aa791c8d7bf ("ARM: 9457/1: ftrace: Implement HAVE_FUNCTION_GRAPH_FREGS")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Colombini <lorenzo@exein.io>
---
I hit this while working on DYNAMIC_FTRACE_WITH_ARGS support for
32-bit ARM (using -fpatchable-function-entry); that series will
follow separately.
---
 arch/arm/kernel/entry-ftrace.S | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm/kernel/entry-ftrace.S b/arch/arm/kernel/entry-ftrace.S
index e24ee559af81..90b9e8be033b 100644
--- a/arch/arm/kernel/entry-ftrace.S
+++ b/arch/arm/kernel/entry-ftrace.S
@@ -263,7 +263,11 @@ ENTRY(return_to_handler)
 	str	r1, [sp, #S_R1]
 	str	r2, [sp, #S_R2]
 	str	r3, [sp, #S_R3]
+#ifdef CONFIG_THUMB2_KERNEL
+	str	ip, [sp, #S_R7] @ frame pointer is r7 on Thumb-2
+#else
 	str	ip, [sp, #S_FP]
+#endif
 	mov	r0, sp
 	bl	ftrace_return_to_handler
 	mov	lr, r0				@ r0 has real ret addr
-- 
2.56.1

