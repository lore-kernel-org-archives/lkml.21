Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319981;
	b=xgVQ/gccmOztwCy2geOstrIWjsTw7s/pdYY2kz7zyNmYeVZwgYDqM9hB5Gj3wNbg0Td2
	 mTfDcjzDar5M41zd7o6M1toa+oaZj/gzJPVFzMD2YeehDBLGYuH33/HDMRAMg8Du5/XG4
	 zn1t78QUVveW4u8GdWq/NoVf8gVmLDx0vnn0YyZM9MkXUzxSTB0PQx28ehune9D2VSyew
	 2yizXp75brxVUH8LsSBavao6jzr1wMYz8/tg+o7eLWCD1lmFwYbkcsp1cNdn7q9ASioKo
	 FCFd0bMFD2Eqh8zhrYXdUxskHzMXd7SqLYHFRv2vDE2cybItEiMkJy8SheGx84DyBCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XXLvFEr2XaI5u/TQFWsjkt1Y4X5e5vy8ypAi6lkcVFQ=;
	b=LvirNgFr+3uHPH2mYFS135pAEBo5RKdP7oB3nupwJPMK65uLNX65k6/qFJXB5mDDXQ0G
	 2Ju04n8bbXKj7ddwFsK6Sq35LUPvOP9KhJ2Xt3CdfPCFpJbMj8ZokY+RPhAZeqVUAHg+f
	 2l7cafKoCmHp1IU3URG2/noz9ud3fS9elcQz1g6flnLQUs1r7lmCih8VE+mOTbuJsdASg
	 YrNYs6QhL5CBn0WaeBujyGHQmy6hNCEeBNe0Cz/9DQSgbPLXp/xTQtIaEEJxoAX56gY5G
	 Koiate65pgmRyQU9Co45gRybc2qr48oWzqybFC4YDhcwVj5MEyekj1b1sSODdR2j8+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsTivITv;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168F9606A331
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168F9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsTivITv
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1540b4945so754720f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319979; x=1798924779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXLvFEr2XaI5u/TQFWsjkt1Y4X5e5vy8ypAi6lkcVFQ=;
        b=jsTivITv0SECjrt182Zznc2Q/fQjIFFRvPPo/hVv7IneMuM/jfde3jsebmJaVQb9Ke
         N+VZqM2iG3qSnj8f9OTMME7YZya5Ax4YUegHXBdwU6K9TBuxcXetJz9hCxwClP3PBlV/
         o+0Q331P7U9TaBx7yfMkaFb+LzC1CmAm4yTwkPkQbV/i1bRzLU5aJZWeqa8j80X5EmiH
         q8kCtj2DW0vXkkMAf0QP+2J8N+bvdRKHmMLEvOGJLojAeS2V3g25Sox+Gmzpr73NwmVO
         2c+3XKGq4sX5ttziwEZ9X0/WTX45e7qtAGLKVqyRw3SmEnXojBpoKFTbW3COAB6vdAk2
         SWDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319979; x=1798924779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXLvFEr2XaI5u/TQFWsjkt1Y4X5e5vy8ypAi6lkcVFQ=;
        b=xw/B78pLTty7PX85CPyQOyR0mZFCTrO3VJN4BACSrFDHOl2W3yEvWmbgMczYeQ6OXQ
         aMNdYnGyY9xPA+SpaToTuFZFpEs52VSgqLhVPlCaaXjSqP3oOksC79/1HERKANUkq04e
         jzPEsQStDHhX8chCXa//gnBvVoYTQEI+gJmnHhfPkfFpNCnbBcQs2vdIsWGPhZzCLbJH
         RCmW4j8K579RhOkV2kI4V60THegwUTe6DpX3wut2DHPKGWr3Q2tKv79NZIGvmDLMxA3j
         OrnQ7Byr/SGaLJgD04GfaD+v+8ZzARBgaadZ+VsdZR8jJvXKNiANJPc8Dnml817kD5mm
         8UYg==
X-Forwarded-Encrypted: i=1; AL+hErGgujgAFP5RAKDbzyz3KnRcUTg1SUV3y0xW/4lrTEUpK10WLaQHhWRfsnrW703bxiwqbNqoee1G+U/Me7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNv65SEavGyZ++dPUNTSpPMCA/705/cvhgkNCXkDFJnK9imLY9
	sERmr2LISxGkRUG5mFEoiTFjUvCrNiD/GUFu8Sn4MrU8x5bNOrT/iKxZ
