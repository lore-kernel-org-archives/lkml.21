Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098612;
	b=doQhyIV1P85jFRZslqY7Sbqgq9ASMxbld0Z/f6jZX8tFCz9YH5AEDi5FNzz5QypYQAFD
	 PUVh+mf7ZFJ0rx9CJP9rgxv3ujt6WIKhdGGftbu7BRVDEeoVQdBx0TZcZ51v6cupurk5z
	 1EzQIjnIykOukFYlCiraraWMIuGHlF7SLG1hkUN0hZ4LSBQ5WBs9Td0t/DSjeWeyOeviO
	 gkR0hMFvM/j+ENCijipHNu1DsOBzhvRJvZn8G0uN5PLwvw/VHMBDzy75J3eavSXMHRW4T
	 I78BAKKl8CMJfzueLje3wpAB7RJXS7TUlz9aL70+2nwtzS+9HDeweQMJaY8tOCAXLaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=RV9Oe4JYxuGz36O1MkH5aLOifcZLFheYoDu3Iz/pgB4=;
	b=m5Wmdf67M5FAC2ExiDtDkIqbJJjrGQA8DM7F19Y4I5IOfi9HhU2+/z0zva4IqCGLNxYg
	 NvPi3lvoLxdmXg3cSGEowaTtwfzbtZeaGT4gCt8GX91g0QT4KwiqUmP94XPplz4CwEDsj
	 ofwx/VUVshntFkVnZWPo+CRKDzUavLVWfcbbMuOR/md0wSK5rnXVv+rCFQeFZW4Npx42K
	 XhdPrnQ8dy8p6m9IOaNabB9Ky0ToR0ZdvKLBOIqxEz3+A8LIHkOoCJaUQRQ2xY6LHkRAH
	 e7ez+GVZKLkL7wyFzo9kp1xJL9LyiXnX1IJBOf4DWFKrqe02SIIsxzAJqFsjNSdk2RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GS9EuRYA;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0852606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0852606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GS9EuRYA
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so1538373a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098611; x=1798703411; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RV9Oe4JYxuGz36O1MkH5aLOifcZLFheYoDu3Iz/pgB4=;
        b=GS9EuRYAXVuTGxd8uUgM/8RrKd1vASM4b8PDGir/cUIIxZQLGK9hu982JmzFppMtqq
         8a1vVN45QTgZtzwoWmOMU92JBdUnWtq3wFDa38lXKQT8pLXrVDT7e06UOf0cxveHgzkU
         YLA3iIKAXfzmlaO3WSDCk2CspJDTk7F0nlpJQu74i8LIBBVVIptRhw/MpPV5umC05a97
         JneK9h0h/sEnRCiVqFW5iDUfIHslsc22WMI3BVPOG1mC5N8V1fw4YooMQ8pWW+WY9I8j
         9LHNV8ulUcgj/JDUSWNZZhErFOM6UnkUihIWh4xzk6DhK6jjE5T9MtFAK5OnBFXmPy/x
         6e7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098611; x=1798703411;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RV9Oe4JYxuGz36O1MkH5aLOifcZLFheYoDu3Iz/pgB4=;
        b=uafsUCjsoDqaw+dvM3dt51ubIRsiINVu1H7NvKRhS8l3vSDhFLsYkM+hhtVVop/SsT
         K4zX85aQdYaY9YNomfurH3qW+Omo12wiA4Mq6Gk5BW9t1pVvGhu3UR6aiuI6efLUtzbx
         ZnD0kzZAA6u+5iS5uE8f7OoRJr5wFodtiH7pzTrqeqw/Xsq1gqQYGml9+yDjWeatFvTf
         XSw8363iyXpdkshgyjIeJxYvhM8uSfmukw1KzmcoxzXxN8yNmtH8zLHI0UD00fIV6RxE
         jNvHfP4PfUYcvh4CZBlVAHAHeAlec58b25VVWb+JsVx4QfoZsrxn7G+vYLc7x/rKyKYa
         iNcw==
