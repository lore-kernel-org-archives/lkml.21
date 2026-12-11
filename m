Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987365;
	b=nuN2jt7EUa2KoN+ldpG6QoR1vg1F+jLLCRK0yPmJdUY0ButuJTph7jScloZ09q0DWVQY
	 zcdMkpmMSJ8XYBnf+0Qr43dTerzyEMhWyIKZN2MuAuLuSsS/qleH870604hOXsAuENL5d
	 zqnTnu6bGzDMacrFcFzuuvGh1ocgk6ajOwmm4+BxjoIl82Rnb/DGVjCCqQWUz0qzmAlXO
	 jCjs9ZLlk1HiWJwTZhjZ5+RP7/cKV0X7gV59CTtB76UEJGEyPMGgUMOk3xl1KrpOWORcZ
	 gyh3eJNMKMMRS+w30kIdzMLCy817+fOCQXqtJyv33nXMW2TerHKyZmR52iP+Vxg2FPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987365;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=K8674bNJBwNXe7FXi/7tVc2A610Dnu0N88bMUjwTKBM=;
	b=NG64y1fCzijp/vjecqENzea1H/1CDNz4g5ELffRK0N+71IX5A6lGld7kzROVUwFs9itx
	 hedeyWgsCzI5G9ORxygSeY77i4+4DTKXyoQquAwsjDYLqwM53pRY/JySPZCeQLofLuiyo
	 RNu+HZsJsN63PXNm+2RhBFWm5B59I6+X8nCdKOmiMb4jkDnPe/c99cI0LEn4bdBWaHspy
	 XruSs2aJvY1t9u3Kez5GCQWyFjvKWVUw+w4uZ205XGehgyWMUfZXL0HLdg5AicflR3HR8
	 Dk7RvAUj8abj6Km99DchSY+l4hA9IWKd5IMdGaB9ffuhKdS7vPpOTJMSFi725A7eftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AUr0TC1B;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70462606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70462606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AUr0TC1B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796987365; x=1828523365;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=K8674bNJBwNXe7FXi/7tVc2A610Dnu0N88bMUjwTKBM=;
  b=AUr0TC1Bl31CJuLwedlj8X1XEQZVLiRb7VjgpOK0JzTbnNoi0VvHYoXz
   wy27AezI/XOlep1XPJdmrQDH9VbvB/+vVmDeZrrAPHa+rkNnsYBXu6U/t
   r60yNSyRXOli2yL1GL8yfQbHIMZIx19YthTiA8eSwGIiB/1entL2hilsq
   RwNIVimU0qPCwQFHUiKPe3A61bFp5zcXcFvHkPAiHfvbPg5y1j/tlGbKU
   YQkSokXlBLFRQRtC9aGDgmQQV83/AqQ/p5CgpxxzFPdNuUSWABiNyoXUF
   in79uSvaQvKghkti45Q5gHaekYZcZ1FtvkSvfoGzYj7I5eGcIansGNwbc
   w==;
X-CSE-ConnectionGUID: KNJ0Qy/ORDucAr6gwDP9Fg==
X-CSE-MsgGUID: nKdk003kS5Cz7pmHaV0FLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5931385"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5931385"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:09:24 -0800
X-CSE-ConnectionGUID: /AEqkRBYSUaHOl9f1jRvAw==
X-CSE-MsgGUID: vxBaYKpFSNOK7tDPdpzjag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16387340"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by orviesa009.jf.intel.com with ESMTP; 11 Dec 2026 03:09:24 -0800
From: Kris Pan <kris.pan@intel.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Radu Rendec <radu@rendec.net>,
	Kris Pan <kris.pan@intel.com>
Subject: [PATCH] genirq/cpuhotplug: Clear IRQD_AFFINITY_SET when breaking affinity
Date: Fri, 11 Dec 2026 19:06:35 +0800
Message-ID: <20261211110635.3338923-1-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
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

When migrate_one_irq() breaks affinity and falls back to
cpu_online_mask, it overwrites desc->irq_common_data.affinity without
clearing IRQD_AFFINITY_SET. Subsequent irq_setup_affinity() calls then
preserve that fallback mask instead of recomputing from
irq_default_affinity.

Clear IRQD_AFFINITY_SET when breaking affinity succeeds.

Fixes: f1e0bb0ad473 ("genirq: Introduce generic irq migration for cpu hotunplug")
Signed-off-by: Kris Pan <kris.pan@intel.com>
---
 kernel/irq/cpuhotplug.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/irq/cpuhotplug.c b/kernel/irq/cpuhotplug.c
index cd5689e383b00..14f8dcd46f75f 100644
--- a/kernel/irq/cpuhotplug.c
+++ b/kernel/irq/cpuhotplug.c
@@ -150,6 +150,8 @@ static bool migrate_one_irq(struct irq_desc *desc)
 		pr_warn_ratelimited("IRQ%u: set affinity failed(%d).\n",
 				    d->irq, err);
 		brokeaff = false;
+	} else if (brokeaff) {
+		irqd_clear(d, IRQD_AFFINITY_SET);
 	}
 
 	if (maskchip && chip->irq_unmask)
-- 
2.43.0

