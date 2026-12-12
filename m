Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063274;
	b=FBnkMxNPbSnBJU+pXUszUk/1c8gbbP5pN+TUS8X+tFxAy34OzAjFYmWeD76PnVRXdntE
	 +sWWyM80jjSOTI0a3sFcanLZvFS4pXoHhdfHsMxIDfIMYgX9N9B1f+/DwnyCVYSjj13cN
	 EKFU3OqK3UeplVH6txv3eKGT+sjXX4CrqP/De4FTucLvR7Wz1hGHN0Wp+LABy1LS8a01l
	 pJnD/ln+BiapCQfk9ZlQFvwjkgARjZav610uGWu/MF/AuaDNMzXwwg/pX6ojrjpcYn2y0
	 QWgGFJKroboD4XHF08RR8BTzNip69DtNGhjbLCRQAYJMbAVGPwkJRfEjRo23SDr6kKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063274;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dk3S74PQw9ANDifcDuA1H7Ub3+SJvRRyKLRzcLbXs+o=;
	b=M7SpEROJUYfHwNZHHUjflaEweW2NCm+GCfKg1P4ENn9afCh8PuLm5wAxIKQ6yvNN4Vmv
	 Fc3hiRO+AEHlf9zsinsg4Tu0TCvifFkDf+OeAC3VPVBZDq6N/89lDrXVy4Zr9339dZE09
	 AppmFrjfAeDnamESkbk+1c9dlefFu8F5GCDJtk14nswGktRemTF06oYXj0AX04OkAwCcs
	 2rba505Nbzyzc9l4yP9s1yTq6h6/usjK2J8/68W4ID9KDIZLovCTuYnh78P3qUc/TYJjJ
	 Rvb8Wko53v3AcoYY3yKsSF21HO9K3TmeatkNycLqK+g2f4JymRbFcVNtLQo4GLjp2VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nPAGjfWt;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6FD606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C6FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nPAGjfWt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797063274; x=1828599274;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dk3S74PQw9ANDifcDuA1H7Ub3+SJvRRyKLRzcLbXs+o=;
  b=nPAGjfWtLV78QP5JSnsdAKZT8H1iRxqtI7Tm5MvcWOoem9E3gZuin4iF
   PfJgfSDNGoYMn5HUlvdn9vV26AKOPlq1zOdRPlzmHvby5w25J3BIfgPXb
   bZJ6ySZev8TY0da55mQAfMSVFH/fLIdICyoW/rDPPHIAFFQD3JmVIinqm
   MO+wW12/PyfTxC5uZulsBZTYpHQhAPw8EgPs/AVKhnFmTz0WudPcsbQZK
   a56vqe8Ux+GxPHapWkPnQ0f9+z+3yVxv0yFOstFGB1UDAKqBlOHqEXb0s
   f81sS5Wl00cMPgYwOLc43L+LOLPj0wbNvyOyC9gU60PI0n7uMNs/SbiIS
   g==;
X-CSE-ConnectionGUID: hWUgAekvSLap7nN9XZPzHQ==
X-CSE-MsgGUID: IiAFjjCNRh6Kocg7NXFLyg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6121895"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6121895"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 00:14:33 -0800
X-CSE-ConnectionGUID: X5SkTuNiQ9+/IxpH97eFyw==
X-CSE-MsgGUID: lQaospYZSpKkqVnOOSBLQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16626314"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by orviesa009.jf.intel.com with ESMTP; 12 Dec 2026 00:14:33 -0800
From: Kris Pan <kris.pan@intel.com>
To: tglx@kernel.org
Cc: kris.pan@intel.com,
	linux-kernel@vger.kernel.org,
	radu@rendec.net
Subject: [PATCH v2] genirq/cpuhotplug: Clear IRQD_AFFINITY_SET when breaking affinity
Date: Sat, 12 Dec 2026 16:11:44 +0800
Message-ID: <20261212081144.3401326-1-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87cxr7fktw.ffs@fw13>
References: <87cxr7fktw.ffs@fw13>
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
v2: Make the brokeaff check a standalone condition and add a comment (Thomas)

 kernel/irq/cpuhotplug.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/irq/cpuhotplug.c b/kernel/irq/cpuhotplug.c
index cd5689e383b00..2904deae5116b 100644
--- a/kernel/irq/cpuhotplug.c
+++ b/kernel/irq/cpuhotplug.c
@@ -152,6 +152,14 @@ static bool migrate_one_irq(struct irq_desc *desc)
 		brokeaff = false;
 	}
 
+	if (brokeaff) {
+		/*
+		 * Affinity was reset to cpu_online_mask. Ensure subsequent
+		 * irq_setup_affinity() calls recompute from default affinity.
+		 */
+		irqd_clear(d, IRQD_AFFINITY_SET);
+	}
+
 	if (maskchip && chip->irq_unmask)
 		chip->irq_unmask(d);
 
-- 
2.43.0

