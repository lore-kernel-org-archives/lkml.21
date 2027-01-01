Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762679;
	b=SA/OFatl+y4TQYFA5QW+qxn8jpjc8bnxEEpWtfiWtnBSE0nuoipmJSk0QYJln6roSIB4
	 1G5jWY7CvWwxxU+26f6oe0v3MnBKjL6RMkm0l8x6hwaNyl2Rsm6RaysnWCphQ6qfUpRh+
	 rj9KY9EMVbjdeLxUQPQuhOvbV60DdFKHLGpaG/TlLFx4KRskViwIG90H/YekeCEGkxvjT
	 uzWPu0ZrbgqVPXUak4I4A2+/KDREDYkDPufauQJzuY/eL5ePHl2r8n8YrKl0k354Q8Moh
	 exx1awzGhYNvNAYkhwC/v8N5FTqb4/8K8Dc+L8pU7BSqZeHV5z/4d5o/UI6N/wuvSRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=yC1853tRRIXMJGYx3MXsYiizZ2B51xNJTAQrIqwqzDA=;
	b=VEVOxN46qKX0eXUtFu8eQqeYovZWKpCEn0/WzAWR1rjps/88n2PSQWtmh1WiF3xcm8j2
	 RHhX8LhZOfqFmzLI5JvwkGSgxZKpqZNZBjmPbF4YmTr7O0xEq8ra9/LoGftZGrM540vmH
	 dAI/9ALWDilvUTnNHjDR3O1iNBErRYk/7rpoWWll67fhy2G4Zos65xbm0Cb/yn4pM4Xhb
	 98qWY+De5YZ69z2p05lZjxYExPEx9zRYBL5BNDWHon3A0QQaQZnXJNRKK/viIL6ay/YRy
	 kAcfLzJ7hzV50bI2rkRVjPTZDQhdBZVWEAwkdeGpKvUyruBA9wj7wS36KlNiI2yY+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zI41BuEq;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47929606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47929606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zI41BuEq
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so2337015e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762677; x=1799367477; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yC1853tRRIXMJGYx3MXsYiizZ2B51xNJTAQrIqwqzDA=;
        b=zI41BuEqr57awQJzxQPwL65Iw4s1hm1sviTLOFizfNE4Ao3x7J2WFCrYaaJMu9fYPE
         wdg/CRtQW6lEkvGIIULAPy2mUG5ShC2lVMQ7Vi+uVCh22nwBMeX/Zxwh5uJE1S4sCSl6
         2b7HMKAB2qoxghFeAuFr1rnmmUCfQsP9D8bbHlpeeHorpT2/r+cmA7RSMxAFjyF5+Rq7
         Q+Aotl0AXzvCzVe2jTBZh8uQ1ynW/ztXVknP2FEDAMFEwXv0ASIAtJ9bMqfZeFYSTDNB
         4zb/9KKykFaz/OL6zD3FUx6ebrcjXOGZkHUDBHKmWwFJcTUyJGw67N1CJy7nTzkmP+yd
         AXjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762677; x=1799367477;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yC1853tRRIXMJGYx3MXsYiizZ2B51xNJTAQrIqwqzDA=;
        b=CKAwgyU9ApxjBNcx8kBFrH/b/UNEd5jcAXquWRa4rXZGGIJkcVHAKdMDktwePJPVGa
         4QPegjeE+bVqaCxhRVUmEGUCae5lbSj8tLUEObNPOOObUBvIeDgm7N8EPRY1WHJ4/6cv
         MxUI7kBm83NrECdXbWDT8bG7XJ684qoJGm5RGKG/BMAGWq+hpHc5jZ7nZDM5YEre5YZ/
         umdctSAZpmYXxgs5R0aA9fr8nAGszN/RVjsiehZxXnYs2b1GLskruQ8zVloyAIKYxxI6
         Y79JQxVNm+n4SwNLNq+u/x469wafzOXJKVwl3opr4dPNZiWQESA30/+zsCQ/AYePo9Sh
         fsWA==
X-Forwarded-Encrypted: i=1; AL+hErHCzY8TWV975EnnohV7djwckknuHQjmMTtJXlMYZE6yb0JOzJXPg+1200dq47jFT4Et5/Wrhg00CIyp4uM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtGw63tlFeHSp0TsK5HF20lxShu89oGDjbZ/vmgGs2bJiJM6nv
	U4wMoXE+ekJSQpbAHFjkQLwyVF1/IZEL0Z+/mMTu3nlm91H9X6Wvxcewm3Jwtbxd
