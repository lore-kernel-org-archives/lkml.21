Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137000;
	b=UVQGUaMdyIXEUxYvA2r6m8HNoIibN6UxiGiBhhD6hzuhlXgJgCC17VGMiWftZrRtnI9m
	 wP6S8VDMAnpwQDpfzZdWM2KFo3UQ9vfrkXd4QPgI8+tkfleN0hAVjwjXMIg3JCADc/sc4
	 3MQvK42s6o0McdIZN2etsglVnQdDnLqOpCQLF42m3hQUaFlPfPjb2ApScAc7TVte/C8zQ
	 Opk+znDL5rQMf6qZX2hI4ffqlH6Fc3HpGNUGQYEZYeQZl6oYRCT5yKkLsXdEqwe3J9XuH
	 69/RMb8TZL3+EDBT89yjIbImgG+IrINaHclC8532tSkG+DGOFAw7nzuMSUBsbALyJSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fZhArNW1XYuxvJiplAhdrM8Y5XMoViLvx2HKIp8EHpQ=;
	b=jvVkQ37DNjIRuuf5p0lAWnW49xUlVzyGbv0Idmypdiwh7Ur7SS9nLlvBEwKsznaNRlTF
	 2DuPrvr7DofGwebLOGPmVLWdJ91tUAw/79Zemdtx0eZXPLxzIqCI4it0HAD5OdH9WfcSa
	 kOPoOAltdY17ZJE8QErwe08ao56H3ANwYGGzqvAcPL8jT+YHQ7c/PssvoHQtuHPc9Ur4F
	 NxLpLSMj9Xm+JqiSVNezcRM9Ffw0UzXc+SbqVbxD9wyT33g1N3mhtGhg1Hbj2uKM0gTqt
	 JnmXzOL4xpgMdmIcaCxIm5drqO6vi3W05ItDwVeC+i+MrbmWeF3/aIdDX6dWtnKKaHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h7BD00Ja;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C87B606A688
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C87B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h7BD00Ja
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c505eecba6cso898008766b.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136999; x=1796741799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fZhArNW1XYuxvJiplAhdrM8Y5XMoViLvx2HKIp8EHpQ=;
        b=h7BD00JaT1y28MTxn6WGT1YGUpiTUAzxvbTi523tXNVfqX0MWjyOcSb7abyRPTlo0n
         SZEx0c4jx6qZK2yQcWYdflV8ZJoAwyMMF4TJQb2YpPPT+nEx3QPIrxKLYFUNCfQqMdga
         0JeoeF8syrD0o39IhBngcO9mGl3xMPCD6DuOYuN/pJ00IEsiifadKccKMSpN7snfn3pN
         Xb3XkccXVM9vRQZNj7ayLo5ygXZlxxVr+D6bav2i8NR9gofyZRnNQuEd2mXyB0VmpXzX
         TAe5o9EqzV2EGzjxTy4y/j5Tm6oOPH+uzk4g1IkIwcTmATQdDK6H2H2MAPRtapxjzS47
         UUcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136999; x=1796741799;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fZhArNW1XYuxvJiplAhdrM8Y5XMoViLvx2HKIp8EHpQ=;
        b=n4YIQtxm0h3clZvdVFr0q5gkzITIoknHbKh5jdnELBkL7T2eWSx33esbrcCDE0Vba5
         dLnEjX5I/OQCG4GFW2mGHntQQpJdBZZeODoHgHXig5yLN5P9FXbxUMzY6aBHOfsF4IW+
         Cr/WZT3ASq4OHMb7JeS9Kwkh3l04M+0E/PLJyODEUmnbokAWD09AemuuilzsfsqIFGG8
         3ieGE4oCg9mg+BLgwztiqLG1qUKXdciWkx7VXRQrJY/3Lx/efaihU7cePyVSBB9xVFcn
         UhQpDKVN2ipg/hYHvtETl5WUnkLjf7ltj4KRA0DiCjbcoXAsk6MAgBAg93zucaWLP4ZR
         x2bQ==
X-Forwarded-Encrypted: i=1; AL+hErHdgrAO7iM3ULWA+K9hb2TNa0+QMd221AEGTUHEy46pyT0fEFXQpKx3K8Tn5RFM33LnYCLwaKP6rUB+ikc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2aaVJyXvURXk3Vc5Vszv7WvqvXOU8eK4eKZldXzVfd5aLZYcy
	6p3UHDWk6472kZGH+GxKNjYEjwPPpcmubxxXTxgM/3mdl8V4gymaMeLVkFGa+cRP9YidAef+9Mh
	WrA==
X-Received: from ejzh24.prod.google.com ([2002:a17:907:91d8:b0:c50:cd62:3dd0])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:b053:20b0:c46:7645:86c
 with SMTP id a640c23a62f3a-c513acaf9dbmr2195638066b.47.1796136998526; Tue, 01
 Dec 2026 06:56:38 -0800 (PST)
Date: Tue, 01 Dec 2026 15:56:25 +0100
In-Reply-To: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-helpers-v1-3-5aab4a7a7ebc@google.com>
Subject: [PATCH 3/3] arm64: Remove mte_clear_page_tags()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Will Deacon <will@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Marc Zyngier <maz@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, kvmarm@lists.linux.dev, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Convert the last 2 callers to mte_tag_page().

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 1 -
 arch/arm64/kernel/cpufeature.c       | 2 +-
 arch/arm64/kvm/guest.c               | 2 +-
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index 0b429f8104f7..8f4a5c1d3b27 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -82,7 +82,6 @@ static __always_inline void mte_clear_folio(struct folio =
*folio)
 	mte_clear_pages(folio_address(folio), folio_nr_pages(folio));
 }
=20
-#define mte_clear_page_tags(p)		mte_tag_page(p, 0)
 static __always_inline void mte_tag_page(void *addr, u8 tag)
 {
 	mte_tag_pages(addr, 1, tag);
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.=
c
index e817d49037a6..b622077135b4 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2288,7 +2288,7 @@ static void cpu_enable_mte(struct arm64_cpu_capabilit=
ies const *cap)
 	 */
 	if (!cleared_zero_page) {
 		cleared_zero_page =3D true;
-		mte_clear_page_tags(lm_alias(empty_zero_page));
+		mte_tag_page(lm_alias(empty_zero_page), 0);
 	}
=20
 	kasan_init_hw_tags_cpu();
diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index 78020e1abaa8..e7ce89c232e7 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -1074,7 +1074,7 @@ int kvm_vm_ioctl_mte_copy_tags(struct kvm *kvm,
=20
 			/* uaccess failed, don't leave stale tags */
 			if (num_tags !=3D MTE_GRANULES_PER_PAGE)
-				mte_clear_page_tags(maddr);
+				mte_tag_page(maddr, 0);
 			if (folio_test_hugetlb(folio))
 				folio_set_hugetlb_mte_tagged(folio);
 			else

--=20
2.56.1.839.g22a8290db9-goog

