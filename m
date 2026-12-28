Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446302;
	b=fO/G3wSEP5Je8nKt+2J5JsPgqbYMDp9wEH/bRyyC3ixqTAahJk1djVAM5jN4jHkiE1YT
	 xKbejLhF57fzc3A8W90z9OzfXxnBYkRrCdMGnQV8/xMhnkyQ5XUgwaHgiYCD+k7jeC5a4
	 HJbfRGsC6H+R5Vh5eRaMdOfwrkmB9xoa3we4KNAL0u9c5lCuMWXSp0cuXeB5cbI4wzsqs
	 sDyvlGhxcH3nDhKPl/eGP2Ge8ZCAL41tFevxW0ZEtYBCpWrj2pQj/zwOab1EcAoWuRZ1F
	 wIBPIYE/1SRgcEObuyNjtW14mYaqbZvCISfaGIpppy4Eg9qz4AaWatzn1SmIUCa9aLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
	b=ESKjtgrG2NsSRDY80H9zemhdx+8TsRe4YCVZRCAt51pGWHsZPYuWDsQvlJKgqfFMgJBz
	 p3aD67PQpSHq5qfu6G9TBqLsFFOr3zOVeXbnJns8eDs634b9wjC2TjNkuDuelLgm9vFgU
	 IO+i+Lz660UtPwcHorX8noRSZ1JH8vpDjK+kO1gRGXJ7V1EulES62Bo6RhtemWta1ekrH
	 LTjDq7nTGX+mwyK5MpHkzCqKgV13pV/hXPIjLJ8UOOTGyjvsFNuLhP+8eBd7H0n8jhxbE
	 l6Ei+WUTs97lx7dfYV0gREpvUnAIy/q+VceIxtta1qCAjUJF4ygCi2JZwCvpfYP0tbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoc70qaC;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FC3606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoc70qaC
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1540b4945so1179606f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446300; x=1799051100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
        b=zoc70qaCikLH115f5jxPT5i3kT6lOUpQpha6bqqvmqgLcQD079dRdw4k5AJ+Rv8EoT
         3Gbhi0if3RewaF3+v9YQ0lud7zNxn6cZSezaNsP+k4pRUFHlJG8Zl3sUIGHKeDoYPXsB
         3gCX5XxSNVOBTy27itbpN/yHl7gOP9ZpdfV/YkU6iEFpU4JYYUBF0rjmJnuxu1WpyxeV
         NmOoUxtC+TEi07OIBv0JIaih8WdkhJQfADdpmwd5SO0/8zqYZd73j+Izuk2mjqFbJVLK
         lcJ6p+RUae+tJaVAcU5wZWPwCzw5QpSUbDWiNSkAE+d/RYPMgEQ9wgnkl0wnN/cpNF95
         rJBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446300; x=1799051100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
        b=M70W13PI6m99pb038lIOno41gQi+loKJYAJaRWHwzsXOBLHdVkghu2geF86XYTUkBZ
         M9Ma1w2aI+mQHX06Yf1DDITvrSGLW1cQi44BA2Wvbwh6bahrBt9tW9Wo2uNQPMM0Np5Z
         EMgKnN96J9Yn0OO1rzV6Gr1cnVmPsodSgAyn14R2VOXdwmXrtiw7S+CugIhsiH0CoW8+
         fvi8sQrLtrlcFIxZOKxylG2npHwjx7IR+5zzRdsGMWvSGs/jvwuESQtfdsTN4qYiNK5J
         msou1S/HZI2GUoU4/GVLhnZo3S5CBd8XioS40I7A39/SGoYhHmwe+ZL134W+56wsKwqk
         0dOw==
X-Forwarded-Encrypted: i=1; AL+hErGICwKWsk9crFrnooEuZTT+xyXz0/C50MsTLoj6Rq33COCTOhnN+esRXY5wb+m5qVUEbykb+fyuRe0rOi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxtG3uYt7CLeArfk1cWa6bnc9/Fnb2cmNNM0QtcqUUIQOR9g8t
	s+M/t1Kj7h1M0Aa2Bek/E4gQxcJg3SHayQoRE1bK1DmFUpi0kQoxEXFb
