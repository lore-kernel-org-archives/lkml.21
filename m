Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584349;
	b=Inue9xCcNbmekdQIX2RQVvVhdlohX1qUHMFMD6WODyTaw9IeIkQ9Np5cBxejbNqf0Qdb
	 UsUa7CFUR04j7wjMyhZ5rV+eZLxvh2FqbD5xpvKiQczfKjrmOLZqaclZrkJo3/Xvc7x/T
	 cyUlOefIyBIYSKwbKHo4i1YoLEr1pwg941PrjvGtPsiXhSYVIA3/4XoL/R3nRz5TecjKa
	 0IZrUxA65wbD3DF32GBKUpnchZKXOJn1Ir4QMtN+VEj5+QaqotRPkoPxIlbrm9ySW4DG/
	 fSeaxCSHgANA+RheSj34DETrU+8/e7tX3qtBBc8bsmADmfbfxmTjnTyw6KsGK4W0qtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Rl8LdqRVHC0cayW5h6UqgK8f6EzhGCwhfPmLIgv6XKs=;
	b=eHrHOYrT6CyOhWvkaK/kaBBAugZX1xcdqrGt6T/zWJHSSgYpNATJ9vFtpb5Sb1HtwDX4
	 gtIKkXgTuAyel1lCRDNqtddYx92jueQeck8aK/iFNlN4FQF8iyakI0veBSkcRMClPObAh
	 2VX7LbNBzIhQOdJllF/R7aHCs4O8Y+5rlpBqPd8u7Jrg17vPWQxNOvcYJBxCx+FZoBFJN
	 3mXrT0LiVXbmITXHD+9yWRD3eSJf9m6M74+KuAJ3UjmUSpHG825gxELXAlVy7skNlGqnb
	 uTvV+L7hXExJky5WqvpLSMqhzdoAFPLomPEC9tUnhyRnXpPcCzcMYL3lVT2plDbGYSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UtI9beH0;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E6D606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E6D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UtI9beH0
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b008db1662so4326401fa.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797584347; x=1798189147; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl8LdqRVHC0cayW5h6UqgK8f6EzhGCwhfPmLIgv6XKs=;
        b=UtI9beH0KeBPajiMEI5ruEnNREwUrqU2rhASfmdIXG0v1tiwKXpseoozJ4R3va0y5I
         QTyujfrpj6CrQt7pV8VPBpfmp4eyRhwJShRCxG/3GvyU9sghqsROy0/IXvZalYggfKLA
         HaTEAn3iMsXC5O6bUa30ZG2tYxVE9JVjS/ZyE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584347; x=1798189147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rl8LdqRVHC0cayW5h6UqgK8f6EzhGCwhfPmLIgv6XKs=;
        b=bKsfoVtoOeUrMB9EgqjHgaWq9Lbu7zhdYEMUWUK/A+qwim/bkffAE7EtMo6vxnNmAi
         9fQ3leMz0RMwY2SGIL7JkDgct4sgdfzCaocK/xpitX9OykCBM0COC+TLWCAW+ym3fgB5
         45NypdJLTKN236MRVYJOGBPw7jBa/YMlS/0XoPX1tdpobvAgewkUvtBDFS5jICQa+T2E
         kV9OcsFUF4ksKAVzigNrvmt4JDlspp6qZkiWhh/yxV+8F6kQMjY6jaGysNw3RBM6SxCA
         w9EIhgHLq6XlLq4zvLpRb8q2APVd6MocqC7+uuBvcGHtFCOQLDmX18JSEysaoGbtezuz
         NZlg==
X-Forwarded-Encrypted: i=1; AL+hErFFeE9gaLgbMVE/U51GN1C4sX2UuCWARl3l/nK5VIXKM6V10YFc1wicG7CYKIfOF/UIsP6+w9GPR6/Axw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiSozdmlz+iHJZsU/y/VNNuDqvKy9jufEXBJcLzm6tboXbvm/n
	+NJ/K26/EnOlsyzDjs8PUaeIYUK1my0aHrztmYaBAMLhy7mkYty+ozvNWQoU4KcXUA==
