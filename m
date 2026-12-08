Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696092;
	b=pmi9Gg2f2pEq58ywhwTs+6nrNwTPuTkQANOVN795uxQij7sbUhuZ2V3FZbjdomofopmA
	 4qO9B93lJobI1H+ifZhtQ00ZOHu6ABuJEz/YeNaklQtIuhU2qxG4aMEj4mPgRW2pU/fMR
	 zY3FIdNxG8FfRajTkWZRvLLK7dZwr/ADSVFHj1HILCmSLT0KttUve4eRoubQAgorZ8vp5
	 gog0ppPh0dT6WWSDRyp2rGA/ZlDVNFYo2rv5WQuCtko4jEA54L4QVZAX9gNKmpgapFDhU
	 onVERQKes8BSW9ayYorAgo4EFm5D2R4eak5nNHoz206uLzQOeXiZz/UYmWFz4VtYjiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LeuDlqUSOxgZwz+XK4AK4VeVvqMgCEUWqjBc2zF5q6o=;
	b=nEthFu8x5w/85Wa2m1pfwbgVb7MuXHoyDW0RoP1SAhzRib/XqeLeC9ir/Svqf19E0Xe0
	 2FKZRW9j8Kl5/BGdCOvXgRGn0Nno4din2e5iQKn0G/t4pGf5sB8r4w44drjsep1MEU13j
	 rPNRWv5gmqgpO8NxBKq6JWdGWMp5CbGnrIL23BANWGfu1lWmLZqc3wubVqUKtVe3a9KFK
	 +W1AEkBRo7WhJd635zl1Z2NxPx4isUZdqFrvP85UhIMi9VAgl4UU3wL840uL9Gz1nV5Cd
	 vMIySqo5kwhHPn36H3TJlxwm77QGBc+o3XyUgcGQQbhh4SoepsPZ9GK+Z8aqLEZ84nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8w8gQ9e;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A351C606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A351C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8w8gQ9e
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d6981c67so2174837b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696091; x=1797300891; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LeuDlqUSOxgZwz+XK4AK4VeVvqMgCEUWqjBc2zF5q6o=;
        b=e8w8gQ9eCSyo/bcEWGZIqtGxfeIMtwEwSRSjj5UCir/p8w7rfAmmwy6h/R9HOYoHkB
         V6iMQRRNuVtILxuIKLIdrerbWuIvoiL8kt9dzEa/6CJqhwEyy9iqStLAJCi3fsTAnscc
         4BpJ4NiqNLtGDZZu7XhfDEAehPWhYQykC2P2iN1VjTrXAvUXsvCBnhZIhqb3KZf62XVI
         aZcN52z4v0CkVx5x0ERL55kmjcfErfq7htYotYntEpXadoaEr0EOisj8P5SOk9klr+3x
         ui6Pc8oQn06JxJiEbCxSXzSUYexhcrxY4MS74r/P71V/7lIAjAJVHBgwJcoM24Ee9bNL
         m6Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696091; x=1797300891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LeuDlqUSOxgZwz+XK4AK4VeVvqMgCEUWqjBc2zF5q6o=;
        b=Zag+cm1KkBG4TMfO8xHaGwkoKHRBzT77NSGsr8qoq24stRHC09ngFiOqMcOk5DJJ+f
         gbvm0l4IOKMKi1WFRZYoGUfTXA8D3xkTiwZ3WBw1QqVY0ieYz/NNtncDUw3tc9uf5LOL
         1SdY//MMtkCeiRRp5KZAJW81LubeqLLbub/tpzAELMsIDO+FGilnM2yUlaCFse+le0t6
         qerPzZMGSj8CUICXP788OSIrACJmMs1OHHrWAsVgaVai9CXC/HGdH2VKZ2gLhjVmKkSs
         bJoEVrA+JeX94kloZhrSn4fWBOxhFntcRoeyJJ2P+rPD7M39AA0Nu+3GWA2QPAuDbjI+
         u/vQ==
X-Forwarded-Encrypted: i=1; AL+hErHHCWowvyGZwk9npWfLL1qOLaqbcdXNSi18u/F0tUerlflqXnrbMq/eI+D/7CQpGuldny8xs74GPwt50vs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8bbiEklqKtIOFcMgaky6BtHM6Mi+R5Sb53Szt4qa0fAoX+fU5
	bMsCcGJJYQ7qVr7iJZEfSckxVLRhg4gh7heau53FPX97CSpUyJLUIXCW
