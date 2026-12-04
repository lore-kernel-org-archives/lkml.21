Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418324;
	b=XMcjqJHjrzrmegVWbgALBt2Ox1FkW/BSiyZgG4Ve2WWxIX2Uh89hhGuNov1Y57cLuJEK
	 oaagFgH6fuxmoIdvm6cFr/V72mHZ0pyLtKklRNw/3o8kkFDSEuvfZPgw8PklH7MnvHOAI
	 W0zDL5i8jh4ZMG/5xwEFdjK+68LLkyJmyrsW0g8UckhkOEY3mdnV5uDBW22zthwETbPSf
	 N+kIok3CUlLVT75bjv5FTErs3B7s7Q41eOii8BYDe9AfmtlTa/pV4GP1jBD3hnRpJG2kq
	 bZhY/S910ee/XmfQMoAkhLNPs+TVcKa9PaUrJuVYy/ymG9+7bf9Wbuh9aTrTtegTUfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=d5J5JZye12liJkiG82wwLoVHI1/UMIR3c4vQAYZit04=;
	b=H0/DuPuHzwOPdxupcF4u6ofurrdq/H6xOWdHozlkaQ5Lm40BCrJdAx+mQzAFUfGFCT9G
	 61/2dHqeuPoXFhwfDB2dINckUugwROpew6K09tMEWE4YdHysOFPGpXEiqrIWSQnlGMFLq
	 0hpOr9HiA32s/PDL2QDAMWDTwtcEOtitoTp5WR/Jp60FSnKZykPF0ZXF6sAvVxKSNQylR
	 K6D6s25HHoyFHecFe0vw7ToMoQartbEPDqZVuBxxvqh4mf8T3qv5ly43FgNuNuVDW9yP/
	 i5F/HFlKEOsCeVR6uR3ph/Zx1JHXyCqLOF1xfULbjGRbTJvO6yfBso5BSUKcY6yMZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ArxjVsxJ;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B668606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B668606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ArxjVsxJ
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a4654add56so9412955e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796418323; x=1797023123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d5J5JZye12liJkiG82wwLoVHI1/UMIR3c4vQAYZit04=;
        b=ArxjVsxJejJhNNhVXDnfzOVh0HRei0WRlN5l3Pbl0CJjeX88h8XKY9u5k23rCXpB14
         uv2SBRf5alCZaepZCs6NwtsyksnJiFrZm1cRUOwA8NJec5iRMHeegGyVEl76bGnoHfDD
         vSWqGkil0JrYUHi8ZQ74jrOmGekLTtrL3Tpnz4vnrxp8L0HAuIcaNIf2HKuWQaFBTKfo
         Nk0pUjqjsZY4EXLe6JYECauTqrRxaRg8ZSGgPiSdyNnYG/LUk55PfVU5OyhGmxxrN+5P
         S0lYT/fpo/gVhRMKJzcLHAzlh99eKCuYd1kuUpPN4pE+c8ZeYymE5X8b19tjPpPJIM1R
         Ynmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418323; x=1797023123;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d5J5JZye12liJkiG82wwLoVHI1/UMIR3c4vQAYZit04=;
        b=Bwv7n1KmEWFhO3BvE270dztrAcaqpwi1EQYOwOJZzOyePbrHPKMmP5QBYElLWqT7I8
         Q1NTJlrdh1aKSTOdSC1PaKDtIyput7OK8nmRvJYiCux2lCQk1LDWI6WekDIahMUlAkXS
         HCFJ+ID/QKJEx9W+AY0Tq6TX7JVO3oDEMpRDPiXW57SYGzmgi4lWvGdUdlSpmaTAQagX
         SAOjUcpoqesTYPjPPtynEZ54CVneFyGSMiIctn8qjP6rP9mM7brKv2ggGmz0+lqCpQme
         /BZEnKzce6T5NDuMtPdVINQ4MitLcez1GOeFNXr+ne4OBKyVAKQ0StLRzldyWPxhy6VX
         r6DQ==
