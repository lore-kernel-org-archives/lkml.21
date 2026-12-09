Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837316;
	b=r31Vkc8Q637ZivzMPFPLb48Yf5u7bpPaRtIya7Y1HFpplZHDj/Rm0ReFRs7+yFsBN+7l
	 XKLxUD/21M/KmZIyv2/IsIi2g4gjINKKDS0Ay4GhCjMF/bttGOfT4KSN0+QBJuVaQclB+
	 lzoGcDcm+/YuuljLb2tWK2b2VY+nbhKU/HSbqJ5Y3zVFWwsvinNPgLUmjH3InerEl2Lt8
	 36gmWQl7YKYmNzLay9dEuz5CFDXBhGqme9omooCaBujfKZVvkFILcg3u7yky9HchBwTZ3
	 JHhUqqETQZ66RHuxhF8wpOa3TA6Lk3En4JZVvhA7nXAQGzUQLQyGOOywhlsiobvuJbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837316;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=HlXnHD+T5tQRzzLA/sJKncTkuS0Ct5hFu7dNOHT/KH0=;
	b=cqKcn6FcPMw69ydiZ794NtRTPvPO34fYMZXE6ItXR3CvrTT+TMNs7qO4v2tXBsOFdTnt
	 7x2NfEGlmO+TpJ8ICW8cOp6Wvhd5XEmCfBUmHG8ej3Vv8xMwYVZUM6tagZ53nL4zmpXUG
	 PLSVnOCprfGe+zV/1K8Y8P5R/k7Of+ZXONMES2Su6xJi1kOC2zPb+fKMLdBEbA0Qa9Bdj
	 TJftPOJ1Dr4fKRL6V2hIdwSS1eF/S5SSffllNlx86+vQR7P2YT0EG8ykTZleVYHKW9TBg
	 6uq1haLuEHL3IoDg2JaPRhmJbgNigKmXyMLwmFMUQSPMg6l2aExEJqxz4apiJ5Ym0jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SfF3jMc8;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630BF606A681
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 630BF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SfF3jMc8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796837315; x=1828373315;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=HlXnHD+T5tQRzzLA/sJKncTkuS0Ct5hFu7dNOHT/KH0=;
  b=SfF3jMc8IhU2uuEpllqB4W6oF0gf+/o1WWqNhFhpGLonr79wWWmBoEXR
   eSu2Zy3+lo+oTA50O0ZJ7Z2rcNCZ4TnueK2blJA9r0YgwKt9MmQvUsSrC
   b/59yENg4FUb2o41rOFpsbhqJ6APOAf2HLgdysdJQxOf1NVQzINggFPO/
   fXAb1qQ/JAg6iY0lKDRqj1uIaKgYmAULTKkiP93YTC2PsNrdzLt9+OO7C
   nOrS9gej5PWYHMgVXTMjd0WURkklcjRkP1khF9IDWeSMiWFgmg0e1ktFO
   X47cne3Ctbg8BW2N2Wfl44PQNOgUhCEkKvEPLtth581UQgLNGRqI9idaQ
   A==;
X-CSE-ConnectionGUID: 6O53zNpYTwqi1/DuMgIYpQ==
X-CSE-MsgGUID: HZophrUYQV+Dvq04jj26AQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5734646"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5734646"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:28:35 -0800
X-CSE-ConnectionGUID: L32rCvadRw2aGx0NxpXL8g==
X-CSE-MsgGUID: eSwinPmgTjKQTahUvXY0Sw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15222415"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:28:34 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Date: Wed, 09 Dec 2026 19:28:02 +0200
Subject: [PATCH char-misc-next 3/5] mei: release devices on bus before
 reset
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
Message-Id: <20261209-cri_long_timeouts-v1-3-7659b548b738@intel.com>
References: <20261209-cri_long_timeouts-v1-0-7659b548b738@intel.com>
In-Reply-To: <20261209-cri_long_timeouts-v1-0-7659b548b738@intel.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Menachem Adin <menachem.adin@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796837308; l=4392;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=uw5E/mlKd0HbFVZ5FH7swKq1Os9IphfLmJC0A6Kv1SY=;
 b=OPnZk7tmSYAA4YAmI9384euWflMFwp9ufBpllUr1uFNgmHpsvTT2xFTL4JsZPu1vrBkEt5e8I
 0IK3ck20zwSCkKsp35uUQOkEZYVX3KIZA7nmOvXnXC+eZd723d06PR2
X-Developer-Key: i=alexander.usyskin@intel.com; a=ed25519;
 pk=X+qoF/nFCdDOV04IForWSxnkyoCAbUE10egZi6PSfcU=

Disconnect all clients and release devices on mei bus before non-power
flow reset to indicate that communication is not possible till reset
is completed.
Power flow reset performs such release already.
Exclude WLAN device from this early release to allow it to have DMA
memory mapped while resetting.

Reviewed-by: Menachem Adin <menachem.adin@intel.com>
Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
---
 drivers/misc/mei/bus-fixup.c | 14 ++++++++++++++
 drivers/misc/mei/bus.c       | 16 ++++++++++++++++
 drivers/misc/mei/init.c      |  5 +++++
 drivers/misc/mei/mei_dev.h   |  1 +
 include/linux/mei_cl_bus.h   |  2 ++
 5 files changed, 38 insertions(+)