X-Gm-Gg: AZFdTZduTqSXa9/W7OWt/fRvRffHPZIWungCNobySFNBis9kajDHQuf94L7lzTafSm6
	hVtglkteZP0tSW9t+fx1yiryfn6oenLy+bhFLTAl0FEIo3lvdqEOc0d9uqE+D/N+OHgAfluScSB
	lFizlBOHBtAyI8R5yq9ezHUN3SGZOA4PmFKbCGQ/jTwCGO9xgBaCp9JuzNeXwQHwN7j7b1yBeBe
	H6ir1iouCY2YZ/BTg8PEN0pcmHdj288kZewUaR2sh75jxo9jfGHWimadkjaMz2RLjMrIPd9Dx64
	fOAMNFPT0rwlU54pRxWoCFM+uZheBlhRgdBnk3uOT4Yi4ktYbs5CiNmTSrqCy609D3R0CZB/acs
	xxvf8iA04iQ+d0Cu1yGl50gt51RSbDk/VE0ydxUaJqNKTiuO7XI0LS8zhgUK+DL4gaDYMMxmHZx
	+B0jG7+IpI0yg3k+m3KstPNhCzGdCbrOyHEN6DiBGbTDLHjiAAH8d47NT6tktxiN0So2a/RttFa
	IF5PtCf2j1us1mETawU2uBe9MkPFc88187NKI/BQ/Q9B0/Bvvjml6T6ZL4C9sUdHPJXnMxY0vB/
	eRMk42sn9fVlHDQdmMH9aV7xY1jc6n9SP4Fv8KgeMdVZVjoYGj/B09yzKEp7ai/3hPEJ5iHKuq6
	QFs8viTTOk3CVKzwKS+Hgq9AE5V/5OU3cEppgL3o9Pg==
X-Received: by 2002:a05:690c:3512:b0:8b5:ef1a:93b5 with SMTP id 00721157ae682-8b660662908mr59537567b3.13.1796696090541;
        Mon, 07 Dec 2026 18:14:50 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e10441sm55103647b3.42.2026.12.07.18.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:14:49 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 07 Dec 2026 21:14:44 -0500
Subject: [PATCH v2 2/3] alpha: Use rpcc when WTINT is configured but not
 implemented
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
Message-Id: <20261207-alpha-rpcc-smp-v2-2-12c3c524cf34@gmail.com>
References: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
In-Reply-To: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>, Matt Turner <mattst88@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4868; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=6VfdPEtwovy3GfxHHhx7ERvpQarM9h5LRqDTHW/8UN4=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFM4S12tS8XMO/vJaa/+5Uv5530EoWq7bzXT2FnzfZT
 U1tFc/r+MjCIMbFMFNMkSVuvSLLrLYdS31OS/+CmcPKBDJEWqSBAQhYGPhyE/NKjXSM9Ey1DfUM
 gQwdo3iInB6DRmZxcWlqkW5aQZFDXn5JYklmfl6xXn5Bal5BeoFeWmZaSUZGflFxKtAIvbzUElN
 XRzcjQwMTS0cLMycLR1MTZ2cnQyc3R0dnVycjS3MTA2dLRxNXS3MGLk4BmGsiWBkZblRPe+N6TX
 eX0t2ZRrfmnT7+1/TepTfP5UOPKM4//OGj2m9Ghil2t1//WbHi8g4Gz56dKyy1vrO72ii9v1gyi
 0Mg+L+zPAMA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

With CONFIG_ALPHA_WTINT, which most SMP configurations enable, the
rpcc clocksource is compiled out: CALL_PAL WTINT may slow or stop the
cycle counter while the CPU waits for an interrupt. But not every PALcode
implements WTINT. Where it does not, the call raises an OPCDEC fault
and handle_entIF() patches it into a no-op, so the counter keeps running
and the kernel is left on the jiffies clocksource for no reason.

The Tru64 PALcode in the Marvel (ES47, GS1280) firmware is one of
these: its WTINT entry is the same stub as its unassigned CALL_PAL
functions, and on an ES47 the call traps.

Always build the rpcc clocksource and record in handle_entIF() that WTINT
had to be emulated. Register the clocksource from a device_initcall()
instead of time_init(), which runs with interrupts disabled, and before
that call WTINT once with interrupts enabled: where it is implemented
it returns at the next interrupt, and where it is not, the emulation
says so.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/alpha/kernel/proto.h |  1 +
 arch/alpha/kernel/time.c  | 40 ++++++++++++++++++++++++++++++++--------
 arch/alpha/kernel/traps.c |  4 ++++
 3 files changed, 37 insertions(+), 8 deletions(-)

