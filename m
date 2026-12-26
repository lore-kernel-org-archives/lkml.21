Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319979;
	b=GYKrSiZkjG5duD0ORgT7AvNaeIxkFjOUOtyrEtixR3tZzPteaj292Wmd+OHj4DVGhCt+
	 FMtmifsTgkg6rsgFvhsyGzkhN0M+zKIMopjL7UBT3ByHfAfN/efSekQE4jE8gqx/LScvg
	 YztE1NAfX9PsJpqsmlIUrIPp3ZuZN88phhW0BGAQ0tjIG5s8JYyLwvZ44Y47QhqH9W3C+
	 ljJAh/4N1hBmfAAwE2DBtE+FZq2Eu9rO0uZw1j0OS6U4oMl46zoQNV3hW7tW8e5R3CnOW
	 9oadTit87cF3lIjmgVB0snTQzvez08HpL6TJPyMw6cW2pWMMFRXzNce2Shxb6Exut5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ib1TJUzIYXzjhIQDm64K42M5bSrtR60728ojfLOdI3o=;
	b=e+AtW+76XO1Q+OzUGXo6iIQVd6saeT95kEjjjIbybIayzdiAc0q9KKOqe+YDygDExfXZ
	 Ox4CbVA9hJs1/3AcaGH1VfNhIHfLkzg7LIEd8V8JYvX+oojQeyrdaSnUpsx4srtOKNDo/
	 jshVcQknwdEL9REad1Am85eFmUfkcgCxPv+TmppvhhL+JfVZgwP7nTcEvk/kvz7d7zcHa
	 QHkJBDMa9zrawqOP8cN4RNSe0s7folSHj7ocas0o8sVtLcaJCfkyNdrKqldyAfFzNHSuo
	 diNVSIxWqJFBBkt5HbmxNvavXmVoMdZ3teCHbdluOsDHHQdtfwvIyneu0m4uGQSHjTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppzH7TXF;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65213606A327
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65213606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppzH7TXF
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2681910f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319977; x=1798924777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ib1TJUzIYXzjhIQDm64K42M5bSrtR60728ojfLOdI3o=;
        b=ppzH7TXFDkpIcnF3PUIh/Pd9JNg3gFe8i+oeJG+LbmzHweatKuVlGNVoy2psOwNIQr
         DYlMz1IBgJ8DPN38RiAI0vrW7BUFKoBJWwuPFlniJBsYh5kcXwC1Ias3tq9+vImRmArx
         EHRe7zRJCsPPF3ijhMHLWoOwlPZ+AZIhcDpctNrBQZ1zmuuzdJ2eLQYGCin6GKM6F7cR
         86Ao6RDKjJiddGGYt9ZuNw9rZutewwziiD1Hs6OzgMRDxy6ahasPasc9dLeBsBGn6dcq
         9zbDj3ZLlH1f8hjfIJvxp23Sg4GihZRiGQUEeJzPNqPf1EwvR06pDH2+kToIY0l22JmL
         h+/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319977; x=1798924777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ib1TJUzIYXzjhIQDm64K42M5bSrtR60728ojfLOdI3o=;
        b=Yfphaxivql2CgFF1aDyy4cVj75ojOT85pk8wT3U1puRvRsBhPcnLBzeN/zAPx8GSye
         YW/BCb1CTWdx51Je14qbpOLiNKY09IaB2aX9spZryyHreE9hr8877dU0kZsW5Gjbtcr+
         T5Bh9a33qbR5NnAFOLgReZYjyFyN47HbYPOYeMGBhaanPA+UEuU8Y1G31lH0aAQJ5yM7
         wxGQ0jrW2f4oO53nhTOqVjNEyQas9QSKkkKDs2p8maVJee5pu9H0QeWHY0nsLbHY7moP
         5gb1WRo5VU6/L1VsNsJe0CUWx5F3xtM0WQ3+N3kr7IivKshxqo9LJbEkCk3S/1fMyG/F
         E4Pg==
X-Forwarded-Encrypted: i=1; AL+hErHOJV6iFdxGTt6aHCoOTus4PJ1zdI53Dmx6vViVhKNaLZ0v+AgaTZmBeS0GRJLqGQyDLnib2URJe3ZjSnM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvyebSiadr0ea2+ce9ozeNxGaeFzVuzhiG6vBQ6SRSL+ctQ+jg
	GN7+UrhH12wP5MlPZuC7J1LIrLyxpSNdGieIp2jDe1REyBPqWwvjXOfB
X-Gm-Gg: AZFdTZfwyQyMy7L//BAzMVSCFGEnsiFwK1fEewEaHBWuDGm8LGRm9IAMUgcFXpIcTId
	X9wUjJUfFUDxCNi6GpjZLm7TXVij0EDAecFhzPc+uZJPFXfTxZQJTfboAdHPiqFOjraMzjwZIOz
	Za/CZPixtpwK1/RLvsjfiddNtN1VKrVvsxkIeI5BezwSMEgjmRj30GFVm8UbQSiwpR7T9aHcAAU
	7z/bhsoEsvPBDL+3YNEq6EV61+ztlPB1IY1VG4zqpd+qIuydMJdKT0rPuqTm0ooPV6ShHY7Guxo
	f3KfhF/tiDdUzcL270U/iOVUSNRviF8YU3808uIm+lw2nZltzlMlzlKLZH4Zs42jh+PwEbqThzx
	Wd/TFNoRLIoc5xio9of5kxxI3Dpe/AdO96leSj9d83EIHS1CH3FacP8ozgWVW4lFKHBToZ9/z9H
	4GsaNHzVZGYIGM73mo0HZbk4l3Wnb8V2kbDbZloNuQqYaeHnvCiwsO+cDTAUeMNaWYBpYpFWF5J
	v0oD+lHENMpJz4ozEf+4XNdRUbVtb9Tw3IMP+RtCyTb91a6RcAhtm1UgdyWvHyPeRMLcMCvy8hI
	LX4uXW1iKVjPvwXs1ztsK3pt/RfH7p0nDZHIS3ee3d0rJ90POnQbJWHoTL9T8qsv008kedeuhd3
	ntKvOa5fcETpsOxsWXYuauQww3/AAdK8=
