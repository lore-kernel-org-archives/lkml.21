Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658311;
	b=W+Wkfkkac6b0ss2fTYPSMUVBTwIDSD+4VAgPe2m6CX1piNofrTSf36KAXMbsV/1W7fLk
	 dA12ZftNr+ukpIhw/dC658VxWglL0ar0husvBcyxpVyiTYcT8ykrCt9FKXRElp1/mgaUk
	 dsKq94dzjWBwHu4Z8DvpmNBNgRH8MplhV90f3S3ArhcbEzVh3X98VvEZPnVaO+qnLyRPe
	 zL9h2cRRYNKDV/tgBOY4VjbEKPHvN+bzBWMMlRUA6Y2XPy4uXV84fHQepJpyWxk5+zyUf
	 x0pH9utjT2/q3RDRXxFAQUTCh7xiPKr+N+T7+MCG6oM2QvLzjp32TO0NLvEA1xZSX5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=7/SOPGYu9AsjRV0gNEhMqtLmgNe/QOugLjWPTyGyCC8=;
	b=c4IM7/iBCsrDI3QS+Os1YjRJQaLX+OzqmFObUOTLIX3gvitc8x/Kejul0ie9eNA9QX97
	 QmUJ0EzYylDHmKTclx1ajQWs8JvSV7R5QCiIfKfUXHzLM8CEjCxD3A2fhcd9FchA6TJ8E
	 LFyO4gUsMZNL3Tm0xNvb5cQbsMdKSJ8secuBd69GyCZyqfuo1sLczCNQSX1OEJmeQNj9L
	 I7I8opIz5xoEyvIFdAurFuvnP4p3TQ5WJXyE0K10lyqRHU8iHshGJ8yoRvyS+RkYyQA+R
	 u0btK9651uh57ELJo0e/BXAbZ8WZrS1PPh6Ihu/RgMSysnhmAmQSso7uh9JZVQlD7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnwalpqm;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A615606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A615606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnwalpqm
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1307185a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658311; x=1797263111; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/SOPGYu9AsjRV0gNEhMqtLmgNe/QOugLjWPTyGyCC8=;
        b=QnwalpqmlbOsnvDTp9gM1z68d1X8vHGbG7a0xao7Udp+KaJ2vx60RJn7mrpux466uw
         E9or64Pbj1dNVY9QIno92YWaOFkMIsqTdn8CkqcnpbfGuyGI6Ftczqc+xq0chqVvspYn
         gjYwduEIwJQFg2G7amwz/LNPCIveYcMG1+8J3tNVr9JZzM/3vC1qsh5cu343BZnuoMwt
         oEKWHeL26HDCPwCl/mBrx+Eir0Mm9oI7F2x6hATXhEXVYrBSoOgWN9bzv/c1efboVp3w
         0zGy4WPtu7yQc6GLLd/sozN96pjBLsW07jn4B+d2KWU+2fHl52lW69ZiAJEMx1QAbtQl
         dvoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658311; x=1797263111;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7/SOPGYu9AsjRV0gNEhMqtLmgNe/QOugLjWPTyGyCC8=;
        b=YeGGlXmbE3m+RiZjdrIL8Eq5IOLT8QiTXHG1ci2JdByiZlBIPeittn2fD8/dyDO/sA
         FzOTbwDxA8gROEX3lTi0u07A6gnCbeJ5Ya1StOusy9QW4jQsrwOWTAdw9W1iuniEv18E
         RP2cGw+T32Ksqt4yP8ZTsxfHvAZR62Gyb1CrUTXDsxV4QrRj+OPuxbUYVRzFfZMSZFsp
         6626DwtnP1nA4c7EKfjEk3QpzpxfAYmdNXVCV0ZV0ARsyqxhjMHHmXrg3AI9jezHqVz5
         5gbnRQfyJnfnSaB4lqVuW38idgEovKM2mJfCsEZ7jyt7Fztj8uiTQ67BVhFtRL+eDHKJ
         g2Sg==
