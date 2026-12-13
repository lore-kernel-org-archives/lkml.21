Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188557;
	b=zZtKRPHhC74PE40hei1M2V1MbfhqOM7QlHIwVt0a1Wf/MowwOLB+wBIgHCGONgiIfvKL
	 mnTJKm75u2TpDxfvVIh18j2pV9tWHC0cnBsZpAmDVyT7MxYmkYhjLKNC6bNDz1uYfpXPk
	 /7b9q3En6P2blw1LMhoKBBGnzLpyrmD/6Bc1wyo92iYq5b/juEqHKV+BHt+r+r/xzhDF8
	 F6CZJCbO6ApxjfperBpk8BfziYsoUQ8oQKLOamByxpSwdWGEv3aev37F4Uc2Z+fggkO+C
	 c4WgCO0G3754T7iFK46QjVgnvGkbuf7nnAtS36cjqBy9UH6jCNCHR2S1D1MmYbeKDrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nQzd5PoetLAgbiITTWnsT0KsBvmOwHPvdeQDFBSm49Q=;
	b=M9PNagJtE0k0hL/J8bvJIyjJE1q3R4TKUPWcLdYcFDFDxHUHQyF2CKJgDMpRO4tAw0Zc
	 1LAeYPwDLeD72bfRounSie0LxSIqJqNz52nra6vqSic7M5eWOKyJ9bb+NDl0KQAvrW8Xo
	 KGBBslDgk7U4//3AIfs6qd++4EBhuvMDpiXlKA0osXKpORPULuaMVei2Mk4F2DmTcSITQ
	 2eESmOJtWBwQrh0S31D4x9z0S5y1w1LJOBsbksNmomYe6/uRl/xtXUXhwYYGyaLM55Cb5
	 I7OaO8TBt3OCyBgCIsxPI1dwSVscOI54sU5rBgTb9T/80hAG+BigBsHwckev2+079Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fbr6611k;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C788606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C788606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fbr6611k
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b3402105b9so17543027b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188556; x=1797793356; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nQzd5PoetLAgbiITTWnsT0KsBvmOwHPvdeQDFBSm49Q=;
        b=Fbr6611kcLVW6wHJGyyfh4xY5NcoTzHiRaBD0SlLUy6/Vt0FY5tZPmFezHRA+r4Llt
         wVBf5jQfHM2uwpUPikHK5pxYRHOK/vQPBv3u8PaDPJBXr8tx06p6KJDEDm09+PEIWfnW
         tpPOvpHQ3IAOuIhAkU+K+WSX+AkQiMxQ4Nj84SQ2/48C/SbsDtofKbwfgnG2P4EGPkxh
         rmXQvTkwE8WhLKveCIFHpDVFqOhIevliVlnFVA5BszlDuRK3WztnaTIWkFQBd6oATzIB
         NG1flAjO3gsilmPYfvKp5KnU4MVAkdTCMLYhgorm2fSvrynKoBT+7Q8VVwP4go/+HZH0
         oeCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188556; x=1797793356;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nQzd5PoetLAgbiITTWnsT0KsBvmOwHPvdeQDFBSm49Q=;
        b=1FTCTmtzMcbpZjVG1jHAOVIYgg2pm9RpJUNm3j6rqknZ1Rt3uRvPJ0yiCgu4CikE0V
         tcXdBiEqBS7ioly2pnY140RKhuYXbhqQEvL9SPxRg4P0lVDvcMliOuUgEpIyFwukSm8K
         +DiHDE5XT7lLsSGXfWQ9Z5AEE2zfxvEkv+UNa6Kgk1JVonIZJfvgHnCwW+zIS4+RyAEe
         B86DDtlU6abQdgOOs3DPnVK1NHnOpsqjiEbO6sukhcImqkQis/f5R2U78/9AkOxw9QwL
         T8rjXtGb+Rm4Q7RqkhgeHw1ycrtA86A8aO/CL4SSOa5tcl7OfVMf8XqN1x/Ydw1Gn5ax
         vOMA==
