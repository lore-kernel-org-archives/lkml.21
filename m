Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274299;
	b=WcmqV3LtorJwm+OYdKDj6a+LkLKfIvf83bnO5ljYd6+47/rr8QI3C8CL5WOr9zH7d4aQ
	 dxezF/jtMygsijwt49LQbJ829/mnD0dZUkn5MG0fpmQzrjOnFlO8EDP6fvIj+uI/DhdqE
	 C8MCcIOr/Rx5kjFBhdqktZ/1/dH1Ulhie8jhjBXbr0sRyXWydCc7Y0o1cq+tU4zHaNTKq
	 NtLaE3GDC6QuuK9eVaD8S070IeW5MJD0bkpL5esdyhiCwMHW5Di8HHtZhvmos8wLl25ey
	 624FtTVM6yY5gKtNnlb+VQ2I9RHTkkVjFV4Af6tqIPRknnivMyT4tTAgh6B4D92gUzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LFlGYTjkzmEVY95ZFJqD9J3CYtzDygsDzEjawRYMDqg=;
	b=5GWZHo7+AQ7WUFBv0b6kMfnRA2Z8zQaOwxgSjEWfoMYaJkIqK6Qocs+c1Ul8xn7UA76S
	 2ILVnIk5U00WXg5k7NxIgBYlJpi5p92hp63kGz26wcRRXNfis6Z4rV8R0dD8h3SngE6AW
	 hadRgPgahXvc46H/qup8N5AgH/uY7yo/HkdH47l4iy9ULMcBww/pBwOafs0PDwUf/xOeP
	 f/lVPJuDfzUZxryIowOShBEY3ERoxMNPWaYiwJDd/nEPyCBvq4kpH22IbVtys1oGYIs6A
	 lf5B5WrihYpy+n5jjEVNZ+9ZRg8zo+MQMZ7Y5ZvKS8lmED6ADclGXLBxZ+HipuLcnxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpCXvgVh;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42C5606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B42C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpCXvgVh
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92123f02faeso36294266d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274298; x=1797879098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFlGYTjkzmEVY95ZFJqD9J3CYtzDygsDzEjawRYMDqg=;
        b=PpCXvgVh0pCxsfrTFgG3eC3hKJKmP0MpJCbGpSXKTm60Jt8TkpDFJs63QV47iH6oMq
         BLJkP2tIerCwqAlkzSilB2A3lrku2YzdX3H/lW/bpIYxegq1ElzC3pu5KHvysY/hsi/a
         xqP0ydbB93knyfNBBTSLgHws7KTC8/LCE173XEexhTEsqDHGpaAdKg/zC7ZT7kd4aYZh
         WH8sSzQ9ZYceODV/vZ02y2Rac4iryJQs0rb+D0JOWbY4knR2czzUNaCAW28cDIv5wBzq
         cWPRT0egmwNhYFTe9i3qAxibq4nVO1aqepyPhj0yW4v4x7/t+Ti9VKkV+Rl7hYQ+MamF
         wD9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274298; x=1797879098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFlGYTjkzmEVY95ZFJqD9J3CYtzDygsDzEjawRYMDqg=;
        b=ya0RwviY53IKLlINXs0WY0EKnk/mBC5966iwekJEKOX3KuflUzIGtx3ZeUED8Sg3/U
         mh32Kt2EcH/nQuQMVN2t9tVWrCGUiWGK3ePdEJNCYvFxvlR4+0jFezubSOOPIPreKZfl
         kka4BRBMqG56Q9xCqfbfRzCmVHGxd6qkUzcA+grDJ1rsykP5B+z0V8GSxgeWgV6EwZ00
         q2pm29no+VG5GEh8lmnRhNDLxNCLdWZTThPEqNG0K8HB2R555j3afO5Im6CviaLyOsmg
         kcQpsi27gR49VY4H0fL0nwzC29TXm/66ZsPzy/nTrWnFRzwSwjFyQ6tE6rbUK3Bi1cmx
         PahQ==
X-Forwarded-Encrypted: i=1; AL+hErGoFv6U86dFzGLAzScCKrGR5+QbUmw8OA3L5UdsiR4XVuEib6a8oUlOtlftBjlfv1tdy3OuF/0RAA9N1L0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0sZct10bubA9RPUWF+qgZ0RV13ozEGY00XH2FphnfZ8r7a3CC
	+A8M1qgSLhT+Z8oXIawEl/flZ3gH/RDoIkAMX1DU+f9HCk8ZqoNpTb3k
