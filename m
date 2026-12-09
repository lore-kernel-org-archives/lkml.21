Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837314;
	b=RZDC/2FYkAh8pgDmRv0HfrM9dPceakbp3rrE/KTDs0gnRoBXmNN65VhbiYYbFDzkxsRF
	 PVieCKG+FhWqZPEv7fIdf2FC5kBKMcJFSMKxKf5ZP8ftUmtoVvdmhBsdQPpOYEY8rj8Kd
	 ZF+rI915Pz0iInHabHDuZ9MgHjnLqsxeScMX90wTUgnr1wsi4+ZnEiIaGTChCyLFlNd5g
	 wSceL+jSabY3X/VfSflWrAnQ58b181u7UFN9eqaXzoYPpumA0iyEtLlojaTKFRtanpJmi
	 EDhBpEDoX47L5eO6FPZO2o0y0RTzjUvC+BZ3J0AzQrpI7qKsAHxp+j1ESoit9NuB+sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837314;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=GMazQlTnPV2D0jJiaHlNonrWS9qL3MkMFfB4/Q8mh/8=;
	b=O0MIsgcU2cYBtHBrjrU2bihWgze9q7ZyObV61ECP7Tv4w7xDsNpDeQ8UaWUPXQ6VPLed
	 1jhDO4TpZTkMUy63n2w9nusta+R8si+hVgHf1uCZ73AU/crDR8YzAyAL48C9Mfxvdkfvw
	 udP58I8mZd9GaLwlV/1L34UlSy7lERnWPyDDDFOd6AeBMP0ieHqodSHvY13w8DPhdvoLs
	 /bjyrmilQV4HLt6y+yHLjBUDh/2YZdK73dPSzVC1kGFO91NEq8hLNRHWaRkozk8o+ebge
	 ngppCp41lmQf5J8nTObcwOlOXk9gfoXeoYgWVA59V3sr8KIh7FD04zqLj3Gp8xH0vgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mn5H5+Xb;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CBC606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6CBC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mn5H5+Xb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796837314; x=1828373314;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=GMazQlTnPV2D0jJiaHlNonrWS9qL3MkMFfB4/Q8mh/8=;
  b=Mn5H5+XbA4SsgrrP27BTYlFZvexQJ7Lsvo/H1F/cGyyl/oojn08AGNt4
   pNj8XFkokqvYI0UjLs0oDzH9SSOqOS9rIrIp9tmV48Iw1I0WTfhR8mS+k
   Xu4HlVRmjjO4702ivlz1MA38BG08ybJw6+urxvCyLGwCvGOXf8/m7wook
   OeFpe+XlIlVlPSbYWcp64rffzOaWUK3GaOJD8+PKe8zLZOi0qSWjUp0OO
   iUQZBVkT0eK0R/IbBx4RQuS4Fz7I62Zn2A1bS9Dvw0/lxscA/xoVgC8eR
   i87b5mUKiVNRdXmNG+049s7FXBuO5LGOaCDl7aosH4WAXdLFvyB7iuBEm
   g==;
X-CSE-ConnectionGUID: Nx+IUj/bRUSD9pN+eTEZ5A==
X-CSE-MsgGUID: T4bO8M3jRTeClwIuyHJ0OQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5734636"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5734636"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:28:34 -0800
X-CSE-ConnectionGUID: y3yAsvGHTkWkxLUg29e/cw==
X-CSE-MsgGUID: WZp9eKepTrOWO/r9d4R5Tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15222389"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:28:32 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Date: Wed, 09 Dec 2026 19:28:01 +0200
Subject: [PATCH char-misc-next 2/5] mei: check state after reset under lock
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
Message-Id: <20261209-cri_long_timeouts-v1-2-7659b548b738@intel.com>
References: <20261209-cri_long_timeouts-v1-0-7659b548b738@intel.com>
In-Reply-To: <20261209-cri_long_timeouts-v1-0-7659b548b738@intel.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Menachem Adin <menachem.adin@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796837308; l=2061;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=D2kOfIHsGOGTCRo/7QoaUKUZ8oHFMs3cKdkERzKgxG8=;
 b=Z1m5aujaE7hx/eCGo9nS0efhV3j1+i5ga6WegkyM5w0i8G/rXaz/R0U2clsGr/4s5cZ+wbffT
 2+6P4L+ESG+AN4kVnp5PyhWJucI8BtDFRB/ahABqH0xbYmUpRKtiarV
X-Developer-Key: i=alexander.usyskin@intel.com; a=ed25519;
 pk=X+qoF/nFCdDOV04IForWSxnkyoCAbUE10egZi6PSfcU=

Move device state check after mei_reset() under device_lock to ensure
that it was not changed by concurrent stop flow.

Reviewed-by: Menachem Adin <menachem.adin@intel.com>
Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
---
 drivers/misc/mei/init.c | 34 +++++++++++++++-------------------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/drivers/misc/mei/init.c b/drivers/misc/mei/init.c
index 8edb1d9b918a..6df935770f35 100644
--- a/drivers/misc/mei/init.c
+++ b/drivers/misc/mei/init.c
@@ -4,6 +4,7 @@
  * Intel Management Engine Interface (Intel MEI) Linux driver
  */
 
+#include <linux/cleanup.h>
 #include <linux/export.h>
 #include <linux/sched.h>
 #include <linux/wait.h>
@@ -257,18 +258,16 @@ int mei_restart(struct mei_device *dev)
 {
 	int err;
 
-	mutex_lock(&dev->device_lock);
-
-	mei_set_devstate(dev, MEI_DEV_POWER_UP);
-	dev->reset_count = 0;
+	scoped_guard(mutex, &dev->device_lock) {
+		mei_set_devstate(dev, MEI_DEV_POWER_UP);
+		dev->reset_count = 0;
 
-	err = mei_reset(dev);
+		err = mei_reset(dev);
 
-	mutex_unlock(&dev->device_lock);
-
-	if (err == -ENODEV || dev->dev_state == MEI_DEV_DISABLED) {
-		dev_err(&dev->dev, "device disabled = %d\n", err);
-		return -ENODEV;
+		if (err == -ENODEV || dev->dev_state == MEI_DEV_DISABLED) {
+			dev_err(&dev->dev, "device disabled = %d\n", err);
+			return -ENODEV;
+		}
 	}
 
 	/* try to start again */
@@ -289,15 +288,12 @@ static void mei_reset_work(struct work_struct *work)
 	mei_clear_interrupts(dev);
 	mei_synchronize_irq(dev);
 
-	mutex_lock(&dev->device_lock);
-
-	ret = mei_reset(dev);
-
-	mutex_unlock(&dev->device_lock);
-
-	if (dev->dev_state == MEI_DEV_DISABLED) {
-		dev_err(&dev->dev, "device disabled = %d\n", ret);
-		return;
+	scoped_guard(mutex, &dev->device_lock) {
+		ret = mei_reset(dev);
+		if (dev->dev_state == MEI_DEV_DISABLED) {
+			dev_err(&dev->dev, "device disabled = %d\n", ret);
+			return;
+		}
 	}
 
 	/* retry reset in case of failure */

-- 
2.53.0

