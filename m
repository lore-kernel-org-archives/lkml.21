Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359233;
	b=ku4mOL9AIr7g0/jTWuYH7+OhLzK6fv2cXN1/KcLWJQ+15iRCkzTdo5xWsXdhtx7IxR2p
	 ZSLcb7Msppn/33qn8mbA5KgpthomRRsXGr3XVsfEDga6MjbIcmzdfF0wL45x5bs7SDB+N
	 u6TFgXH9yVns6vUUg055wVB+O6dnvBzZJODdtu9EvhFr7f/TUE39Se+njKnJwwFUhSiHz
	 Pk5c9BTVShVKeg8J+dqPwV3blrau7B+V2czlycwG+V+7XfexaOXsaVB9Q+bAlDWbLZTZr
	 2YRf2BHXsh7WSk6Yh1rGqbi5ReKQxrTp2Vm4SuiEDsrudXTKpbHblqpRhGoeSl1sO/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=RyzNVWC5kObqDgiHaejj6PpuDfsjEGaXNhIlo5fUlV0=;
	b=eU8p73sICqNcGWcJyABGwbM25eQVAqELP8rSmt69WTqtZ52IkCDv+PussoOlUP5+CSBU
	 iXG3AKvHMXHJTh/JqcwiX7hnhwlDCF6JtZhzbQAmkUR4Lwm7QBwx1db0hy+juSs5PMvLb
	 0bPbgFTcfU8gr97IzPAuIscBPKE6STXwJK2W3Vqyql+M+0JyAVaLMVXfrhaA0Tt3l82Or
	 kDLPZKnz4kQGieGsmkcnOHTmTV8xw8j2UjzHgaLRC0vhm4FZUbF3nbvobJgmPwVVUmpXG
	 SRViv1Fe+3Ln88RSrvhDPUm6Cgdv/iNfbG9vjYLwhlTkk3Fmy3sZbRu2VtqGtfW0RPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeV24Y0P;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F513606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F513606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeV24Y0P
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b7839816d1so4958532c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359232; x=1798964032; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RyzNVWC5kObqDgiHaejj6PpuDfsjEGaXNhIlo5fUlV0=;
        b=TeV24Y0P3KeXgZCjO4oFAffZwp2sB1k8sI4WrEqeGZzB2gpGflBJIbYiLxJ0bisg7r
         Qy/h8klo4LiDqAZqs0OIburR6bF4lpY/0sntAfhHJAASGaGMSpT8PMkcBeYt9HbFJNks
         b01rDPswa7Hfna35dOF0TZ/Z0SgiDAjRe+tioeaSpHfLc4uPxRXhF+vl5VsUJqUIPwWo
         OpWnX93TbTG1S6Pmrs8jWPMBA8/ooWdBIziAi/VkDNs9VnQTpKmYQqYf24I13xJXXywY
         rZeurLi6nPRN5rV/Oln3zjkS1WL0g0C1457fj4LZdJDoBt35LBKilzT+x8DznuNyO0q0
         5gTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359232; x=1798964032;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RyzNVWC5kObqDgiHaejj6PpuDfsjEGaXNhIlo5fUlV0=;
        b=TBtbKNp46qteNpjLdPAMIwtRrvIC9fy06+u4PUg0ZNNJCH7JK5CSydWomXfpQzeFrE
         M7cyLZ2mF2351qIonqAAd+S4SHM+Cx05ZKp8wbaMlAPm4LGkSmVxJsm9EVejif+r80UE
         n/UuzzV5AueuGdxN7gu3JDvL40oOu/MJvQdN/AM5JQWUcSa9hQo/jB1cZAViPwkPwWFd
         f9Q2SSenZ4kkMFpxK5R4+zE3J3jLV7i2adOs6OjVgbrZ/06fvu5KlE3OH/UgeWYCpIsE
         WdKRwty70SkKWAlR8hEe/NkrkJHRKPAqrE7PRsvIwNEDcW5dQ3ZMPV+6YRUsqCurRu3x
         eh1w==
X-Forwarded-Encrypted: i=1; AL+hErFgOVKhf/XkbMFYspW/Pob676gRQkHezBeVXxH3ydtVEm97jrIWENIlEkH5kr13roRn/gclaSyxZK+jtx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoQ23q3ZaoSZ/DRzxYWEe/69JLda9dOsdWM6ogKGx8rCXXttSZ
	PURCB+AGDrAu1G+1Le9jNgRnh/Sx0zvTtRtAo8TZk4kNKbBZMc+BKV5Y
