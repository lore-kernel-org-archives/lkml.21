Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834488;
	b=tfHCg+s5XwOB4RlfD+uW/RAC13w1OrdUJB5X2KGI73nmhx47b0+hIjqbTW2Tm25N01tn
	 l88Q+YwMIwGaG1QhWRTbhD7SoAqLsrgn24lraik/0etb0HmV+GW1uyFPYDX5VuEhO99L/
	 jbU3NtIHhFvmroFd6pz6Lji1MxZ7bPAuJghriwORRlzN7AA8iqs1l33gm69xrI3zV9bM5
	 6v21kTWlTq7CcdDBiFbMOBK/FGKx0IR6lD5QB6hnz9QAY/Url2tlOGuGkZXDGcpsC4Hmc
	 e5llC9EKERLz+uwj0OcAZZn5FfI++IHHA07Ml8yncMnTYJEFmVPKVR/AQfzAr2q9ReA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834488;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=kHl0DqFAmNFikb8uCrPxlQqMaf5RPYxWWCZ166edeFg=;
	b=1aPXlQldqQWV1pDEBFvw7p9nPxnUz51qMvJV5gwzjdcb8z3f6nTrWcUZ+EYtBlPJfztu
	 cyA7UCociZMlpR92FFvU1u4OsXgGHIV5I3pQoaEgasuPdwULo8BatheANSbJwvtqs2lIN
	 6AtqtbK5BntvcXRHMdSDgK/f0275HR8mtypI3amPSwSFiAmuuJbuidktexZZ/9BCV98cB
	 8SypwSXFTrVBpCOuVTYg9T0bxIsZXOZpak04fcsYZrQVvWP+f/Xu7mCOCvSlLijgqYOb4
	 Bl1QiM5xHm+NcBxXgcwLaA3hPvz6wzlHRjcnxs7zB2G7B7UNvOxffwTCEe3RWbbTsrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G6CNgFnF;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BB7460A381C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB7460A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G6CNgFnF
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B99981476;
	Wed,  9 Dec 2026 08:41:24 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C2B953F7B4;
	Wed,  9 Dec 2026 08:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796834487; bh=QlrWrGhsfFVSFzX8NFSS5ubQ5yMvKApPSX+1dZV6z8k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=G6CNgFnFNNM1wrYaofCe0SeS5X15DlLsV1qzZkAl+ycIsT2Ghxj4qVv8KsmA88Ep/
	 e8Id8ZhAe2OH+tFBZOk9CZ/4uhPfYhIBrBBU9EtwNhvqeYH1Hv6NY3bEyPe1Mfp+NS
	 VlmeTF6T/ri5+m/yXW4sjhUv10Z8NIBRY2WjH2lw=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Wed, 09 Dec 2026 16:40:58 +0000
Subject: [PATCH v5 05/13] irqchip/gic-v5: Honour ACPI ITS noncoherent flag
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-host_gicv5_fixes-v5-5-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
In-Reply-To: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
To: Marc Zyngier <maz@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Timothy Hayes <timothy.hayes@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, 
 Jonathan Cameron <jic23@kernel.org>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Fuad Tabba <fuad.tabba@linux.dev>, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

The ACPI ITS probe passes its noncoherent flag to
gicv5_its_init_bases(), but the common initializer checks a DT
property instead. For an ACPI ITS, this always selects coherent cache
settings and skips the cache maintenance required for its tables.

Use the noncoherent argument, which both firmware paths already
supply.

Fixes: a97efa5ba5946 ("irqchip/gic-v5: Add ACPI ITS probing")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
---
 drivers/irqchip/irq-gic-v5-its.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-its.c
index 5f9fa80ea6aa6..9e8077dada5ef 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -1135,7 +1135,7 @@ static int __init gicv5_its_init_bases(void __iomem *its_base, struct fwnode_han
 			goto out_free_node;
 	}
 
-	if (of_property_read_bool(np, "dma-noncoherent")) {
+	if (noncoherent) {
 		/*
 		 * A non-coherent ITS implies that some cache levels cannot be
 		 * used coherently by the cores and GIC. Our only option is to mark

-- 
2.34.1