X-Forwarded-Encrypted: i=1; AL+hErEXT2kql4A2hnl77kBBsG8RkFKLY6DDK9ODBkglfs68uyqC+FJPSLW5Y8gcVs5Hfl+NJJz/BtQ6PszajLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG22Y+QlraEgNhAY1bzQoAN0jug80YNOT91h7xs2SgyzVkVlaDk
	ycXZBIM6GeatUTKgApeMrcQ3uIKexNEO+jmMOfTNYzPaNOD9iwYEIxQo
X-Gm-Gg: AZFdTZedtuymGER8IhW8uS/t7zSUdNBT2j8dYTA5YKKcFef9tz7Rr7vpQ0SMmkBAZrk
	CZS0mxHl2KVrM018/FTFQHVi5p6NhhTTGb3S9/tR8bdXS/EupmpZGDHLBqKGd3heooM/KmdczCN
	oDzP/uLmciLMx6BX6Yq0Jn6IQYmBljB1qcoJa/e6lg4hD5cMYTd7JWoLVJW0g0QfuvFgw2acRJH
	/NxOq4g1utjzLLh7shCb5kOkzMKaj9cj6R0wrMFuAceYuLxgtoOz3aHH/qViUTa99d1uDvjMRvG
	u5WExuxBfJbJ+FFM8g+TgyjPAcQaLfrLyR6HZPGj+dd+4mFmn0dz4Fah3yRU0PRcJ1I5nOFWVXV
	thZwnIE4gnZDo8j7gpG+xpRPuZcJS1Isf6Ca0UhmQR1RkHoa6JCb7am/i5PpnTjYRXMLUn3IDfR
	6RR0t1x2128ser7ECHMDmLqlWSzXs1+ka+HXbzW4YHeHCUb+9bdfYqcHm6jVaRe4HVOhBWCqblI
	2U32GgNlVAYLb3uUH7EXOWVrwU+H85AjY3k/GutvB1YXBbPXBWwhg4lzhhVYHRAv+crLFipfaZ1
	fZ5Xjfp1howSc1fJS3w7SlNEi/g8Fvu7u3h1o37ImF/74qI0JDbIdA6eHlkHeN0VC4yY2phiFGu
	hifypgndDFI00Lwd6rlGgNEm+aThXMMdz4yJ5n7gD1ttAQh0cUy3oCddwl/MTL/g=
X-Received: by 2002:a05:690c:6b01:b0:8b4:c2c4:1422 with SMTP id 00721157ae682-8b7775d83a0mr12220737b3.70.1797188555813;
        Sun, 13 Dec 2026 11:02:35 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b821ee3sm15123057b3.21.2026.12.13.11.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:02:34 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Sun, 13 Dec 2026 14:02:32 -0500
Subject: [PATCH 1/2] alpha: marvel: clear the console CPU rendezvous flag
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
Message-Id: <20261213-marvel-pal-rendezvous-fix-v1-1-7e27a2c183f5@gmail.com>
References: <20261213-marvel-pal-rendezvous-fix-v1-0-7e27a2c183f5@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v1-0-7e27a2c183f5@gmail.com>
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3724; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=kn9O977jrUBCTH8IO+k+bbbTSUIY816Iut1lIFwGKfg=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLlXp8IdrCTELw9b+4B6Qvy0w70/t7D2JjZfF5OeEak2
 OXjdwJ1Oz6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOaaPycY/vBMWPFbSu
 T3saNH5Fu7S8Pk/5YLpKWX2MeHpcflvptsO5GR4Y2qS2le5tsl3pOvt374aiJ6a/8X2Q8qXfOjX
 qv47t95gwsA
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
 arch/alpha/kernel/core_marvel.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_marvel.c
index d2e1e45cdf1e..809e12704bf2 100644
--- a/arch/alpha/kernel/core_marvel.c
+++ b/arch/alpha/kernel/core_marvel.c
@@ -444,11 +444,39 @@ marvel_specify_io7(char *str)
 }
 __setup("io7=", marvel_specify_io7);
 
+/*
+ * The console leaves a CPU rendezvous flag in its shared area. While it is
+ * set, the PALcode parks every secondary CPU at an arbitrary instruction on
+ * its 128th interval-timer tick, until the primary's own 128th tick. Clear it
+ * before the timer starts, when no CPU can be parked yet.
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