X-Gm-Gg: AZFdTZetuVW5Ry3xnoHR8vndK6YBZKnoV1T7b8Use51RJmluHO8dnQZ7f5Pn0fbi0dv
	yZOK6beVKRrjQleptEkqtgbPeo0/lJqRDT+Kt85wOKpiUnOebKX9WcYezJvgcqMUZ8sAZ2Il54Y
	CIHghLgvBJeGgHfDSloy/B6FKB+4EY3TVwUyb9lZeQ0T4BoZn4L1uJd3fuq0+vB6kzotWOhexwh
	WOfY4pyoXbItBcxV73nx2rS75Y5DkSJemLRCUWUkvAmz8be22yf+XMGFba9NObbjCmj51yNTED+
	rpXN+pMGZNIUcZPw6SVVn1i+iXSmOoUt+62jdXYGlVfEQUVyRUbsO2NHQNVFUlq0IFKILSjMHdT
	1ozsp7Z6l0BhURKW/l1Andfev+kUdlccW+gTmJ9UDWPPBauEJNPfRpp+ceHoddGtLRLm0tkfiUg
	oVVnkgv7zstsdEX/X5t8AQB/Kb7Fz8eiP5IMRdMFxP54goSn0yGmEPhRfhfDk7+9mx/boRrEtRx
	2ExPXYC+ZmcxccYO1mcmY+fHLR+4njYrFBz/2+HKpwLzNtoJ9tyEmGq8zPOwlFYLsYt/qqFZmUM
	HfpgU6q6gwRH+MvhmYqUehIzxqhS3KHenWsLiS71fu6UVEUPXP17RE0doaZlSA==
X-Received: by 2002:a05:7300:504:b0:387:4867:8052 with SMTP id 5a478bee46e88-38b145b4ef6mr25976374eec.0.1798359232387;
        Sun, 27 Dec 2026 00:13:52 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm48281115eec.16.2026.12.27.00.13.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:13:52 -0800 (PST)
Subject: [PATCH v2] usb: usbtest: avoid a divide by zero for isoc endpoints
 with maxp 0
From: Alex Guo <alexguo1023@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 08:13:47 +0000
Message-ID: <179835922763.1339598.209093005744163920@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

iso_alloc_urb() computes maxp from the isochronous endpoint descriptor
and multiplies it by a packet count that is at least 1. It then divides
by it with DIV_ROUND_UP(bytes, maxp) without checking for zero. The USB
spec allows an isochronous endpoint with wMaxPacketSize 0 (the usual
zero-bandwidth altsetting 0), and the USB core accepts it without a
notice in altsetting 0.

get_endpoints() can pick such a descriptor for dev->iso_in or
dev->iso_out, so running test 15, 16, 22 or 23 against a device like
this hits the division by zero.

Return NULL when maxp is zero. The caller already treats a NULL return
as a failed allocation. The same kind of check was added to
alloc_sglist() in commit 564e69893c63 ("USB: usbtest: prevent a divide
by zero bug").

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Fix the commit message: the affected tests are 15, 16, 22 and 23, and
      the USB core prints no notice for such an endpoint in altsetting 0
      (Sashiko review). No code change.
    - v1: https://lore.kernel.org/r/179811253157.3896389.18078345190041347404@gmail.com
    
    Similar fixes:
    - 564e69893c63 USB: usbtest: prevent a divide by zero bug
    - 8e58b7710d66 usb: isp1760: check maxpacketsize before using it
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/usb/misc/usbtest.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/usb/misc/usbtest.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/misc/usbtest.c b/drivers/usb/misc/usbtest.c
index 8759df49be28..6ee8e0b76931 100644
--- a/drivers/usb/misc/usbtest.c
+++ b/drivers/usb/misc/usbtest.c
@@ -1991,6 +1991,9 @@ static struct urb *iso_alloc_urb(
 	else
 		maxp *= usb_endpoint_maxp_mult(desc);
 
+	if (!maxp)
+		return NULL;
+
 	packets = DIV_ROUND_UP(bytes, maxp);
 
 	urb = usb_alloc_urb(packets, GFP_KERNEL);
-- 
2.43.0

