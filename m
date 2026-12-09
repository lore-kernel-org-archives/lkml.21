Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834496;
	b=jZNy1G1rvy2Rwaio9zNZ11EUHO17Yr8QUhrx1K0n0+eg0FaQEEDXXYSKShh47dDPFbvI
	 RUCaeFuWdaIQSRwrKcdpGPIJSHQ24KFfNz7m/96NfD2Pg/ETAWNUIA7cLM7Estf2OAL92
	 8NtrMbfunrHWRVvdBQtszQNLGJFWnklvvwKuJsf8N28Nk6NPjiAw/xP0zsPxa0b1lWcnn
	 VQB1bHn7DnPkKzcxB7oIbe8aKNNh2xnxlrD2jP7vs3kHKQTQzMUoRXZ0LAF84GalXBC37
	 isfvlJKxq400Crf1Fiyf9ioDQYwsj36mZasZ+PIvPGO2xU5K04z5Wg8OX7POCv8djIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834496;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=RXE1YkPp4Cikhr1ZlDVb466fPzDez2CUzWfaQM0AffM=;
	b=iYyg8oqzWTt3P119gvp7vi/k1Vz7N7pyf8x6VbYvc+IPsRRdjbsXCIFl80ezmkn2z6aK
	 fg6y4zl4Hm0Wc8U/4xSeeTXpROdQIm+4SRGUrwdENVSA3Y+HCG90qeXzwv10ZnlYhXFLH
	 tt6+vr6OVvQDXAmduj719LdrYS+VsCeI+qZZ/9vgzVRnoPQmOLfR3/OuHbEtz4P5JxCxs
	 AhLVctSqKaJ0RE33ZodyC6gWnM6nMM6uZZMa/sLjp6u+ifXjbO1hEFJMNkZpz31SVN5o0
	 6j9f7gbt/q88Teo43eo/VkkPPPg4yG68Y01HM5ZtqwYc3dgh7yuGyHG/rgzIJwguytw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="N0/B1gmq";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D5FC60A2617
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D5FC60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N0/B1gmq
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D5A6F1692;
	Wed,  9 Dec 2026 08:41:32 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DE0E73F7B4;
	Wed,  9 Dec 2026 08:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796834495; bh=YwXS6buThA/NSktzTpZYjQsBODkOUxcMk2sVjgkFUbw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=N0/B1gmqW8D3yC40t2IQk8b5Goqu1amW4Jp6EwSCKdiZhsZRhNJZwKx/dlS+yfO3K
	 DbBL1dffJR/o8tuHWGno0SzBx47QSpDFv/gHGc4F982ePF6hauuKcxAQQ9wQXzVv7b
	 wqd/1TXXmQM7BO192i+lBiV7qh5s1aupeoNODkHs=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Wed, 09 Dec 2026 16:41:02 +0000
Subject: [PATCH v5 09/13] irqchip/gic-v5: Release ITS MMIO region on DT
 probe failure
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
Message-Id: <20261209-host_gicv5_fixes-v5-9-1adf97b363aa@arm.com>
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

of_io_request_and_map() reserves the ITS configuration frame region.
If ITS initialisation fails after mapping it, the error path only
unmaps the registers and leaves the region reserved.

Keep the resource description and release the region on that path.

Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
---
 drivers/irqchip/irq-gic-v5-its.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-its.c
index 819eb55092a3b..596e5e313d9b9 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -1188,6 +1188,7 @@ static int __init gicv5_its_init_bases(void __iomem *its_base, struct fwnode_han
 static int __init gicv5_its_init(struct device_node *node)
 {
 	void __iomem *its_base;
+	struct resource res;
 	int ret, idx;
 
 	idx = of_property_match_string(node, "reg-names", "ns-config");
@@ -1196,6 +1197,11 @@ static int __init gicv5_its_init(struct device_node *node)
 		return -ENODEV;
 	}
 
+	/* Save the region to release if ITS setup fails after mapping it. */
+	ret = of_address_to_resource(node, idx, &res);
+	if (ret)
+		return ret;
+
 	its_base = of_io_request_and_map(node, idx, of_node_full_name(node));
 	if (IS_ERR(its_base)) {
 		pr_err("%pOF: unable to map GICv5 ITS_CONFIG_FRAME\n", node);
@@ -1212,6 +1218,7 @@ static int __init gicv5_its_init(struct device_node *node)
 
 out_unmap:
 	iounmap(its_base);
+	release_mem_region(res.start, resource_size(&res));
 	return ret;
 }
 

-- 
2.34.1