X-Forwarded-Encrypted: i=1; AL+hErHJhN9EksjfNEk2htk2hFul45br77fbVRdU30Q8eS0Lfv7P5L01wBdOM99TeDEVTL/w0ky7Xc1bDi/pBYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFRBBITdHt3fZ32/Za/A8+e78Md3LhmEsZqSmFnZtar+BZ3pJZ
	+et7vBrdq46S/0WJoI1mY0NOGzHLU9dW8tYmlub9gD43W6dTJYPEYegm
X-Gm-Gg: AZFdTZcKayst/Bmf6eKtWMCA1SJjHTwCvNC+g59MCeHSowamLgfmBse8guHLfKNDg74
	9zNw1WHiP6WwX/Bqh5kumP7pEC1Z+59DoczOmILhYry7DXVXMX9EgjUpQoqxScQsupjMa9FkwEh
	MQuALsa4Gp7JxXIWCb8Tco5TzVt+P6OjZ/hL85HXIEDEeQ6nMWnE5tQG3eJEBEJSn+aKVcsUaXc
	gRuE+3AkfNi4i1zvWrMF0GPl6/jIb2dVRN4pq51tI2jZYpmoR+qmNWXoDTTGtu4rYWKj/dQkeEm
	KOSNXJLkq/61AJD5BLdSnlEiwoT8xIw/8aPICmP4cUAxzxaASaMDxIoyqTUOwU9f3KiJB2/TlqT
	wFtjXFylcE2xbFrXYSaOdGGTMIgExXOw8BiuqRZf8wwUzkTNhg1m23jCOXtCLloFwgeAH8d+EbF
	2Cycgc/pBqWSLEg8NbQeaPD2Tcs/tNGtv53Gkcm74BdJUcmoPlZBpk8+LWqyWq8tPAWt1ls7oWS
	B4QpWPCOr6O1a+S09R4dR1Quh3NeCIadpP3sxdp3X44Rq6D661f0+gmFIl55gmXl5NnvTXFYj4b
	MZ6pqB8SHBStDpO4Y/INIptHvtIRMs1Q1wbH7ph6wh2JbXlqGJ0GZnJJ3RTCtQ==
X-Received: by 2002:a17:90b:4c10:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3bbbb8e2bf4mr6869914a91.66.1798098611129;
        Wed, 23 Dec 2026 23:50:11 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm26307630a91.1.2026.12.23.23.50.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:50:10 -0800 (PST)
Subject: [PATCH v3] usb: cdns3: fix the wrong mult value for HS isoc
From: Alex Guo <alexguo1023@gmail.com>
To: Peter Chen <peter.chen@kernel.org>, Pawel Laszczak <pawell@cadence.com>,
 Roger Quadros <rogerq@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Frank Li <Frank.Li@nxp.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 07:50:04 +0000
Message-ID: <179809860491.3835015.6063333525004404164@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

cdns3_gadget_match_ep() takes the mult of a high-bandwidth endpoint from
USB_EP_MAXP_MULT(usb_endpoint_maxp(desc)). usb_endpoint_maxp() only
returns bits 10:0 of wMaxPacketSize, so bits 12:11 are already masked
off and priv_ep->mult is always 0 unless a SuperSpeed companion
descriptor is passed.

This matters when a function autoconfigures an isochronous endpoint with
a high-speed descriptor, e.g. f_uvc on a controller limited to high-speed
with the "maximum-speed" property. cdns3_ep_config() then programs
EP_CFG_MULT(0) and reserves on-chip buffering for one packet only, and
cdns3_gadget_check_config() underestimates the memory needed.

Use usb_endpoint_maxp_mult() for isochronous endpoints, limited to
EP_CFG_MULT_MAX because the descriptor can hold the reserved value 3.
Keep mult at 0 for the other endpoint types: cdns3_ep_config() uses a
fixed packet size of 512 for them at high speed and does not size their
buffers by mult.

The descriptor is chosen before the bus speed is known. There are no
high-bandwidth endpoints at full speed, so use mult 0 in
cdns3_ep_config() when the gadget is connected at that speed.

