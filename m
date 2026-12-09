Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837312;
	b=pqFjrpt7M1HUYA4ckkNDKf3B1ScRctniOTVVKzQWqCVlKjAl6RmT27NAd81KznnUtR78
	 rZCbD4L129xTMqnR01r/sImP85+CziCY64vWuQjhdunKXaD7XTHVy3DUDOZQPd7NK/4Aq
	 M0Wi0c4bpSt/ioxvkZ7g10EqJix4ja/eJtPaZAXUA3Jv6+Si3HM1AVPitLiOGdI6rbSCb
	 2ilxlg+PDHXCJ6jag++fRX2vVmCuxzwOk3cyaOOsjLdVQJ9i59kExSNQkx1bm0aOfEXYs
	 zOVb5jFJDyRts7MDsDIXGNMk2m/zgj4nIeOkzYULSVqGDZ6tcF8OljdT1nfGiTj3z+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837312;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=0UpXg61aIdeahnK1GBB/zywEG6kS3A4P0vrBhKhby28=;
	b=TbKWu9K7zR7F+rQ5BWIOjdZNR87x1PnQD9guJ1rlR2szvjpYZFBMyLs4P+PnqTYOzzAC
	 k2My6q7arhOiJ4Ti4Ixs5GG3LFOVgPUR8Y+tXwAlcVBmfrDm7tePlysZjTBgxhXVnsZop
	 I0NWeZvK1QwZGeF98YL5tZky2LJyy6QmyFy+FqquXI9Gv528nk7WKDCeMPg8S9KCPTopW
	 WuUrIIE1Un0eXn5Ob1CMWkUQW5g+aH9W/WhiNhGt2/CsQdcZJ0LXd3dIe41M9IGAQocHc
	 cPI8oJh5Eb04NsmOSq/yfaNCwcNe37ObQ8hhnTrJ4FluiKE/RhCbQ+y2sMbpNCgF5Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sa9VabfL;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B814606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B814606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sa9VabfL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796837312; x=1828373312;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=0UpXg61aIdeahnK1GBB/zywEG6kS3A4P0vrBhKhby28=;
  b=Sa9VabfLawqNlItAI5RmpjM/Q2msGjCTcLynA26MrnOtUZKma33+GXBE
   gRBwjZ5hY7Ef+J3BdXFgCBbdZblZrrFg9PbVjYViKbwLtGnoay5BrWRwA
   BaOREZab9gBRmKrxgj9koNTLkhquUc0jOd9amyGf3xtPE4H95+lCllhoI
   iUoK13TLDf3YAR+hy2eoo+gViw68CfWssmFG3VJkXFNQW3eh61RJtOzhQ
   lGRqK0nN+gj2s3mnNgjTv8vXKoikiPxOFb1mo6XgRzW31jtzukRRWYYcw
   sTwnN9tB1swUDNKjdpf31IR/ChqvkLAbmIpMHgcr5ZySaEACPQkGFjQhD
   Q==;
X-CSE-ConnectionGUID: 9JMHYBVqSxWRtpPqNu8/rQ==
X-CSE-MsgGUID: JCLohQxjSQObZ5HSD8Fimg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5734620"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5734620"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:28:32 -0800
X-CSE-ConnectionGUID: XUkXI60oS/+vF6W6aXwt0g==
X-CSE-MsgGUID: /mZ5Qu8dTFijGdfZOo0Zcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15222363"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:28:30 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Date: Wed, 09 Dec 2026 19:28:00 +0200
Subject: [PATCH char-misc-next 1/5] mei: csc: enable long hw ready timeout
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
Message-Id: <20261209-cri_long_timeouts-v1-1-7659b548b738@intel.com>
References: <20261209-cri_long_timeouts-v1-0-7659b548b738@intel.com>
In-Reply-To: <20261209-cri_long_timeouts-v1-0-7659b548b738@intel.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Menachem Adin <menachem.adin@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796837308; l=9951;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=bpmARV1STXbt6O07EwKXqHOzfzRnuvdQD14q9SMoHQU=;
 b=yR6oXYwDN87FkDDiQUg04dklFB9T+nBQOtcpPj4RJ46RFbXTHMVy5f7FvBY8bs7UfvbHy43eS
 ebWH8+o5S7YDInOwgFTMjL+JMBjRMsFIWEIP90fLWGuUhkDJ0WwxV+a
X-Developer-Key: i=alexander.usyskin@intel.com; a=ed25519;
 pk=X+qoF/nFCdDOV04IForWSxnkyoCAbUE10egZi6PSfcU=

For CSC it may take a long time to be available after hardware
initialization.
Enlarge hardware response timeout for CSC only.
Add helper to fill default timeouts and overwrite changed ones only.

