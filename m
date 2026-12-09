Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834490;
	b=wk35qGcKyHZYAwSPHYJ8BTipqgsq/IWMeWGcbKFflRCafDoUjQErir4AU6uE/CSPyIUx
	 aElXdg5jq+jPYbiH1SvswZR79pdW/6/pnGK7vyGOzkt8sqiQxFkuNmF4y4chyjE2qUkqK
	 NJnxsXTpp7wuPzC5jXMF9FXvuce8VlWZuZva44d16In3NvpKimTxR/7w/5XIzjGE3r8JY
	 J0VRW8zhhX4BGlgQROIJba90CvBfr65YMNyHtIzSJ6s9WhjFBS2ZBBtQlS+u3KvHm9rjH
	 4zR431NIf0D8b8RHqGk13dApNbg0JngadrhtYkVUw3ITGVB2iZIdhxnK38C4/b4Dc7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834490;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=fzwIwI1SGJnJRpmmDz/Z7djcz/Xb4P/xZ/Pp8ImSVV8=;
	b=eHHyForembuNAsgwGiNwNdKgIUhNLkw53kky1K1W4ikt+5kzVM/SvRgLKHn0X7ZGydzi
	 7wx48gFFg5HY0LWfx6W4WUIAaDz0CaUgs6hha55BvyDPTJBB6cUlH7MkJH9BqcDbO/bFY
	 4HryFWYnEdmvHpQHTTyHCOsBzrw1lRIrYI9kyQXpBZlKCyeFgE6rQEf1alQli5ug/lAJ5
	 etqr6E3CEqUySeZJNbJiwkJa8xq8KfnzzW+PeodkafhvBk2IPMI2YyXTanyCMtj4loFdP
	 rFZOl/L5RnMpN4oI90J+uHMdBqiQjN3Mpw4MkvDeRWN2geBQ2UPdTy6/U50Vu2kYXlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GOTQ+8UW;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D3FF606A6B9
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D3FF606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GOTQ+8UW
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C1F2A1691;
	Wed,  9 Dec 2026 08:41:26 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C97CE3F7B4;
	Wed,  9 Dec 2026 08:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796834489; bh=BAu4oj8LYMw2eGCnZzUpQ9ggfcpmvqrFOMFwodcNJfQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=GOTQ+8UW0rJ5FViX/5LxRGVMqnZwoPe+uqOpNiY0v1E4dGLux04igfCaq5NboFQYK
	 g3EzuQbKSHBAGqvv3U8LanfCz7SleJYfzA3HCEbUg4vpLth+L1nCNKE2TKhnJGnGZE
	 7/RQjqXHqtnU/khfC8edJayGRAFivHzvT3taYx5c=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Wed, 09 Dec 2026 16:40:59 +0000
Subject: [PATCH v5 06/13] irqchip/gic-v5: Use firmware node name in ITS
 warning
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
Message-Id: <20261209-host_gicv5_fixes-v5-6-1adf97b363aa@arm.com>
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

The common ITS initialiser can be called with an ACPI firmware node.
If firmware leaves the ITS enabled, the warning dereferences the DT
node pointer, which is NULL on that path.

Use the firmware node name for the warning and drop the DT-only
pointer.

Fixes: a97efa5ba5946 ("irqchip/gic-v5: Add ACPI ITS probing")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
---
 drivers/irqchip/irq-gic-v5-its.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-its.c
index 9e8077dada5ef..876437017ccc5 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -1109,7 +1109,6 @@ static int gicv5_its_init_domain(struct gicv5_its_chip_data *its, struct irq_dom
 static int __init gicv5_its_init_bases(void __iomem *its_base, struct fwnode_handle *handle,
 				       struct irq_domain *parent_domain, bool noncoherent)
 {
-	struct device_node *np = to_of_node(handle);
 	struct gicv5_its_chip_data *its_node;
 	u32 cr0, cr1;
 	bool enabled;
@@ -1129,7 +1128,8 @@ static int __init gicv5_its_init_bases(void __iomem *its_base, struct fwnode_han
 
 	cr0 = its_readl_relaxed(its_node, GICV5_ITS_CR0);
 	enabled = FIELD_GET(GICV5_ITS_CR0_ITSEN, cr0);
-	if (WARN(enabled, "ITS %s enabled, disabling it before proceeding\n", np->full_name)) {
+	if (WARN(enabled, "ITS %s enabled, disabling it before proceeding\n",
+		 fwnode_get_name(handle))) {
 		ret = gicv5_its_disable(its_node);
 		if (ret)
 			goto out_free_node;

-- 
2.34.1