X-Forwarded-Encrypted: i=1; AL+hErEv9x3rSuqH4TjYvaMuO7QFdp8yuXN49S8Q/85m4gF2QFXWdWv/P+yw/v15fcZjM5l6XX7Vy40fy8gGOZA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cLZi2H+dEqJ9iQI448VWJwmMxXOgnI1Ph/PVnz8RzTGwARMoB
	JFsHiiXmjcTdpxdFQBVwDWScLFrqx78G3+8qoTIYETnPBFhQc7BHm94DSVG1Xl1UKNV461OZjH1
	uAw==
X-Received: from wmbb13.prod.google.com ([2002:a05:600c:588d:b0:4bb:e308:d8de])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:8b5c:b0:4a1:7e77:c382
 with SMTP id 5b1f17b1804b1-4bbeb8bd7c1mr57533665e9.5.1796418322597; Fri, 04
 Dec 2026 13:05:22 -0800 (PST)
Date: Fri, 04 Dec 2026 22:05:14 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAkrE2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3dySVN2MxKKU1DzdnJR0XdNESzNzk2RjizQTcyWgpoKi1LTMCrC B0bG1tQDfo/PrYAAAAA==
X-Change-Id: 20261204-mte-harden-ldg-5a9674c38f47
X-Mailer: b4 0.14.3
Message-ID: <20261204-mte-harden-ldg-v1-1-a0a5d0360f6f@google.com>
Subject: [PATCH] arm64: Harden MTE inline assembly helpers
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Currently, nothing prevents the compiler from treating LDG as a pure
function of its input and reordering it w.r.t. memory accesses. For
example, it could treat a LDG-STG-LDG sequence to the same address as
LDG-LDG-STG and CSE it into LDG-STG (or similarly STG-LDG)!

We could fix this with the "memory" clobber but that would signal to the
compiler that LDG might alter values in memory, forcing unnecessary data
reloads across it. Similarly, 'volatile' would prevent the compiler from
folding successive LDGs to the same address, which should be sound.

Instead, indicate that the operand is a memory address ("Q"), which has
the same ordering requirements w.r.t. memory accesses without discarding
already-loaded values. Ideally, we'd want to be able to indicate to the
compiler that LDG supports an immediate offset but there's no way to do
that as "m" requires the instruction to support all the modes of LDR.

Similarly, use 'volatile' on IRG to indicate that it has architectural
side effects (PRNG engine) such that successive IRGs wouldn't be folded.

Fixes: 2cb34276427a ("arm64: kasan: simplify and inline MTE functions")
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-kasan.h | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/mte-kasan.h b/arch/arm64/include/asm/mt=
e-kasan.h
index de910f1c19e1..3bca8455ff90 100644
--- a/arch/arm64/include/asm/mte-kasan.h
+++ b/arch/arm64/include/asm/mte-kasan.h
@@ -100,8 +100,9 @@ static inline u8 mte_get_ptr_tag(void *ptr)
 /* Get allocation tag for the address. */
 static inline u8 mte_get_mem_tag(void *addr)
 {
-	asm(__MTE_PREAMBLE "ldg %0, [%0]"
-		: "+r" (addr));
+	asm(__MTE_PREAMBLE "ldg %0, %1"
+		: "+r" (addr)
+		: "Q" (*(const u8 *)addr));
=20
 	return mte_get_ptr_tag(addr);
 }
@@ -111,8 +112,8 @@ static inline u8 mte_get_random_tag(void)
 {
 	void *addr;
=20
-	asm(__MTE_PREAMBLE "irg %0, %0"
-		: "=3Dr" (addr));
+	asm volatile(__MTE_PREAMBLE "irg %0, %0"
+		     : "=3Dr" (addr));
=20
 	return mte_get_ptr_tag(addr);
 }

---
base-commit: ca56f6d71fa68eee3fe05ba7fc1109d0ae994435
change-id: 20261204-mte-harden-ldg-5a9674c38f47

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

