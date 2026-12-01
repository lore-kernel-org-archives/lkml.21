Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136606;
	b=AbPpWVu95olCDIeTxfmXPgD9Zfjgk48lkPT9pS7Yo3mue4YDSgt2RmWXKin0SiVqMi+r
	 6CvvgSij6S3b3r/QDnOkDq/abPDUUCR35xMLXeCUMJhl3rUzLlxZ3LFtZIWd9v0EM/osv
	 /Mx47xu7Ns5tbAPsRRHBg4LVK8HKCt6XalVacMoIUr0hYV5G0pBZRts6AEO2F6IxLCeok
	 bspr02RVotIXysqmseHtLTC0EnixXIFLMezR2EXgpJpIMZ8o5p9zaKR5hfvTTIcfzam8o
	 nV7cGk2UZPRu4eLUGScL0Oh3KhgMH8h2NvRcGdFR+zxcf8r3GqLmfAG8fNRXL6hzfPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hd+/I8tJW320zbW85BRBMTMYMFualKeTAwXVRnG0m+o=;
	b=MTDyxDzxvrBpvfXLIP3OwFUuybhmtqoKfezShN5xsXKAElH7KiAGkERB3WhcEVJyFokT
	 f2YYtAhYUylhsYSA2guTtX4O9l+5Mnm6cUWZP6V/k6/zMX9kFqx8BErEzVqG+nf/AN+1w
	 kOJjNNMbIBYTnmAPJiTAupnxVU4MYBVRfkOw1kk2w29h7VaRPpA9t6YShHwYH08oXeLRF
	 85G+R3wvXqIIVU9CSjCHeXOQWwO+xlgN7+Y5xJ2Jw4oENuelSW653mGWv4aXR7rnYg6h3
	 KLIUl5w5bGbDozlewiKInW00sorpxAHEaxU6JG85McirFnkcC2IyHp/QV7op37WykEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JF+tpVRO;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C88606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C88606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JF+tpVRO
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-49337a224a8so7296368f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136604; x=1796741404; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hd+/I8tJW320zbW85BRBMTMYMFualKeTAwXVRnG0m+o=;
        b=JF+tpVROo8IuuPo3600VhElcugvrqYoYBqBEZ4QKw0J3yHM3Y3u0rjkTx5hNwrAbzo
         Ms7MmU3tuEgTTUZwcVhoWNAk4B/VJ81nvegs24SNpoU6ebukyNeyr87RRrgI7EpKu0bh
         gVq6C+qWhOTTEv1N8bt1Q++55fuau3EE7JbzfY1ua4Qeb0jctqTIgGuAvzNpfI3zIfUU
         27sutR9pY4pYfwXUGsYszf6XJtgTkJFPq56z5Qy2Fky9Y8ItqmZRizBB2kxrEk16L7QK
         W+n5ZzeIJ8atKUYUWVuOpwx7o4FIpw7n7jWRZ2UJYLHa6mWUlSvzgr1XKuWVUT/1+S+O
         IiVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136604; x=1796741404;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hd+/I8tJW320zbW85BRBMTMYMFualKeTAwXVRnG0m+o=;
        b=AHOdbRTCf7isE/wyAIGOwyldE1IbPURrw546wtuhIaUh/KK8iosMJG0BQnevmlXDa8
         oX/s8ZFpkIlbRjShoPVgqDshizQCH6EPgegF978w3UhpOlaxJLSZCfwnN8pzI745Kme4
         Z9FEkudY0YJ2dhFPbdhV1Dk1QfGXHucT80K23Jr1acVf0jLBffQ70OPQzC2ng8VFnbeF
         MUUyolbVhbLD14afjFnqIXbzPwdn+763wYIaXKmNAq42MUo4gNy2Hi9/c5HKuX9LD6fM
         Jg0DYEtf6gsH6Qk2I+gcYznApUrZkioyiOFTbNxT4I6E5LQBAM2aI4xd4gp4jxCzOLoU
         hlEg==
X-Forwarded-Encrypted: i=1; AL+hErHVKRC3XEcaiqcXuymYDFgEQeomW0zkPwS70pCoCw3cCSyko4zSczh0g58rGLEsBh8Obw7ppvnRVO/5mMw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vLVyvgavFdoPPvuRTBA7OwYP+lC3P9rIUBoxq0gxVix2br9oE
	y5ZKQN4ZLUuq2y96/+VN1+EkfFqmkTK1Cb9vjlRupjyupPGbqMUcEziQ3cre3cixYdeFCBQf1Mq
	zyg==
