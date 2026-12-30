Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617559;
	b=jZEzDgXLIpeVOz5R6xDu9PAvyeJXWhzpk7ZaY0XzV8guqlVp8HlzO7Fv1EFwRn6DeHlV
	 UAhGc09FHSDzgCwK94pjwzJcjOI0M8F2sM3PVBxFg0BLukEoskuPAguGTPtcwifboW4jx
	 uk9bbyTsL/+K6jEt/Z9ld3GfHWNEgeuSrk3SlpgfCZ+xuxtkt0yjwR/7Ky8QxPIRnP0A5
	 jjYi/kDJpfs0a5ls4dOVynDlDX6FLaNSnp8SiyKN7SFdB0GC2XEgyWu/8jY5BVdrxGpah
	 LsiF8fqvjnOzI8I+mBo4/lVZemuVJjOJCCMgFiCvm+BMsQE4M+JQflVWoF9PQzDn5WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tcTTEdm30AoUHmO5tDxvaBFFvRldcsyLjYxAsnaGuFE=;
	b=X+xaMWNE/nL06aqFEt4kMuieCaJ6baJBO7Fdn836wwbOwyby0hxqgCIrSN/cslNvW9G4
	 OM5dxGXJY2ujE8utSR4vfKToIVcFExevbmN+eDp7MNotQ+kKdLRYqJisyqKKVN6Zy6lYs
	 i7iggcm9cwQ9f9/2aEVUZruuZ4+YTqHEGzycHnEj9KJgSrDYc0fdi8+k0lCKSQ3LhduBG
	 o0hJqiTFI7ETTXmiQmAn9I02uVTKtZ3ZQh0Q7PSwLauztiyoVgVA/VM4Ylz8jrn3eNSIx
	 b5AjM1DqWS4iZfmf5w/jFI76zAeZeAi8zwEo9rbD5qlLuSfrR2N2ftF2EOzWoPpq3LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f+/aUl8S";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C0E606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C0E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+/aUl8S
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f154008758so3373252f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617557; x=1799222357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tcTTEdm30AoUHmO5tDxvaBFFvRldcsyLjYxAsnaGuFE=;
        b=f+/aUl8SCYcIufXN/BqWLE+wKhu/eWRb//Hbys5rjYaOAYyvsMWKB7uWC/mvhGPOrc
         oNSuNUl0hS+U1brTOEnAB0fgl6X0gN//xvTQ8kfHhTwvdhhnmgY0KAlxaN6247h2+VPz
         QN8KT/Bj8sujsUxw76alqffN/lHsAnN/63CMXiG39F/M7mMO7DXksS2bPEaeCaR0wl+Y
         1icL53SQcxE4R9vaMn7McSG7FpoVP8SmWS709pSCDj7bm1J2JuIuD6kJPoYb2iy3QzqM
         B+5Ttot/6zhJxEz81NOMSN4e0TKmfUHOhhN290u4a5rMnOCxrse0TGcJj5xJC68CxzFa
         65zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617557; x=1799222357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tcTTEdm30AoUHmO5tDxvaBFFvRldcsyLjYxAsnaGuFE=;
        b=dvlKWILr54qWXGzZSrCFFH1dd7SVOfCb7VkiJ8slwUKZfZcXfFX413WAqGtAIXKyUR
         l+jvIRrb4zc5kiL9k9G77P8d75fIAPv6yddcHpyEx9rKRlyR/lWTSi/Zmkje5l6CqX+f
         4vQ4Cvlaw49SgC/Z2sgy7FRY6MgO00mkDbREQcI0zw/X82mEILbtPQ12anB5WmmdnQQW
         PXE3F4LRnQdLDYndbp7bm081iUZiJ5KMiIsrDDVKeCmJ+q3UsBx4H0Bjd3jZPWxAVfjB
         h1xybbvln6sVLfPucjtW7WWHlEOK2q0bGLYxqYsOTxoodAkJigmI4114V+kLevqSL7Sg
         RxYw==
X-Forwarded-Encrypted: i=1; AL+hErGgSorGl6gPf8oOUikETvIW6eW27MoBjL4Q5tQSLIc6jYFNlEod5H7I3e3hXGhHkEWZBYp8Xv11+gwSQ/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYekQigYOmtAaQWGJBkAC7OoPt8M56IfSzwYvWcKLbfOJSU8Iw
	PSsjY9TQZvmUVhu/T8jbVjr4ETyfMP+vfiIzeBgsqtH9cH/idQrX0GQ3