X-Forwarded-Encrypted: i=1; AL+hErHFMn//x+huiYaCawHFN20cNYe66UAqnxmeh9udY0+ptuSc7hZVmxypcv/AolI6jFcVQkIe+KvvLpjB0S0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYvj9wxTAS8AgczKnZ8MYKd5wRG3OqRoqByBQzjvaf7G7pcE4o
	WkT03MgkNfnUI2sIQnDXi099Em7fTWMcbs0oQPXtVeh4fGbQ3qEm8zZoqvhsa4Ba
X-Gm-Gg: AZFdTZe9r7MxrRPbxOPSZVgg/bMt3e6Asdk2ExCwLO//2uTT2Ud26NhNuTDS0G6gt9g
	epzYwqSkwxuJZLsi+4pxBEDb2ru0P/0+4AV/DN/ojk1tWPANsVWdeWT6cnlHxmZfqDgElgTVMsE
	ar2eYuei65sxD4bR4Lmx6uQ+iFSRupvsOEOirqDapDS/gmvCw4RNoZKjF+NLUnAJ9SC8j7JEaD/
	FeAIyh1AY+txzT047qXBDHt1ie3W622ElYAWLkZkcfHjq5/svEAGC3FNG/0YAbw3KutlSWzfQVP
	MveMXkgIJLsOSBe7axZsIeS8hSI6yUhKMG/x39SL/OLABCrmhsm1817BKnXhBjNf2B5SBVWeWIp
	iRrlDQoKzO/2Wt1H3MhI0ShMiY1c0dxNE5+YO9Cre/8MvKt/6suOz6/gDbLq3QosP9TVe7iLjy2
	kpYtrSvCMkAxOypb+c5DLlHqPtJLoDcC+H1iEX64ttXjz0PihdeVjwaVwvyZLycdeTlHDWlO8MQ
	J94C93kRhZaPm2HqiNmSn+m6tOYgig+i3LhNGRtBWZMK9Yyb7wutrg8qSyEZn+TGxGkdFWAu960
	1iL9qIBYUta7s2lFcYvZDeu/tCFzbTLvu21tetPd
X-Received: by 2002:a17:90b:4a04:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3b5e06f12b6mr10915156a91.62.1796658310492;
        Mon, 07 Dec 2026 07:45:10 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15bc2sm17409452a91.3.2026.12.07.07.45.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:45:10 -0800 (PST)
Subject: [PATCH] USB: gadget: fsl-udc: allow high-bandwidth isoc requests up
 to mult packets
From: Alex Guo <alexguo1023@gmail.com>
To: Neill Kapron <nkapron@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:45:05 +0000
Message-ID: <179665830548.1186489.14097977826009512891@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

fsl_ep_enable() accepts a high-bandwidth isochronous descriptor (mult 2
or 3) and programs mult into the queue head, but ep->ep.maxpacket only
holds the low 11 bits of wMaxPacketSize. fsl_ep_queue() then rejects
every isochronous request longer than one packet with -EMSGSIZE, so a
function cannot queue the full mult * maxpacket payload per microframe
that the endpoint was configured for.

Compare the request length with maxpacket times the mult taken from
the endpoint descriptor. For endpoints without extra transactions mult
is 1 and nothing changes.

Fixes: b504882da539 ("USB: add Freescale high-speed USB SOC device controller driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
Similar fixes:
  11fb37998759 usb/gadget: Fix "high bandwidth" check in usb_gadget_ep_match_desc()
  4250914d3a29 usb: gadget: udc: fsl: make use of new usb_endpoint_maxp_mult()

 drivers/usb/gadget/udc/fsl_udc_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/fsl_udc_core.c b/drivers/usb/gadget/udc/fsl_udc_core.c
index 878d70b55530..b96eae462d5d 100644
--- a/drivers/usb/gadget/udc/fsl_udc_core.c
+++ b/drivers/usb/gadget/udc/fsl_udc_core.c
@@ -876,7 +876,8 @@ fsl_ep_queue(struct usb_ep *_ep, struct usb_request *_req, gfp_t gfp_flags)
 		return -EINVAL;
 	}
 	if (usb_endpoint_xfer_isoc(ep->ep.desc)) {
-		if (req->req.length > ep->ep.maxpacket)
+		if (req->req.length >
+		    ep->ep.maxpacket * usb_endpoint_maxp_mult(ep->ep.desc))
 			return -EMSGSIZE;
 	}
 
-- 
2.43.0

