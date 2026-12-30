Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617560;
	b=NxLGdslDPYxiun5LmD4+Qvjyy2ZNfOeesvMI+Dnvro76QUFbpP2TPvv9W5+q0pcsMVF9
	 baRU/tRvIZO/YM6ILVxNtKvObZViEKMUsZLtN+ZAi0Q8LqSUKXO0VpH9W4JQwivbrHvy8
	 8CuuGSRmSRpYrCJv21pSXn5swqGkgK4CQlCH1P+NNTOhP2qKZD1H3D/ua1N/G1wfHlTmj
	 4xxs26gnD+yk5Bdg07NzysU6dya0EbQNwEfL9SUm1mSvV2Yf/Ft1q2Og0adMGqvZgkLfd
	 Fhkq7XEb0X37a9HZyDPlV7wClIHffNVP6sP1B6FR3zLW8zSxqo39AUQ7DrojCsLFIYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oR+1MCP3F2+zDw3eQ25WhAwEikrv2aa54Ls+SKtTKh4=;
	b=aAZOOBN9Aru3BydwwRIv60fWjhUqbawI2ZmOv47Zxy0gXZY4Hkm5mcOOWd054pSYBlx8
	 TJqaUerNtW1zj/7nkNUfRJs/xF/3VxPrdWPjxNOiggsLG+EuaYrYnne3q6Smd/5Y9SRZ+
	 QsPj2NehmkmqUTarouBiHanS6c/Kw2yQA7zGz4zDzAabmgAxrgxIX5yot2ZjgpTA0V/qI
	 MYfustRx2yags3Zgny2ar8I+kmZ05arYXe1JRjoGzkTckNf960mSAyjj2RrEYUwmXK+jy
	 68PxhXoSb+P9yVejiV2QQxhRN39JLMCw7piNFXkoNNFEA+GB92Ycuflh3qT3t7Jdh7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv5Zvhqa;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF7E606A690
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF7E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv5Zvhqa
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so2122375f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617558; x=1799222358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oR+1MCP3F2+zDw3eQ25WhAwEikrv2aa54Ls+SKtTKh4=;
        b=Fv5Zvhqa7gertlqLEQlOOCNLuqddVpgV9ED4uwi3JL8mgrhL0C24IXbypqAnrLDULi
         FPff7uZIoO9OgenUj448GKOv1TnHsEaadn1oknP8sBxmChA9jyV9eeOYd1pOdWkERTMv
         xrGQHyEY7+pQAxUgp6VFIoix6LCpj3cYKkotkP6ILNc33qO3ZFa/uZ80QAJeLp+zzWzi
         w5lfc/FWLYMDnOg3PA8GAoe7YdZi7MBu+H9+VNqvjm1aSwReXyUkOYySOLHSpMyRkQKV
         h9qNNtdtsUhuwj1niWPTacq6lLQTU6FOXmmg6+/cV/0tRsgoZOCX+GbGnGNwDj03dklF
         0cJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617558; x=1799222358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oR+1MCP3F2+zDw3eQ25WhAwEikrv2aa54Ls+SKtTKh4=;
        b=i9YEwKrZmbnJpjDbmeX2R2eX+o+eO1C8pHDmmY02snsudzwIfH+nPzG6B+i2L8ygTQ
         7hgXCXWZI90YCUtWRx/S2tcHGJt10Xr9UUuJXjxTeCYzbzFaBx4zc6v0rWpetrhWiMwy
         O4ZTdFenutytBksgfmEc8h8Jfoxv/nHyOsBM/m2jNg6kRJV69LQ6UX0l7SCn2EYhC5lU
         4PZmiFD6/3WiQjd7aBM4JKpvnnwLy8xb0IX4LF/GsAI62SnmYBmzz9PHBtT7zKcjQ8QS
         EzKG7iH2OFssl+0bK+kQ08BN14XKapgoQ3hXi9HMa3/MUAzKi0SFMgAXzP//jJ0a/Ypx
         4ZfA==
X-Forwarded-Encrypted: i=1; AL+hErHJ8PhE2kkpFJ8G0P1ZQKH0tXsEA5A06FvqaFOE2gEbm6MxUcCn2f4mSEfwwjxlBtV7v/qT9ob0t+/8Kds=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbaQuklGlct9PfRYmHGdBBNxJozL5AEueqKdfkYKPbmqzwu59V
	jdAWV4tgoInZG3YgsTM6HzVemqWSaDLN/e9hYLD2VTo+Nv+iCE9iTeLf
X-Gm-Gg: AZFdTZdpdkPTsKgA4pAMuZUEMA67jnvmrhbJBbeawvYjoDwCQZe/Obge65uqcR+FeHH
	aAB89Okzg8aVm9AzAfvlVymnDsSTxbYl/7NtT2KtRQyg6hUwTFPDVuRzEX81+ijwCUutgHkDP7P
	pBF0YlHhh6yaAKsLXh5hJ+Fa2d8Z2ko4jJkltBjvIAokvKWjlIvDf4Ljq9UJiLPBtcTqoUkWSDp
	HoW37bw6SzUB3x5qB31IvGu4kNY17/hLiJrjSQ3lGnsVR73GUsVpG1HLH3hydxJEPX3FKcDDS9N
	BY154gfSRiP1RnvjkIUeTsKqDtS7A3fWbL2gMhHnQCe2P7fPoCkAgjjfqeNkuNV9lzWuA5CzZkP
	JrJWCP3OKxdBcabneZ6sRs/9Mrr5WlSgdJ+0CCT9cXa/ybI9/FiE5cTEDKRxGrXXs8HEbKk2Bkj
	s22YKJZsSujLlG0JKlGtJCIiO2tz4oeF6FmZ6lnrPNirZ8NrTI6RVR0leOKSjuqDJFVTBXi+Ptl
	Oz2CKnrjuClp3Fr+6raBzZI1/sc3nPOnKhhZOUrW31wkIQAwa9C40bjj34aYxFV96qFOzQwUc6y
	7vrYPgyKNZ141p3CKZhEYStxMJYuWDSEzGRKOecY02xbVEeNmhwPMCFPl6wnipNM7nfJDl0gDxB
	0GPaBaHKsIjjw1h5Dy9HzWmNUwHI5x+ZWqkvC39zT8w/edKkIFhqN3rGhR3ZWaQ3o5I40YqdGij
	GxQJADuNaTpjKZ9zFvWbNPt0cnY7YJi2AyrMWlRsCeNWj1Oa83KP006a/0cw8L5tRkXs30lPhqD
	Hs=
