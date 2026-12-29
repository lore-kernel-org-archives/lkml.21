Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584205;
	b=LKSuzw+rS1WLmtZcYwqymmONeyedh572AE1j2TCmAFZc/yzxqifzsSAH7weEcd4/t2Om
	 q36tn24+7dY6Mee769/mGKHFYv119eoC8jO9jqpPkZ2m6lWALJaSiQ4xz17Vuri6ieH0m
	 7oOmHbRb86VGrWp2TXICT2p199elF+n7jQx+Puf+eLkV9K4S65ayaofzDDUhgFjeroRIb
	 4lVnzKtgf4UXNVHMJ9i/bMHuuKik1qoav5PmtkZsnsVcxeElyGjJYtWN1XFUYxeWb5nBU
	 YP7GXS+SGM4IOgE1zMgxQp23bNGXgOZP7YrZQFI3qINtVzCLaHipZkmI0tO22zEw8wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
	b=OMsVLuZIBZCn+Z+3lKie+X8IoCZBYjXCTjHnPYHCoGOb9IjkGjurpmUXPiqydDv1yHKt
	 VLtqMLR+OrnfROFsxZLd8jbiIgPrBymqvN3KzV4YEMM7JT683ujdrUrcvqdHumvaROUHB
	 5pjOhPq8ZszKBRku6mZtGNVACmW+4UHhAbu5w1xN7IwdSTwlRJGW/sMrGRvvPItz+S2D6
	 dbM5/WThaXvNOFFs1dO3WE06EXIDTZj8GAsl5T9bUMWwgVCSI5T/rFz58D0ffHN267LOr
	 yHyOrE+Tk0mALmkAcnuyKu+Orx6QQFz5rBLBzaHwS7pFyRhwDr2u5P2vg0qoeZENung==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhQbK7CH;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77E3606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A77E3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhQbK7CH
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c599d98db65so830052666b.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584203; x=1799189003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
        b=lhQbK7CHGU7BwES1ySS5ng9Yx4kkVCdrYSxyt0LkI1uYfqVGwFr6WiP72ZY2fwCPtJ
         A58TQQCZAAdULmnIqcUYbucCHJd9d8Qys3Ld3SeMQe6vI7Uww7OgSHDbmB6VMUmJXfJi
         lD2+8d0Yzdd7NEDvDjVaicrM1X8e+vsVxSofArKqVgEPklaHQnn/O3VkWaL6+/7akSW1
         IAmDoG8fpTzoES+C1oPU/Q9SPSaFLWGilOd49a4STYdT6CiIE5qfm+kZnDJUDdlGrAK1
         d/Rt3avftFr+m5cv5atAZq17XXZgjE4xN7VRCAL4s7mOd/34JvjG68O6Yy3vZeuWTxtf
         6FAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584203; x=1799189003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
        b=arRS8T8WULh+jZGiaUPWTA02qUA9iSZRUpv6hHrq+pZthO27foehxAIFGCerDckWDW
         XAhKANwWqXoYzG5y9MaEgK72JLVIqwkawGAmYlDh90jWMdE2wwd6QzzLFmKGHIxXCAh2
         Y9EQ+aq1sELsG/ZBgzplzbNM1Ni5FvPZZr5XzArParMxP1end9sJ1Nqx6Tgha4PKvkXf
         FpQJD+vBjfdDnLXxo3ZtEdOWFtRAbnd7cxaW7vdG08uAXvGzK3HGFTq//Y5GJhtpugAs
         YzU/Wiwcojmi9KvYp/XGctiFs6w5+L4nWX5LCZ2i+T/Ol22c0f0ftFGg4+b2OGWY3bJG
         f+QA==
X-Forwarded-Encrypted: i=1; AL+hErEIVn1fpqA2T9JgJyaba5CqZyJXJJTQeA102/z44vCAjyVXgrQ9MNKPMYjEA+7BXWYGg7TFTeTzyNp2fBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHo3DqK1eTJGYctcHemUgDH/c7ByUm0l4oupzPZqhZHgBr0Tfe
	WjqibCVDsw8pzt9XZLN6wwrwmu4FZXueR1jIrUadtfZXAuWIiSxQvp9S
