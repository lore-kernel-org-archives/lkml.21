Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737040;
	b=yWvEr3Thgv6S0kLu7XOKeXEDtp2VoDCCHIvZ0Lpd+uCU3V8fiEQglVFP0XiCawLCEagB
	 Xh3wZXJXApFIJW/GdZGxYsnV4LlBldHdIZl3bQqbeQk5UXWIls44Fp2B9dN3ojydnlBZI
	 2qT2dbQE/ey5WYsthZYJSs/J/X4xhCu+/hHErqsjwajjRCNVYXI5zQ72bocNKYYWq+Gp/
	 uXrmhMGAT2ScN24C9LmH9dG1my/BMFq1DrIUSgUobIY/f222nd+PMkiBMopC5772uXEKX
	 z2by63x2s7Yx/xljbmZIoNVJaWUZ3yedwn0jDreN15rJp2mZXQRdC/7YckV20/9RgZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=m3utOoGYakVj55FaMIG9mc9/YIKCy1fcsvKQ+MXyr+s=;
	b=AZRnJuzpR1pvPPFtHDtv9ssAZ6Vk50b9Arelv/OpKd72msPKCDRrsvCKE/tfGv/tGkI5
	 aCGoJhA8isCzbaxz5jsGsmaJf3erEavmNWNzDeLJWG8XAehy0ar7lubtaXnLc6m2o7krB
	 hC/mCdpSc55XOVQaExw9UZ3vxfEQqNOtQuAnSFwhiTYBYdncq0fWJeGVszFCx4VvnjRyM
	 lig137DKKQQTnz343Imm9eR5rVWOsdlwy88RqEVtOoykq+27TvMU/g16B4HCPq0WiBkx1
	 rCIMSD7cPsckjetZrVYyVrwjpHuN51117G7Bdu4o7adC5cyrlplDBTFYwreFpPOUC0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QV6AdpxC;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFAB606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEFAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QV6AdpxC
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdb684859cbso2642769a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737039; x=1797341839; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m3utOoGYakVj55FaMIG9mc9/YIKCy1fcsvKQ+MXyr+s=;
        b=QV6AdpxChNJ7/hkwyAApM4Q2Z1q/CoKl0FOxALaq3PBfgKH5uOfQaYILpLOVJXhh+z
         17IUpOZXDnK+CcForRvtqRfW27TeX6dZrx4iv4ay+CCrfZWjeKrdd78a69dMp8/JEbq9
         rJCnU48TPmolt3evnBv/MF8EmtXHI1NuNCI9hbjLdCkjeEoTys+6x5QTSwxDEY5b7I/x
         7EPAdeu8Y5axIcYP5iySHvBnXAmWLKnf05RQLGyg7/rslE8n4SAH8J8Z8Ag827KqmquO
         IIzjeJjfAz+23Ty63fjsWPRYp8uhDUsK6YiQb/xDTCdJ7JIMWWwkC/IttUidyYfR0HHh
         0Vag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737039; x=1797341839;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m3utOoGYakVj55FaMIG9mc9/YIKCy1fcsvKQ+MXyr+s=;
        b=tKtjw7SOYENRfRXblbAORzYRH5YbYUOcM5pWTAEC6Tw7PEjHTSTHmxY7nBPyrTQB5T
         sXTKItfpRM6aq+cEbK3ugEeYblWs4EDq3EE5qH8tCz05h09WQeAot25arCWyEOP10DMZ
         FGTK1Jr9sm9PVVf6KwoTdBFSXvgTnI6VqIh/gNEHYIIZ6vpMCWxGij9DikQkmN4P7XtS
         eHyHurI9IzOliX+STjZ0XoJ+fR8F5bEUwCacxVXP8kIAt4l3FrZQijsLsCA5yuPuwlIr
         X0HSUPkFJ9nP3NEKnRKFSjTBCNnTBGvlClfKRdcxWrPnRgsQU5wZOXk5sQCVrYMgZvpM
         Fsuw==