Fixes: 92f02efa1d86 ("usb: cdns3: fix iso transfer error when mult is not zero")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v3:
    - Use mult 0 in cdns3_ep_config() at full speed, so that a high-speed
      descriptor does not reserve too much on-chip memory there (Sashiko
      review).
    Changes in v2:
    - Only take mult from the descriptor for isochronous endpoints; interrupt
      endpoints would also need changes in cdns3_ep_config() (Sashiko review).
    - Limit mult to EP_CFG_MULT_MAX (Sashiko review).
    - v2: https://lore.kernel.org/r/179802833309.3379348.2153664168952474357@gmail.com
    - v1: https://lore.kernel.org/r/179801393049.3166790.11491250095247763023@gmail.com
    
    Not fixed here:
    - Functions that autoconfigure with full-speed descriptors and fill in the
      high-speed ones later still get mult 0, because it is not recomputed in
      cdns3_gadget_ep_enable().
    - cdns3_ep_config() keeps a non-zero maxburst for isochronous endpoints
      below SuperSpeed. It did so before this patch as well.
    
    Similar fixes:
    - e9ab75f26eb9 usb: cdnsp: fix the wrong mult value for HS isoc or intr
    - eeb0cfb6b2b6 usb: gadget: tegra-xudc: fix the wrong mult value for HS isoc or intr
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/usb/cdns3/cdns3-gadget.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/cdns3/cdns3-gadget.c b/drivers/usb/cdns3/cdns3-gadget.c
index 380c4fde8298..cbd70376a40b 100644
--- a/drivers/usb/cdns3/cdns3-gadget.c
+++ b/drivers/usb/cdns3/cdns3-gadget.c
@@ -2103,12 +2103,17 @@ int cdns3_ep_config(struct cdns3_endpoint *priv_ep, bool enable)
 	u32 bEndpointAddress = priv_ep->num | priv_ep->dir;
 	u32 max_packet_size = priv_ep->wMaxPacketSize;
 	u8 maxburst = priv_ep->bMaxBurst;
+	u8 mult = priv_ep->mult;
 	u32 ep_cfg = 0;
 	u8 buffering;
 	int ret;
 
 	buffering = priv_dev->ep_buf_size - 1;
 
+	/* There are no high-bandwidth endpoints at full speed */
+	if (priv_dev->gadget.speed == USB_SPEED_FULL)
+		mult = 0;
+
 	cdns3_configure_dmult(priv_dev, priv_ep);
 
 	switch (priv_ep->type) {
@@ -2126,7 +2131,7 @@ int cdns3_ep_config(struct cdns3_endpoint *priv_ep, bool enable)
 		break;
 	default:
 		ep_cfg = EP_CFG_EPTYPE(USB_ENDPOINT_XFER_ISOC);
-		buffering = (priv_ep->bMaxBurst + 1) * (priv_ep->mult + 1) - 1;
+		buffering = (priv_ep->bMaxBurst + 1) * (mult + 1) - 1;
 	}
 
 	switch (priv_dev->gadget.speed) {
@@ -2200,7 +2205,7 @@ int cdns3_ep_config(struct cdns3_endpoint *priv_ep, bool enable)
 	}
 
 	ep_cfg |= EP_CFG_MAXPKTSIZE(max_packet_size) |
-		  EP_CFG_MULT(priv_ep->mult) |			/* must match EP setting */
+		  EP_CFG_MULT(mult) |			/* must match EP setting */
 		  EP_CFG_BUFFERING(buffering) |
 		  EP_CFG_MAXBURST(maxburst);
 
@@ -2291,7 +2296,10 @@ usb_ep *cdns3_gadget_match_ep(struct usb_gadget *gadget,
 	priv_ep->flags |= EP_CLAIMED;
 	priv_ep->interval = desc->bInterval ? BIT(desc->bInterval - 1) : 0;
 	priv_ep->wMaxPacketSize =  usb_endpoint_maxp(desc);
-	priv_ep->mult = USB_EP_MAXP_MULT(priv_ep->wMaxPacketSize);
+	priv_ep->mult = 0;
+	if (priv_ep->type == USB_ENDPOINT_XFER_ISOC)
+		priv_ep->mult = min(usb_endpoint_maxp_mult(desc) - 1,
+				    EP_CFG_MULT_MAX);
 	priv_ep->wMaxPacketSize &= USB_ENDPOINT_MAXP_MASK;
 	if (priv_ep->type == USB_ENDPOINT_XFER_ISOC && comp_desc) {
 		priv_ep->mult =  USB_SS_MULT(comp_desc->bmAttributes) - 1;
-- 
2.43.0