X-Gm-Gg: AZFdTZdCwMBlUevXqqpQUtFj3xGwqKSd/FmPEAk6Evwj4cYXxxY6VF3G3w/1TxCf8G2
	cvvDLnG7/mcqKl5n/8vVUqLQKBwtveODyJKuECRy35LVmwPlMgkOhWeJTJjwqJIY5vKdiqoBcig
	BJ3xf2qXDeX/4BrI/nqiuMPX92C6CAbXAK/bNE5dDu3DjfNmTnfokR5qJf9KEx+LY08kUf3fSd2
	XmB4e9hnz7XxTU6vDnrgo9enRMgYXND8W2edXKBsvU95axuwROtwjqm96Wv/Z/AjmcsxLQ8tf1X
	kaijG4MbUp1WPI1uEqLr8DKhftSHjigq79MYQrx7FVA4gvDn4gDrnxAOrq/hw0BWKzr9Fj4I/51
	l6xXQPBTE3sPgzYsTjGzL4lukZQyDBQmMQu5QXbRxkdKQE7grh5WTDmwfXBtljnUkjlql4240a3
	Zc+XRc4acUBVcSAfBloEuRgvLXcxg9A8GTpFeO2tdmn7rAqUpOVq7n+yGyBWngPQPOf2A4wGxUY
	3DvifAKqSqoE6LCtvUA42+hHz12mERlzAggd920QrfeRpJ0iOZfemCKo2TOxGhAWb9TWc38JTxn
	UcuB5Z77x3Nk/ND1ienHQjrV1fRurJCE2kozZ3Iv09SXMBf5aV+xCzSyfUCfqRxHEQRJ0WKu6ex
	1fqisa30XtOeUNJMLX4AeWgs4DMvBHxjBZd5z4EXNdNBDbk/bscVYz1p297wU57CQSwx8UcDUX7
	M7Ng7nrA5bDyuxByGYYQyVupdfNsZwFDCdIuiXwrqT
X-Received: by 2002:a17:907:b41d:b0:c59:a8e0:5280 with SMTP id a640c23a62f3a-c59ea82a182mr1305046566b.32.1798584202818;
        Tue, 29 Dec 2026 14:43:22 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm919317666b.50.2026.12.29.14.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:21 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: tsbogend@alpha.franken.de,
	linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org
Cc: mic@digikod.net,
	bpf@vger.kernel.org,
	paulburton@kernel.org,
	will@kernel.org,
	peterz@infradead.org,
	boqun@kernel.org,
	mark.rutland@arm.com,
	gary@garyguo.net,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: atomic: Fix truncated return value of atomic64_fetch_*()
Date: Wed, 30 Dec 2026 01:43:15 +0300
Message-Id: <20261229224315.1656672-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On a mips64 kernel built with clang 20, Landlock domain IDs are wrong and
its KUnit tests fail. The IDs start at 2^32 plus a random value, but the
audit log shows, for example, domain=ffffffffac68650f. All IDs seen there
in three boots were sign-extended 32-bit values. Over six boots, 3 to 6 of
the 12 landlock_id tests failed; the number varies because the tests use
random start values.

ATOMIC_FETCH_OP() declares its temporaries as int also when it generates
the atomic64 functions, so atomic64_fetch_{add,sub,and,or,xor}() return
only the low 32 bits of the old value, sign extended. The value in memory
is correct. ATOMIC_OP_RETURN() uses the right type.

clang emits a sll for the conversion, which drops the high word. GCC 10
happens to return the full register there: with the same config the tests
pass and the IDs are correct. But GCC assumes the range of an int as well,
and folds a comparison of the result with 2^32 to false. The path without
LL/SC truncates with both compilers.

Use the type passed to the macro.

Found using my test setup and fixed with AI assistance (Claude).
With the fix, all 12 tests pass and the IDs are above 2^32 in three boots,
with both compilers. The interpreter uses these functions for BPF_ATOMIC as
well: with clang, 2160 cases of a BPF test of the 64-bit fetch operations
returned a wrong value before, and none after. All tests were run under
qemu-system-mips64el (malta).

Fixes: a38ee6bb14a4 ("MIPS: atomic: Use one macro to generate 32b & 64b functions")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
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
2.34.1