X-Received: by 2002:a05:6000:2511:b0:4f1:4fa6:62a1 with SMTP id ffacd0b85a97d-4f14fa66314mr12676135f8f.29.1798319976698;
        Sat, 26 Dec 2026 13:19:36 -0800 (PST)
Received: from localhost.localdomain (93-38-67-64.ip69.fastwebnet.it. [93.38.67.64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm50850549f8f.17.2026.12.26.13.19.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 13:19:36 -0800 (PST)
From: Guido Iaquinti <guido.iaquinti@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guido Iaquinti <guido.iaquinti@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] KVM: x86/mmu: Fault on reserved bits in nested NPT PAE PDPTEs
Date: Sat, 26 Dec 2026 22:19:23 +0100
Message-ID: <20261226211924.49393-2-guido.iaquinti@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226211924.49393-1-guido.iaquinti@gmail.com>
References: <20261226211924.49393-1-guido.iaquinti@gmail.com>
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

If L1's nested page tables use PAE paging, KVM reads the nested PDPTEs
from guest memory, via nested_svm_get_tdp_pdptr(), both when it allocates
the PAE roots and when it walks L1's NPT.  Unlike a PAE guest's PDPTEs,
which load_pdptrs() checks, nothing checks the nested PDPTEs for reserved
bits: FNAME(walk_addr_generic) only checks the present bit, and
mmu_alloc_shadow_roots() shadows any present PDPTE with a visible gfn.

KVM thus translates L2 GPAs through a nested PDPTE with reserved bits set
instead of synthesizing a #NPF with PFERR_RSVD_MASK.  If one of bits 63:52
is set, the root and the walk also disagree: mmu_alloc_shadow_roots() sees
a !visible gfn and leaves the PAE root invalid, whereas the walker drops
those bits from the gfn and completes the walk.  FNAME(fetch) then can't
reach the target level and hits KVM_BUG_ON(it.level != fault->goal_level),
killing the VM (older kernels WARN).

Check nested PDPTEs for reserved bits in the walker, and don't shadow
PDPTEs with reserved bits, so that L1 consistently gets a #NPF with
PFERR_RSVD_MASK.  Fill in the reserved bits mask for PAE PDPTEs with bit 7
set, rsvd_bits_mask[1][2], which was zero, i.e. setting bit 7 hid all
other reserved bits.

Found with property-based testing; fix written with an AI coding assistant.

Fixes: 0e3223d8d00a ("KVM: x86/mmu: Use dummy root, backed by zero page, for !visible guest roots")
Cc: stable@vger.kernel.org
Signed-off-by: Guido Iaquinti <guido.iaquinti@gmail.com>
---
 arch/x86/kvm/mmu/mmu.c         | 11 ++++++++++-
 arch/x86/kvm/mmu/paging_tmpl.h |  5 +++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index d2939eb4f50d..14fc9a55d27c 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -4231,7 +4231,14 @@ static int mmu_alloc_shadow_roots(struct kvm_vcpu *vcpu)
 			if (!(pdptrs[i] & PT_PRESENT_MASK))
 				continue;
 
-			if (!kvm_vcpu_is_visible_gfn(vcpu, pdptrs[i] >> PAGE_SHIFT))
+			/*
+			 * Don't shadow PDPTEs that can't be used to translate
+			 * addresses, accesses through such PDPTEs must fault so
+			 * that KVM walks the guest's page tables and injects
+			 * the appropriate fault.
+			 */
+			if (__is_rsvd_bits_set(&w->fmt, pdptrs[i], PT32E_ROOT_LEVEL) ||
+			    !kvm_vcpu_is_visible_gfn(vcpu, pdptrs[i] >> PAGE_SHIFT))
 				pdptrs[i] = 0;
 		}
 	}
@@ -5577,6 +5584,8 @@ static void __reset_rsvds_bits_mask(struct kvm_page_format *fmt,
 						   high_bits_rsvd |
 						   rsvd_bits(5, 8) |
 						   rsvd_bits(1, 2);	/* PDPTE */
+		fmt->rsvd_bits_mask[1][2] =
+			fmt->rsvd_bits_mask[0][2];
 		fmt->rsvd_bits_mask[0][1] = high_bits_rsvd;	/* PDE */
 		fmt->rsvd_bits_mask[0][0] = high_bits_rsvd;	/* PTE */
 		fmt->rsvd_bits_mask[1][1] = high_bits_rsvd |
diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmpl.h
index 939a10fc1110..53cc1720b405 100644
--- a/arch/x86/kvm/mmu/paging_tmpl.h
+++ b/arch/x86/kvm/mmu/paging_tmpl.h
@@ -359,6 +359,11 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 		trace_kvm_mmu_paging_element(pte, walker->level);
 		if (!FNAME(is_present_gpte)(w, pte))
 			goto error;
+
+		if (unlikely(FNAME(is_rsvd_bits_set)(&w->fmt, pte, walker->level))) {
+			errcode = PFERR_RSVD_MASK | PFERR_PRESENT_MASK;
+			goto error;
+		}
 		--walker->level;
 	}
 #endif
-- 
2.98.0