Reviewed-by: Menachem Adin <menachem.adin@intel.com>
Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
---
 drivers/misc/mei/gsc-me.c       | 10 +++++++++-
 drivers/misc/mei/hw-me.c        |  7 ++++---
 drivers/misc/mei/hw-me.h        |  3 ++-
 drivers/misc/mei/hw-txe.c       |  2 +-
 drivers/misc/mei/hw.h           |  1 +
 drivers/misc/mei/init.c         | 42 ++++++++++++++++++++++++-----------------
 drivers/misc/mei/mei_dev.h      |  3 ++-
 drivers/misc/mei/pci-csc.c      |  6 +++++-
 drivers/misc/mei/pci-me.c       |  2 +-
 drivers/misc/mei/platform-vsc.c |  2 +-
 10 files changed, 51 insertions(+), 27 deletions(-)

diff --git a/drivers/misc/mei/gsc-me.c b/drivers/misc/mei/gsc-me.c
index b38ddb04f2e8..25257cf2e2d0 100644
--- a/drivers/misc/mei/gsc-me.c
+++ b/drivers/misc/mei/gsc-me.c
@@ -48,6 +48,7 @@ static int mei_gsc_probe(struct auxiliary_device *aux_dev,
 			 const struct auxiliary_device_id *aux_dev_id)
 {
 	struct mei_aux_device *adev = auxiliary_dev_to_mei_aux_dev(aux_dev);
+	struct mei_dev_timeouts timeouts;
 	struct mei_device *dev;
 	struct mei_me_hw *hw;
 	struct device *device;
@@ -60,7 +61,14 @@ static int mei_gsc_probe(struct auxiliary_device *aux_dev,
 
 	device = &aux_dev->dev;
 
-	dev = mei_me_dev_init(device, cfg, adev->slow_firmware);
+	mei_fill_default_timeouts(&timeouts);
+	if (adev->slow_firmware) {
+		timeouts.cl_connect = mei_secs_to_jiffies(MEI_CL_CONNECT_TIMEOUT_SLOW);
+		timeouts.hbm = mei_secs_to_jiffies(MEI_HBM_TIMEOUT_SLOW);
+		timeouts.mkhi_recv = msecs_to_jiffies(MKHI_RCV_TIMEOUT_SLOW);
+	}
+
+	dev = mei_me_dev_init(device, cfg, &timeouts);
 	if (!dev) {
 		ret = -ENOMEM;
 		goto err;
diff --git a/drivers/misc/mei/hw-me.c b/drivers/misc/mei/hw-me.c
index 1c3ab9eb8b1b..8ecd99e63c8d 100644
--- a/drivers/misc/mei/hw-me.c
+++ b/drivers/misc/mei/hw-me.c
@@ -1868,12 +1868,13 @@ EXPORT_SYMBOL_GPL(mei_me_get_cfg);
  *
  * @parent: device associated with physical device (pci/platform)
  * @cfg: per device generation config
- * @slow_fw: configure longer timeouts as FW is slow
+ * @timeouts: device timeouts, or NULL for the defaults
  *
  * Return: The mei_device pointer on success, NULL on failure.
  */
 struct mei_device *mei_me_dev_init(struct device *parent,
-				   const struct mei_cfg *cfg, bool slow_fw)
+				   const struct mei_cfg *cfg,
+				   const struct mei_dev_timeouts *timeouts)
 {
 	struct mei_device *dev;
 	struct mei_me_hw *hw;
@@ -1888,7 +1889,7 @@ struct mei_device *mei_me_dev_init(struct device *parent,
 	for (i = 0; i < DMA_DSCR_NUM; i++)
 		dev->dr_dscr[i].size = cfg->dma_size[i];
 
-	mei_device_init(dev, parent, slow_fw, &mei_me_hw_ops);
+	mei_device_init(dev, parent, timeouts, &mei_me_hw_ops);
 	hw->cfg = cfg;
 
 	dev->fw_f_fw_ver_supported = cfg->fw_ver_supported;
diff --git a/drivers/misc/mei/hw-me.h b/drivers/misc/mei/hw-me.h
index 0038a6d431fd..8a23c26d0d74 100644
--- a/drivers/misc/mei/hw-me.h
+++ b/drivers/misc/mei/hw-me.h
@@ -134,7 +134,8 @@ enum mei_cfg_idx {
 const struct mei_cfg *mei_me_get_cfg(kernel_ulong_t idx);
 
 struct mei_device *mei_me_dev_init(struct device *parent,
-				   const struct mei_cfg *cfg, bool slow_fw);
+				   const struct mei_cfg *cfg,
+				   const struct mei_dev_timeouts *timeouts);
 
 int mei_me_pg_enter_sync(struct mei_device *dev);
 int mei_me_pg_exit_sync(struct mei_device *dev);
diff --git a/drivers/misc/mei/hw-txe.c b/drivers/misc/mei/hw-txe.c
index a83de653c603..88e30daaaea3 100644
--- a/drivers/misc/mei/hw-txe.c
+++ b/drivers/misc/mei/hw-txe.c
@@ -1201,7 +1201,7 @@ struct mei_device *mei_txe_dev_init(struct pci_dev *pdev)
 	if (!dev)
 		return NULL;
 
-	mei_device_init(dev, &pdev->dev, false, &mei_txe_hw_ops);
+	mei_device_init(dev, &pdev->dev, NULL, &mei_txe_hw_ops);
 
 	hw = to_txe_hw(dev);
 
diff --git a/drivers/misc/mei/hw.h b/drivers/misc/mei/hw.h
index 3771aa09c592..7fffbe5b0909 100644
--- a/drivers/misc/mei/hw.h
+++ b/drivers/misc/mei/hw.h
@@ -13,6 +13,7 @@
  * Timeouts in Seconds
  */
 #define MEI_HW_READY_TIMEOUT        2  /* Timeout on ready message */
+#define MEI_HW_READY_TIMEOUT_EXTENDED_SEC 14  /* Timeout on ready message (slow start fw) */
 #define MEI_CONNECT_TIMEOUT         3  /* HPS: at least 2 seconds */
 
 #define MEI_CL_CONNECT_TIMEOUT     15  /* HPS: Client Connect Timeout */
diff --git a/drivers/misc/mei/init.c b/drivers/misc/mei/init.c
index 56ecfccb9544..8edb1d9b918a 100644
--- a/drivers/misc/mei/init.c
+++ b/drivers/misc/mei/init.c
@@ -392,17 +392,36 @@ bool mei_write_is_idle(struct mei_device *dev)
 }
 EXPORT_SYMBOL_GPL(mei_write_is_idle);
 
+/**
+ * mei_fill_default_timeouts - helper to fill the default timeouts into structure
+ *
+ * @timeouts: timeouts structure
+ */
+void mei_fill_default_timeouts(struct mei_dev_timeouts *timeouts)
+{
+	timeouts->hw_ready = mei_secs_to_jiffies(MEI_HW_READY_TIMEOUT);
+	timeouts->connect = MEI_CONNECT_TIMEOUT;
+	timeouts->client_init = MEI_CLIENTS_INIT_TIMEOUT;
+	timeouts->pgi = mei_secs_to_jiffies(MEI_PGI_TIMEOUT);
+	timeouts->d0i3 = mei_secs_to_jiffies(MEI_D0I3_TIMEOUT);
+	timeouts->cl_connect = mei_secs_to_jiffies(MEI_CL_CONNECT_TIMEOUT);
+	timeouts->hbm = mei_secs_to_jiffies(MEI_HBM_TIMEOUT);
+	timeouts->mkhi_recv = msecs_to_jiffies(MKHI_RCV_TIMEOUT);
+	timeouts->link_reset_wait = msecs_to_jiffies(MEI_LINK_RESET_WAIT_TIMEOUT_MSEC);
+}
+EXPORT_SYMBOL_GPL(mei_fill_default_timeouts);
+
 /**
  * mei_device_init - initialize mei_device structure
  *
  * @dev: the mei device
  * @parent: the parent device
- * @slow_fw: configure longer timeouts as FW is slow
+ * @timeouts: device timeouts, or NULL for the defaults
  * @hw_ops: hw operations
  */
 void mei_device_init(struct mei_device *dev,
 		     struct device *parent,
-		     bool slow_fw,
+		     const struct mei_dev_timeouts *timeouts,
 		     const struct mei_hw_ops *hw_ops)
 {
 	/* setup our list array */
@@ -445,20 +464,9 @@ void mei_device_init(struct mei_device *dev,
 	dev->ops      = hw_ops;
 	dev->parent   = parent;
 
-	dev->timeouts.hw_ready = mei_secs_to_jiffies(MEI_HW_READY_TIMEOUT);
-	dev->timeouts.connect = MEI_CONNECT_TIMEOUT;
-	dev->timeouts.client_init = MEI_CLIENTS_INIT_TIMEOUT;
-	dev->timeouts.pgi = mei_secs_to_jiffies(MEI_PGI_TIMEOUT);
-	dev->timeouts.d0i3 = mei_secs_to_jiffies(MEI_D0I3_TIMEOUT);
-	if (slow_fw) {
-		dev->timeouts.cl_connect = mei_secs_to_jiffies(MEI_CL_CONNECT_TIMEOUT_SLOW);
-		dev->timeouts.hbm = mei_secs_to_jiffies(MEI_HBM_TIMEOUT_SLOW);
-		dev->timeouts.mkhi_recv = msecs_to_jiffies(MKHI_RCV_TIMEOUT_SLOW);
-	} else {
-		dev->timeouts.cl_connect = mei_secs_to_jiffies(MEI_CL_CONNECT_TIMEOUT);
-		dev->timeouts.hbm = mei_secs_to_jiffies(MEI_HBM_TIMEOUT);
-		dev->timeouts.mkhi_recv = msecs_to_jiffies(MKHI_RCV_TIMEOUT);
-	}
-	dev->timeouts.link_reset_wait = msecs_to_jiffies(MEI_LINK_RESET_WAIT_TIMEOUT_MSEC);
+	if (timeouts)
+		dev->timeouts = *timeouts;
+	else
+		mei_fill_default_timeouts(&dev->timeouts);
 }
 EXPORT_SYMBOL_GPL(mei_device_init);
diff --git a/drivers/misc/mei/mei_dev.h b/drivers/misc/mei/mei_dev.h
index 79a7c3e63397..15b6d23e6958 100644
--- a/drivers/misc/mei/mei_dev.h
+++ b/drivers/misc/mei/mei_dev.h
@@ -730,8 +730,9 @@ static inline u32 mei_slots2data(int slots)
  */
 void mei_device_init(struct mei_device *dev,
 		     struct device *parent,
-		     bool slow_fw,
+		     const struct mei_dev_timeouts *timeouts,
 		     const struct mei_hw_ops *hw_ops);
+void mei_fill_default_timeouts(struct mei_dev_timeouts *timeouts);
 int mei_reset(struct mei_device *dev);
 int mei_start(struct mei_device *dev);
 int mei_restart(struct mei_device *dev);
diff --git a/drivers/misc/mei/pci-csc.c b/drivers/misc/mei/pci-csc.c
index fc09cfb5cdc7..24f240762960 100644
--- a/drivers/misc/mei/pci-csc.c
+++ b/drivers/misc/mei/pci-csc.c
@@ -42,6 +42,7 @@ static int mei_csc_read_fws(const struct mei_device *mdev, int where, const char
 
 static int mei_csc_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 {
+	struct mei_dev_timeouts timeouts;
 	struct device *dev = &pdev->dev;
 	const struct mei_cfg *cfg;
 	char __iomem *registers;
@@ -67,8 +68,11 @@ static int mei_csc_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (err)
 		return dev_err_probe(dev, err, "No usable DMA configuration.\n");
 
+	mei_fill_default_timeouts(&timeouts);
+	timeouts.hw_ready = mei_secs_to_jiffies(MEI_HW_READY_TIMEOUT_EXTENDED_SEC);
+
 	/* allocates and initializes the mei dev structure */
-	mdev = mei_me_dev_init(dev, cfg, false);
+	mdev = mei_me_dev_init(dev, cfg, &timeouts);
 	if (!mdev)
 		return -ENOMEM;
 
diff --git a/drivers/misc/mei/pci-me.c b/drivers/misc/mei/pci-me.c
index cfdef9531ab1..2930ce1fc0f3 100644
--- a/drivers/misc/mei/pci-me.c
+++ b/drivers/misc/mei/pci-me.c
@@ -222,7 +222,7 @@ static int mei_me_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	}
 
 	/* allocates and initializes the mei dev structure */
-	dev = mei_me_dev_init(&pdev->dev, cfg, false);
+	dev = mei_me_dev_init(&pdev->dev, cfg, NULL);
 	if (!dev) {
 		err = -ENOMEM;
 		goto end;
diff --git a/drivers/misc/mei/platform-vsc.c b/drivers/misc/mei/platform-vsc.c
index ef6dcc043862..1d970a7e3da6 100644
--- a/drivers/misc/mei/platform-vsc.c
+++ b/drivers/misc/mei/platform-vsc.c
@@ -347,7 +347,7 @@ static int mei_vsc_probe(struct platform_device *pdev)
 	if (!mei_dev)
 		return -ENOMEM;
 
-	mei_device_init(mei_dev, dev, false, &mei_vsc_hw_ops);
+	mei_device_init(mei_dev, dev, NULL, &mei_vsc_hw_ops);
 
 	mei_dev->fw_f_fw_ver_supported = 0;
 	mei_dev->kind = MEI_DEV_KIND_IVSC;

-- 
2.53.0