X-Gm-Gg: AZFdTZdOH03rmcBRieggjboN7cYr3Ch/UzsllQghz9nCWpGDJA8xhUXOCHwSYQBGEWx
	8u9euKR5pqVcflt+GrwzVv/g/kaz/R+JUlyjhIybdegRFNALwKubDfbbEVp/KFjIOrTZNFRtZ5p
	BccSwtir5Z4VyE7om+9A0Qv0TsnO712D9e3yz7ao6SRzENXlSDFdRAnsQFVjskrxU0DOursbT4d
	lwUIJSOrFKjxLFCtaDn4//ut2OcF2M2eAXm6Ao78uOcwKsmu06JagMaHzhepAxsLYmF+q/YOrNL
	oJr3RxJBQoiaX09eB6Mymb425JutMgaZ9hAEP4LPZKhwH9APqncs8TYfONOgl9+KYVuZawCal/O
	26yxlMijQilLBu2kFycyBLy4b2gRgksLVZtAb1mlVTKCTGr3EZSlZy2gYEe27AUbTvVstdDJOaC
	9iEs07HhOb6qL60S8e0yXkb6TuuRgN7mR8ueeGtnS0OSf6A9MJQki7Jy0ECcEu+RXoWMhJ0VDHv
	RcseBaA/JZJJ392DJH2Vt1jQgQUQuRY/u+vKjhhhoxZFFxgjA5lGV65PHy1Rlq1+ewr0SYurKf9
	+e/rfXTcHYKrdjQuFHjwguVNI9K1G9rP+OV4dLHcbFB18E5BVB7cn9uJ0YcPRfh/R+ghR6K6Jmb
	+SfmxxbxF+muJiOqngQhRgVnfhgwEadEwAPQf7lMyivd/Dk/DWNlC
X-Received: by 2002:a05:651c:b21:b0:3ad:fd26:fd2a with SMTP id 38308e7fff4ca-3bb02caf203mr13087181fa.7.1797584346747;
        Fri, 18 Dec 2026 00:59:06 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e34csm18725641fa.33.2026.12.18.00.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:59:06 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Fri, 18 Dec 2026 08:59:04 +0000
Subject: [PATCH v2 1/2] usb: common: move of_usb_get_phy_mode() into
 usb-common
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
Message-Id: <20261218-usb-common-v2-1-d8265afd3cfc@chromium.org>
References: <20261218-usb-common-v2-0-d8265afd3cfc@chromium.org>
In-Reply-To: <20261218-usb-common-v2-0-d8265afd3cfc@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-usb@vger.kernel.org, Hidenori Kobayashi <hidenorik@chromium.org>, 
 linux-kernel@vger.kernel.org, Ricardo Ribalda <ribalda@chromium.org>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2

Currently drivers/usb/phy/of.c is built into the kernel image when
CONFIG_USB_SUPPORT and CONFIG_OF are enabled. Since CONFIG_USB_SUPPORT
defaults to y whenever HAS_IOMEM is enabled, drivers/usb/phy/of.c is
built in unconditionally by default on every DT-enabled kernel, even
when the USB stack is disabled or built as modules.