diff --git a/drivers/misc/mei/bus-fixup.c b/drivers/misc/mei/bus-fixup.c
index bea7a47d216e..300766f299d7 100644
--- a/drivers/misc/mei/bus-fixup.c
+++ b/drivers/misc/mei/bus-fixup.c
@@ -43,6 +43,9 @@ static const uuid_le mei_nfc_info_guid = MEI_UUID_NFC_INFO;
 #define MEI_UUID_PAVP UUID_LE(0xfbf6fcf1, 0x96cf, 0x4e2e, 0xA6, \
 			      0xa6, 0x1b, 0xab, 0x8c, 0xbe, 0x36, 0xb1)
 
+#define MEI_UUID_WLAN UUID_LE(0x13280904, 0x7792, 0x4fcb, \
+			      0xa1, 0xaa, 0x5e, 0x70, 0xcb, 0xb1, 0xe8, 0x65)
+
 #define MEI_UUID_ANY NULL_UUID_LE
 
 /**
@@ -549,6 +552,16 @@ static void pxp_is_ready(struct mei_cl_device *cldev)
 	}
 }
 
+/**
+ * keep_on_reset - set keep on reset
+ *
+ * @cldev: me clients device
+ */
+static void keep_on_reset(struct mei_cl_device *cldev)
+{
+	cldev->keep_on_reset = 1;
+}
+
 #define MEI_FIXUP(_uuid, _hook) { _uuid, _hook }
 
 static struct mei_fixup {
@@ -566,6 +579,7 @@ static struct mei_fixup {
 	MEI_FIXUP(MEI_UUID_HDCP, whitelist),
 	MEI_FIXUP(MEI_UUID_ANY, vt_support),
 	MEI_FIXUP(MEI_UUID_PAVP, pxp_is_ready),
+	MEI_FIXUP(MEI_UUID_WLAN, keep_on_reset),
 };
 
 /**
diff --git a/drivers/misc/mei/bus.c b/drivers/misc/mei/bus.c
index cfb87ab8667f..a3ece782b5f4 100644
--- a/drivers/misc/mei/bus.c
+++ b/drivers/misc/mei/bus.c
@@ -1507,6 +1507,22 @@ void mei_cl_bus_remove_devices(struct mei_device *bus)
 	mutex_unlock(&bus->cl_bus_lock);
 }
 
+/**
+ * mei_cl_bus_remove_devices_reset - remove all devices from the bus in reset flow
+ *
+ * @bus: mei device
+ */
+void mei_cl_bus_remove_devices_reset(struct mei_device *bus)
+{
+	struct mei_cl_device *cldev, *next;
+
+	guard(mutex)(&bus->cl_bus_lock);
+
+	list_for_each_entry_safe(cldev, next, &bus->device_list, bus_list) {
+		if (!cldev->keep_on_reset)
+			mei_cl_bus_remove_device(cldev);
+	}
+}
 
 /**
  * mei_cl_bus_dev_init - allocate and initializes an mei client devices
diff --git a/drivers/misc/mei/init.c b/drivers/misc/mei/init.c
index 6df935770f35..6324e2c5f0c4 100644
--- a/drivers/misc/mei/init.c
+++ b/drivers/misc/mei/init.c
@@ -288,6 +288,11 @@ static void mei_reset_work(struct work_struct *work)
 	mei_clear_interrupts(dev);
 	mei_synchronize_irq(dev);
 
+	scoped_guard(mutex, &dev->device_lock)
+		mei_cl_all_disconnect(dev);
+
+	mei_cl_bus_remove_devices_reset(dev);
+
 	scoped_guard(mutex, &dev->device_lock) {
 		ret = mei_reset(dev);
 		if (dev->dev_state == MEI_DEV_DISABLED) {
diff --git a/drivers/misc/mei/mei_dev.h b/drivers/misc/mei/mei_dev.h
index 15b6d23e6958..40b71c3acfdf 100644
--- a/drivers/misc/mei/mei_dev.h
+++ b/drivers/misc/mei/mei_dev.h
@@ -405,6 +405,7 @@ ssize_t __mei_cl_recv(struct mei_cl *cl, u8 *buf, size_t length, u8 *vtag,
 bool mei_cl_bus_rx_event(struct mei_cl *cl);
 bool mei_cl_bus_notify_event(struct mei_cl *cl);
 void mei_cl_bus_remove_devices(struct mei_device *bus);
+void mei_cl_bus_remove_devices_reset(struct mei_device *bus);
 int mei_cl_bus_init(void);
 void mei_cl_bus_exit(void);
 
diff --git a/include/linux/mei_cl_bus.h b/include/linux/mei_cl_bus.h
index d5d29451eabf..3c4b5fa54324 100644
--- a/include/linux/mei_cl_bus.h
+++ b/include/linux/mei_cl_bus.h
@@ -37,6 +37,7 @@ typedef void (*mei_cldev_cb_t)(struct mei_cl_device *cldev);
  *
  * @do_match: whether the device can be matched with a driver
  * @is_added: device is already scanned
+ * @keep_on_reset: keep device alive while resetting
  * @priv_data: client private data
  */
 struct mei_cl_device {
@@ -55,6 +56,7 @@ struct mei_cl_device {
 
 	unsigned int do_match:1;
 	unsigned int is_added:1;
+	unsigned int keep_on_reset:1;
 
 	void *priv_data;
 };

-- 
2.53.0