X-Gm-Gg: AZFdTZdvXimSedNKMcQzG4CLFFvshwWmsuRZ4wrbII9SU+0cVzVN371cRrjplOBtLFx
	IredGltgE1lz5H/VM+h003HXAr00Ia4z0fEXXTuYVBp+6vY3VJp3rglg0eV80yEnz3oCQWpvIw6
	5ytt3vfg13ex7l4s40F5ZdNOS45rhx6KnmzNpDUUDAiIE7O+HGu9gyGSXcFexAvmSFO24RAvCaB
	thDsHIuI+eIuCuRTXkM230iz8NXI2autWxkQFh6cK4B4VfyUZpIEpUPkLYtBuTFbsuoJS+DbWlJ
	R+XIO5PGYTT0yk1PPo1oFuSqP0afStyyiBnUmfexLHDLflL8bF44Ss5dKkouKIfi2A2yYl/cuPu
	iraTsMVkY7Au8gOGU1W3sak6APHscvF4Tm1MHRe8Np+F9RddQJf7xX6CwgDXtUdFi1K5ev0qrkm
	zEDXh088ZXL2s61NBtrHLDVKEQjAfKtOpzBwIRwYRL8MYosvmYQ9XYlZiaNV4SRePfGnzsooYOK
	QzqK2mihIbcc490p7R5gPXL+lkqXhdVVDAddQ42jJl2dRhaS1oj4UvnJWfug4yurMd7horCLdf7
	aQmPES8x8EkM154101apnr9W8MUmfeCqWVQm2K9z09yyLf5j5cEGR0CnucsbwDQQ3f7XRyff5Q6
	XEsq5kKt8o1HDHFElTIw5iKX/IQWlK7ozEAUB8dZfOf9q5Psy1XQMtPd1WwfIokz1SSThUCEEKI
	sgRSQYVtlRXwJcunINzyfb2lFKEtqQXUPgrjDuLITQcnYOcNuvGChFa0vGzHWyQALgFXlyNCMOq
	sk=
X-Received: by 2002:a5d:5f50:0:b0:4f1:5aa4:2c51 with SMTP id ffacd0b85a97d-4f15aa42f23mr22663889f8f.42.1798617557238;
        Tue, 29 Dec 2026 23:59:17 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-e431-c441-f47f-61a6.ipv6.o2.cz. [2a00:1028:8388:a84e:e431:c441:f47f:61a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm62188600f8f.24.2026.12.29.23.59.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:59:17 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	WANG Rui <wangrui@loongson.cn>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	loongarch@lists.linux.dev,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] LoongArch: Sign extend the compare value in 32-bit cmpxchg()
Date: Wed, 30 Dec 2026 08:59:13 +0100
Message-ID: <20261230075914.58767-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261230075914.58767-1-pepe.schlehofer@gmail.com>
References: <20261230075914.58767-1-pepe.schlehofer@gmail.com>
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

ll.w sign extends the loaded value and bne compares the whole registers.
But the compiler does not have to sign extend a 32-bit argument of an
inline asm. Neither GCC 16 nor Clang 23 does it when the value is
truncated from a 64-bit register. When the upper half of the register
contains something else, cmpxchg() does not store the new value although
both values are the same. It still returns the old value, so the caller
thinks that it worked.

This happens in the BPF interpreter of a kernel built with Clang. A 32-bit
BPF_CMPXCHG never stores the new value there when the old one has the
highest bit set and the upper half of the register is zero.

Sign extend the value explicitly, as RISC-V does since commit 1898300abf35
("riscv/atomic: Do proper sign extension also for unsigned in
arch_cmpxchg").

Fixes: 5b0b14e550a0 ("LoongArch: Add atomic/locking headers")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/loongarch/include/asm/cmpxchg.h | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/loongarch/include/asm/cmpxchg.h b/arch/loongarch/include/asm/cmpxchg.h
index 909f9274fe71..ca082c64c8df 100644
--- a/arch/loongarch/include/asm/cmpxchg.h
+++ b/arch/loongarch/include/asm/cmpxchg.h
@@ -195,8 +195,12 @@ __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new, unsigned int
 		return __cmpxchg_small(ptr, old, new, size);
 
 	case 4:
+		/*
+		 * ll.w sign extends the value and bne compares the whole
+		 * registers, so old needs to be sign extended too.
+		 */
 		return __cmpxchg_asm("ll.w", "sc.w", (volatile u32 *)ptr,
-				     (u32)old, new);
+				     (long)(s32)old, new);
 
 	case 8:
 		return __cmpxchg_asm("ll.d", "sc.d", (volatile u64 *)ptr,
-- 
2.54.0 (Apple Git-157)

