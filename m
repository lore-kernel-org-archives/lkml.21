Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112537;
	b=Os/XRKh2FzXWDUbad1cC433eHObkOn50w51WQVppNWfM8wegikfEMN3tlS7xIx5Yh1OV
	 sCrLTUVvnBOu5suMQsBuBkG+iV1UGjqKVKFCgjt6LxQ/mlfgLdwaleX4kEG6i12KHN1/8
	 KHhOC0tIDePx3NDjw9zV2y8Mgx/krhsaXKfwsuHebxviM0wfS2y+/3Rxwa43CbiJgFJ4/
	 C/faiht9d4UozWQ86b4luXXCmW0QYeTmmXZdGE51KhZG2KrX96JNmttZ/ifk2zfFcim2N
	 yODT74/9Mq0qXHJAX6DyA0n5rMSSP0YenKnVh+K4asjsuT/PuRNlseAc90AM7RfVeSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=0Ub9qF/xeEObv4Bei7XBcRCseIVRz9t0MfLl5ALWKBk=;
	b=NLzHvCAWlemS+1MbnzBqHFp/TtQElA18UokGozk5Kw/ASD11UEF66zGa8CzIqjziJFPS
	 0I2g+QDdlNapCLu37A+B3uaHk0hCN8zTn8qmg3yOHvxbqBtalu5+eQfrUSeCWhmEIqcAa
	 7Pg1dtFOzXhvCze8DGV63W39zYCOYt7Nhy7oXcKM3KqCKtymfMr2gS++Nn1zwv0S7eAOR
	 lYfvPDCtOiNqtHU3vtIgAXsr9z/SKHSPVuvip5ZWZ4X79/mXarWLIOGLm5UrkrgHufiKL
	 A7Cw5j7jAwtmnrngsE1BBDD1G+FmAU6ZWWvV0pcId3SXyJphgszH3KAe1TWAURBpzZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOTfyqX5;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B6E606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOTfyqX5
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so1813716b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112536; x=1798717336; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Ub9qF/xeEObv4Bei7XBcRCseIVRz9t0MfLl5ALWKBk=;
        b=uOTfyqX5/N9UJxVxRF012npKMt7mlwPnxCAIR3bC6Jp9+JWls/V6bmqIxuFAEOUf+5
         /5AuAuis83YXwDlx+dyT5BVgfzyACQEwCX56tFAtTmXYaMJdtyv9p8wQNP6opki62SUo
         t1OWxioe93v+PQPPaXDu4LeacoHTCY+9ubkP2KGP6gf7Bx6qYcr7mNe+VHRlmJ89kmd9
         vRW6UUvQwcgeLUn1irMK2uFXKk/H3eHXVGfjZ3x0Ll4Jmkm1VTJ9VBWS7Zn8TaqWhVIP
         CrXp81u7Fq5zW3sqJXh/gPGbXImqlsWfz3od1qU+QNKNHbcFgfy/0TBOzlKjmKzpSi0l
         SABA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112536; x=1798717336;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Ub9qF/xeEObv4Bei7XBcRCseIVRz9t0MfLl5ALWKBk=;
        b=mq7mFKBX/0F3xCvTEISDiz2ephj9SQ+znWAbd7KLQYrZUCtyxVnYWuMFdkgORQUaGR
         a5A9WMj+nwByyEQa2/LX6bixKnYadvUshLJMj4vKhCK5ZM56V9u36x50Z7Ab9ZEJXSHF
         u06Ac4t2kLiGQtW1r2Y/1QLWLR5jYQiIWsI5YCA1ZLfqSerqOZTsj3UDZQm8ZEfIzAsq
         3pyQdfAcikGPX0gzft0dkPtbwoI2aClMFTzlfsyAY2VaqgfP3TVFDlrcgT6oX/An4svu
         GwnDQtllom1NUGXjBeZ+Hwv98WC25WFncAy96V64nG6G3OI+b6o3Zwr0FEcCzu8evGe5
         6v/w==
X-Forwarded-Encrypted: i=1; AL+hErEV1PM1ilPjLlB837xW5SHfD3sr3L5EbpbqK2NildsM6Bf8MpACfceZHDd5rr94ShEKpBt+RayHBgd8Nd0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfnPCErMXeYm6OapUlKxi3Xl+C+7PmKTBttCMyqq/wYCh1D/My
	kJQV5ZPXHMjCRM55WgyfXQdUc5MtLHrw3qz5lnqOUQGkVh4uKOyAauOeVOnGKv/9
X-Gm-Gg: AZFdTZfc7Vxl3Zv6jK9qytesFwwt2Gyme0tHz61TVu8PklMjy5clu71wpCjs54YIgLH
	N3Nv+qfUcR+DfJUillZQOOpqJO8OmD9nxRMtVPQe2DwKomCgFs1Q7kfTro3iyWWBKAhU2/RTa7t
	RHc0Efo4kmxSGzerut3W6ESI4hvRSo/Vr46YaGMQMZIikPCDPm3gOmbFhZWhNHZjsCN1zLD/eJT
	J1o0mMawZPJBR/LBEc0aswR+LLTRkissyxh6RodiVs7x8Z/OiMr2GoS0QLxgWapnr+A6R1TCpat
	VmtnkONMs3I3vNYgtjF5EEPpv5O6Ye/Y7DKN1LqvzJsOyEGQ59i8gnB//qlx6XtNFcfOuBrIm83
	ye584CfDQ6NgRKlC0t1MN0H/aVAnnOo7SjHT7AqOP6bVm7dveFMm9wvpN5iT8JAgG2ychEbjYXw
	v3KbdmCimNmx6Zg1zMrUR6eRikWUfC8yeRhZnDJ0ZKD75Ou19m81XsmsH0DpmXgBwqKsi0G12C6
	sLvKhQ5oGGwT/Q+IBuQNWmSNspKugHqsFu5/bVYsn/c+I+URoqLExa3BoAULKAhDog/RgBg8buT
	iW7Hsui7XHY4cDmWLpsKIQSWRDxmomo/EyNAB2L1utJmn/JW7HhDtc7OgPmQrG0XUGBPmaJ+NGQ
	QU47czrk=
X-Received: by 2002:a17:90b:3d43:b0:3b9:4bc8:b1f4 with SMTP id 98e67ed59e1d1-3bbbb6b5b5bmr8111305a91.24.1798112536038;
        Thu, 24 Dec 2026 03:42:16 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm6243998a91.6.2026.12.24.03.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:42:15 -0800 (PST)
Subject: [PATCH] usb: usbtest: avoid a divide by zero for isoc endpoints with
 maxp 0
From: Alex Guo <alexguo1023@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:42:11 +0000
Message-ID: <179811253157.3896389.18078345190041347404@gmail.com>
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
zero-bandwidth altsetting 0), and the USB core only prints a notice
for it when parsing the configuration.

get_endpoints() can pick such a descriptor for dev->iso_in or
dev->iso_out, so running test 15, 16, 25 or 26 against a device like
this hits the division by zero.

Return NULL when maxp is zero. The caller already treats a NULL return
as a failed allocation. The same kind of check was added to
alloc_sglist() in commit 564e69893c63 ("USB: usbtest: prevent a divide
by zero bug").

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
      564e69893c63 USB: usbtest: prevent a divide by zero bug
      8e58b7710d66 usb: isp1760: check maxpacketsize before using it
    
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

