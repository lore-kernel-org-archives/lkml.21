Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013936;
	b=hzWCoXquKmVbAa2WvyTWRmulRqZf6S/AS27AJWax9EmFH2er1GlpGUqYX8W07oIf077R
	 +HHPSBiVhzKlBJ3y7FStP/pcAuFFYPqwYme+CVGgEQTboO3IgPVkG7j51Wtie0+TmRUal
	 sR5DhWRIFqhccFfzWpB7UO33N/7S3aTmQWXD2RPTRnIkcDRRa3ff+Rk57ROwFrHOOxMe9
	 F44RqbkpgGAGDltkIgbY6NzXgrr6T5C2MVr6AH+AXRLmtv6+4LwnuPMshgYrGJ4uiOiga
	 PJrAQ/Ton+whxlmts4WRqxifyP3XBuLDX9qdl2aBT69L+vHQBYzyjjHAVoY+jvhdjkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=S3GFe7/IMIS3A2Y724BDqvVjOvqulRn6sO1g4m9g8Qk=;
	b=mQyFJDRkilFlzF2AX2omht/7ljjCuPDWjPISZY6yZ23rHAUBq0G63ufj24TQZq02+8Nu
	 PtpaIaMpJcB9QCrM81SDaj5o/+n0v2hKduUk7nGXw+meklghcy79EvGccPLxXp1m1ZqfJ
	 rblwG4WGOK3xkIMN+rh6tKKDQjrgq6tQGKCBo7egXzc/2O4ZOgBnU1+ea3J4r6q1Z1tB/
	 29IH8vuKZk+2p7Rut9I9cPzUTi6EbmtD+QpJG8+5JsqnVa6QdokeInumDJDWZfaYLmGpM
	 X4zsIN3USxmSDCnELufLC+hhiuMT+ovVFyOJI6cAMukuX4dcUcFiuKcWnKs0GpvWvng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/9iEpLh";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF071606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF071606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/9iEpLh
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so3918785eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013935; x=1798618735; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S3GFe7/IMIS3A2Y724BDqvVjOvqulRn6sO1g4m9g8Qk=;
        b=K/9iEpLhWocbnnl+DM5g9MgFve+yMXswiAunXTyu+uDd0qrkZQrXYVxTAolBqkKJR7
         6HIg6hWiBOnMf/HOf61qdLW72K3o5+3QEhJW56GQmVHxfAXIL57HWA9tNqbWaroezmnu
         0vtQr7ATHzGgX5MXWCFhh/MwBBoecbO5zxGXAtPHFcp6uGs65zPV5DozlybVC2H0+3IL
         +XH3oJ+boHM4l3LBz7v5dcojnJCU9NK6OY3gfL3+r+t21hmHsY2U3u9sskGcYpya3mY3
         s64pUfBkACuxcrVEYoZGueI1OyfXUNQhkDASL6fZ7OFNhXTYp4zjFJLx4R5KH3zFj2tY
         OAgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013935; x=1798618735;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S3GFe7/IMIS3A2Y724BDqvVjOvqulRn6sO1g4m9g8Qk=;
        b=pE3DJ622liWgr5TURnNaxoN/7bWLnrwnMc6IzAqQh4n7rYXOVmYhi5gREQWVpAZHDS
         KXsfhkr/wdVbHWFluKZdpENsREJ5afHOv8+yOWJs8g86tHxhb6TCNSDWNneZ9X4iFph4
         Sq8vOR15rbhEwzQGDjVXJYalF8WAw/6DrYQ02ELWrd+8TEGngLTcGSVS3a29pVU2JYVG
         KAQgLb2x9keR+joXqLwbMagsbQMYuDnKZez1UDdLJ1K8mW50Fj9tdieMHhLbOniTIYll
         R3alKE4GCkE5Goepk1u5848VcZoyrEVybTCGC6KcKCmMtXcGnNKaTYGzq+GCLfE/aHUu
         zhLg==
X-Forwarded-Encrypted: i=1; AL+hErEGowwuRpYWvAsdzHwjGL0BkL/8GtePVKdc6kRfyyLPNMBLbItbWdUZdzI15jSchhwuDaIyz7WadHuYZfU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw2JRp1dS6D9lkkn1lVngI93ePFMJ4RSI4sppp5hU1EN1Uljl8
	CTnVXAqf7G43mlVe4bUXt/VTRmZjbPQUIsfDlAfbJqSXVbkSsqMqo6PH