diff --git a/arch/alpha/kernel/proto.h b/arch/alpha/kernel/proto.h
index dc4ae0e0ed05..28150670bb83 100644
--- a/arch/alpha/kernel/proto.h
+++ b/arch/alpha/kernel/proto.h
@@ -189,6 +189,7 @@ extern void do_entDbg(struct pt_regs *);
 struct allregs;
 extern void do_entUna(void *, unsigned long, unsigned long, struct allregs *);
 extern void do_entUnaUser(void __user *, unsigned long, unsigned long, struct pt_regs *);
+extern bool alpha_wtint_missing;
 
 /* irq_alpha.c */
 extern void notrace lockdep_on_restore(unsigned long ps, unsigned long ip);
diff --git a/arch/alpha/kernel/time.c b/arch/alpha/kernel/time.c
index 4d01c392ab14..7a5aa0ce5ac5 100644
--- a/arch/alpha/kernel/time.c
+++ b/arch/alpha/kernel/time.c
@@ -246,7 +246,6 @@ common_init_rtc(void)
 }
 
 
-#ifndef CONFIG_ALPHA_WTINT
 /*
  * The RPCC as a clocksource primitive.
  *
@@ -258,7 +257,7 @@ common_init_rtc(void)
  *
  * When using the WTINT PALcall, the RPCC may shift to a lower frequency,
  * or stop altogether, while waiting for the interrupt.  Therefore we cannot
- * use this method when WTINT is in use.
+ * use this method when the PALcode implements WTINT.
  */
 
 static u64 read_rpcc(struct clocksource *cs)
@@ -273,7 +272,8 @@ static struct clocksource clocksource_rpcc = {
 	.mask                   = CLOCKSOURCE_MASK(32),
 	.flags                  = CLOCK_SOURCE_IS_CONTINUOUS
 };
-#endif /* ALPHA_WTINT */
+
+static unsigned long rpcc_freq __initdata;
 
 
 /* Validate a computed cycle counter result against the known bounds for
@@ -434,17 +434,41 @@ time_init(void)
 		       "and unable to estimate a proper value!\n");
 	}
 
-	/* See above for restrictions on using clocksource_rpcc.  */
-#ifndef CONFIG_ALPHA_WTINT
-	if (hwrpb->nr_processors == 1)
-		clocksource_register_hz(&clocksource_rpcc, cycle_freq);
-#endif
+	/* Registered by init_rpcc_clocksource().  */
+	rpcc_freq = cycle_freq;
 
 	/* Startup the timer source. */
 	alpha_mv.init_rtc();
 	init_rtc_clockevent();
 }
 
+/*
+ * Registered from an initcall rather than time_init(), which runs with
+ * interrupts disabled, too early to probe for WTINT.
+ */
+static int __init init_rpcc_clocksource(void)
+{
+	/* QEMU uses qemu_cs; time_init() leaves rpcc_freq unset.  */
+	if (alpha_using_qemu)
+		return 0;
+
+	/* See above for restrictions on using clocksource_rpcc.  */
+	if (hwrpb->nr_processors != 1)
+		return 0;
+
+	if (IS_ENABLED(CONFIG_ALPHA_WTINT)) {
+		/* Returns at the next interrupt, or traps if unimplemented. */
+		wtint(0);
+		if (!alpha_wtint_missing)
+			return 0;
+	}
+
+	clocksource_register_hz(&clocksource_rpcc, rpcc_freq);
+
+	return 0;
+}
+device_initcall(init_rpcc_clocksource);
+
 /* Initialize the clock_event_device for secondary cpus.  */
 #ifdef CONFIG_SMP
 void __init
diff --git a/arch/alpha/kernel/traps.c b/arch/alpha/kernel/traps.c
index e2d37585cf1d..fbf2784b680d 100644
--- a/arch/alpha/kernel/traps.c
+++ b/arch/alpha/kernel/traps.c
@@ -218,6 +218,9 @@ do_entArith(unsigned long summary, unsigned long write_mask,
 /* What handle_entIF() overwrites an unimplemented CALL_PAL WTINT with. */
 #define WTINT_EMULATED	0x47e01400	/* mov 0,$0 */
 
+/* Set once handle_entIF() has had to emulate CALL_PAL WTINT. */
+bool alpha_wtint_missing;
+
 static void
 handle_entIF(unsigned long type, struct pt_regs *regs)
 {
@@ -250,6 +253,7 @@ handle_entIF(unsigned long type, struct pt_regs *regs)
 					WRITE_ONCE(*pinsn, WTINT_EMULATED);
 				imb();
 				regs->r0 = 0;
+				alpha_wtint_missing = true;
 				return;
 			}
 		}

-- 
2.56.1

