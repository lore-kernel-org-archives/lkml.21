Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837317;
	b=wr7VHeUgsoA1p4w/flYCfhH9l1MY9PcsegqokHVlh6QlulEADX3fYfEkqZaH0Vusq4Ig
	 fscRblYQvzPQSVhDd8SdLOIInd/FSkrg5w1vfvNVCyZye9ew8zHcTE46ZdZ8igWaaT1fA
	 m78BWrcKqI4Ye2XhL8EotkNDOBOCBLwfdfpFCu+C8gRA8aq4T5NjMW/pCKe9hmR6YYE+v
	 6a65Qi9/n+cF+i4aXCqst9m7D6yJQh0ohnsuw8xgygbF8r7yNFsQ/qgy0x2XL7OKYESVt
	 jgRsE8ko6NVekOpoaLROvT7oOOvA2yHw0auytZxq7UNwo+3r3pz6QNnaDTaolpPYJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837317;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Qwhk0lkCeNRhQGFfY1T+V8rSbhqXfuNWl/nlB2qU0UQ=;
	b=Y/dugXctyp43lDbLqaT3R5s/X50mP+axpKKHQ5IwOcoMMequEzmFC7xpnlQMJsWqZrcJ
	 rhN4X0wMB20HOnZCzVc/B540zZ7kFOoWDO/Xnry6hVAII2iILb51OpBdWp51n+Z0gQqiB
	 IPclF0jbTMcbrRNk3gM6qEI0X8wcqJzulaAnlHEYh2pBG99an/0qU1P6oDFTv02Qisgke
	 Qdaun9+bWGc9VNzU6zx/B9cfDX67pIzD+We4oF+DwI28sgVnMVTOdqRRfnwIdtjWDlO//
	 4pEHvZSfn5oG3dc2KrYf5F1+PtyXCuM1/FuztLO7yGWslChig30f0hxmBluWghb0GBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W4TzSLp6;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0713D606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0713D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W4TzSLp6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796837317; x=1828373317;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=Qwhk0lkCeNRhQGFfY1T+V8rSbhqXfuNWl/nlB2qU0UQ=;
  b=W4TzSLp6ueBM+bu/dEOwFOCahSkDWRcS1HMzU9lJcV/PPQptnHPoV0f5
   wnEU8E83Q9xcFxlG4tcdERnpnBxyVSxOuL5W16GwNZAmBh/QhI7xKjWcV
   pBduQ/U9SG58yuJ4NklWvleS+/LkXKIo9fg5vefG1NHO9N1r3I+HKyjCr
   mYndTafvAVYT4a3bGRJ4M3S7rIKZQqpZY063SP63CxAukjhzExOFrjS3m
   2hfujvhmwC4jYUHOCZ4HLFyfkfPlrqkonYeTVfxxFN3xIUHkTUuiS2aw3
   PIhiaWEP1TO5b/kqin1HcxBt3+SKrPAyWiP0u2J0gjd+9SgOHBq64ZtT4
   A==;
X-CSE-ConnectionGUID: 9QPVj4r/TT6o/hsWHb8e6w==
X-CSE-MsgGUID: gMn6XC+xTeq5u3ekmySklg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5734654"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5734654"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:28:37 -0800
X-CSE-ConnectionGUID: 2wusguoNSBGczBXA+erRjg==
X-CSE-MsgGUID: vnAK6na6Ta+FJjkNzP+Usg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15222426"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:28:35 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Date: Wed, 09 Dec 2026 19:28:03 +0200
Subject: [PATCH char-misc-next 4/5] mei: mark driver as resetting early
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
Message-Id: <20261209-cri_long_timeouts-v1-4-7659b548b738@intel.com>
References: <20261209-cri_long_timeouts-v1-0-7659b548b738@intel.com>
In-Reply-To: <20261209-cri_long_timeouts-v1-0-7659b548b738@intel.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Menachem Adin <menachem.adin@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796837308; l=2482;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=yj17w+TWRK7v8frh99YZ3WeZj9ki892e8jx7b9hJ9Bk=;
 b=EcQjcipLMN51n1jQarMHKlmLxVl7K2dkfOpxYb6/78whFV/lfdO6uma91khXoTbLx9UsAGIp+
 Y9rFalvSgeEDvGXKGIZ0irxSEjWH7vgJMdAajV+qareDN/RPBq3WRFk
X-Developer-Key: i=alexander.usyskin@intel.com; a=ed25519;
 pk=X+qoF/nFCdDOV04IForWSxnkyoCAbUE10egZi6PSfcU=

Mark mei driver as resetting early in reset worker to ensure that all
IO waiters will exit early and do not block release thread.

Reviewed-by: Menachem Adin <menachem.adin@intel.com>
Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
---
 drivers/misc/mei/init.c | 34 ++++++++++++++++++++++------------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/drivers/misc/mei/init.c b/drivers/misc/mei/init.c
index 6324e2c5f0c4..69c0c53228f9 100644
--- a/drivers/misc/mei/init.c
+++ b/drivers/misc/mei/init.c
@@ -90,16 +90,8 @@ void mei_cancel_work(struct mei_device *dev)
 }
 EXPORT_SYMBOL_GPL(mei_cancel_work);
 
-/**
- * mei_reset - resets host and fw.
- *
- * @dev: the device structure
- *
- * Return: 0 on success or < 0 if the reset hasn't succeeded
- */
-int mei_reset(struct mei_device *dev)
+static int __mei_reset(struct mei_device *dev, enum mei_dev_state state)
 {
-	enum mei_dev_state state = dev->dev_state;
 	bool interrupts_enabled;
 	int ret;
 
@@ -130,7 +122,6 @@ int mei_reset(struct mei_device *dev)
 
 	/* enter reset flow */
 	interrupts_enabled = state != MEI_DEV_POWER_DOWN;
-	mei_set_devstate(dev, MEI_DEV_RESETTING);
 
 	dev->reset_count++;
 	if (dev->reset_count > MEI_MAX_CONSEC_RESET) {
@@ -190,6 +181,21 @@ int mei_reset(struct mei_device *dev)
 
 	return 0;
 }
+
+/**
+ * mei_reset - resets host and fw.
+ *
+ * @dev: the device structure
+ *
+ * Return: 0 on success or < 0 if the reset hasn't succeeded
+ */
+int mei_reset(struct mei_device *dev)
+{
+	enum mei_dev_state state = dev->dev_state;
+
+	mei_set_devstate(dev, MEI_DEV_RESETTING);
+	return __mei_reset(dev, state);
+}
 EXPORT_SYMBOL_GPL(mei_reset);
 
 /**
@@ -283,18 +289,22 @@ static void mei_reset_work(struct work_struct *work)
 {
 	struct mei_device *dev =
 		container_of(work, struct mei_device,  reset_work);
+	enum mei_dev_state state;
 	int ret;
 
 	mei_clear_interrupts(dev);
 	mei_synchronize_irq(dev);
 
-	scoped_guard(mutex, &dev->device_lock)
+	scoped_guard(mutex, &dev->device_lock) {
+		state = dev->dev_state;
+		mei_set_devstate(dev, MEI_DEV_RESETTING);
 		mei_cl_all_disconnect(dev);
+	}
 
 	mei_cl_bus_remove_devices_reset(dev);
 
 	scoped_guard(mutex, &dev->device_lock) {
-		ret = mei_reset(dev);
+		ret = __mei_reset(dev, state);
 		if (dev->dev_state == MEI_DEV_DISABLED) {
 			dev_err(&dev->dev, "device disabled = %d\n", ret);
 			return;

-- 
2.53.0