X-Gm-Gg: AZFdTZdey8ezmxtnZwpegNB+fNpKe+mm6c2mWQ/3U/yOlJ472cURpAkzfEpfhVuXp0s
	b8nYMO32UreBG+a7Mn7JiwY3iMUdC9CI7iLB77H55W3nouHtWKahlDZFEbgHRDeiHgePj5OGIg0
	YW0H+L++Sh2wHQgwZaSHr7g6RBrogNkif9zCQmqmSL89lmMDhy0obeAG36nZEBWG+qUEJErOjOp
	Vd5U1e6IcHGW+xsMKKi2ab8BTfrpv8FpU5ufXqrQNB+nXm2ND0dwZpr7fs/1riag79F8SctS28/
	imrFu71Bq/PIbw1yCbQOtxVKxet99GL4lvM18IJy+K+if4/UZpUWOMwadljwTLhLeXhrQktW4hi
	NIEm2ydKPkq+rfTYG+OUP6VQR2EarGsJUuxFyHq+cWrHZ9B062quk9XNASh7db7OYMXvo3QtOPf
	0Bl3A/Bp+igGo6hEwTc854lzdwHNiqhLVIqClk/Bja2aWxyscVV+tn+SvNoaazS8w1jJ5ylEE0o
	qxqBKOabP2m5600O6LRU81Lv4Vb478eEoIWswgmkyp3Q7fyE5m8kz+84d5WxgKld4Y+RLQ+K/P5
	/OdRRoD7bUy6QlN5eH7A+tGKWOjVqHJFJS+UzwBFcr4kCYp/Cga0Laoz+W2hDyyubnJxt0MI/Ll
	v9AukqIs=
X-Received: by 2002:a05:7300:df02:b0:387:48ee:d9e with SMTP id 5a478bee46e88-38b278cfc00mr6330407eec.6.1798013934855;
        Wed, 23 Dec 2026 00:18:54 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm40338914eec.10.2026.12.23.00.18.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:18:54 -0800 (PST)
Subject: [PATCH] usb: cdns3: fix the wrong mult value for HS isoc or intr
From: Alex Guo <alexguo1023@gmail.com>
To: Peter Chen <peter.chen@kernel.org>, Pawel Laszczak <pawell@cadence.com>,
 Roger Quadros <rogerq@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 08:18:50 +0000
Message-ID: <179801393049.3166790.11491250095247763023@gmail.com>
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

This happens when a function autoconfigures with a high-speed
descriptor, e.g. f_uvc on a controller limited to high-speed with the
"maximum-speed" property: priv_ep->mult stays 0, so cdns3_ep_config()
programs EP_CFG_MULT(0) and reserves on-chip buffering for one packet
only, and cdns3_gadget_check_config() underestimates the memory needed.
Only one packet per microframe is then sent, and the remaining
isochronous data is lost.

Use usb_endpoint_maxp_mult() instead, as done in commit e9ab75f26eb9
("usb: cdnsp: fix the wrong mult value for HS isoc or intr").

Fixes: 92f02efa1d86 ("usb: cdns3: fix iso transfer error when mult is not zero")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
      e9ab75f26eb9 usb: cdnsp: fix the wrong mult value for HS isoc or intr
        - same driver family, same masked usb_endpoint_maxp() use.
      eeb0cfb6b2b6 usb: gadget: tegra-xudc: fix the wrong mult value for HS isoc or intr
        - same bug in another UDC.
    
    Note:
      This only fixes the mult taken from the descriptor given at
      autoconfig time. Two related points are left alone because they need
      a decision by someone who knows the controller:
      - cdns3_ep_config() still programs MAXPKTSIZE with a per-speed literal
        (1024 for HS isoc, :2132-2138) instead of the descriptor's maxp;
        with f_uvc the HS maxp is 1024 when mult > 1 only for
        streaming_maxpacket 2048/3072.
      - Functions that autoconfigure with FS descriptors and fill in HS/SS
        descriptors later (e.g. f_sourcesink with isoc_mult) still get
        mult 0, since mult is not recomputed in cdns3_gadget_ep_enable().
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/usb/cdns3/cdns3-gadget.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/usb/cdns3/cdns3-gadget.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/cdns3/cdns3-gadget.c b/drivers/usb/cdns3/cdns3-gadget.c
index 380c4fde8298..df966be2bbbb 100644
--- a/drivers/usb/cdns3/cdns3-gadget.c
+++ b/drivers/usb/cdns3/cdns3-gadget.c
@@ -2291,7 +2291,7 @@ usb_ep *cdns3_gadget_match_ep(struct usb_gadget *gadget,
 	priv_ep->flags |= EP_CLAIMED;
 	priv_ep->interval = desc->bInterval ? BIT(desc->bInterval - 1) : 0;
 	priv_ep->wMaxPacketSize =  usb_endpoint_maxp(desc);
-	priv_ep->mult = USB_EP_MAXP_MULT(priv_ep->wMaxPacketSize);
+	priv_ep->mult = usb_endpoint_maxp_mult(desc) - 1;
 	priv_ep->wMaxPacketSize &= USB_ENDPOINT_MAXP_MASK;
 	if (priv_ep->type == USB_ENDPOINT_XFER_ISOC && comp_desc) {
 		priv_ep->mult =  USB_SS_MULT(comp_desc->bmAttributes) - 1;
-- 
2.43.0

