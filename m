Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873103;
	b=GJRJQCZnrXl7/DSXMQ/tOHqQJTjRbTZc7khzXHw7/2iglPv0vCt7l3/Ll7DbGMj65X04
	 4gXusd9/mOtsBmpiw5pEk8yYAwKSpaFoCZsrcVxCrK5bLu1aBm/xjG7xviacxROLDT/kU
	 pa1UCDuX67YlSKWE1D/1cG4TEeFmg2LdkJTpmLeTtnxOXat1E3f58Tvm8jZiqdns+cchh
	 Ci5XtpfqQN3o9zuVIX3JmNGZTqL3BIqXtVHyUqMTezJk8TMTQxDFfUnu4HAkUOyQnYdYq
	 r9aIxjZSVrJHMv2fhElEPLA0l/YERqvfoW5OU7IKKMtgr22F5pSCT6PWOAC+LE8IP+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=DBY1XrtCS1KHfvavCXv3jqGDZJ5l3RejET3/Zepibt8=;
	b=cofToQkeovLC+CJ6CIpd9XPR8dCPIFkerzdqRHLfhcOu9lR9/W+m9WlgTeoBUAaLZ1WQ
	 /gWMtS7fbmXmen4AH0Pguhm0xUOWjEMCIdoA3gg1azuD374691Hea01s5fGn3qytfUQNm
	 cse3ojIGWSIkFUTvDGezfYHtDHvbA4+SwbZHPty2OJ2TqCLXfMnHbvo1deO0KiD0R5xU1
	 ZtKGZZgLeewWA8sqknKKX5BaHQOIbdr4ZwWdBVc3lqpQx16B0vjTdEcRWoJgW6UU2r/Oy
	 /6sqK03VnByQh6fYznUvfmdNXbviuK7Uo2+ttdiVcJE5+DZDKMbcLb6saU3SdMD9uEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SCLsaqGU;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB0EC606A6BA
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB0EC606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SCLsaqGU
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso1507119a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873102; x=1797477902; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBY1XrtCS1KHfvavCXv3jqGDZJ5l3RejET3/Zepibt8=;
        b=SCLsaqGUL5DZPeetHTP/VWAWwoeLS812AB2Ecr52EC1FbQfzdVGGR4B8ZowdfacwlD
         CVaspoMzwA5/p+t3vBQj7jcFoF9T5HLeQl7urxinSNwgcKaoQBhLk0EvTMRT9bXhx8Xi
         FkFspxvPwL0XZs/ldqekzoTshzEMhn9LZFcRIgOE2lNzFlJrp2rqUSjhpwRqIbmHWXmp
         tA8/quxObVrcMzy9RC+4JBnCTphQR9/pwekNEutRDoq1bGAjNF1HW3+yPgGJolQR9Qa4
         GqSq38M+Vl8RdS+YBbAWYxTMy/KAWzFEMIUC67prXDM1M9QP6o/F6zYYO9qm/zUpQEq6
         tMdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873102; x=1797477902;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBY1XrtCS1KHfvavCXv3jqGDZJ5l3RejET3/Zepibt8=;
        b=WQo5i1NisLwwdezwm72yqXJ4XSzJkFVVdOOyUOva/jbFgRcq0FKDAb1ejhyTpusIzf
         kLYNM0vNOdtU3kMnq7eAORtfs9hKC2b+uL6N4w1TyVS2kgHtDaT4irhEAg9Rn8gbVwBb
         k4WjWltoBhcMDL+xiFkXyQrqaaxejILmdexW51EgZUz4iYx3yNJYHW+GAA7Qe4wAXMxl
         2h43RI8VqGKrCLeNTmODeR2gO1ciqj3JhM77iHUxsPfNs+M+JXg1H8iBOd+MGaNfKFq6
         2QxYx7a4g93JY7NoMFzlPz/+s6ED2+eCV8LJmXzYkSsRQP90Ii0D/iriTXP7XuDazQtx
         h+Xw==
X-Forwarded-Encrypted: i=1; AL+hErEwiHwz0m8GfLB5JVJ4fcsdgmVNtR+APIN2YNlqNE9/601idyIp7KmY370pOOrdSzWm+t+JESAEwbVlfHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlERCrf/1EqHV1SGM4nsqCQdDzjj15pDc+G17QrwwPVFGS7Gao
	ta4kyMbNyqkvNdueBgCgbElsShdsVfvnv40Ln83jsRDibkC6FN8nhy2rQek6CFupHsnNWtQ/mEZ
	1kl6l2Dju8ru5j9CZW8LpYw==
X-Received: from pjbbt1.prod.google.com ([2002:a17:90a:f001:b0:3b0:994b:db90])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1a91:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b86f0eb867mr5208765a91.8.1796873102058;
 Wed, 09 Dec 2026 19:25:02 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:24 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-17-jthoughton@google.com>
Subject: [RFC PATCH v5 16/18] arm64: Drop BBML3 requirement for HVO
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

With PMD updates being done with the Access Flag trick, BBML3 is no
longer needed.

Dropping this requirement vastly widens the pool of systems this
optimization is valid for.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/kernel/cpufeature.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 5259c620c0ac..73b5f0130b38 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2076,12 +2076,10 @@ static bool has_bbm_through_af(const struct arm64_cpu_capabilities *caps, int sc
 	}
 
 	/*
-	 * We need BBML3 to support Block -> Table transitions without taking
-	 * faults, and we need HW AF support to support changing the OA without
-	 * taking faults. Both are properties of the local CPU (BBML3 support
-	 * may only be known from its MIDR), so this is checked on every CPU.
+	 * We need HW AF support to support changing the vmemmap mapping level
+	 * and OA without taking faults. This is checked on every CPU.
 	 */
-	return cpu_supports_bbml3() && has_cpuid_feature(caps, scope);
+	return has_cpuid_feature(caps, scope);
 }
 
 static void cpu_enable_pan(const struct arm64_cpu_capabilities *__unused)
-- 
2.56.1.987.g2ec0ab4260-goog

