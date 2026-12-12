Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.162.73.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100282;
	b=keWCcWuYowUOUfWCOy+iGVu2TMav0T5kdurNqCn04B8m/S7ELa1+Kmut9GjbqZTuWlj3
	 /QjDU5WSa4KpT4jpKAaPTEEKBlaw2PsY4Rmyk/R6RhczKiL3+yfjQHzGW0Pisxh4WEVWY
	 7fAB00+wHoFH1tBAFUYDu8be9uLtsNKCjxKDvv1GOjh+oYt++CP8M482tXdgNLFxVna4L
	 v+jh1kkjqROThWlMTINrM+gEcfkp8nvWRFSEjB3wB99/HPQoQ+FGl+a6ou7LZq8F++d6u
	 QlguBcY8mgjY/+xFJ7MdfjyOEpvJhObzPnnowFujUCgFA3KBQ+0ZWORNrRt95ZmakUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100282;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=oBTqJ21toLGfcCtyJhLQVOAplNSMeaIrCYR2EAmHloE=;
	b=rRozOHmc8FqeNKQC7Ec/vL5w+vHx43Q154UfQm0Z/KMBx++A/qPYr/Oso8N2SLNRm1zl
	 OALkr1jqp5xYaLvgOSwjYWSV79t1MvOkuklnvBKQIX4d8NaWRdxyclPEOfO6mVeXshUSi
	 zKzsb3T/mUR72INT5S4m65diqBuAY7RLGKYSZkXiAdobCls9Wn9PB+EO9TUL4A3UC0zwy
	 WOJDTnfhmNwG9LOSIBurLc9GiVEzUtOztqkVo1glabVYYCVLPHaHnOJgAV50MF8uj1hnd
	 P0HCC5tCYE7ffT+6Q4eIEOal4fuGTV4vdWkS9LgSAUqX/V4oR1AUkdx00Kgq/n74kEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jJ0eArLi;
	arc=none smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89636606A331;
	Sat, 12 Dec 2026 18:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89636606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jJ0eArLi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797100282; x=1828636282;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=oBTqJ21toLGfcCtyJhLQVOAplNSMeaIrCYR2EAmHloE=;
  b=jJ0eArLiJ1UeTo8NHbpu1NnTkjNU3+vm9Z/lB+P02nLNFBuI7Yprl1uU
   LK3MgBa1yX1ZUKu+wKT7XT0d4Pm0mTuiRdP3G8NUfzy4i93Kpf76VKImO
   Aytv0h0FqP5B8SN4vI2cEA6u+EV5wZNuQDajrK1vBW20csXFIt+OE6SZq
   s6/P71If2e35FTTMxbIK8oo3GBqItro4wXXi9Aoz4XEgVmWrUBZN7O3Mu
   5uNbUOhnQYXFAb2fHBuJ6owTeT+lmi12aigLKQvBRJNsRQQNGFw8iGDl9
   r2faoH7CHeauSfL+y45jM53l7LFKW9pNAjU1Y+s9VwkBF3iyPhFlF7bfA
   Q==;
X-CSE-ConnectionGUID: sbUfce7ESHaDk90q2KQDLQ==
X-CSE-MsgGUID: hVoV7BBPQM2eP+7Il/s5ag==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36615431"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 18:31:20 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:13999]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id 8d0d603b-6d2f-4cde-a1f4-4e6c2e86aa81; Sat, 12 Dec 2026 18:31:20 +0000 (UTC)
X-Farcaster-Flow-ID: 8d0d603b-6d2f-4cde-a1f4-4e6c2e86aa81
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 18:31:19 +0000
Received: from dev-dsk-farbere-1a-46ecabed.eu-west-1.amazon.com
 (172.19.116.181) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Sat, 12 Dec 2026
 18:31:18 +0000
From: Eliav Farber <farbere@amazon.com>
To: Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, "Talel
 Shenhar" <talel@amazon.com>
CC: <linux-edac@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Eliav Farber
	<farbere@amazon.com>
Subject: [PATCH 1/2] EDAC/mc: Add device-managed edac_mc_alloc() and edac_mc_add_mc()
Date: Sat, 12 Dec 2026 18:31:11 +0000
Message-ID: <20261212183112.11059-2-farbere@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212183112.11059-1-farbere@amazon.com>
References: <20261212183112.11059-1-farbere@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

A driver that calls edac_mc_alloc() and edac_mc_add_mc() in probe() has
to call edac_mc_del_mc() and edac_mc_free() in its error paths and in
remove(), or register its own devres actions to do it.

Add devm_edac_mc_alloc() and devm_edac_mc_add_mc(), which free the
structure and remove the controller when the device is unbound.

Signed-off-by: Eliav Farber <farbere@amazon.com>
---
 drivers/edac/edac_mc.c | 63 ++++++++++++++++++++++++++++++++++++++++++
 drivers/edac/edac_mc.h | 29 +++++++++++++++++++
 2 files changed, 92 insertions(+)

