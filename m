Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210616;
	b=omx1fjcbl1XbjiIUb/auC2xw6OAo5oYs2Z/rhEZySE+SoDYMNRkKPsto0juIkFnQWKrd
	 jG+dUmAXTenJmA+DHwAL+D9Q57TjQR8RSHEyeITxvyy4+x8LZ6OPiosRHzeUckws7XKh9
	 UWNPdDVHEKu8i5iSB/i7wAJHc1GQGi3FSgxSVpekIlfZoZUeSBFr5wi6l8S6oTm/QGbsA
	 GQZPM11KhLPGURVhVzKCwlkHwY6GK8ZgAjATXcT3X13T/VYoi08AVZv6fsl+FzqvvNFt0
	 DuyGPWrC9FrvwN3ef6ehGATHVYVj7ejcpws2dM78d/pRJs2lni7TulX+9/Vqav5Wcag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=LCyu1O/wBcmIyGcRUXvZMmIzgLdVw+WwmL6/TdVhW94=;
	b=yiK9GXNQ6doMrDmxPYgtTwx50f+2Jdem6dMh7bFoOxjnZwEZA/uJLPu/Y/Wf0lXEwAaI
	 frhQaUEJNxMyNhaVccQz6pN9cVu4rvHTMHGsn1pY4J764lmGATW52lcuFzkTRm+kFAkpF
	 m2qszXu+elXxTyUnYZxYyXi6x8pvgnuGQa1Uwi5PkAjg6vg7UF7r+HAZTrlNE427qIIB4
	 JYq4+HieJaH1bvP3ux7Fwx166MccXYAXLe2I6KmXipAe92pYtS1V7Y2pMoggNOQfgf5Is
	 Md5fgeNBAzIkYdY9oVVam/vE+ZoLsgRhvfG0oNBUkcId19XQdxK+Bbgx4Gz3H4Whaag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WXQsh/Ay";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C7D606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C7D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXQsh/Ay
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2338564c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797210614; x=1797815414; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LCyu1O/wBcmIyGcRUXvZMmIzgLdVw+WwmL6/TdVhW94=;
        b=WXQsh/AyT2muh8mLsYb5nR6hbxrJhF9n0T0tKteQSegctR3W+OiqCq75OrwKiqVJxr
         KdWzKvGgQAkdA0rLeL+ADaVXAmF8q/wkS01GIduOw0X1/vFUMehneSwzv4k9dPX+Iab4
         J+LfyQM3/b78rRBgp22Zwpq0HQmeRF4/NStZ+Q6ScGjvVC3iF8Xwui+pYI4Z77SBGKNV
         PrDOb4l8PY84PGsNaVyhla+o34/fy5I/VXLm3GhV6nTRFROiTFFuF4ThkPWJPuvuo7AW
         WgT9jlwh7NDXgJIrdxUyPHfS30w4i8jrhpsPuk1zy9Vl89BTy17l2QGMZN9HZ3f7szeG
         8Eyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797210614; x=1797815414;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LCyu1O/wBcmIyGcRUXvZMmIzgLdVw+WwmL6/TdVhW94=;
        b=xcx9u7gai6Y7UXK8CX1WeucCQ8fcVcGOsDUUI6VGvO0Bo61WtmELfWJ1+MxrLxF4g6
         y7hLyT7u6GO/geV4bQkYjLzwps16LuR4g78NIJ6RkvghTo3at7X0UTf3v0z+XYu3oc2e
         Giug9oDvPFmWRV6jACJCadTMFdaRJKwJ4thQ0X5AuhI6fxZimRkL4iG0yI2MghneMT/M
         YKxN/89p230/nkZDj6i3Bg++xu6G6+YhkfWFBafvcnsa2BayKEs6UKVelzQBdsKBiCHc
         p/p6MjpcjwgR3Z7YbfG1f8cbfG7jV0C5w3oSmCJEdBMDXRVwZlAozt4dNfMLsvuxY2tv
         kxVQ==
X-Forwarded-Encrypted: i=1; AL+hErHhTy3g9FI5LNDGAm5/tXlzxBO5tkVN9Ir4xt4Q47qm1sFy7K8iucee/ZzqYHy5g7eQ9M8kX6QPmktddNY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bCL5uKlajIAEhxdCHOK9mRurMMuke0TAvT5J4Flwe4YN73Ktz
	AvhckTqjV3Q8GoGnYsbH/KMRVFJIzaPa61HyqsSkX3zIYi3rcBo/s0/S
X-Gm-Gg: AZFdTZdmbuHXYQXVkntrKlfQidoMAD5pamzFLJbuc23pi/TQ5sZyeDqocmDiwdDIQJg
	uGqRrtse1shyQyPBy1ee+9B7emix73Y3ueE8hEu+Wq0hiv878EQ5nhCdKgLpBJUzPrCv3dQ1d9N
	16s2zlYb0rSuPQScoRekJc2BfFyXDELbzcTwOWklQtrN2icuhv+VbQaOj4KsKW988xjQQT8Pgvg
	JEXDNuZ51NlcmCaV77QVp+L+sCAOxCFvpMl1miSTxGrmFcYyeG+UeAH0uoDB0RGImRiL/JUk5A6
	kMYwG9qH+ZVSZTr1cQyHteOwBRF9Dtj9LgpZJFRinUv9/H2lnDLr2aWEuHiAni8MMEv8/b2DFQa
	d60YIDewilXp8gskCmePvPHqnUQ4axdfsb4GmIufaXgnF5oYv3+VRHJRK3FjH8JOXdQNjeE91OF
	NTRn9xi+q32ecdt0Eqay+4xoVKMjRk4zMj6UxbI9OHmNIalR25AC5XzIbsl6s9z9kR+zafiRRNm
	iipg1+Njdz6B+dYtX9yle/9xnJQRykCJWiZ9tTV24lZ3UL1J5VQXe2oZECBfqBK8HEbW1SdqNoq
	aJ5bOSIQxsw0HV+iyBYQpPQPBdMLjymLsW+Vbs0N0kXXJhSqJ9lvMCnRRs16HbHZzFAdaCygN5M
	Nh7/IN+Os8FBxX9Za
