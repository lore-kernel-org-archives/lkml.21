Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584351;
	b=KDK6uWsIfqTq2a7jfkpGDRsq+GbYIHcfG8qleVoHtoUt7nZbDB8bANS0OWdqkBZqO65H
	 WGQE+Bj7nxCk5T1h3e9YG5KTBj9514KsxstMzhZjTj4aJmS47cD87x7rAHoKE4JkighTQ
	 iDfdTsyFHx/Vgr0TFvI1qo2Dx20NX+Sy1EUSEA9lyLuN4cbOB2m9nK7w8ut/q+Spqg7AZ
	 MDN4PG5mJTc7pUneji9h19CGLNlWT2tL2nWYCA8+QX68hhYwbiPG7/D7Dzn9g3bzqor/B
	 di37PVfUbFOUoz7WXS5wTQFnrFsOcJE1KwGHkqqDobwAn7guhdQ6XluwqDBJrfOqEPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0t69cEgG1VWnmI/EmYqFtx6jEFad1M+whl8mVoqdAx0=;
	b=fK636t2G2r0soZTCGTjitArvq8yavqibXYPA/toErIpJPpOppkeqkOcVGhVcM1VcG9cH
	 Nk7yO0FoBu9BGepFZnryD+PPeIhZZ5s5rtwomb43P06/SWyHLHzaYCY8cfx42HNByBtAF
	 +TPIuupmi7TlxPB41dC3rRFaRZWu6SbfqOOi83Ns1Au3GtVkQICc8FbzThVV8PT3jp4ZM
	 NFL1W2X3c3/UpsyLCdfBfppn1YBj42ftEeao9De2FzKET1U+FuDZwdSEead8qnwoV3AQ1
	 qT+4cJaQMtdIPHgdS+ycwspAJa7I06QxYxGF9uVHvTYWoWGmtpOcbC2myFT7+TN+3Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NN+VFrIl;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D42606A685
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D42606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NN+VFrIl
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b8ae479cfdso3298061fa.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797584349; x=1798189149; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0t69cEgG1VWnmI/EmYqFtx6jEFad1M+whl8mVoqdAx0=;
        b=NN+VFrIlc6if5B2Uysob47OWyso96i1FiNHbtIIUthaAHON1deNNDPwfnnLVkmpbKB
         Yxf1lTrZ/MGgF35JHRcsE9xCx9NOIRSpZk9FmY5u21+jg8oI97bj788denF9jiNqoOnQ
         h1Z/rED/NfnDK/N5pPv07XEZtonWdoTPrOUUw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584349; x=1798189149;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0t69cEgG1VWnmI/EmYqFtx6jEFad1M+whl8mVoqdAx0=;
        b=LezCo59zVsSbTdUu7z2q4/wDKpBE82ZA11z7O7jaXXy4r2fvcxcOjYzvsLB63Wy4mc
         OlBQFK9yA0u4mRNlOQnrVJKYugT+1fG4GA/74CDBFR6eVjXeKttpo2i/VNHrS3gTPvMB
         AI2/iY3MnHCaSo2xVS6/fcKX0Gt5+xDngZjHoKCxHIucDYt0juZsxa+FKS4eSs1HtV8p
         Ad6Opho+SOpw8NEZc1e3BayU3AO2TslGkiLy2QprXZsB//nF59WpjFlHDq7XU8TDIg7O
         ga7S2/+BsyknnZNyIVbVQt+RINewys0pT619k4MF/9BzEH/guLyu6VbcOeGg0t21p7Vu
         58vg==
X-Forwarded-Encrypted: i=1; AL+hErHyTC9KgmAu6H+ihm22hRNqYHvaLZstHKxdw96hUGdZ1leCum2u+n7ZJZSlP/XNjtzp+Ys+s6cKN0a8N/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/6lZtZo8L3BXtA90AvFU1+4EmXHmXeBoG+3eSb5C+BZ7CXMeH
	mHw94I4+lC4Ki8xKLHY6hYdcW3umXKuExDT5gT2W3LxqIB9rktiIvVJljxBG5DotPA==
