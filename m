Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211721;
	b=CsgkuvgD7c7DskiZZbhwQCXB9bEkbpzdDz39bHHigCSNQ9/H4SaUbdVkD5PCrgp6CV5a
	 fNvgQpyfm2YgmPQrtc0OS5nOBBEEpH6EPh3kUUSG/oy3DvuM93HS5jS+X4V4tPfCpOXzE
	 qZrMaqBaFsvS/NGw7zQSXfLcgk48EwjBmU5IpCbn0hN2+SvQ8pCkJQmXaN4sLV5shfCKZ
	 M7+Iievc7YTWg8VdBeCHMHnw9y4rhquWjvSEOYHeT0lIOrvnda0hdpyp4UEVsMC3CZgH9
	 Kewl91o93IWT0pHUeTdDaZlVt0oEyvCDdoBMws5PcBkqrwd/Xm0Va77vnOdSzk83MiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VArd1wCDOjuqFmd6x9cXWz0xUL3T3GYHmnUsrB+58+g=;
	b=L59lUoovcCzC/o38/zS2rjJ0yb7L0CjegJdAm2oTYOlmpWu5vuVXhyM+q3EYcBvQUWwl
	 ecuvVa9fxDYfV5va5XS7Hit+IjiQG1iqoiGuRvcsmIxqti348yYvbpvp57ui+3kzV+DoJ
	 ycRVPQJuY9QIyOfLvl8yVpokZuzSEOpCk+WmuDpUlprCYPumzBfTbgfeJZfbXr/YczzHH
	 PY8rumOOaLdv7V8jm3j5C96VCT2k/qslPN1NHmGUGkSqJ4+y0NlcPhgyU67QOLHWyTiwW
	 jCVLhmp7QJc7jncM4YQQJC2heu6BUZBaOm/OdVYtuCziB2pqmEYMTFVNUjKIGTtCx/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8KrmfnB;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F25606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F25606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8KrmfnB
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b5f67966adso23268677b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211720; x=1797816520; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VArd1wCDOjuqFmd6x9cXWz0xUL3T3GYHmnUsrB+58+g=;
        b=g8KrmfnBHsPZjz9QQH8uOOOJMo5odVHgEvo/fNqiLgNXXp6v5pUDytEnxbMcp8YTpE
         EQlb3XmNXbCORtT+tPsV92+J751OBK56xIhgeRc4Bhi60l85dBxR90Px3QuVgUEwru2S
         PCiNUAYHhDlClE869bJfOKW9VhYVqUz6ODdT86l301KGM4d+QXfBDrIAETl6SdXFeSMC
         TO+7bXfEc9FkmMu0JYfH+UeiGA9AA/XxkP16yRMvfbB0w/iLcVuUdNeN57iyLmzCMcpR
         EokYiTA14Zp8PwFqwP73r5V+ERhbvgUl6/PBuy8eog3UhV2dGgeNUbvnkp7F10TCBT4c
         fHzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211720; x=1797816520;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VArd1wCDOjuqFmd6x9cXWz0xUL3T3GYHmnUsrB+58+g=;
        b=i09X2QCQxUpwalYoDTdw9yAtX1WlnxGVWsAp1Iv/zkt/sUXx/GQmHphZogkBd3hrmF
         +cM5rHJDEQmiKZ69g88Tr2FKhcok7O8ZyxDSsugsrbLzjUn3ne+QNbfQLANSi6epI8SX
         Qx2KuAWGSJEnjthzUt/O8V3I/j5zgK3TazKx5S0GgqrlZASDok8Bgfu4EWfRnQEVmJi+
         kE84DgpRAYxwef1Yick3RtBaZ7RrM7QL25Jz4KOdK5KDOuz4PeiS1tSsUYAJSsB5xssN
         wMs/nShTuU4ji3cuODo66DTZffCEVcln/5PaS4PJTxmKeIcMWcq8jEBHvwLmftJxIEMm
         PGBw==
X-Forwarded-Encrypted: i=1; AL+hErHe2Tk3lE5aSG926Nr4t07/jxn9YDf9QglTMoXaauVLK1zrsC9c5oXvppgPLMRt5XoyoZH/+69PPf3DaSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWcoFmsq76tB4SBjLV13BubFQS94SSBTe5i7qi+aFQx7iZr/4f
	KZsR04EIv9PbV9ViLu4oBOsyyKkq87tunwps0EMbT8letbAA6xTCX9+VpHLtx6N4
X-Gm-Gg: AZFdTZcffI+JIuRbfq2P6QbUBtfCyEsbKsyw6BBjDLgDbCTW/BUD/8nbyniwARRHhjq
	yr7w31o9q4xRLGIy/p6jkhmXJlk0l/zUzb+onDcwlxg0X4EoVE8rXpajR5dKvr7v4mRgvrgnbuH
	GPAn5aYEWRlrVHq61UdE8W3wnAnrOfVx2whwaNLz4RKWOOu3k1xeMsTcksWzNOJ+jYCaC6gR5SB
	KvGfFAJCcoAwOSCvXwkFghIA8xB1J3xSOJf2BmVsAW4mx7ZkE66GgR55/dkvl1aMJkIk0mTdO7Y
	JZjO7joNElr0IyAGJpeBG707DZH99Y2JcoioAoaWHqVVKUBpQaH5NVlor1beddmvyG+n50SRyD8
	d9rXxu8XWRdwhZDN05agCuKhToDQD4hs7zhMuKr2OYSv4YGT+s4CTaOyvnQtsd8MaGttRauT2SE
	RJrBojEK00yVA+FfflaUTbjTychdri4JIsL21q3kJ4WZ0HzSKnA153Or7pm0ZAY5yRmeFSNZtdp
	5KD7mZ633YjPgEZweJYRUx+afncTVBb7T7jg4U5Al+F4ZtBrrQfjljRgABNZM6Y7EXd+ik8Ny5j
	IjYVszzZ16hBygvG5VLfR025nrOHHYvJvo/5whkQ92a14RnRv8BTPK+s4ttwXnXCF9ejBP1g8jZ
	itj6egLWJaPY9PVX8LaRAs+Gxv1n6pJFUZzxqzNNIog==
