Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348060;
	b=StkwbICRTdfAPUAd4YjuF+WjIsRrLQfN9yPK0weVX+iVx9OeJWaMM4JroBjK+MaVlNzr
	 nqsbV4l0EW3u1U2/6u5qNpNUs5ib7Fbs0ml1enqJviZHvMyjTXocdHTuIB4R1ocPN3Y4z
	 cPIbUp4yFai6+SYyXoxoNNowKjoUuF6Vf5oakOnPcQ81T6jz9xy4uLyH+fGTH6bIeO700
	 fLb3ds5VnuMlX6gc/27+NuYXgwQKrUdELsRj99ruE4FBlo6S1LG/BAlZNRDhpwAG6TbF7
	 pVuBB8MYjBs8tmpLeFR5CLW/VckJ2nXtnh2pf4TAdWBX4/c/78WvbGUsw0pNXB/E7HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Mqr350NJfa2n/g52UlhyBB8kSUE6GQXqOv71EkSAclA=;
	b=3Q9yG+I8r/W2pl+PCmQ0idcZymGs56xz9Cx+HWKSKiVSnSVVtd4NrVlz4RbbXo0z/auR
	 S3F2cRbBaVu/NmyKn8QIAc17A+dBD7tZ85sgDtGcsmq1qo1nR9dZAQDgBZEicwIc0Y5uP
	 U3ZlMwXOSsU3gmbkARDed2hx6XrMjm5LxVJ65jfwLEcu/pPuAwy0K1UATGVn+wbYbf0se
	 ivempAc9fWEICUDFF/5OCcGKtcIhw54gxKC7fdSO9QxIJZDxsdiEfIHR/QY3SOAeNEWZU
	 kQGXAhlhRKNyvv7PlIO5znrqxZrYMM3MDWgtL4tfBmAU0G2AbJxGGdc7XgN9x5IDWrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="G1k/t4bk";
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F727606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F727606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=G1k/t4bk
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so641235e87.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797348058; x=1797952858; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mqr350NJfa2n/g52UlhyBB8kSUE6GQXqOv71EkSAclA=;
        b=G1k/t4bk4HNml3AB1KGA8n1A7BGVvlvkokLyO9QJ3uJT5ZBicNVVSWGwtorWaQPdyN
         +pYt7qcWKHPV2/iFxPINC0zPH4AvZUF7wIP8qt0zq5MnDw31H+JJkdgLTeqXw4Wo6DjU
         OYjXo4k8N5Ez+Ovar06IgQwNQXALafUeahiSw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348058; x=1797952858;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mqr350NJfa2n/g52UlhyBB8kSUE6GQXqOv71EkSAclA=;
        b=Rsa6L5UE5z/OoJYP7elETGodkrhzksFfBk1jhcmjiq+O/JAnNInHxVOvDsDyS+gLNA
         zT7MhZempUSI185AH5dRmDLtF2gknfx3wUXmeCu1v5Rj50uMrCC+yTzmZw6c54sQvt+g
         RR/eBM5Z+a4cN4fUCU4KY4mjeLibzZz/MwICveeRe5ZwHjpHLcfqJ6Cne6PLof4sTctU
         SlIRuiTtucCf691uA1wodXcAj92DMuUPwfgU/bZFGSqzFbX/yZBq7R1z22oFYcuLfCg6
         IAD3yx3VWklfl/D46QnTfeXn8lQdFTX5ZDlcI9U7GSviomJsQm/wtlRGUvIDStV1EpN5
         eWew==
X-Forwarded-Encrypted: i=1; AL+hErGdrFcvLsrdCm7bYYB77dzKmoh/S7EOiUSo4QSrYndfvn5Rho3cF1auxGG+C+Fbanc09DgHZ8m55Cr0wLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5wUb0u168Kmf/xfrYCEUNR4yWcD1RM0hADxOE0KN1313qaB9n
	gPqGbUQaaPHL6MHumdlt+BzHlwwttB4nD2VfSFrZZp4Ugv3ZsT4Fe+GX8Q8ZrKmzQX0Of2lCkU5
	xNDPC2Q==
X-Gm-Gg: AZFdTZe/7391jxTEq8Mps2O/dFBv7GOhFp6cPVkGxNylMTs4A5jOCeql3LiLXh1mcQM
	ZGU/59DozcEVh6ePmZOYiGKagMyaPgYje2PYVwTv+CWEO+lrO93nHa0GXKWQm7i2n6jqV0kL/Md
	ntZ55YPVm/V0Z1LrKfeVpgqspkeWWv4b9AUHC31x7KI2ZS34jR+TlsiP7FdkYdZCSsv4W6ER6dI
	R1irCLJnuf2o1f1Fio4fvl0BozvvPZ5ykYIJbA7vpa4JO8XIza+Cqw8BUokNcSE22C5GJN+V+Y7
	+x0W25A6bgFdPJM1jju9sZifPy/jHXswnL9dNjwuj+XwPPoBMZ7C5t0MlcuChPTC2MoYsqOEtvF
	8cdhFj4h8TpRrbl8B/MkKdCYqJt0iJ0TVogELFFhA9Zhq3lZfzXq1I3s/Usqh5Z2srysB8nXMvK
	b5QRyL1AfxOdMschIrjzlzPjuWwkmY4A+6c/V1UUw8t1SgZvLXrHqGOPX8IWJb2mBF+R3hmze+k
	d32hASTYZCKiNcjaNHhvNk8EPzcEJio38yuJ/4Dmxy8KnpEBuhD6auQqBVw6zedm6LIzzyU8f1w
	2wMNXX4LLT4c6BTPmoNvx8oJPd6jYaoH/O4heh5/UMfrLFXA4orGfai8g25C3kj1D5yR+2YR7oZ
	w29LdJGh1PQ==
X-Received: by 2002:a05:6512:124d:b0:5c3:ab61:26e6 with SMTP id 2adb3069b0e04-5c51835fef0mr2800840e87.7.1797348057689;
        Tue, 15 Dec 2026 07:20:57 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8db105bf3sm5263641fa.37.2026.12.15.07.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:20:55 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Tue, 15 Dec 2026 15:20:50 +0000
Subject: [PATCH 2/2] usb: common: move remaining OF helpers from common.c
 into of.c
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
Message-Id: <20261215-usb-common-v1-2-b8cf586ae8a2@chromium.org>
References: <20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org>
In-Reply-To: <20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Hidenori Kobayashi <hidenorik@chromium.org>, 
 linux-kernel@vger.kernel.org, Ricardo Ribalda <ribalda@chromium.org>
X-Mailer: b4 0.15.2

Now that drivers/usb/common/of.c is built conditionally as part of
usb-common via usb-common-$(CONFIG_OF), move the remaining CONFIG_OF
helpers to that file.

This keeps all helpers dependent on OF in a single file and removes
unneeded #ifdefs.

Narrow of.c's SPDX identifier from GPL-2.0+ to GPL-2.0 to match the
GPL-2.0-only code moved from common.c.

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
 drivers/usb/common/common.c | 160 +-------------------------------------------
 drivers/usb/common/common.h |   4 ++
 drivers/usb/common/of.c     | 155 +++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 161 insertions(+), 158 deletions(-)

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
2.56.1.987.g2ec0ab4260-goog