X-Gm-Gg: AZFdTZfec1kUJGTH6y1piCO5XACnVA/a1RzYfiXW2MFCZblIT6bkRSC3vInXY0tBNgy
	E3hXAOGMUBGFyiTMIEPdx8do4UBRlMxfyBJEpt8Vva9Fqq/8V7ibp5vSK8ZaDqMRZoHZrOWaiuI
	5PUgx1Y0n6gk16ZbckUzQcBTmeXd1ML+OpRPl27PK7aFK3s/mGQctrXg9jI49+bHTyO8iHBtwsc
	XNvbbtdCREZWzkB4UOutQG/F8DOvZi8zyvlAGVKtbKTkFmJORX7lJ4vGz1UPwa2SRqcWmGOSM/y
	H5E0qD9BcwXoG6tW89o+92DPVsfPgiXqx3t+BXpO1ap5/Lxqs1VqXQICCfKsqdfqqMiNIDuRwjZ
	NhH8rB2NmmygfrolWFZWpmPeoAW8tNSDsHvoPqrhxhVtoLHYkQBTGBODMSHv2UJqdAdklA4PN1b
	CjpDyXeJNje8P+zBdTlgqaBvt+XAKehy9ZlvxHObnDdBpvU/NB4dwBHO3LjUBmyLTbCJf2itVE4
	/L1zMn+UTwhxtKoCA6JYwrxaUWdC9s1+To1ItFXxBsZBNBNrgWyvJKogeL4ANgeRfz/BRotXMvI
	N60gwRq3QqkKFtyTW5lJ0ALRujHCZq74Nq6segVsfKW+ToD6TTpTXoqYA9f56IVfRP3a+J/DV6N
	MpWsWfq8hvEID
X-Received: by 2002:a05:6214:4882:b0:923:b679:718c with SMTP id 6a1803df08f44-923fc110ed1mr132375366d6.26.1797274297490;
        Mon, 14 Dec 2026 10:51:37 -0800 (PST)