X-Gm-Gg: AZFdTZdo6bJUEaSdFOTdl6mQVGaZt5AEQCdQuUFTTjsXWqChH2I+gMtAG22gcMoATk6
	y0nrXXl5NB0TRX0994irQ1FYV4BsKwtnCuwYpkOwifdtVyWE3LX/1Nk6XmCsLelqku0xq32SsY6
	KPiPScLiWZzzO+kOkXwfcfdXDZK13M9KJE7E+NVXo10Njw75HqwJVMESpU8qaD+Z3Qo4aFD9deI
	9vBSeTkkApxZ2pZBPIgHar0BMqBvJk9IxevFgCZmUQPKJwPsLDNHCvidfCc64TsQ9mHp2s092Hz
	EKiFDFO4rbiimUiAykdxpHkj+TlO4+BCl81cfB67A/+EmFzF2+kcoii4kSrmXJsK1ng5EKEP+be
	gEP+QDX5AhsBStpxVommZoUX1VKrTWLbiynt2zT90F+Yc6uFQnj0RuMkDoJlMoFXyDkHQvEmpjo
	tDXgx1gOTjUz84KESNDtGaaz7OTL9EzcRdXaosJFV/ytU/uEE+3sO7aoLmz5ecBxe9NeVng7MRP
	ZQJXqAlBLyoNNCPo6kxuzPyWXYq0yjIZ+2Wx9UgvhTldbqQ9hSrVdVNN7vEMcoE+gmEBfTnVpSo
	ya7w4mXIFO1cYU8oPhXYc6jc4wfhstThotEhjThIyfmzrdZhvRZjDXcm+VpdfeUaqkozNcnkieb
	/pFE2eHsm/tszekz3v+h44I9wqcsGUxRaaY0XePABelo3WxCy5ttnMIo6u8GRpTHN5vB4LUwHwi
	vHGPyQAok8h5fLTYL87VRnjy3gEiMJcuHPpnQtrmRtzudMB7uEc4CSayE++CykegOIeb2WlgKQb
	w==
X-Received: by 2002:a05:6000:4387:b0:4f1:6ddc:e1dd with SMTP id ffacd0b85a97d-4f16ddce514mr1362119f8f.11.1798446299885;
        Mon, 28 Dec 2026 00:24:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm35518575f8f.52.2026.12.28.00.24.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:24:59 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Paul Burton <paulburton@kernel.org>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: atomic: Fix the type of the result in atomic64_fetch_*()
Date: Mon, 28 Dec 2026 09:24:58 +0100
Message-ID: <20261228082458.97820-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ATOMIC_FETCH_OP() creates the 64-bit functions too, but it always keeps
the old value in an int. Clang sign extends it with a sll instruction,
so the upper 32 bits are lost. GCC 14 returns the whole register, but it
assumes that the value fits into an int and optimizes the callers based
on that.

A 64-bit kernel built with either of them hits a BUG during boot when
CONFIG_ATOMIC64_SELFTEST is enabled. With Clang, the BPF interpreter
also returns wrong values for 64-bit atomics with BPF_FETCH, and
test_bpf fails.

Use the type from the parameter of the macro, as the other macros do.

Fixes: a38ee6bb14a4 ("MIPS: atomic: Use one macro to generate 32b & 64b functions")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/mips/include/asm/atomic.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/include/asm/atomic.h b/arch/mips/include/asm/atomic.h
index ba188e77768b..9b246de2e2df 100644
--- a/arch/mips/include/asm/atomic.h
+++ b/arch/mips/include/asm/atomic.h
@@ -106,7 +106,7 @@ arch_##pfx##_##op##_return_relaxed(type i, pfx##_t * v)			\
 static __inline__ type							\
 arch_##pfx##_fetch_##op##_relaxed(type i, pfx##_t * v)			\
 {									\
-	int temp, result;						\
+	type temp, result;						\
 									\
 	if (!kernel_uses_llsc) {					\
 		unsigned long flags;					\
-- 
2.54.0 (Apple Git-157)

