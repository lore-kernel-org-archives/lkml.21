Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170418;
	b=JWEjLVNTuceSzqaV4EJooCS9zqnb294PPOpaIYJByLb19wtrSx9pbqbonuA6v/DyFgcf
	 pNx4IPr9XzwbPCjgfU8441JHtRWnpalpTseThTrQGpk2PIjvHLTDgTde/ilWWhFCLjsWv
	 7hgEXhmPbWr5ig0ZU9vKhW+zkWpexrexchdQhiE46GXglqIYC9q4ZAx6ZJiDQrnlIgpxW
	 IF17z8cGmFFSsH3wYb3MiqtQ/WF7lUKilz3AYuwZt5kxzQUPRjuTlax+Wik+FddIr87G8
	 yyTfbyEE5OmsIpGYPnSme5xlzBz/3qbhQdS/Lg7lykk5IGuBuEleTUFEGFE/Ks0zVbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=A/c/JGYwuSQv3dRm/HwovU7j/e5Kawr8SLgHyhMyp3I=;
	b=tDS76xXQwCdMkt8gxbwkYjl79h7jAW0q/pm3QShgZfzOfF9bLSi880ZuxmMp5LFyr9o3
	 ojBqX5PhiN/NrNt+e5owTnfsjNcZgvsj7UwAyCDI2oAV+KUxG87npEVLjdM9an3ZWqQiE
	 ZZEbQNP2r+pribgDloK8uondr1P4BduSD/kiPSdeVzddfx3Mzg3TYd8dNyt7/oXk08lGG
	 jdpfT/xAFYh9NrjcURbV6eq0F7DDkdUvcrKIiVzNSGI9tEInPyxbb4vFWICn44N62CLcC
	 D7p2TINBNHfk72Yvt131g3UyB6UTApU1lpqwlnIWDRIYzwy5BV9NI+zY1Otcv+5Qy8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Uq5Ff3er;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF36606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF36606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Uq5Ff3er
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4e937c5bd4fso11102797b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:13:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170417; x=1796775217; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/c/JGYwuSQv3dRm/HwovU7j/e5Kawr8SLgHyhMyp3I=;
        b=Uq5Ff3erPAv2MaMOhXWzMo252v5ZvJ9vU8qj3J56BRfSFbdsdE2na31k2BH7pB0wKU
         cCxIBtneyPeLp0asMmlotW3UrBGkdVDX8upSGgIVRAoazxP+8BxtOjBkjKP8PcaYkiFy
         EOmhB1GY5GzwZoNFbQL3SU3ViNkiGZ/n9oCGjtTy0bNWCR6tRyaHFgcl837ytR6rAIcO
         Z8uAjP3NggtWEwUrABJbMMtDyT6fFZT7wX7SWKzKX9wsxx75xSvcZmorsTtMvBABL7Hv
         zCZ72WYAl7ZUeaNd2h6qBjG3s6dVmecc5KXw3cOmbX6jHP5cFQi/h4Vi6umHwbke1ZTY
         8HKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170417; x=1796775217;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/c/JGYwuSQv3dRm/HwovU7j/e5Kawr8SLgHyhMyp3I=;
        b=sF9W3k8+X9B9AacRc6Q2ZGd0ebQnlLzviJWu9R9xdZ/k3CzDgyuNlVGkua1MuYX/DL
         xiJN6oYU3cV5Ck3+1JhXiVVzoPfFkouj2FUZ2HIeMUAkqCpiAJ4GH+cytkKd0vQACs7v
         FK5gKqBbeedZWpSCPJdcdvZo9SWpSW736GxWZlEkOqceGjjh5oNTKnek7E67UxzhezIZ
         ErJbcIf5x2tpxTCpQWP90b70IOzBojYj8AAvZ7PbunPnkskiLs4h+UIqUhGbv3HPu4IY
         sEs8TJd7LIrG/lxBcRuOggTfWPYsuIGpvOhdQBJY/qLIHw3BdJJmQdaOKylTf3KLO1uq
         Sw+w==
X-Forwarded-Encrypted: i=1; AL+hErGjBF8ev3qcWXM3SaJ6PH1y0yuLVZfzMpLsUINkbnT8XE0oJsuUMLqcQrD+wkAY0exvVaM6/XVY/VTy4VA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qjMbCMoQRA+v6w3jXgl9t6LeeIjMpF7lX8fM0+0xzB/YONGEj
	/YLI6k8IgoPOPsMY1opu9UhjhmJMvu3SDo37R4TWf6/mDARfirnJ4NJJ2YNFL1hveZAGptkVrta
	trTRQq2GsZAiIbHOQQjd89dMV0Q==
X-Received: from japo26.prod.google.com ([2002:a02:cc3a:0:b0:619:d17b:3366])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6809:742:10b0:57e:6453:87cc with SMTP id 5614622812f47-57e6453c342mr13765935b6e.66.1796170417106;
 Tue, 01 Dec 2026 16:13:37 -0800 (PST)
Date: Wed,  2 Dec 2026 00:13:35 +0000
In-Reply-To: <20261202001335.2306714-1-coltonlewis@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001335.2306714-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001335.2306714-3-coltonlewis@google.com>
Subject: [PATCH v3 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

kvm_record_guest_s2_mapping() unconditionally inserts a new entry into
both guest_s2_mappings interval trees. Parallel stage-2 faults on the
same IPA or retries after -EAGAIN can therefore insert identical
entries for the same nested and canonical IPA range.

Check mmu->guest_s2_mappings under guest_s2_tracking_lock before
inserting, and free the new entry if an identical one is already
present.

Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/nested.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 3dcf2ea54873e..fafa7f5738776 100644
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
+					     mapping->nested.last);
+	     node;
+	     node = interval_tree_iter_next(node, mapping->nested.start,
+					    mapping->nested.last)) {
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
2.56.1.911.g883d8bcb20-goog