X-Gm-Gg: AZFdTZe4veDfI0ASTTl/qHXVRxPVJWWO2cvabEiqOdthyc1DMjblvrKaRLCx5EPT0Z7
	AG4p0AVaDD0PdhGH4SIEFnRCP39lK4AGYWA3Pr95RC9QYcOrg6Wpc2kKETxWJX+8CIpxXZ8EMrG
	DewiF7vGexrjBNj4yQx1MwMz9Fv1XCCQDeoYO7pBMDGnE2iZBoAmg3tjgjQGTMYGuSHqaGPNs23
	YgI1E9pHyx2nONYF+Yj09Q2zk6l7xrr/6+2HgtbomLyH8O5xo9QdBI4hwNXo3HknGJ2644Lw5nm
	umlhWDonwxXwdQT0tipx1gLWsMTS3fLxvUmdFCUwBNJzY9khJghmPNLbNYIi0r0v2cYi+tqjSuY
	WMiOUwbaRHDdytgZ2QoRjziKH41UE8XCrcVp/SMbKckQj7zJzzqTYgH/1q5Hl1X1661CNFgV81m
	yMoozr/pI4DmLZalCxshdFBXn/i3u/SWzFvAPG0PrY62++Xw4mDg0Xd2MqxVUyLuGjmxgml8pvn
	djCJJ14HFhk7JryGlHnJeEI0626xjXYFdDIf11uSLVxogGTRInYmOXoKEYQWtib4JcfqvzR90TX
	vAgxhGiqABejnaoE6rlXGrHRt8j+2K6ubdQGsAUedOsgePsgV82DXRwUwgTKZTamUeADDcZQPse
	HBqyq0B2SpRbBChbiw/xv2nzoUBk7Vu8=
X-Received: by 2002:a05:651c:a105:10b0:3b0:240e:b6f8 with SMTP id 38308e7fff4ca-3bb04239057mr8398101fa.25.1797584348619;
        Fri, 18 Dec 2026 00:59:08 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e34csm18725641fa.33.2026.12.18.00.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:59:08 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Fri, 18 Dec 2026 08:59:05 +0000
Subject: [PATCH v2 2/2] usb: common: move remaining OF helpers from
 common.c into of.c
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
Message-Id: <20261218-usb-common-v2-2-d8265afd3cfc@chromium.org>
References: <20261218-usb-common-v2-0-d8265afd3cfc@chromium.org>
In-Reply-To: <20261218-usb-common-v2-0-d8265afd3cfc@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-usb@vger.kernel.org, Hidenori Kobayashi <hidenorik@chromium.org>, 
 linux-kernel@vger.kernel.org, Ricardo Ribalda <ribalda@chromium.org>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2

Now that drivers/usb/common/of.c is built conditionally as part of
usb-common via usb-common-$(CONFIG_OF), move the remaining CONFIG_OF
helpers to that file.

This keeps all helpers dependent on OF in a single file and removes
unneeded #ifdefs.

Add a matching kernel-doc directive for drivers/usb/common/of.c in
Documentation/driver-api/usb/usb.rst so the moved helpers remain in the
generated USB API documentation.

Narrow of.c's SPDX identifier from GPL-2.0+ to GPL-2.0 to match the
GPL-2.0-only code moved from common.c.

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
 Documentation/driver-api/usb/usb.rst |   5 +-
 drivers/usb/common/common.c          | 160 +----------------------------------
 drivers/usb/common/common.h          |   4 +
 drivers/usb/common/of.c              | 155 ++++++++++++++++++++++++++++++++-
 4 files changed, 165 insertions(+), 159 deletions(-)

diff --git a/Documentation/driver-api/usb/usb.rst b/Documentation/driver-api/usb/usb.rst
index 7f2f41e80c1c..7329110a95a2 100644
--- a/Documentation/driver-api/usb/usb.rst
+++ b/Documentation/driver-api/usb/usb.rst
@@ -115,11 +115,14 @@ USB, and in APIs including this host side API, gadget APIs, usb character
 devices and debugfs interfaces. That file is itself included by
 ``include/linux/usb/ch9.h``, which also contains declarations of a few
 utility routines for manipulating these data types; the implementations
-are in ``drivers/usb/common/common.c``.
+are in ``drivers/usb/common/common.c`` and ``drivers/usb/common/of.c``.
 
 .. kernel-doc:: drivers/usb/common/common.c
    :export:
 
+.. kernel-doc:: drivers/usb/common/of.c
+   :export:
+
 In addition, some functions useful for creating debugging output are
 defined in ``drivers/usb/common/debug.c``.
 
