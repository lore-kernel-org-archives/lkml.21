Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170417;
	b=ESIPA9TwRswGN9wmrTFU0DE/1MJIcuqISR8oJXTi/kjt2c3LoiJ3heM3tp3YqXk7Pe7H
	 xxzqN1Sadyiv1FToZB0/nYSQvKoxJkXdjnQBA5+UKeLEKvEzz7lns6lA6OXsGK+jAD/Bf
	 EeClRIGYOqkIu1q90No9b4GFqoWUGHIvfVPIq9zmMSXxYVUYCdKKdFP/dElCQDq+2Eww6
	 KC2OoBVSeYfFu0Bj2MU5wGtL0O0+rMGfJXjFT0QF1/EfClWqxzXakxrHp1jCnxi6qG7Yc
	 Jj/R1f9sz+32jj/ya1rmSL3YtMhSFksQkpbNEIrzbkJXcSQuNQ+TYV7YYsU/hNF8JAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6ubN7lpVy5IhYSvhZOUjx0AkeER6q/clQ4Gug0ifQPg=;
	b=wK75hdj7ApJ6WlEUlu4WyuwBN+IKYuIISxYQowc4DByZw5PgHjT5Cp32UBScyDsOC9ow
	 9KgNOB2jr5a6klLbyFDEw8ETkweVfI/zoBM6ld+1ZQH1a/flb3y33k+C7IqFxt6jRgWeR
	 juqr2dl+FhMjVL6ro/4PbZJBXhThv4iAQPf2PyoTtMGzN9skbXJVp8ucV9nAXGIk/Ol3R
	 KfJLDQE+TrGLwJc04j2sDh985QtY6EYlvA8DN02x7b2Lku1chUyLJBq979TzfafzSM/Db
	 xj3NM948Z06iPn9lKBL7CiYaewLdtplSX6Ut9vs2PNt52/BCeDTRfbOqsYY5i9YigOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=blqVVcyc;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C4B606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C4B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=blqVVcyc
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4cc89e86e4dso14599677b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170416; x=1796775216; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ubN7lpVy5IhYSvhZOUjx0AkeER6q/clQ4Gug0ifQPg=;
        b=blqVVcycmPkSKDrdO7WgKuRO3qvzk3gZLsScvCP223SPvubZBOssMc/oz2fSLqnNLm
         3o3zbAQOCvNNJ8HGngwpXdxnNYTXnKxTARDxAyiqoxb/U525Ih9wl+Jl5HZuSI5s2f3u
         42ml8oSMfKiPX+OVlya3WuHqPZeNP+S4Ru0ItDx5Y63FPqSrU85GJQXnz56Ky2ZCW/Ki
         gIiWXnfh7YvLSDGwnG9GYTCT3PYws2PzvvW8QBvny18whBC//a3Rq449TZREsqINrAE6
         ADZ4/Ltf0B1cq/gBteHkqjZ0m/fRVRAjRc+lUX2X3b+GsMAOu64kIFd6/c9UOOKYSXdv
         doDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170416; x=1796775216;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ubN7lpVy5IhYSvhZOUjx0AkeER6q/clQ4Gug0ifQPg=;
        b=XOb1E5AGcf3NcL4jn1eQPChLE/n4qwTmv70VC4G0/E7XrHsYjd/zdKUPHu1tAlnZE9
         RU4h8kvfiG4xEhPF9bsWKYjTf66XHx3Ly3/4qIYcwO7qpFiZjFv13fbnOHt4nNB+Y3fh
         CacNdPahwqD+dCmUOqtAzTxNlhJTPbtb+kEZl36UPlXGjTdZNGgGkBKgMyv3d2B2E/Yl
         gWaGhy7+mTHxRUyv69U2M1g3iHN2HtxdKUjB4eewwvRsdOr99T8sY5zHBYGoQ1/0lOw4
         BNFg05LW9bZ8m2c2l0mvFDKrQBDrHBBvymN1j9p8yyYT3Z3h1HiokwvIRAwoS+0CGbQH
         Qjsw==
X-Forwarded-Encrypted: i=1; AL+hErEZfuW+/jGNZIEJYg/PdK4+1NpbdQZMes1Fx4FrLkieYlZUkAtHOmfprv4KWS9Llb9MBSQyoGaaxlV8y/E=@vger.kernel.org
X-Gm-Message-State: APuU4Z99w7Ug0CYL86xnN6dnNiKWF1HnK9wQ4y3QLp/4yV8JeNbuHR5d
	jzcivb6iGgr9siRRnxHowbzFH7KyZspmIn6kz7Cv2G2mAipV84whCgV4NQ1plehQKnFaWkk5kKA
	30lBFECxj6qSfB9FlVzpihqHmpg==
X-Received: from ilben14-n1.prod.google.com ([2002:a05:6e02:510e:10b0:516:ba98:55b6])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:319b:b0:4f5:eaac:5173 with SMTP id 5614622812f47-57a0b84fa3dmr35022035b6e.57.1796170415520;
 Tue, 01 Dec 2026 16:13:35 -0800 (PST)
Date: Wed,  2 Dec 2026 00:13:33 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001335.2306714-1-coltonlewis@google.com>
Subject: [PATCH v3 0/2] KVM: arm64: nv: Fix stale and duplicate guest S2
 tracking entries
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

When kvm_pgtable_stage2_unmap_tracked() is called with a size smaller
than a tracked block mapping (such as from a TLBI RIPAS2E1IS range or a
TLBI IPAS2E1IS with a 4kB TTL hint on a 2MB block),
kvm_pgtable_stage2_unmap() clears the entire block in the shadow stage-2
page table while kvm_remove_guest_s2_mappings() leaves its stale
tracking entry behind in guest_s2_mappings.

Patch 1 checks nested_start in the shadow page table with
kvm_pgtable_get_leaf() on partial overlaps in
kvm_remove_guest_s2_mappings() and removes the tracking entry once no
valid PTE or child table remains at its tracked granule size, leaving
compute_tlb_inval_range() untouched so this series is independent of
Marc's sub-page TTL fix [1].

Patch 2 avoids inserting identical duplicate entries in
kvm_record_guest_s2_mapping().

Tool-generated content:
- Initial bug discovery: automated LLM-assisted audit of the arm64
  nested stage-2 tracking code.
- Patch and text drafting: interactive Gemini session (patches, commit
  messages, and cover letter).

Changes since v2:
- Drop the compute_tlb_inval_range() changes and return to the v1
  kvm_remove_guest_s2_mappings() approach (Marc Zyngier).
- Simplify the Patch 1 commit message and comments per v1 review
  (Wei-Lin Chang).

Link to v1: https://lore.kernel.org/r/20261119185105.626343-1-coltonlewis@google.com
Link to v2: https://lore.kernel.org/r/20261123232647.3733149-1-coltonlewis@google.com
[1] https://lore.kernel.org/r/20261123182312.4842-1-maz@kernel.org

Colton Lewis (2):
  KVM: arm64: nv: Remove unmapped guest stage-2 mapping entries
  KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries

 arch/arm64/kvm/nested.c | 66 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 61 insertions(+), 5 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.911.g883d8bcb20-goog

