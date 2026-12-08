Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771038;
	b=Gx7mwvhiE5MXj+5eX48qQ8Hmb9sV3MA1fTMv6aLzZ4aPezbB928YBGqo7e0d5Uq5Mf0i
	 QwMYtHOsZybmH+rzWFbXJkHoyE62T/kUNc5MlMThHa5AdpelLW1yEzhRTIeYpkjTrtvQ6
	 VpTXk0Ur2JZjlMvXf7IsVUElkYUbw2XHyIEY0nBe9LQ4cx0RNdWyDnx5COGYYJn8WYaQJ
	 gFg/yoveU4k9krzcNz9DSDA0c2qOuwOhctT4UkWHDtfhopP1npbUZseLpZyBCcPk85z2G
	 ZjZ1BJVEYSMeJwIMq0afaT2P/JNCXzILcdi3y9H5bufIgv7S739yzbVyCfeee46XNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=peE2uOvzaFQ8i3Fgs/Xc688UXnZasS1WRH+CkLb2h24=;
	b=XifOCVlwh8vBWP4aL1yrvweDRBEzce9sC2wpU3mFw2BP+iQWob4e/sfk0Ni1v8RGqiLa
	 erWSr0JrQtVq7xJymemFR9teDu4/+RMgD9w735LnInzIvlUxWL7j8wq5VNVeG4p6Q4JRB
	 jXfFbGkgz+0QxQhGhnwSInjbVT4IaRufYG6QDicbiuhRRQDZy+mcQOOWoJmCJEdGOfLk2
	 Jdaa1U89/H0U0ZSdjo+WUb11wpjf4aKHAW65D7dr4cV/tAyPukolComEqpnEWMceUrusK
	 dBsAYkJeAbjzkVqTlfcPMfxcFptsysIkTS0rQY2BH98QwK0JY3XbJtGeMGRdm79OfoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WvVE0qEh;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBDE606A689
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DBDE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WvVE0qEh
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-862b952fb06so175307a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771037; x=1797375837; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=peE2uOvzaFQ8i3Fgs/Xc688UXnZasS1WRH+CkLb2h24=;
        b=WvVE0qEhqiRlghlmfoVfbBxh/u1mfKWQe89ctSv9aKhgm/uZyRUoYitwpfTmWknRrD
         sk1bzr8q2fIWKJ4pZKG884xgFsQ2GHXUnXR9Lut3fKh/sjIkSeuVnEzvVNhMWroBTT3i
         qIcaVaky31ZR0aBuKa4OnaOhqymbg0fR8J329clCpZltkDXtIj3TqjNHuHmGrtupHDNP
         /t1SrIkYZooTWkT6rfUMReCVEn3LGz02+UDR8MTQkm+lmeqP2IRzkUzxCKYIlmtVHgZd
         JkPpnnlKrFUziDFvftz1SF+KQmHXv7sFCTKBVdquW2pn5K3QOBADPX6EOCvcEcfYC8Cj
         v/Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771037; x=1797375837;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=peE2uOvzaFQ8i3Fgs/Xc688UXnZasS1WRH+CkLb2h24=;
        b=YAIRt2c7CMxMMta4WuIeqEfouz27Itd7ampElL7M84ANb8T44daHft+/s1AHpOaOiQ
         VmYqiEPukjLKsK0TyoZoYcviJ2018dGA5Wv0r4M+g8XiuMtssi7x0RwFlAW9wi65/SOQ
         miz+qr8FNpG9rv+JcKOXX62Xz+i1lj3CDkLRV7HxWNZekNkfdtGBbmp9IjRzprsXlygB
         esA1fHXnNpoZf9RAV9krd3kwMeAThgAlA1PjPi8yBjBGe2XMK8A8szVtVQJHmMWMAtLU
         Wt1IZZO/77y7lrGuixk06F9S6S0aDgnMsTt0vOZvPmFQk1D/qclDZRkqU8MrOWheYNh9
         xBdA==
X-Forwarded-Encrypted: i=1; AL+hErGMIv5L4+2JOhjfMQqKzyBie+nPeXeDnKAAfkSTkAE6+SFw6c5BVdtvBtt6xO5qU7t3sfO0OXwFzG8A8i0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mHvEEXWyXdnU3DTLv0PLqT1LaojGMWvFuC3glJuprT+bNT7ox
	KGXKogi/JXVad6UnvmvV702KVYa2CJogAZbUHpp5Bo+nne2/3UrEmCWinBNtvxFeR6F/ZQ/Xz6A
	LvBFhrQFbowECyr22Cx28dj6V6Q==
X-Received: from jabkq10.prod.google.com ([2002:a05:6638:900a:b0:624:4683:b9])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3a0b:b0:57e:6453:87cc with SMTP id 5614622812f47-57f93fc05dbmr759340b6e.66.1796771037209;
 Tue, 08 Dec 2026 15:03:57 -0800 (PST)
Date: Tue,  8 Dec 2026 23:03:53 +0000
In-Reply-To: <20261208230353.1005512-1-coltonlewis@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208230353.1005512-3-coltonlewis@google.com>
Subject: [PATCH v4 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

kvm_record_guest_s2_mapping() unconditionally inserts a new entry into
both guest_s2_mappings interval trees. Parallel stage-2 faults on the
same IPA or retries after -EAGAIN can therefore insert identical
entries for the same nested and canonical IPA range.

Check mmu->guest_s2_mappings under guest_s2_tracking_lock before
inserting, querying mapping->nested.start to skip entries starting
later, and free the new entry if an identical one is already present.

Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/nested.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 3dcf2ea54873e..29ca039a90e9c 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -904,6 +904,30 @@ static unsigned long s2_mapping_to_nested_start(struct kvm_guest_s2_mapping *map
 	return mapping->nested.start & ~S2_MMU_IDX_MASK;
 }
 
+static bool guest_s2_mapping_exists(struct kvm_s2_mmu *mmu,
+				    struct kvm_guest_s2_mapping *mapping)
+{
+	struct interval_tree_node *node;
+
+	for (node = interval_tree_iter_first(&mmu->guest_s2_mappings,
+					     mapping->nested.start,
+					     mapping->nested.start);
+	     node;
+	     node = interval_tree_iter_next(node, mapping->nested.start,
+					    mapping->nested.start)) {
+		struct kvm_guest_s2_mapping *curr;
+
+		curr = container_of(node, struct kvm_guest_s2_mapping, nested);
+		if (curr->nested.start == mapping->nested.start &&
+		    curr->nested.last == mapping->nested.last &&
+		    curr->canonical.start == mapping->canonical.start &&
+		    curr->canonical.last == mapping->canonical.last)
+			return true;
+	}
+
+	return false;
+}
+
 void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
 				 gpa_t nested_ipa, size_t map_size,
 				 struct kvm_guest_s2_mapping *mapping)
@@ -924,6 +948,11 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
 	tag_s2_mapping_mmu(mapping, mmu);
 
 	guard(spinlock)(&kvm->arch.guest_s2_tracking_lock);
+	if (guest_s2_mapping_exists(mmu, mapping)) {
+		kfree(mapping);
+		return;
+	}
+
 	interval_tree_insert(&mapping->nested, &mmu->guest_s2_mappings);
 	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappings);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