diff --git a/drivers/usb/common/common.c b/drivers/usb/common/common.c
index fc0845f681be..466f03f02490 100644
--- a/drivers/usb/common/common.c
+++ b/drivers/usb/common/common.c
@@ -8,15 +8,12 @@
  * compiled as module, this file is compiled as module as well.
  */
 
+#include <linux/debugfs.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
-#include <linux/of.h>
-#include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/usb/ch9.h>
-#include <linux/usb/of.h>
 #include <linux/usb/otg.h>
-#include <linux/of_platform.h>
-#include <linux/debugfs.h>
 #include "common.h"
 
 static const char *const ep_type_names[] = {
@@ -193,7 +190,7 @@ static const char *const usb_dr_modes[] = {
  * corresponding enum usb_dr_mode. If no match for the string could be found,
  * 'USB_DR_MODE_UNKNOWN' is returned.
  */
-static enum usb_dr_mode usb_get_dr_mode_from_string(const char *str)
+enum usb_dr_mode usb_get_dr_mode_from_string(const char *str)
 {
 	int ret;
 
@@ -275,157 +272,6 @@ unsigned int usb_decode_interval(const struct usb_endpoint_descriptor *epd,
 }
 EXPORT_SYMBOL_GPL(usb_decode_interval);
 
-#ifdef CONFIG_OF
-/**
- * of_usb_get_dr_mode_by_phy - Get dual role mode for the controller device
- * which is associated with the given phy device_node
- * @np:	Pointer to the given phy device_node
- * @arg0: phandle args[0] for phy's with #phy-cells >= 1, or -1 for
- *        phys which do not have phy-cells
- *
- * In dts a usb controller associates with phy devices.  The function gets
- * the string from property 'dr_mode' of the controller associated with the
- * given phy device node, and returns the correspondig enum usb_dr_mode.
- */
-enum usb_dr_mode of_usb_get_dr_mode_by_phy(struct device_node *np, int arg0)
-{
-	struct device_node *controller;
-	struct of_phandle_args args;
-	const char *dr_mode;
-	int index;
-	int err;
-
-	for_each_node_with_property(controller, "phys") {
-		if (!of_device_is_available(controller))
-			continue;
-		index = 0;
-		do {
-			if (arg0 == -1) {
-				args.np = of_parse_phandle(controller, "phys",
-							index);
-				args.args_count = 0;
-			} else {
-				err = of_parse_phandle_with_args(controller,
-							"phys", "#phy-cells",
-							index, &args);
-				if (err)
-					break;
-			}
-
-			of_node_put(args.np);
-			if (args.np == np && (args.args_count == 0 ||
-					      args.args[0] == arg0))
-				goto finish;
-			index++;
-		} while (args.np);
-	}
-
-finish:
-	err = of_property_read_string(controller, "dr_mode", &dr_mode);
-	of_node_put(controller);
-
-	if (err < 0)
-		return USB_DR_MODE_UNKNOWN;
-
-	return usb_get_dr_mode_from_string(dr_mode);
-}
-EXPORT_SYMBOL_GPL(of_usb_get_dr_mode_by_phy);
-
-/**
- * of_usb_host_tpl_support - to get if Targeted Peripheral List is supported
- * for given targeted hosts (non-PC hosts)
- * @np: Pointer to the given device_node
- *
- * The function gets if the targeted hosts support TPL or not
- */
-bool of_usb_host_tpl_support(struct device_node *np)
-{
-	return of_property_read_bool(np, "tpl-support");
-}
-EXPORT_SYMBOL_GPL(of_usb_host_tpl_support);
-
-/**
- * of_usb_update_otg_caps - to update usb otg capabilities according to
- * the passed properties in DT.
- * @np: Pointer to the given device_node
- * @otg_caps: Pointer to the target usb_otg_caps to be set
- *
- * The function updates the otg capabilities
- */
-int of_usb_update_otg_caps(struct device_node *np,
-			struct usb_otg_caps *otg_caps)
-{
-	u32 otg_rev;
-
-	if (!otg_caps)
-		return -EINVAL;
-
-	if (!of_property_read_u32(np, "otg-rev", &otg_rev)) {
-		switch (otg_rev) {
-		case 0x0100:
-		case 0x0120:
-		case 0x0130:
-		case 0x0200:
-			/* Choose the lesser one if it's already been set */
-			if (otg_caps->otg_rev)
-				otg_caps->otg_rev = min_t(u16, otg_rev,
-							otg_caps->otg_rev);
-			else
-				otg_caps->otg_rev = otg_rev;
-			break;
-		default:
-			pr_err("%pOF: unsupported otg-rev: 0x%x\n",
-						np, otg_rev);
-			return -EINVAL;
-		}
-	} else {
-		/*
-		 * otg-rev is mandatory for otg properties, if not passed
-		 * we set it to be 0 and assume it's a legacy otg device.
-		 * Non-dt platform can set it afterwards.
-		 */
-		otg_caps->otg_rev = 0;
-	}
-
-	if (of_property_read_bool(np, "hnp-disable"))
-		otg_caps->hnp_support = false;
-	if (of_property_read_bool(np, "srp-disable"))
-		otg_caps->srp_support = false;
-	if (of_property_read_bool(np, "adp-disable") ||
-				(otg_caps->otg_rev < 0x0200))
-		otg_caps->adp_support = false;
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(of_usb_update_otg_caps);
-
-/**
- * usb_of_get_companion_dev - Find the companion device
- * @dev: the device pointer to find a companion
- *
- * Find the companion device from platform bus.
- *
- * Takes a reference to the returned struct device which needs to be dropped
- * after use.
- *
- * Return: On success, a pointer to the companion device, %NULL on failure.
- */
-struct device *usb_of_get_companion_dev(struct device *dev)
-{
-	struct device_node *node;
-	struct platform_device *pdev = NULL;
-
-	node = of_parse_phandle(dev->of_node, "companion", 0);
-	if (node)
-		pdev = of_find_device_by_node(node);
-
-	of_node_put(node);
-
-	return pdev ? &pdev->dev : NULL;
-}
-EXPORT_SYMBOL_GPL(usb_of_get_companion_dev);
-#endif
-
 struct dentry *usb_debug_root;
 EXPORT_SYMBOL_GPL(usb_debug_root);
 
diff --git a/drivers/usb/common/common.h b/drivers/usb/common/common.h
index 424a91316a4b..008b781855e3 100644
--- a/drivers/usb/common/common.h
+++ b/drivers/usb/common/common.h
@@ -3,6 +3,10 @@
 #ifndef __LINUX_USB_COMMON_H
 #define __LINUX_USB_COMMON_H
 
+#include <linux/usb/otg.h>
+
+enum usb_dr_mode usb_get_dr_mode_from_string(const char *str);
+
 #if defined(CONFIG_USB_LED_TRIG)
 void ledtrig_usb_init(void);
 void ledtrig_usb_exit(void);
diff --git a/drivers/usb/common/of.c b/drivers/usb/common/of.c
index 1ab134f45d67..73f4ec5c09ce 100644
--- a/drivers/usb/common/of.c
+++ b/drivers/usb/common/of.c
@@ -1,4 +1,4 @@
-// SPDX-License-Identifier: GPL-2.0+
+// SPDX-License-Identifier: GPL-2.0
 /*
  * USB of helper code
  */
@@ -6,8 +6,11 @@
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_platform.h>
+#include <linux/platform_device.h>
 #include <linux/usb/of.h>
 #include <linux/usb/otg.h>
+#include "common.h"
 
 static const char *const usbphy_modes[] = {
 	[USBPHY_INTERFACE_MODE_UNKNOWN]	= "",
@@ -41,3 +44,153 @@ enum usb_phy_interface of_usb_get_phy_mode(struct device_node *np)
 	return USBPHY_INTERFACE_MODE_UNKNOWN;
 }
 EXPORT_SYMBOL_GPL(of_usb_get_phy_mode);
+
+/**
+ * of_usb_get_dr_mode_by_phy - Get dual role mode for the controller device
+ * which is associated with the given phy device_node
+ * @np:	Pointer to the given phy device_node
+ * @arg0: phandle args[0] for phy's with #phy-cells >= 1, or -1 for
+ *        phys which do not have phy-cells
+ *
+ * In dts a usb controller associates with phy devices.  The function gets
+ * the string from property 'dr_mode' of the controller associated with the
+ * given phy device node, and returns the corresponding enum usb_dr_mode.
+ */
+enum usb_dr_mode of_usb_get_dr_mode_by_phy(struct device_node *np, int arg0)
+{
+	struct device_node *controller;
+	struct of_phandle_args args;
+	const char *dr_mode;
+	int index;
+	int err;
+
+	for_each_node_with_property(controller, "phys") {
+		if (!of_device_is_available(controller))
+			continue;
+		index = 0;
+		do {
+			if (arg0 == -1) {
+				args.np = of_parse_phandle(controller, "phys",
+							   index);
+				args.args_count = 0;
+			} else {
+				err = of_parse_phandle_with_args(controller,
+								 "phys",
+								 "#phy-cells",
+								 index, &args);
+				if (err)
+					break;
+			}
+
+			of_node_put(args.np);
+			if (args.np == np && (args.args_count == 0 ||
+					      args.args[0] == arg0))
+				goto finish;
+			index++;
+		} while (args.np);
+	}
+
+finish:
+	err = of_property_read_string(controller, "dr_mode", &dr_mode);
+	of_node_put(controller);
+
+	if (err < 0)
+		return USB_DR_MODE_UNKNOWN;
+
+	return usb_get_dr_mode_from_string(dr_mode);
+}
+EXPORT_SYMBOL_GPL(of_usb_get_dr_mode_by_phy);
+
+/**
+ * of_usb_host_tpl_support - to get if Targeted Peripheral List is supported
+ * for given targeted hosts (non-PC hosts)
+ * @np: Pointer to the given device_node
+ *
+ * The function gets if the targeted hosts support TPL or not
+ */
+bool of_usb_host_tpl_support(struct device_node *np)
+{
+	return of_property_read_bool(np, "tpl-support");
+}
+EXPORT_SYMBOL_GPL(of_usb_host_tpl_support);
+
+/**
+ * of_usb_update_otg_caps - to update usb otg capabilities according to
+ * the passed properties in DT.
+ * @np: Pointer to the given device_node
+ * @otg_caps: Pointer to the target usb_otg_caps to be set
+ *
+ * The function updates the otg capabilities
+ */
+int of_usb_update_otg_caps(struct device_node *np,
+			   struct usb_otg_caps *otg_caps)
+{
+	u32 otg_rev;
+
+	if (!otg_caps)
+		return -EINVAL;
+
+	if (!of_property_read_u32(np, "otg-rev", &otg_rev)) {
+		switch (otg_rev) {
+		case 0x0100:
+		case 0x0120:
+		case 0x0130:
+		case 0x0200:
+			/* Choose the lesser one if it's already been set */
+			if (otg_caps->otg_rev)
+				otg_caps->otg_rev = min_t(u16, otg_rev,
+							  otg_caps->otg_rev);
+			else
+				otg_caps->otg_rev = otg_rev;
+			break;
+		default:
+			pr_err("%pOF: unsupported otg-rev: 0x%x\n",
+			       np, otg_rev);
+			return -EINVAL;
+		}
+	} else {
+		/*
+		 * otg-rev is mandatory for otg properties, if not passed
+		 * we set it to be 0 and assume it's a legacy otg device.
+		 * Non-dt platform can set it afterwards.
+		 */
+		otg_caps->otg_rev = 0;
+	}
+
+	if (of_property_read_bool(np, "hnp-disable"))
+		otg_caps->hnp_support = false;
+	if (of_property_read_bool(np, "srp-disable"))
+		otg_caps->srp_support = false;
+	if (of_property_read_bool(np, "adp-disable") ||
+	    (otg_caps->otg_rev < 0x0200))
+		otg_caps->adp_support = false;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(of_usb_update_otg_caps);
+
+/**
+ * usb_of_get_companion_dev - Find the companion device
+ * @dev: the device pointer to find a companion
+ *
+ * Find the companion device from platform bus.
+ *
+ * Takes a reference to the returned struct device which needs to be dropped
+ * after use.
+ *
+ * Return: On success, a pointer to the companion device, %NULL on failure.
+ */
+struct device *usb_of_get_companion_dev(struct device *dev)
+{
+	struct device_node *node;
+	struct platform_device *pdev = NULL;
+
+	node = of_parse_phandle(dev->of_node, "companion", 0);
+	if (node)
+		pdev = of_find_device_by_node(node);
+
+	of_node_put(node);
+
+	return pdev ? &pdev->dev : NULL;
+}
+EXPORT_SYMBOL_GPL(usb_of_get_companion_dev);

-- 
2.98.0.rc1.299.g237ac43ce3-goog