X-Received: by 2002:a05:6000:2282:b0:4f1:5b9e:926d with SMTP id ffacd0b85a97d-4f16a2e833emr12748108f8f.44.1798617558009;
        Tue, 29 Dec 2026 23:59:18 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-e431-c441-f47f-61a6.ipv6.o2.cz. [2a00:1028:8388:a84e:e431:c441:f47f:61a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm62188600f8f.24.2026.12.29.23.59.17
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
Subject: [PATCH 2/2] LoongArch: Sign extend the compare value in the other LL/SC loops
Date: Wed, 30 Dec 2026 08:59:14 +0100
Message-ID: <20261230075914.58767-3-pepe.schlehofer@gmail.com>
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

futex_atomic_cmpxchg_inatomic(), arch_atomic_fetch_add_unless() and
__cmpxchg_small() have the same problem. The compiler does not have to
sign extend the value that they compare with the result of ll.w.

For example, Clang 23 can generate wrong code for a cmpxchg() on a u8 in
the last byte of a word. The new value is then not stored when the old one
has the highest bit set. With GCC 16, arch_atomic_fetch_add_unless() can
add to a value that it should leave alone. I saw this only in a small
test, not in the kernels that I built.

RISC-V fixed futexes in the same way in commit 599c44cd21f4 ("riscv/futex:
sign extend compare value in atomic cmpxchg").

Fixes: 5b0b14e550a0 ("LoongArch: Add atomic/locking headers")
Fixes: 7153c3cbb5b9 ("LoongArch: Add misc common routines")
Fixes: 720dc7ab252b ("LoongArch: Add subword xchg/cmpxchg emulation")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/loongarch/include/asm/atomic.h  | 2 +-
 arch/loongarch/include/asm/cmpxchg.h | 6 +++++-
 arch/loongarch/include/asm/futex.h   | 2 +-
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/loongarch/include/asm/atomic.h b/arch/loongarch/include/asm/atomic.h
index 444b9ddcd004..27527385284b 100644
--- a/arch/loongarch/include/asm/atomic.h
+++ b/arch/loongarch/include/asm/atomic.h
@@ -60,7 +60,7 @@ static inline int arch_atomic_fetch_add_unless(atomic_t *v, int a, int u)
 		"2:\n"
 		: [p]"=&r" (prev), [rc]"=&r" (rc),
 		  [c]"=ZB" (v->counter)
-		: [a]"r" (a), [u]"r" (u)
+		: [a]"r" (a), [u]"r" ((long)u)
 		: "memory");
 
 	return prev;
diff --git a/arch/loongarch/include/asm/cmpxchg.h b/arch/loongarch/include/asm/cmpxchg.h
index ca082c64c8df..f18e54fac731 100644
--- a/arch/loongarch/include/asm/cmpxchg.h
+++ b/arch/loongarch/include/asm/cmpxchg.h
@@ -167,6 +167,10 @@ static inline unsigned int __cmpxchg_small(volatile void *ptr, unsigned int old,
 	 */
 	ptr32 = (volatile u32 *)((unsigned long)ptr & ~0x3);
 
+	/*
+	 * ll.w sign extends the value and bne compares the whole registers,
+	 * so mask and old need to be sign extended too.
+	 */
 	asm volatile (
 	"1:	ll.w		%0, %3		\n"
 	"	and		%1, %0, %z4	\n"
@@ -180,7 +184,7 @@ static inline unsigned int __cmpxchg_small(volatile void *ptr, unsigned int old,
 	__WEAK_LLSC_MB
 	"3:					\n"
 	: "=&r" (old32), "=&r" (temp), "=ZC" (*ptr32)
-	: "ZC" (*ptr32), "Jr" (mask), "Jr" (old), "Jr" (new)
+	: "ZC" (*ptr32), "Jr" ((long)(s32)mask), "Jr" ((long)(s32)old), "Jr" (new)
 	: "memory");
 
 	return (old32 & mask) >> shift;
diff --git a/arch/loongarch/include/asm/futex.h b/arch/loongarch/include/asm/futex.h
index 042ca4448e4d..1fab382ac788 100644
--- a/arch/loongarch/include/asm/futex.h
+++ b/arch/loongarch/include/asm/futex.h
@@ -83,7 +83,7 @@ futex_atomic_cmpxchg_inatomic(u32 *uval, u32 __user *uaddr, u32 oldval, u32 newv
 	_ASM_EXTABLE_UACCESS_ERR(1b, 3b, %0)
 	_ASM_EXTABLE_UACCESS_ERR(2b, 3b, %0)
 	: "+r" (ret), "=&r" (val), "=ZC" (*uaddr)
-	: "ZC" (*uaddr), "Jr" (oldval), "Jr" (newval)
+	: "ZC" (*uaddr), "Jr" ((long)(s32)oldval), "Jr" (newval)
 	: "memory", "t0");
 
 	*uval = val;
-- 
2.54.0 (Apple Git-157)