X-Forwarded-Encrypted: i=1; AL+hErHId1HmXyZJBpF1KVv0sLo+uvbwVmOGoJpgvOS8N95270YujwIVBvt6s5qPLRz+lOi0FrZlossAQW+YJQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj9/PFM+hX2U7/sFRUUn/UaBc3n+TgwVlfXF17M6VQM17ieMGV
	cstL4QzpbcTaJ4FCBG05SJ2slqAqFUIl8uIgWgFfR5ayC1akqE0qDxGf
X-Gm-Gg: AZFdTZdWNF5a7tlbPl84DNCtM5/Iu+c6rRNzlcoMPy0pdojQnlXwFsBDWCAaXVIHvKW
	b28An+Z0d9dJ67kHnM342yLPzHn5vUdmLo78dWYiyHYLQ7XRwH5JBrZehTQfCZHtImtqZDDWLId
	toq60n6i1dofhnep4zrFvZmvjOVaSu9KAlJSu4NL/1u51LhhRqHef2WW3jVWiouxwnZd8ymcXyo
	P9pz5GptasFraMa1T+2EX30Uy/CkGKO/s5NvVPBttZrEOTLhIUKhsPB7Qu0d1ywtwQY5kH7XeKp
	8sRNmEHbEx4NjynboRqPydKZuFewEUiDM3VL9DIIJtw7aNmgzcI34UBclUXm2o8fKPR15PWkQvQ
	eR+c3Q49I/NGrWCBJzqHxerZdvgkVkan0j7PIRDnuoWTC+q4lJVfJkhDIOsamyydmtKxFT4G9wo
	5jWPhmzMJT7mwDwHNDDeBziwcQx0OAi9M7SegmnXkGaZjTu9L3JL4qYOiExdyd+gTXuGockSXMu
	fF2MJAHL6tlaZ030Z2E+3xon9TwKrypg47WxjJMcLK1C7viMe5jyRn/sQ5dnYyTvOdXbHarKKvf
	Luv18EJiB3rDy9EFh124G0pq0iPmwfjPCvw=
X-Received: by 2002:a17:90b:5630:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b5e06c0621mr12930226a91.64.1796737039070;
        Tue, 08 Dec 2026 05:37:19 -0800 (PST)
Received: from send-gmail.eml ([186.244.214.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7e66sm4367836a91.11.2026.12.08.05.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:37:18 -0800 (PST)
From: Shuaibo Sun <shuaibosun1@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Ruslan Bilovol <ruslan.bilovol@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: f_uac2: free feature unit descriptors on error paths
Date: Tue, 08 Dec 2026 21:37:12 +0800
Message-ID: <e932cb12e53b482dafadb637cad53df8@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The six set_ep_max_packet_size_bint() failure paths in afunc_bind() return
directly, leaking the feature unit descriptors allocated earlier. Jump to
the existing err_free_fu label instead.

Signed-off-by: Shuaibo Sun <shuaibosun1@gmail.com>

---
 drivers/usb/gadget/function/f_uac2.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)
diff --git a/drivers/usb/gadget/function/f_uac2.c b/drivers/usb/gadget/function/f_uac2.c
--- a/drivers/usb/gadget/function/f_uac2.c
+++ b/drivers/usb/gadget/function/f_uac2.c
@@ -1207,42 +1207,42 @@
 					USB_SPEED_FULL, true);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto err_free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &fs_epout_desc,
 					USB_SPEED_FULL, false);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto err_free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &hs_epin_desc,
 					USB_SPEED_HIGH, true);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto err_free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &hs_epout_desc,
 					USB_SPEED_HIGH, false);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto err_free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &ss_epin_desc,
 					USB_SPEED_SUPER, true);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto err_free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &ss_epout_desc,
 					USB_SPEED_SUPER, false);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto err_free_fu;
 	}
 
 	if (EPOUT_EN(uac2_opts)) {

-- 
2.43.0

