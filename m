Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960156;
	b=x+/VbETuB/KkuYsHbnBwUk0ZNC5LR7wEmXkAH/OuU/aSDa1cNQd+zgXz8DJ543z5JW/L
	 /y1tbpu7N1iuk4CIQ1wmVP4WsuJv6K0v8EJITRA217dtNTHkU7ZIfRuXWfspX/cdbLj53
	 rPZvD64WbkpCCvoIMyD78KEhraoVVLG3QeumOxS66J31oFRNSdj4rrAKn+0A0bSG6wg3I
	 yKFg9IHEtfRRen/2pLupLbN3I8fkWYUazkbspi2vzmzeVEdKtiL/yQUDVkSkDfJdqIQIJ
	 /56008t4FV4KbM7dPOLwS7UjdTwU0Is50oxg08Po/OyN1g0lhnn5wwrUujjln4K+77w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FJWU9+tcsh3eHxkYd/x0jfr6SxI66tSB/hjA4hzuFj0=;
	b=BwmBxyPX5gm6MojTl6K0CM0upaDt9hK8BZWKLohMX83lneoISEymt+1mxo25YDn3vr2G
	 jU2wFyMV4+OZgCjqGMAL2+ogbY2qeaDvmH5mY0VFnP3ayfxJGTHoh924P+MsNcILmtPsU
	 MzzGpvO34u6HqnKHTYNcHl8/xxuBneawsdUMpie8rH9CjnZZkQaiuFIedaquaqJWPFOt2
	 ZiOTVKL4H64Vz21LaGT65uDLFCnxPc7pKahzCn8yS90i2N6FirFM20wgYHTeOjXHWskgG
	 Ssk9lz89azUupo6WgTCWqEVEn5iW716o3WsVoHUmPPsW3t6QalIzOBCtrC8lwgFVtCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/ZzvJG9";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C518606A33D
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C518606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/ZzvJG9
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3863db981d4so13546496eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960155; x=1796564955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJWU9+tcsh3eHxkYd/x0jfr6SxI66tSB/hjA4hzuFj0=;
        b=g/ZzvJG9dLLZiaGlU4b1Hem7aFHo71EK57jBOBSTQlmmQMm7zbv6lkgSEjTajqL0mf
         dOIL9B6tebrvMM1vAeQhteSeFSX1icPLdhigTpnHr5MY+8MVjanWiju/mJ2P1XA2aJ/l
         P/PmwChQoPJ4PDgAY40R9X51oFO2krUmBOycHWvny1DsM8C8ybNu9C1BwXTvh/OqV99c
         AIgugZzo40vc5fobjVH8bp5kfCyBg7FHmrCL2M9bH5phnAL9HHvNZD2RqBI9V+4Y970p
         iygmM2WVqRsxlKZNtQx02tKRIZupVRFjlixJYM2yBK6c9WZ2uUIixVuYin9xCYoeiV1k
         m3Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960155; x=1796564955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FJWU9+tcsh3eHxkYd/x0jfr6SxI66tSB/hjA4hzuFj0=;
        b=T9yCE4T9t5Bnptew/iF4Wn0bxpVAGTl/i7BDJ+t8S6JiQEv79iKgKsgzIMh/+wblj4
         ziuIOSG9obQ811Kt0h03AVTzGAllan7LcVFKf5xHPZeas40/ymSXL1OE0/xFXZ1LRv8G
         TIDD+Ex41TE1hRap4/4WGfkBNBoOEgUuF+6FBHz5KeRkWbGYoZ0VAipe7qpPP/9QS11T
         U5DRQk1/dGZyr3jxwSY2GwQD4eRfJzREI1JGPKevIMo3fC6i1ZHSr7WspbVupkPd1csE
         XpX8c6cjXlcluY3rlo/NDrXiyEsd6ZkWqTsGgR4cwNE998DwEy9oQs4AtZyvmyad7UcV
         CNSw==
X-Forwarded-Encrypted: i=1; AL+hErEj0x4XkQ+6ixMBGt/+XpQpym/ilLTLYw20xQxv3upqk4gaRtuEhM5KmA6uwzgTGSXM08KOUWFpBhCJCjk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SfVdBOvvITWDNl81Bu/wid/z5ylzHfHc17S0pzrK3FZbX8hV4
	fnLSugseakYTr7WISTb4Q9qvG7nAq+CxNqjHHgO8IX4tHTh6kCrFRAY3