diff --git a/drivers/edac/edac_mc.c b/drivers/edac/edac_mc.c
index fd70caa85574..baa09623fad9 100644
--- a/drivers/edac/edac_mc.c
+++ b/drivers/edac/edac_mc.c
@@ -26,6 +26,7 @@
 #include <linux/spinlock.h>
 #include <linux/list.h>
 #include <linux/ctype.h>
+#include <linux/device/devres.h>
 #include <linux/edac.h>
 #include <linux/bitops.h>
 #include <linux/uaccess.h>
@@ -406,6 +407,39 @@ void edac_mc_free(struct mem_ctl_info *mci)
 }
 EXPORT_SYMBOL_GPL(edac_mc_free);
 
+static void devm_edac_mc_free(struct device *dev, void *res)
+{
+	struct mem_ctl_info **mcip = res;
+
+	edac_mc_free(*mcip);
+}
+
+struct mem_ctl_info *devm_edac_mc_alloc(struct device *dev,
+					unsigned int mc_num,
+					unsigned int n_layers,
+					struct edac_mc_layer *layers,
+					unsigned int sz_pvt)
+{
+	struct mem_ctl_info **dr;
+	struct mem_ctl_info *mci;
+
+	dr = devres_alloc(devm_edac_mc_free, sizeof(*dr), GFP_KERNEL);
+	if (!dr)
+		return NULL;
+
+	mci = edac_mc_alloc(mc_num, n_layers, layers, sz_pvt);
+	if (!mci) {
+		devres_free(dr);
+		return NULL;
+	}
+
+	*dr = mci;
+	devres_add(dev, dr);
+
+	return mci;
+}
+EXPORT_SYMBOL_GPL(devm_edac_mc_alloc);
+
 bool edac_has_mcs(void)
 {
 	bool ret;
@@ -714,6 +748,35 @@ struct mem_ctl_info *edac_mc_del_mc(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(edac_mc_del_mc);
 
+static void devm_edac_mc_del_mc(struct device *dev, void *res)
+{
+	struct mem_ctl_info **mcip = res;
+
+	edac_mc_del_mc((*mcip)->pdev);
+}
+
+int devm_edac_mc_add_mc(struct device *dev, struct mem_ctl_info *mci)
+{
+	struct mem_ctl_info **dr;
+	int ret;
+
+	dr = devres_alloc(devm_edac_mc_del_mc, sizeof(*dr), GFP_KERNEL);
+	if (!dr)
+		return -ENOMEM;
+
+	ret = edac_mc_add_mc(mci);
+	if (ret) {
+		devres_free(dr);
+		return ret;
+	}
+
+	*dr = mci;
+	devres_add(dev, dr);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(devm_edac_mc_add_mc);
+
 static void edac_mc_scrub_block(unsigned long page, unsigned long offset,
 				u32 size)
 {
diff --git a/drivers/edac/edac_mc.h b/drivers/edac/edac_mc.h
index 9505bbd41784..e9179b2022cc 100644
--- a/drivers/edac/edac_mc.h
+++ b/drivers/edac/edac_mc.h
@@ -156,6 +156,21 @@ extern int edac_mc_add_mc_with_groups(struct mem_ctl_info *mci,
  */
 extern void edac_mc_free(struct mem_ctl_info *mci);
 
+/**
+ * devm_edac_mc_alloc() - Device-managed edac_mc_alloc().
+ *
+ * @dev:		Device to tie the allocation to. The structure is freed
+ *			with edac_mc_free() when @dev is unbound.
+ *
+ * The other parameters and the return value are the same as of
+ * edac_mc_alloc(). The structure must not be freed by the caller.
+ */
+struct mem_ctl_info *devm_edac_mc_alloc(struct device *dev,
+					unsigned int mc_num,
+					unsigned int n_layers,
+					struct edac_mc_layer *layers,
+					unsigned int sz_pvt);
+
 /**
  * edac_has_mcs() - Check if any MCs have been allocated.
  *
@@ -196,6 +211,20 @@ extern struct mem_ctl_info *find_mci_by_dev(struct device *dev);
  */
 extern struct mem_ctl_info *edac_mc_del_mc(struct device *dev);
 
+/**
+ * devm_edac_mc_add_mc() - Device-managed edac_mc_add_mc().
+ *
+ * @dev:	Device to tie the registration to. The mci structure is
+ *		removed with edac_mc_del_mc(@mci->pdev) when @dev is unbound.
+ *		Registering after devm_edac_mc_alloc() makes the removal
+ *		happen before the structure is freed.
+ * @mci:	pointer to the mci structure to be added to the list
+ *
+ * Returns:
+ *	0 on Success, or an error code on failure
+ */
+int devm_edac_mc_add_mc(struct device *dev, struct mem_ctl_info *mci);
+
 /**
  * edac_mc_find_csrow_by_page() - Ancillary routine to identify what csrow
  *	contains a memory page.
-- 
2.47.3