Received: from localhost.localdomain ([2601:197:80:4a36:74c4:4f9d:76ae:108b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9240795af58sm41755226d6.2.2026.12.14.10.51.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 10:51:37 -0800 (PST)
From: Bryan DiMaio <bryan.dimaio@gmail.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bryan DiMaio <bryan.dimaio@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: dwc2: gadget: fix isochronous target frame check at frame number wrap
Date: Mon, 14 Dec 2026 13:51:19 -0500
Message-ID: <20261214185119.58929-1-bryan.dimaio@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dwc2_gadget_target_frame_elapsed() decides whether an isochronous
request's target (micro)frame has passed using hs_ep->frame_overrun,
which dwc2_gadget_incr_frame_num() sets only on the one increment that
wraps target_frame past DSTS_SOFFN_LIMIT. The next increment clears it
again.

When requests are queued ahead of the bus, target_frame wraps before
the bus frame number does. With bInterval 1 at high speed and the bus
at, say, 0x3ffe, the target goes 0x3fff, then 0 (frame_overrun set),
then 1 (frame_overrun cleared). For target 1 the check becomes
"current_frame >= target_frame", 0x3ffe >= 1, so the request is taken
as elapsed and given back with -ENODATA although its frame is still
ahead. The same happens to every target until the bus frame number
wraps too.

Compare modulo the frame number range instead: the target has elapsed
when the current frame is at it or less than half the range past it,
which is what the frame_overrun branch already meant. frame_overrun
then has no reader, so remove it.

Seen with the UAC2 function on a Raspberry Pi 5 (BCM2712, dwc2 in
buffer DMA mode) running high-bandwidth isochronous endpoints (two
624-byte transactions per microframe: 32 channels at 88.2 and 96 kHz).
A trace of u_audio's completions showed one pair of -ENODATA givebacks
on the OUT endpoint and, within 6 us, one on the IN endpoint, at the
first frame number wrap after each stream start, at the same two target
frames every time; the next pairs came at multiples of 2.048 s (the
microframe number's period). In a USB audio round trip this is an
8-sample step at 96 kHz during the first seconds of every stream.

With this change, on the same hardware (Raspberry Pi kernel 6.18.34,
where this function and dwc2_gadget_incr_frame_num() are identical to
mainline), 40 stream starts each at 96 and 88.2 kHz read one round-trip
level throughout every start, where the unpatched kernel stepped on
most of them. A userspace model of both versions of the function, fed
targets ahead of and behind the bus across a wrap, shows the old one
misjudging targets one ahead of a wrapped bus and the new one none,
with identical results away from the wrap.

The bug was located, and this change written, with the help of an AI
coding assistant (Anthropic's Claude), working from traces and
measurements taken on the hardware above; the submitter reviewed and
tested it.

Fixes: 381fc8f82289 ("usb: dwc2: gadget: Add Incomplete ISO IN/OUT Interrupt handlers")
Cc: stable@vger.kernel.org
Signed-off-by: Bryan DiMaio <bryan.dimaio@gmail.com>
---
 drivers/usb/dwc2/core.h   |  2 --
 drivers/usb/dwc2/gadget.c | 24 ++++++++++--------------
 2 files changed, 10 insertions(+), 16 deletions(-)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index 54c040da0..859311553 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -106,7 +106,6 @@ struct dwc2_hsotg_req;
  * @last_load: The offset of data for the last start of request.
  * @size_loaded: The last loaded size for DxEPTSIZE for periodic IN
  * @target_frame: Targeted frame num to setup next ISOC transfer
- * @frame_overrun: Indicates SOF number overrun in DSTS
  *
  * This is the driver's state for each registered endpoint, allowing it
  * to keep track of transactions that need doing. Each endpoint has a
@@ -147,7 +146,6 @@ struct dwc2_hsotg_ep {
 	unsigned int            wedged:1;
 	unsigned int            target_frame;
 #define TARGET_FRAME_INITIAL   0xFFFFFFFF
-	bool			frame_overrun;
 
 	dma_addr_t		desc_list_dma;
 	struct dwc2_dma_desc	*desc_list;
diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index adc3df0ca..de7d604d0 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -110,7 +110,7 @@ static inline bool using_desc_dma(struct dwc2_hsotg *hsotg)
  * @hs_ep: The endpoint
  *
  * This function will also check if the frame number overruns DSTS_SOFFN_LIMIT.
- * If an overrun occurs it will wrap the value and set the frame_overrun flag.
+ * If an overrun occurs it will wrap the value.
  */
 static inline void dwc2_gadget_incr_frame_num(struct dwc2_hsotg_ep *hs_ep)
 {
@@ -121,12 +121,8 @@ static inline void dwc2_gadget_incr_frame_num(struct dwc2_hsotg_ep *hs_ep)
 		limit >>= 3;
 
 	hs_ep->target_frame += hs_ep->interval;
-	if (hs_ep->target_frame > limit) {
-		hs_ep->frame_overrun = true;
+	if (hs_ep->target_frame > limit)
 		hs_ep->target_frame &= limit;
-	} else {
-		hs_ep->frame_overrun = false;
-	}
 }
 
 /**
@@ -1348,20 +1344,20 @@ static bool dwc2_gadget_target_frame_elapsed(struct dwc2_hsotg_ep *hs_ep)
 	struct dwc2_hsotg *hsotg = hs_ep->parent;
 	u32 target_frame = hs_ep->target_frame;
 	u32 current_frame = hsotg->frame_number;
-	bool frame_overrun = hs_ep->frame_overrun;
 	u16 limit = DSTS_SOFFN_LIMIT;
 
 	if (hsotg->gadget.speed != USB_SPEED_HIGH)
 		limit >>= 3;
 
-	if (!frame_overrun && current_frame >= target_frame)
-		return true;
-
-	if (frame_overrun && current_frame >= target_frame &&
-	    ((current_frame - target_frame) < limit / 2))
-		return true;
+	if (target_frame == TARGET_FRAME_INITIAL)
+		return false;
 
-	return false;
+	/*
+	 * Frame numbers wrap at limit, so compare modulo the frame number
+	 * range: the target has elapsed when the current frame is at it or
+	 * less than half the range past it.
+	 */
+	return ((current_frame - target_frame) & limit) < (limit + 1) / 2;
 }
 
 /*
-- 
2.54.0 (Apple Git-157)