X-Received: by 2002:a05:7023:a4c:b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1b62693a184mr3253151c88.29.1797210614253;
        Sun, 13 Dec 2026 17:10:14 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm20997027c88.2.2026.12.13.17.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:10:13 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sun, 13 Dec 2026 17:09:44 -0800
Subject: [PATCH] platform/x86: thinkpad_acpi: guard hotkey open/close under
 HOTKEY_POLL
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
Message-Id: <20261213-thinkpad-acpi-hotkey-poll-fix-v1-1-e64530cc6555@gmail.com>
X-B4-Tracking: v=1; b=H4sIANdBH2sC/yXMQQ6CMBBA0auQWTsJHRogXsW4qGW0I6Rt2mIwh
 Ltbdfn+4u+QOQlnODc7JH5JluAr1KkB64x/MMpUDdRSr0gRFid+jmZCY6OgC2XmN8awLHiXDUn
 roRsHanU/Qn3ExDX//pfr33m9PdmW7xSO4wNmvDn+gQAAAA==
X-Change-ID: 20261212-thinkpad-acpi-hotkey-poll-fix-244738720468
To: Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: ibm-acpi-devel@lists.sourceforge.net, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel test robot <lkp@intel.com>
X-Mailer: b4 0.17-dev

When CONFIG_THINKPAD_ACPI_HOTKEY_POLL is disabled, hotkey_poll_setup()
is an empty stub, so hotkey_input_enabled is written in
hotkey_inputdev_open() and hotkey_inputdev_close() without ever being
read. With Clang and W=1 this triggers a -Wunused-but-set-global
warning.

Because the open and close callbacks only exist to toggle NVRAM hotkey
polling, move hotkey_input_enabled, hotkey_inputdev_open(), and
hotkey_inputdev_close() under CONFIG_THINKPAD_ACPI_HOTKEY_POLL and
define the callbacks as NULL when polling is disabled.

Fixes: 81cdaedb9719 ("platform/x86: thinkpad_acpi: fix deadlock in hotkey input open/close")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261212214329.udUV9n8h-lkp@intel.com/
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 32 ++++++++++++++++-------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index e51e00153efb..0af86a9e6018 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -1813,6 +1813,8 @@ struct tp_nvram_state {
 /* kthread for the hotkey poller */
 static struct task_struct *tpacpi_hotkey_task;
 
+static bool hotkey_input_enabled;
+
 /*
  * Acquire spinlock to write poller control variables as an
  * atomic block.
@@ -1854,7 +1856,6 @@ static u32 hotkey_reserved_mask;	/* events better left disabled */
 static u32 hotkey_driver_mask;		/* events needed by the driver */
 static u32 hotkey_user_mask;		/* events visible to userspace */
 static u32 hotkey_acpi_mask;		/* events enabled in firmware */
-static bool hotkey_input_enabled;
 
 static bool tpacpi_driver_event(const unsigned int hkey_event);
 static void hotkey_poll_setup(const bool may_warn);
@@ -2545,17 +2546,6 @@ static void hotkey_poll_set_freq(unsigned int freq)
 	hotkey_poll_freq = freq;
 }
 
-#else /* CONFIG_THINKPAD_ACPI_HOTKEY_POLL */
-
-static void hotkey_poll_setup(const bool __unused)
-{
-}
-
-static void hotkey_poll_stop_sync(void)
-{
-}
-#endif /* CONFIG_THINKPAD_ACPI_HOTKEY_POLL */
-
 static int hotkey_inputdev_open(struct input_dev *dev)
 {
 	guard(mutex)(&hotkey_mutex);
@@ -2574,6 +2564,20 @@ static void hotkey_inputdev_close(struct input_dev *dev)
 	hotkey_poll_setup(false);
 }
 
+#else /* CONFIG_THINKPAD_ACPI_HOTKEY_POLL */
+
+static void hotkey_poll_setup(const bool __unused)
+{
+}
+
+static void hotkey_poll_stop_sync(void)
+{
+}
+
+#define hotkey_inputdev_open	NULL
+#define hotkey_inputdev_close	NULL
+#endif /* CONFIG_THINKPAD_ACPI_HOTKEY_POLL */
+
 /* sysfs hotkey enable ------------------------------------------------- */
 static ssize_t hotkey_enable_show(struct device *dev,
 			   struct device_attribute *attr,
@@ -3544,8 +3548,8 @@ static int __init hotkey_init(struct ibm_init_struct *iibm)
 		return res;
 	}
 
-	tpacpi_inputdev->open = &hotkey_inputdev_open;
-	tpacpi_inputdev->close = &hotkey_inputdev_close;
+	tpacpi_inputdev->open = hotkey_inputdev_open;
+	tpacpi_inputdev->close = hotkey_inputdev_close;
 
 	/* Enable TrackPoint doubletap event reporting by default. */
 	tp_features.trackpoint_doubletap_enable = 1;

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261212-thinkpad-acpi-hotkey-poll-fix-244738720468

Thanks.

-- 
Dmitry

