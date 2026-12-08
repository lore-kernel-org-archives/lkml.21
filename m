Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751178;
	b=MYhDs5W5AXsqvBOVMSslwxIUDIpmXVDNGFFt+RlYXaFLNT4Rl1w53zZ+pKy+Ho1kucOe
	 j1xMVeu1MJF0ptxK0LHqrSIQMVtBJJF5GEapb4K8ZxgoCfnxvNUEA0799xxjvi6UaVXpj
	 BwzpmFEtQjtH9P/hTCSxtPVooIymKFlcR9Bv2hYZ3NBZzbIMDEIOB72GhtMKZ+X6BeM/+
	 jvvj0ys32hn6GfJltCzMU5Bxq4tYnXsMEAs4bc67e/lMpFJOP4IuE53nqYu8PSVyMH6L5
	 6IDcmPisI0BkG0M92nOBBzh5YWcRvsdBl4KARi83vKOGL4EviDk2nZcd/zMX3hBT8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RLQP6Vmom1ecBDGcThHmXXmnAr5JmZ77KyLNr7ONNdw=;
	b=B8moXu2JJQmn1UgWIatyesqoYJRICYkL4Wg8QzNM/YHr2aSZm9Kw72irr8T5xMhhQCnK
	 n0He+j2yzuRAOa0nPp5tnOpJiTX3hUyBlbdFVMxgcIMXlovUU2lbuynU0YZ+y4zptoNPy
	 fNIrGGj/DdAeJqbe1xSwjwP54DweXo1FQtYAZop2Ogz+fK2TSONwZnNfrTTZiN8zgc70/
	 nb3uc0AM+amhffrarXTkfMEMyrekOrtVVXzOkxHOqjYUP2nNBs8RiPyi27W/0lFRDPenL
	 ++Zj66YBF7KqeJGNsiA4FkLG85pXQqagicPErIVlWe0SbVOwTeJzQ13r1UUE+R2r3Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zu88VQtS;
	arc=none smtp.remote-ip=209.85.208.69
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E392606A68B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E392606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zu88VQtS
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6b5654ad27fso7640a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751176; x=1797355976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RLQP6Vmom1ecBDGcThHmXXmnAr5JmZ77KyLNr7ONNdw=;
        b=Zu88VQtSbV2nViVaLBeEZFYogyZVop0eCdoMw6B6SD/1HLocs/AuxOC0FL1BOWhcTi
         UhFj0SXolWpzwakdDxhpwwX/Ml3bEaNJ6FJyic9Dbql2K/ECouuaOZjWLLEEYWL+UsmV
         AzOo3+OBzDLSYFT0Iu+Kx1w7yV01Sv3FdZGyshWO2DHZiXxVM1bbY7BTTDIeejegRH3C
         xOuFYpV0NMvQBLJLWLkqcjN4beRnYFVpYKIPxZSOJgXnzqtWpC6Kkz1661O8C4pbW7ZU
         UD6FpEEqzUVla9pAQrrdY01I1opwUXO+XTgRT5ZF/atKr1JNG74wMLaPzGS+tdesxoxj
         celA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751176; x=1797355976;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RLQP6Vmom1ecBDGcThHmXXmnAr5JmZ77KyLNr7ONNdw=;
        b=1C2M86UYuO9E3x8sHyPZG7aspeyJz3m2b952hqVvFZBhR2TzWYzrvC6nRqbiExxooa
         38SNNDcY5Ul+jfjM0Qu1LCFkNLgQf+zuj2LFsjA3mq4J7j3iJopLd5nsNo0BQ27gGwvD
         RSLNQPcSGZtZoF6+2G12yXDWh+uQbPDuhZzupPEtPovrudKc/ETBz3cwilf+gxFpAQbP
         0UEtIqDoOU3xQd0sz+Mg8A+dPujMRPpuB8rWpAkbMG/oxvbrMayiafb+aTWNmezffjl7
         vD739wAUWrrMZ2hpRmU6ZZAyaT8QeOO30Vt0Mtv/nMzZr5xWuloaocWMddHKM2ENriWH
         WHOQ==
X-Forwarded-Encrypted: i=1; AL+hErEvUK+0rdQbDR4JRvfUb/AQFrZsLs5UOf33Y8zvXWCKd1j1K/79LLMgwr/VJmoCCxr7HefS5vB5wjbLFMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6IEp1n7diKTRenUHit9hhqTX2SsdrbZByu77MqLxR6Ll0BGZ4
	ziOUthbP9yQB/6zeSlaL5sNDd4J0lcMhTz9zR1gmIXaSJRyGiWFwMGql7xCyVw/zIiY5wb+rJQz
	9OQg8O2qG4LWVHg==
X-Received: from edl13-n1.prod.google.com ([2002:a05:6402:424d:10b0:6bc:9776:1b52])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1d55:b0:6bb:7b37:2e66 with SMTP id 4fb4d7f45d1cf-6bcc1c0cf35mr8210409a12.28.1796751175426;
 Tue, 08 Dec 2026 09:32:55 -0800 (PST)
Date: Tue,  8 Dec 2026 17:32:46 +0000
In-Reply-To: <20261208173247.2014377-1-smostafa@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208173247.2014377-1-smostafa@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208173247.2014377-4-smostafa@google.com>
Subject: [PATCH v3 3/3] iommu: debug-pagealloc: Reject unaligned ranges
From: Mostafa Saleh <smostafa@google.com>
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

__iommu_unmap() calls the unmap hooks with the iova and size before
an alignment check which can lead to overflow.

Warn and skip unaligned ranges. __iommu_debug_map() only sees
mapped ranges, which should aligned, so the check there is for
consistency and hardening.

Suggested-by: J=C3=B6rg R=C3=B6del <joro@8bytes.org>
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/iommu/iommu-debug-pagealloc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iommu/iommu-debug-pagealloc.c b/drivers/iommu/iommu-de=
bug-pagealloc.c
index 348fc4c57ed2..4b49f89811ee 100644
--- a/drivers/iommu/iommu-debug-pagealloc.c
+++ b/drivers/iommu/iommu-debug-pagealloc.c
@@ -105,6 +105,9 @@ void __iommu_debug_map(struct iommu_domain *domain, phy=
s_addr_t phys, size_t siz
 	if (!size || WARN_ON(check_add_overflow(phys, size - 1, &end)))
 		return;
=20
+	if (WARN_ON(!IS_ALIGNED(phys | size, page_size)))
+		return;
+
 	for (off =3D 0 ; off < size ; off +=3D page_size) {
 		/* Unmap cannot tell PA 0 from an unmapped IOVA */
 		if (!(phys + off))
@@ -124,6 +127,9 @@ static void __iommu_debug_update_iova(struct iommu_doma=
in *domain,
 	if (!size || WARN_ON(check_add_overflow(iova, size - 1, &end)))
 		return;
=20
+	if (WARN_ON(!IS_ALIGNED(iova | size, page_size)))
+		return;
+
 	for (off =3D 0 ; off < size ; off +=3D page_size) {
 		phys_addr_t phys =3D iommu_iova_to_phys(domain, iova + off);
=20
--=20
2.56.1.987.g2ec0ab4260-goog

