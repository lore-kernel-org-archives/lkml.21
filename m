Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090396;
	b=ZzkIxd60F1GISy450o0KnlEKNfzhQpVLwhWrmo3ysS3XYN7DyBvEd9sikw9A71G+TzeM
	 J9zD1RdXhgqDp2g/ZcRtS4UtQIg3p9WW1ktRYID96euD2VZv7tuyDB8MV7q63RuPTlBGm
	 IrAvJmaKlMzXQfStaU66RM6M7/7rgJqqnHCrYsHVRVUfvk6jVyFhERoOJrB263JxZZf5Q
	 XfC4pPEtwzSIf3d9sfEoB7GNOy6dMnmaSKJzm3ww72zIhU0BX1V5OXgUDK+XSr0fClCZB
	 oPnTLd4jUHzsSishjHxLe+ZRX/mGNYaBDx/heacBmhJHWCO4y/tq5DLI/OWCuv+xSQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090396;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BKPJSuHqmW6I4X80dHHUrlMX9XSx7GMbSWElgtz3wGk=;
	b=yX8SnGhFKL60Y/WRaC5ksVGvhnyH3jk2G7953/rl9ZpP6tw5VoXv9GuyCcwc2GOkXEBK
	 ZUsVSVccslfNrUCM4h8ugLc9kT4t9gzvsYCn+RqMEjft4XvHg4d3xxstpJ3543EHo8Dnx
	 +NEmppR8OBC/0Yc73gbnj+IMs51lxIZ3mbuXicLXWLn9xpHQv4J22WQFX6KmNYYtb6dmY
	 RnV+qmIC2s3eUWIv55B1+gSjGF5mVvDpZNDsroru8rJzjUvUl/tqmsvZoamq2SWY6cQI9
	 OIEA6lwwn6gXxmRrVSaRasaeHDmlKGHa4WM3wSLPXGS9O0gFlEh6pQRxzyiUcqTFWHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=I0J1dpCk;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04034606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04034606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=I0J1dpCk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=I0J1dpCkV5sm3a2fXe2MeqUTrQSQf6aMbYMiRKVI7BDUZ3MF8qDU1Z2DJax/CX/+h9x+R+oFZ93nI
	 S6K7AJWmafLFkyAkNU0Vw6S1/vXlMl/f82RxTW+4Lt0D/+x0HraiZEPk3x2MGP6OYHEnrLzQtkknZf
	 3qLM8qspLODVE0Rg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b0e2a16819-5c9fb;
	Tue, 01 Dec 2026 09:59:53 +0800 (CST)
X-RM-TRANSID:2ee16b0e2a16819-5c9fb
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b0e2a17a23-0a151;
	Tue, 01 Dec 2026 09:59:53 +0800 (CST)
X-RM-TRANSID:2ee86b0e2a17a23-0a151
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] soc: dove: fix OF node leaks in dove_init_pmu()
Date: Tue,  1 Dec 2026 09:59:49 +0800
Message-ID: <20261201015950.949-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261130033828.1607-1-zhaofeng2@cmss.chinamobile.com>
References: <20261130033828.1607-1-zhaofeng2@cmss.chinamobile.com>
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

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

dove_init_pmu() takes two OF node references: np_pmu via
of_find_compatible_node() and domains_node via of_get_child_by_name().
On success np_pmu is transferred to the long-lived pmu_data
(pmu->of_node), but several paths leak references:

- missing domains node: np_pmu is leaked;
- pmu allocation failure: np_pmu and domains_node are leaked;
- of_iomap() failure: both are leaked (pmu is freed, dropping the
  only holder of the np_pmu reference);
- success: domains_node is never released after the child-node
  loop.

Drop the references on all these paths.  The np_pmu reference on the
success path stays with pmu->of_node, which lives for the lifetime
of the system.

Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
---
v3: drop the Fixes tag per Andrew Lunn - this is a one-time
    __init-time leak of a few node references, not worth a stable
    backport.
v2: rework against current upstream master, which restructured the
    driver since v1 was written (kzalloc_obj(), scoped child-node
    iterator); the leaks themselves are unchanged.  Also fixes the
    odd trailing hunk Andrew noted in v1 - the of_node_put() is now
    a plain insertion before "return 0".

Verified against current upstream master.  Leak found by code
inspection (OF reference-counting audit of dove_init_pmu()).

 drivers/soc/dove/pmu.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/drivers/soc/dove/pmu.c
+++ b/drivers/soc/dove/pmu.c
@@ -383,12 +383,16 @@ int __init dove_init_pmu(void)
 	domains_node = of_get_child_by_name(np_pmu, "domains");
 	if (!domains_node) {
 		pr_err("%pOFn: failed to find domains sub-node\n", np_pmu);
+		of_node_put(np_pmu);
 		return 0;
 	}
 
 	pmu = kzalloc_obj(*pmu);
-	if (!pmu)
+	if (!pmu) {
+		of_node_put(domains_node);
+		of_node_put(np_pmu);
 		return -ENOMEM;
+	}
 
 	spin_lock_init(&pmu->lock);
 	pmu->of_node = np_pmu;
@@ -399,6 +404,8 @@ int __init dove_init_pmu(void)
 		iounmap(pmu->pmu_base);
 		iounmap(pmu->pmc_base);
 		kfree(pmu);
+		of_node_put(domains_node);
+		of_node_put(np_pmu);
 		return -ENOMEM;
 	}
 
@@ -450,5 +457,7 @@ int __init dove_init_pmu(void)
 			pr_err("dove_init_pmu_irq() failed: %d\n", ret);
 	}
 
+	of_node_put(domains_node);
+
 	return 0;
 }