X-Received: from wrbgl6-n1.prod.google.com ([2002:a05:6000:2986:10b0:4c1:bba9:58d1])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6000:4a14:b0:49d:7e8c:e89c
 with SMTP id ffacd0b85a97d-4abb6a26cfbmr69296253f8f.42.1796136603458; Tue, 01
 Dec 2026 06:50:03 -0800 (PST)
Date: Tue, 01 Dec 2026 15:49:17 +0100
In-Reply-To: <20261201-mte-page-api-v1-0-5e38d19462ea@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-mte-page-api-v1-0-5e38d19462ea@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-api-v1-1-5e38d19462ea@google.com>
Subject: [PATCH 1/4] arm64: Introduce mte_tag_of()/mte_tagged() helpers
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Introduce helpers to abstract away pointer tag insertion and extraction.

Avoid the get/set terminology, to make it clear that the helpers deal
with the pointer's "logical" tag, unlike mte_get_mem_tag() or
mte_set_mem_tag_range(), which access the "allocation" tags in memory.

Provide "__"-prefixed versions compatible with const arithmetic and
proper type-checked C functions.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-def.h   | 20 ++++++++++++++++++++
 arch/arm64/include/asm/mte-kasan.h |  4 ++--
 arch/arm64/mm/fault.c              |  2 +-
 3 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/mte-def.h b/arch/arm64/include/asm/mte-=
def.h
index 14ee86b019c2..660948a3fa9c 100644
--- a/arch/arm64/include/asm/mte-def.h
+++ b/arch/arm64/include/asm/mte-def.h
@@ -15,4 +15,24 @@
=20
 #define __MTE_PREAMBLE		ARM64_ASM_PREAMBLE ".arch_extension memtag\n"
=20
+#ifndef __ASSEMBLER__
+
+#include <linux/bitfield.h>
+#include <linux/types.h>
+
+#define __mte_tag_of(addr)	FIELD_GET(MTE_TAG_MASK, addr)
+#define __mte_tagged(addr, tag)	u64_replace_bits(addr, tag, MTE_TAG_MASK)
+
+static __always_inline u8 mte_tag_of(const void *ptr)
+{
+	return __mte_tag_of((u64)ptr);
+}
+
+static __always_inline void *mte_tagged(const void *ptr, u8 tag)
+{
+	return (void *)__mte_tagged((u64)ptr, tag);
+}
+
+#endif /* __ASSEMBLER__ */
+
 #endif /* __ASM_MTE_DEF_H  */
diff --git a/arch/arm64/include/asm/mte-kasan.h b/arch/arm64/include/asm/mt=
e-kasan.h
index de910f1c19e1..8b7434a89b5f 100644
--- a/arch/arm64/include/asm/mte-kasan.h
+++ b/arch/arm64/include/asm/mte-kasan.h
@@ -92,7 +92,7 @@ static inline void __mte_enable_tco_async(void)
 static inline u8 mte_get_ptr_tag(void *ptr)
 {
 	/* Note: The format of KASAN tags is 0xF<x> */
-	u8 tag =3D 0xF0 | (u8)(((u64)(ptr)) >> MTE_TAG_SHIFT);
+	u8 tag =3D 0xF0 | mte_tag_of(ptr);
=20
 	return tag;
 }
@@ -160,7 +160,7 @@ static inline void mte_set_mem_tag_range(void *addr, si=
ze_t size, u8 tag,
 	dczid_bs =3D 4ul << (dczid & 0xf);
 	dczid_dzp =3D (dczid >> 4) & 1;
=20
-	curr =3D (u64)__tag_set(addr, tag);
+	curr =3D (u64)mte_tagged(addr, tag & 0xF);
 	mask =3D dczid_bs - 1;
 	/* STG/STZG up to the end of the first block. */
 	end1 =3D curr | mask;
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..cf855aa1c30f 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -915,7 +915,7 @@ static int do_tag_check_fault(unsigned long far, unsign=
ed long esr,
 	 * Otherwise, bits 63:60 of FAR_EL1 are not UNKNOWN.
 	 */
 	if (!cpus_have_cap(ARM64_MTE_FAR))
-		far =3D (__untagged_addr(far) & ~MTE_TAG_MASK) | (far & MTE_TAG_MASK);
+		far =3D __mte_tagged(__untagged_addr(far), __mte_tag_of(far));
=20
 	do_bad_area(far, esr, regs);
 	return 0;

--=20
2.56.1.839.g22a8290db9-goog