X-Received: by 2002:a05:690c:6893:b0:8b3:2b8:856 with SMTP id 00721157ae682-8b777982cacmr19445427b3.68.1797211719856;
        Sun, 13 Dec 2026 17:28:39 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b844537sm18350717b3.31.2026.12.13.17.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:28:39 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Sun, 13 Dec 2026 20:28:34 -0500
Subject: [PATCH v2 1/2] alpha: marvel: clear the console CPU rendezvous
 flag
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-marvel-pal-rendezvous-fix-v2-1-3d848b6ea719@gmail.com>
References: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com>
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>, linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4140; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ODjYii0WZ2gSJ7/3IL+yehsEDfbMFr0zw8ZKHk0w6kg=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLl3Zx+PfK786TUaXLreu/fy7ZFh6VGBV3Q9fdX5pr9x
 Wum/vN9HR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHNNdyrD//AV73TW/3
 +UEJDy/8hc+cv/9oXPCJvu+cGiLGKO9jfDdckM/2scTml/sdC5tyrfJa7sYNaiaRtybaeyurfMO
 mCy0FLZnh0A
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The SRM console leaves a CPU rendezvous flag set in its shared area at
physical 0x140 when it boots the OS. While it is set, the UNIX PALcode's
interval timer handler checks it every 128 ticks: the primary CPU (the
one named at physical 0x100) sends RBOX_INT<23> to the other CPUs in the
console's bitmap, and every other CPU acknowledges RBOX_INT<23> and then
spins in PALcode until RBOX_INT<22> (HALT) or <23> is set again.

So a secondary CPU stops at an arbitrary instruction on its own 128th
tick, until the primary's 128th tick releases it. On an ES47 the two
ticks are about 1 ms apart, once every 129 ms. If the primary is
meanwhile spinning with interrupts disabled on something the parked CPU
holds, it never takes that tick and both CPUs hang for good. The parked
CPU ignores the CMM's HALT, no machine check is logged, and the CMM
eventually reports "EV7 n ... needs to be reset". A parent reaping
CLONE_VM children with wait4() on both CPUs of an ES47 reliably gets
there: one CPU parks inside wait4's tasklist_lock read section while the
other spins in write_lock_irq(&tasklist_lock) from release_task(),
exit_notify() or copy_process().

The console's show_version() sets the flag during power-on
initialization to

	!!(vg_controllers || mc_controllers || datafire_found)

that is, when it found a graphics controller, a Memory Channel adapter
or a Digi DataFire SYNC 2000 card (PCI IDs 114f:0021 and 114f:0022).
There is no test of the OS type, and machines without one of those
devices never have the flag set. The ES47 used here has a Radeon 7500 on
AGP (1002:5157, subsystem 1002:013a), which the console's probe table
counts in vg_controllers.

Clear the flag from marvel_init_arch(), before the interval timer
starts. No CPU can be parked yet, so there is nothing to release. Only
SMP kernels need it.

The console computes the flag only during power-on initialization, so
once it has been cleared, halting to SRM and booting again starts both
CPUs with it still clear.

With the flag cleared this way, an ES47 ran the workload above for 30
minutes on both CPUs. Without it, the same machine hangs within about
30 seconds, and writing 1 back to 0x140 on a running machine wedges it
again.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/alpha/kernel/core_marvel.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_marvel.c
index d2e1e45cdf1e..f534de843bb6 100644
--- a/arch/alpha/kernel/core_marvel.c
+++ b/arch/alpha/kernel/core_marvel.c
@@ -444,11 +444,46 @@ marvel_specify_io7(char *str)
 }
 __setup("io7=", marvel_specify_io7);
 
+/*
+ * The console leaves a CPU rendezvous flag at offset 0x140 in its shared
+ * area. While it is set, the PALcode parks every secondary CPU at an
+ * arbitrary instruction on its 128th interval-timer tick, until the primary's
+ * own 128th tick. Clear it before the timer starts, when no CPU can be parked
+ * yet.
+ *
+ * The PALcode finds the area through a base address at offset 0x1a8 of its
+ * per-CPU scratch area, which Linux cannot read. The UNIX PALcode never
+ * writes that slot, so the console sets it. Console V7.3 on an ES47 sets it
+ * to 0, so the area starts at physical 0, and the other fields read there
+ * (the primary CPU ID at 0x100, the CPU bitmap offset at 0x130) agree.
+ */
+#define MARVEL_CONSOLE_RENDEZVOUS	0x140UL
+
+static void __init
+marvel_clear_console_rendezvous(void)
+{
+	unsigned long *flag = phys_to_virt(MARVEL_CONSOLE_RENDEZVOUS);
+	unsigned long old;
+
+	if (!IS_ENABLED(CONFIG_SMP))
+		return;
+
+	old = READ_ONCE(*flag);
+	if (!old)
+		return;
+
+	pr_info("marvel: clearing console CPU rendezvous flag (%lx)\n", old);
+	WRITE_ONCE(*flag, 0);
+	mb();	/* the store reaches memory before the timer starts */
+}
+
 void __init
 marvel_init_arch(void)
 {
 	struct io7 *io7;
 
+	marvel_clear_console_rendezvous();
+
 	/* With multiple PCI busses, we play with I/O as physical addrs.  */
 	ioport_resource.end = ~0UL;
 

-- 
2.56.1