X-Gm-Gg: AZFdTZdzerG+k15drcUXlKl41oZgsJVV9QX/jzGFYMaf4l585RqZxwWBsZGqZOMsKfi
	JIlPZcZDeHzNJH1tgypX7pDkkNI28pkFnVh2I6bNu8wMwLMgeU47lucC4HP7EUxwoLTN3/0rjLR
	DZX7eXlDyKZNiss8wpWyfw+2G8vqiC1CwwwjBv/ZDqaJAWr/U90LStUR3g92XiEuYK3Hpl5hxJR
	XErb2YPeUKfHwLs32hw7c15BEV5o0N6TTIRX+Uy18f/zJLwOeOzo0j0IXNEz1Cios46twgzZkjr
	sTqftuesPHHVogf62OlipZp53+CNlnIxNevxtdBgJ1vxYoG6qIaBAuclkMUmrDNJKMfW7w6bGNT
	L2xXMkXhn5wrVDbHeQvz0qbNZId/NRga7LYCOmjRo7GvMAw+gp294MpK9NZjH3Iw8alph01KYtI
	KZx61hn3mWKDdH2t6ooep28A6Hw/uCNIT8TiJBA81R0f8BIoagWPrNlCylHxeHwgW+ujt2WPOls
	rgzFd1Ac+KnVtA6CcC6gIZLi6dGn7CfdHVylXMwI5JnvCF6fO2/4+ojppAzDY3r6d5whU5z7683
	IwLk35PRtPRafZemYo7QahTUFab0WWgmcr37rzLVXgmesQNGM2hRm8cDuQ==
X-Received: by 2002:a05:600c:8b6e:b0:4bf:47a0:a121 with SMTP id 5b1f17b1804b1-4bf47a0a3e0mr64151115e9.26.1798762677550;
        Thu, 31 Dec 2026 16:17:57 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm151397605e9.13.2026.12.31.16.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:57 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:51 +0300
Subject: [PATCH] usb: chipidea: udc: check the endpoint number of
 ENDPOINT_HALT requests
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-chipidea-windex-ep-v1-1-a5f7c1229bcd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs3YSGEdMfBXjAtsfGBa1aeWSE
 N7dqstvcc5OGcmQ6VbtlLBYtlcoaE4VubELA9h8MUktbSPnmt1o0Tw6Xi14bIzIclUV7VUv2lI
 JY0Jv2296f/yd5+cE9/6e6Dg+Jrpuh3YAAAA=
X-Change-ID: 20261230-chipidea-windex-ep-274424f44546
To: Xu Yang <xu.yang_2@nxp.com>, Peter Chen <peter.chen@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762676; l=2318;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=RiB33/GA3fKZRAs1ms1rXQpy9ImKnAy/cXJ4id482mg=;
 b=4nNnO4H5tsI+jutWmj4Lskp0NmNItP2Ezi+SmmBszHtUxinaD0TBNHEnY5YlzRNt4rS58qbwN
 HtKawckOvnrBwioEZzwyfKkWgvkJ2qEQsMKxlyOapX3HpK/7qBwppe9
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

The SET_FEATURE and CLEAR_FEATURE(ENDPOINT_HALT) handlers in
isr_setup_packet_handler() take the endpoint number from wIndex and,
for IN endpoints, add hw_ep_max / 2 to index ci_hw_ep[]. Only the first
hw_ep_max entries are set up by init_eps(); the rest of the ENDPT_MAX
array stays zeroed. On a controller with fewer than 16 endpoints per
direction, a CLEAR_FEATURE for an IN endpoint number of hw_ep_max / 2 or
above makes usb_ep_clear_halt() dereference a NULL ep->ops, so a USB
host can crash the gadget with a single control request. An OUT
endpoint number in that range selects an IN endpoint instead.

Ignore requests for endpoint numbers the controller does not have, so
that they are stalled like other invalid requests.

Fixes: 4c5212b76889 ("USB: gadget: Fix bug in endpoint feature request processing in ci13xxx_udc")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Same class as the dwc2 ep_from_windex fix. Affects controllers whose
DCCPARAMS.DEN is below 16 (for example 8 endpoints per direction on
i.MX6-class OTG cores). Based on current mainline (f69035c81d). No
reproducer was run and I have no such hardware. Build-tested with
LLVM=1 W=1 and USB_CHIPIDEA=m, USB_CHIPIDEA_UDC=y.
---
 drivers/usb/chipidea/udc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
index c5f553a28d..10299097b5 100644
--- a/drivers/usb/chipidea/udc.c
+++ b/drivers/usb/chipidea/udc.c
@@ -1380,6 +1380,8 @@ __acquires(ci->lock)
 			num  = le16_to_cpu(req.wIndex);
 			dir = (num & USB_ENDPOINT_DIR_MASK) ? TX : RX;
 			num &= USB_ENDPOINT_NUMBER_MASK;
+			if (num >= ci->hw_ep_max / 2)
+				break;
 			if (dir == TX)
 				num += ci->hw_ep_max / 2;
 			if (!ci->ci_hw_ep[num].wedge) {
@@ -1432,6 +1434,8 @@ __acquires(ci->lock)
 			num  = le16_to_cpu(req.wIndex);
 			dir = (num & USB_ENDPOINT_DIR_MASK) ? TX : RX;
 			num &= USB_ENDPOINT_NUMBER_MASK;
+			if (num >= ci->hw_ep_max / 2)
+				break;
 			if (dir == TX)
 				num += ci->hw_ep_max / 2;
 

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-chipidea-windex-ep-274424f44546

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

