Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009922;
	b=3MRzPBToTZzYuNJHK3j+3khK/hHvJ1actisr19lwZzf/jfk1Ch1/D6ScHc6fumsYU/Tr
	 umF/hPf+Vlhbk5zOGgMIGG+Wz2aQdsOWKz759XOD5zEKA6hR57ua6ojTMIZC3Gx26NHoj
	 yGMXT4EdwspK2nlWiTjXodvHo+Lgb9fa/wzZVxXe/9SVLG6HQfe5pI/yfQ+AbvGuINp1O
	 vWkkjk3SNZlx0HtbWISQrZtObGLCUtmHGpsVqnPFJJDK1vwkhjX1occIiNb/hE7CBc6P2
	 nqlGQwV8w6kuAqkK4FTsTDypAp/X4NIDubpBINrD9rZUjmNNCDR6HtF9kWIaAgpWrxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009922;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hWvIdvMXEzd2Qbu8r2WcLzkN+qirQb+KjlVwVRAcVq8=;
	b=ZuwZcF3zjHaRtI9WA/CXUXtzgPEL+wfHNIxhr6gK2Cia6NlVvsBIxP7vhsgw+WA19YSP
	 bJEoGaE0kNmGWFnnWKj4UYR/SsS7ohxH2hIFqBQEi+t132iCMcPpoDcJYtx5ekrGGtGgJ
	 DWHCNOq8urJrSI3TZyKPP2SQWmR1Fao/5zghqbAQ5vSkka9zJPpnGdOq5dOK757d5R/HA
	 x8UXX/OKSjXZlvPAup7RABeiHb3RjSVhsn9Bt0MaTeZaM5euRg00GP5Qri8Ib9zX1KrnR
	 yVqraSuNZ6sEilO7Sy4vkyFxHbTOjPOHZP64i/HAaktzQ3YF4ReriKkvDrQn+dVfoxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=UR+AcOC2;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CBC9606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CBC9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=UR+AcOC2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=UR+AcOC2uJgl5QL6YVFzf8Dy3tQEPA7SDb+6t1dtawDeORyi1JzEuHnWOaxAAF1yqE7Hbp8OMrx1E
	 b/IBy61otND20MvWwMXcS9hhzOmGR+KjLLYkhMmvgYb+6T1yC3nPSleDJlOyqFTeOCelqIgUmL+hnp
	 AKPSjPNEF5AaI1uQ=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b0cefb3fae-16c79;
	Mon, 30 Nov 2026 11:38:30 +0800 (CST)
X-RM-TRANSID:2ee86b0cefb3fae-16c79
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b0cefb410f-6cb69;
	Mon, 30 Nov 2026 11:38:30 +0800 (CST)
X-RM-TRANSID:2ee26b0cefb410f-6cb69
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] soc: dove: fix OF node leaks in dove_init_pmu()
Date: Mon, 30 Nov 2026 11:38:28 +0800
Message-ID: <20261130033828.1607-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261127074219.1188-1-zhaofeng2@cmss.chinamobile.com>
References: <20261127074219.1188-1-zhaofeng2@cmss.chinamobile.com>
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

Fixes: 44e259ac909f ("ARM: dove: create a proper PMU driver for power domains, PMU IRQs and resets")
Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
---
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