X-Gm-Gg: AZFdTZeMuQmxo5EdqDgwvJJE8DpOl7Jo0jMh3WFq2BOSjk5EyX/1oE7J6ZmbIvnmlRJ
	HDtEMBh2+RJBLmrJjJf1bMAtFYZvPN9PQLSJQqfazwRg8iXqoCQMR8c1TrZ/Nb+DVLNBTesFm/6
	r2LMCwnjTZvlUJKa0phlFTrjGb2t1GjPg/rXGmFXlXmwizBxQHVbLqRLN/++DJCHU5I6GtPDPni
	8IlYamOJn60HQF1uTNngt/qi5tTMGw18n8Lrbh+inldkqBwxm3E9hKM0HyCoVYUuV/zzATwpbYU
	BO7paexU8XluaOQp3SIlCP1n5CkLwQJzMIxqof5w8gEVa5B7IdpOUrRAEq+viCOgM6zwWtnXCmY
	3citCDHSPI29bmFqtci9zJCawnOeINSwjVNifuKh9CynLGrxdX26xeME6vPgVUIrIozB+8vfXiX
	yEMXF1/SreHClaMpq+SJ3c4aa1PFpL2x3dqdLtNG6LVByckwcqAs5jujS3FW6wnIQNKGhmgyIoS
	NA732UmN1JAj68Xr9RsWE2bbTvLsxIdXJlEi1n8+5reUqWhKdtsl2hShM1X3Vrhiz936a5qJhdH
	qmcIau7w70VVwtXDdrw5O2Xrah4TNkefLuysnZ4G9fMYww3O+FkYOGy38G6CF6LzoEAekCVo3yF
	k1/OSJuYG7l+2mkUpID6myoX/RnovGSeY6V6X2uHOifxd/3fcq4/tH+iCqg==
X-Received: by 2002:a05:693c:8084:b0:36f:4981:da16 with SMTP id 5a478bee46e88-3857073f5ebmr28231742eec.25.1795960154685;
        Sun, 29 Nov 2026 05:49:14 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm89237453eec.15.2026.11.29.05.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:49:14 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] usb: gadget: f_tcm: complete the Bulk-Only Reset status stage
Date: Sun, 29 Nov 2026 22:47:52 +0900
Message-Id: <20261129134752.422736-2-dreams200260@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129134752.422736-1-dreams200260@gmail.com>
References: <20261129134752.422736-1-dreams200260@gmail.com>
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

The US_BULK_RESET_REQUEST case of usbg_bot_setup() ends with

		bot_enqueue_cmd_cbw(fu);
		return 0;

and never queues anything on ep0. composite_setup() leaves the status
stage of a class request to the function's ->setup(), as the
US_BULK_GET_MAX_LUN case right above does. The host never sees the
reset complete and the control transfer times out. The request type,
wValue and wLength of the reset request are not checked either.

Reproduced: a Bulk-Only Mass Storage Reset
(bmRequestType 0x21, bRequest 0xff, wLength 0) to a tcm BOT function
fails with ETIMEDOUT:

[   46.051694][ T9631] usb 1-1: usbfs: USBDEVFS_CONTROL failed cmd tcm_bot_reset rqt 33 rq 255 len 0 ret -110

Check the request format and queue the zero-length status stage.

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/usb/gadget/function/f_tcm.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index f7dc09f4021de..c46d48cc348ce 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -466,6 +466,10 @@ static int usbg_bot_setup(struct usb_function *f,
 		return usb_ep_queue(cdev->gadget->ep0, cdev->req, GFP_ATOMIC);
 
 	case US_BULK_RESET_REQUEST:
+		if (ctrl->bRequestType != (USB_DIR_OUT | USB_TYPE_CLASS |
+					    USB_RECIP_INTERFACE) || w_value || w_length)
+			return -EINVAL;
+
 		bot_dequeue_req(fu->ep_in, fu->bot_req_in);
 		bot_dequeue_req(fu->ep_out, fu->bot_req_out);
 		bot_dequeue_req(fu->ep_in, fu->bot_status.req);
@@ -475,7 +479,9 @@ static int usbg_bot_setup(struct usb_function *f,
 		}
 
 		bot_enqueue_cmd_cbw(fu);
-		return 0;
+
+		cdev->req->length = 0;
+		return usb_ep_queue(cdev->gadget->ep0, cdev->req, GFP_ATOMIC);
 	}
 	return -ENOTSUPP;
 }