Move the file to drivers/usb/common/of.c and build it as part of the
CONFIG_USB_COMMON tristate, like the other of_usb_*() helpers. Fold
of_usb_get_phy_mode() into the main CONFIG_OF guard in
include/linux/usb/of.h alongside the other usb-common OF helpers, and
drop the now-obsolete obj-$(CONFIG_OF) += usb/ entry from
drivers/Makefile that commit 3d6159640da9 ("usb: Make sure usb/phy/of
gets built-in") added specifically for drivers/usb/phy/of.c.

Every caller of of_usb_get_phy_mode() already selects CONFIG_USB_COMMON
or depends on USB or USB_GADGET (which select it).

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
 drivers/Makefile                 |  1 -
 drivers/usb/common/Makefile      |  1 +
 drivers/usb/{phy => common}/of.c |  0
 drivers/usb/phy/Makefile         |  1 -
 include/linux/usb/of.h           | 15 +++++----------
 5 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/drivers/Makefile b/drivers/Makefile
index 0841ea851847..129f7eb8bbc0 100644
--- a/drivers/Makefile
+++ b/drivers/Makefile
@@ -108,7 +108,6 @@ obj-$(CONFIG_USB)		+= usb/
 obj-$(CONFIG_USB_SUPPORT)	+= usb/
 obj-$(CONFIG_PCI)		+= usb/
 obj-$(CONFIG_USB_GADGET)	+= usb/
-obj-$(CONFIG_OF)		+= usb/
 obj-$(CONFIG_SERIO)		+= input/serio/
 obj-$(CONFIG_GAMEPORT)		+= input/gameport/
 obj-$(CONFIG_INPUT)		+= input/
diff --git a/drivers/usb/common/Makefile b/drivers/usb/common/Makefile
index 8ac4d21ef5c8..99f2c6932ac7 100644
--- a/drivers/usb/common/Makefile
+++ b/drivers/usb/common/Makefile
@@ -5,6 +5,7 @@
 
 obj-$(CONFIG_USB_COMMON)	  += usb-common.o
 usb-common-y			  += common.o
+usb-common-$(CONFIG_OF)		  += of.o
 usb-common-$(CONFIG_TRACING)	  += debug.o
 usb-common-$(CONFIG_USB_LED_TRIG) += led.o
 
diff --git a/drivers/usb/phy/of.c b/drivers/usb/common/of.c
similarity index 100%
rename from drivers/usb/phy/of.c
rename to drivers/usb/common/of.c
diff --git a/drivers/usb/phy/Makefile b/drivers/usb/phy/Makefile
index ceae46c5341d..b6fe807970a7 100644
--- a/drivers/usb/phy/Makefile
+++ b/drivers/usb/phy/Makefile
@@ -3,7 +3,6 @@
 # Makefile for physical layer USB drivers
 #
 obj-$(CONFIG_USB_PHY)			+= phy.o
-obj-$(CONFIG_OF)			+= of.o
 
 # transceiver drivers, keep the list sorted
 
diff --git a/include/linux/usb/of.h b/include/linux/usb/of.h
index de42f14bd280..510aeb96db06 100644
--- a/include/linux/usb/of.h
+++ b/include/linux/usb/of.h
@@ -15,6 +15,7 @@ struct usb_device;
 
 #if IS_ENABLED(CONFIG_OF)
 enum usb_dr_mode of_usb_get_dr_mode_by_phy(struct device_node *np, int arg0);
+enum usb_phy_interface of_usb_get_phy_mode(struct device_node *np);
 bool of_usb_host_tpl_support(struct device_node *np);
 int of_usb_update_otg_caps(struct device_node *np,
 			struct usb_otg_caps *otg_caps);
@@ -30,6 +31,10 @@ of_usb_get_dr_mode_by_phy(struct device_node *np, int arg0)
 {
 	return USB_DR_MODE_UNKNOWN;
 }
+static inline enum usb_phy_interface of_usb_get_phy_mode(struct device_node *np)
+{
+	return USBPHY_INTERFACE_MODE_UNKNOWN;
+}
 static inline bool of_usb_host_tpl_support(struct device_node *np)
 {
 	return false;
@@ -64,14 +69,4 @@ static inline struct device *usb_of_get_companion_dev(struct device *dev)
 }
 #endif
 
-#if IS_ENABLED(CONFIG_OF) && IS_ENABLED(CONFIG_USB_SUPPORT)
-enum usb_phy_interface of_usb_get_phy_mode(struct device_node *np);
-#else
-static inline enum usb_phy_interface of_usb_get_phy_mode(struct device_node *np)
-{
-	return USBPHY_INTERFACE_MODE_UNKNOWN;
-}
-
-#endif
-
 #endif /* __LINUX_USB_OF_H */

-- 
2.98.0.rc1.299.g237ac43ce3-goog

