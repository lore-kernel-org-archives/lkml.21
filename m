Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834480;
	b=Vz6zPNZnhlLh0nzLM+WDKoxstmkGn8WXKY8B2F0lqE97sHpiKdbimlW8Rgb7aBPunhV2
	 AQMr3BPo9aX22XmTRnI4Rm+mbCCvYCNsfVBz1UI5a7rI3uUDmlO7a35k6Pm6ul+LXPLIT
	 RhPsr/4hyvloS323dmmtYGvhi/N8HdHMod+vPzAHNq/fLphugbsYhyx1osbJCdhJUSBpH
	 GEwFD8vyTIkVOJ+vePpqlngOl+0a/4lBSRUZRp7mxkD29NyiLzxRFrNl9ZnSSR7/jJKOL
	 sjnLB1sOKGy4YiOJONN88lFCu4xb2FkH0m+BvGHxfjVZUufjmwvJRKhoVjYodG27sdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834480;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=HetZMwKp3uMXUmmuhJ1tWk6XOEE/Rc205kkwSLb8JsU=;
	b=TOPUmH7dOkn9Ils5qhI3Sh0FP7UZaKRkq82rlkHquFU0DL040E5jj0LT5Y7TdQSNUVHY
	 0cyEi4j4p4zBQ1AZG73rDVl/N7rPbVRtLsKJRIu6ipnaI3Wc5dnk6SFQWOvfxViflx1CI
	 7I285vC4+U2QtgNkFK0nXZZ5XxUL24lNrdr869pijb7OVv6BXzZc6jEr/ZxxzmrgbRsUs
	 F0y/CxQA8MLszTTNaW8Px5nVZ8CNt5yQYNOn9WwQ42lme7tg9I2w70RDzZ+MdMeMOorGv
	 3v/ZAezK8JUIcORdUPQPrXh/doaHLmzriPVO68RKfeFezMKAWVbAyQxtnCo9gNPSWDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YfGee3Hy;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CAD53606A69F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD53606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YfGee3Hy
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7EFB11477;
	Wed,  9 Dec 2026 08:41:16 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8715B3F7B4;
	Wed,  9 Dec 2026 08:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796834479; bh=d9Kuzxzi03cDaElOfiruuHjiSOs8Nf+x2BqmNFxNIGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=YfGee3Hy2YLcPZWhdGd6UgDyEgy5ZSBDiJ4zyyy1O9lIp61At4LsHh+ElTZ36I6pD
	 h9bZ3TzngYuNVYpvHhQee7sw6kAcrQX9KI1rqESBmOT0akKiDDvhEkTqAjKOrlscSS
	 wmExniZWO8NB8rXIBMbBRVqGpwIQo676DGYjQdpE=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Wed, 09 Dec 2026 16:40:54 +0000
Subject: [PATCH v5 01/13] irqchip/gic-v5: Reject SPIs not backed by an IRS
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
Message-Id: <20261209-host_gicv5_fixes-v5-1-1adf97b363aa@arm.com>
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

It is possible to build a multi-IRS GICv5 system where there are gaps
in the global SPI range that are not backed by any IRS. In the current
incarnation, this results in dereferencing a null pointer.

Reject cases where the firmware attempts to use those SPIs during IRQ
allocation by catching the case where there is no chip_data associated
with the irq (meaning that there is no IRS to back it). Spit out a
warning about broken firmware when this is encountered as it shouldn't
be using non-existent SPIs in the first place.

Fixes: 5cb1b6dab2def ("irqchip/gic-v5: Add GICv5 IRS/SPI support")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
---
 drivers/irqchip/irq-gic-v5.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v5.c b/drivers/irqchip/irq-gic-v5.c
index 8c0303af71e7d..693ce1ee263d0 100644
--- a/drivers/irqchip/irq-gic-v5.c
+++ b/drivers/irqchip/irq-gic-v5.c
@@ -727,6 +727,15 @@ static int gicv5_irq_spi_domain_alloc(struct irq_domain *domain, unsigned int vi
 
 	irqd = irq_desc_get_irq_data(irq_to_desc(virq));
 	chip_data = gicv5_irs_lookup_by_spi_id(hwirq);
+	/*
+	 * The global SPI range may contain IDs not covered by any IRS, i.e., it
+	 * may have gaps, in which case there is no IRS to back the SPI. Catch
+	 * broken firmware trying to use any of those SPIs.
+	 */
+	if (!chip_data) {
+		pr_warn(FW_BUG "Unimplemented SPI (0x%lx)!\n", hwirq);
+		return -EINVAL;
+	}
 
 	irq_domain_set_info(domain, virq, hwirq, &gicv5_spi_irq_chip, chip_data,
 			    handle_fasteoi_irq, NULL, NULL);

-- 
2.34.1