X-Gm-Gg: AZFdTZf8LZWZqlkGCCsxRUKVc7taszs6Ut8D0YhL2AiA9eP83fkHccVp+q8StgCltIV
	gYXzeu659jwhfmdWRt9JDVVE1LfnqpyWwSLfRrr5jqpHx9ZeTb046bzwdnSGdJ+RySWJP4pzSxW
	cnH2k8+k1i869f/02bwxDkMhlTWHrYz23zLruHtSJgE71Lf/459JvP5KCZYYVS4GV7EcNV4wak4
	7xZiTB/isBSlRB46ZfEFoxsSkFUaBWCArmeaY294gB2MZh5/gCOKrlOK4a7JRhx2a0S1msjMzzp
	XWSY/YZ1Ur+iP2fEnuHXl9uelcFZY3OLjseR6MoilYEW4JkkOeC0A2jzA67c8PMQta1UD4i1IQQ
	HM3Oskwd6+YMA6aRczTZasq6sVbuyogYHfe+a7V4nnO5z6HJggltMZWuiFBO8REvVXaUpd3mq5/
	omQ6s7TJ3c7/a4URnVHc6eOR/kz/c2cPZ53R5jkoYJc+4S6fm7qVWzyqcXTYNZTG+lfvoNunyqa
	w3ZhnGoXdJdH1AEF7UwhiAnFDUhzWYtFHWRnfv6sUCPN4Cr7AfI72KVKIc8Jk3rhJqweumHN11r
	B0JV9irwWDUunULvvgGLKH/bWe9iTw55nVibc2G47ohZA3f7ZBLA7TS1svl+PRhnv+V+tc/E/0N
	UwG+Cv3SN+aYraMpSrdl3obhGmat/AfI=
X-Received: by 2002:a05:6000:2f89:b0:4ef:e174:88e2 with SMTP id ffacd0b85a97d-4f00dee9eb6mr24415274f8f.23.1798319979451;
        Sat, 26 Dec 2026 13:19:39 -0800 (PST)
Received: from localhost.localdomain (93-38-67-64.ip69.fastwebnet.it. [93.38.67.64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm50850549f8f.17.2026.12.26.13.19.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 13:19:39 -0800 (PST)
From: Guido Iaquinti <guido.iaquinti@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guido Iaquinti <guido.iaquinti@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] KVM: x86/mmu: Reload PAE roots if a nested NPT PDPTE has changed
Date: Sat, 26 Dec 2026 22:19:24 +0100
Message-ID: <20261226211924.49393-3-guido.iaquinti@gmail.com>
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

KVM doesn't write-protect PDPTs, and reads nested NPT PDPTEs from guest
memory on every walk, i.e. a nested PDPTE can change after KVM loads the
PAE roots.  FNAME(fetch) assumes that the PAE root for the faulting
address shadows the page directory that the walk went through, but never
checks it:

 - If the PDPTE wasn't present when the roots were loaded, the PAE root is
   invalid, the shadow walk can't reach the target level, and KVM hits
   KVM_BUG_ON(it.level != fault->goal_level), killing the VM.

 - If the PDPTE now points at a different page directory, KVM installs
   SPTEs derived from that page directory in the shadow page of the old
   one, which other PAE roots may also use, i.e. the shadow page no longer
   reflects the page directory it shadows.

Free the roots and retry the fault if the PAE root for the faulting
address isn't valid or doesn't shadow the page directory used by the walk,
as is already done for dummy roots.  Note, this relies on the walker
rejecting PDPTEs with reserved bits, as KVM never shadows such PDPTEs and
would otherwise retry the fault indefinitely.

Found with property-based testing; fix written with an AI coding assistant.

Fixes: e4e517b4be01 ("KVM: MMU: Do not unconditionally read PDPTE from guest memory")
Cc: stable@vger.kernel.org
Signed-off-by: Guido Iaquinti <guido.iaquinti@gmail.com>
---
 arch/x86/kvm/mmu/paging_tmpl.h | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmpl.h
index 53cc1720b405..0cf0d97dacaa 100644
--- a/arch/x86/kvm/mmu/paging_tmpl.h
+++ b/arch/x86/kvm/mmu/paging_tmpl.h
@@ -704,6 +704,25 @@ static int FNAME(fetch)(struct kvm_vcpu *vcpu, struct kvm_page_fault *fault,
 		return RET_PF_RETRY;
 	}
 
+#if PTTYPE == 64
+	/*
+	 * Similarly, load new roots and retry if the PAE root for the faulting
+	 * address doesn't shadow the page directory used by the walk.  KVM
+	 * doesn't write-protect PDPTs, and reads nested NPT PDPTEs from guest
+	 * memory on every walk, i.e. a PDPTE can change after KVM loads the
+	 * roots.
+	 */
+	if (vcpu->arch.mmu->w->cpu_role.base.level == PT32E_ROOT_LEVEL) {
+		hpa_t pae_root = vcpu->arch.mmu->pae_root[(fault->addr >> 30) & 3];
+
+		if (!IS_VALID_PAE_ROOT(pae_root) ||
+		    spte_to_child_sp(pae_root)->gfn != gw->table_gfn[PT32_ROOT_LEVEL - 1]) {
+			kvm_make_request(KVM_REQ_MMU_FREE_OBSOLETE_ROOTS, vcpu);
+			return RET_PF_RETRY;
+		}
+	}
+#endif
+
 	for_each_shadow_entry(vcpu, fault->addr, it) {
 		gfn_t table_gfn;
 
-- 
2.98.0

