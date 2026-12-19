Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715855;
	b=LX/j/mB126nInQS3CjMxTMMZLNZNwtK5m/p6yAM2Hb6BZFFYagUS48O3CiwYUFmZSdIr
	 urYMy3Qc3vnfdEdvfX61Ib7bONaLHl1szcSOylDrz8akl2vxffpLqDgyzYpfawTy6Ktug
	 QL4vE6mCECu6FlgzFZNGLFfv4fektZTyRCkO/nARO96YJc4x70adZzDFYCDsDOs5u4LXx
	 H/1FHmWY5cQM9ERJJXPyUGd6Zh3SZLMC9oZvQVFIJVojRU6yLpkzEP54qHKqTAwnd2JyH
	 bBYgIYQhil7HothVGQheFOokwB7UetdEbFl51/jaY4bKY2nyTT8A+lYK8SAKkM3jZWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bpBVxFu6EozONiwgujWkAX08eXNcMJDC23QzLwTlMAU=;
	b=LupZiInYBCCgVqwPC/vsaujo2GOT98FQTfxD0wsrgVrKo+dyIkTDHCWtl4dWYIGsPqAa
	 KtQj4K8rRiunlovoeTbruRIByW5kpSFTwboTo3OoLTB8ymx/u+DujGp4/1WA92ulQrlaU
	 brZZNesu6e9Q6Qt/s1echNI0oQtPhIs4PK/WZJx6PD3NEFVUP0/IdQFUNqNsxep8L2roN
	 oEcfyBSV0Ikt6TZq4frgVWb1GNFkGGeZ2GV54VRHC0RLHH+qSBbrx6jUuRq/ga116RrlY
	 TOpMyhCYKnyHjUpgOBVbLN8CxnaaEXScxfZ78K3a10si+dFVmTbvyvOOB5By3vuR+Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/LMGmYe";
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1078606A684
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1078606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/LMGmYe
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f1cecbcc5dso451631e0c.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715853; x=1798320653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bpBVxFu6EozONiwgujWkAX08eXNcMJDC23QzLwTlMAU=;
        b=b/LMGmYemAk0rMRA6rtW+AfSbDJgJb9SJxhN/2pKcowfYC7FCE0RYtB+Mh90cuseqp
         cYh52BqMY9bgJqfQwcfsHnJZA5rjj/VYURzFm7TgakMb3U2rSNsS1bBthvJFC3ck+0GK
         DExDAWHdVwZyjeXIbuMyZf4xnjhn3fmxBcO51RwXrQ3hFa5A0OzdDRkEZJJEbsjXvPXw
         69q88/HH1m3Ek866uixZq0Cu45HAR2pyWKTknOVtdizUhn9tnAmBjeXgAgKtJhB1fWgb
         Fl16JviSxZXwFHgzD/MnPgXqyOkr17TCF7qL7rRZa9pSSHWvnF5+4cGmIj/BxzF2fiiP
         uJgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715853; x=1798320653;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bpBVxFu6EozONiwgujWkAX08eXNcMJDC23QzLwTlMAU=;
        b=rlD0kAy+LKRFQ36jZNgNOBIKGDxvCmPGmvvpZZQ+Wfb5UM6l3ADtuEdjlpY+PpcD7e
         b61UCHcosakc/hPtsRfvTUqtodjAX3KQxPbp+qBuz58JB7D+G6JsKnN54Y5jy7DC3OLh
         z+jUhxSYT6JQa4UWHaxBrI22nfCfTl08DuylQIOWBbXXaqn0AXZsLNPIYwijNOY8gZyY
         ZNJYpZtvN5YHhJDOtg77fR4w22aWGK9dQrxxD8cMiZ7eZyx1Uw70tMmOLOdXjcTV1aBa
         ddbnfGlMTePysj2JM2e3o43NlPLtHpeWf7z8i82fxmUgiN0EFgiZyrOoHPSKlyF5Q8gH
         VevQ==
X-Forwarded-Encrypted: i=1; AL+hErE0PP+nc/vRLa+MJ0BIsJYB3/38A0QntNEnzwG3stClvjhxQNheC3SE0YsK0fw/k/9LGleESZg6yxgPNTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE10jjiZbcQU1IZsvGtvdSsLl+tB8vVII7QVgia4EIGvkuKRFeY
	mmgJw1DIdU3xGn8C8ShByqLsPTiQVeXyeHRVGON5AkUCxzCcSkBNbSnY
X-Gm-Gg: AZFdTZcbNY8BFEvcJh7cgaAqjxf3pSpdAbdXIZ1+0NpTriv7pCapgRzQIeJjy3vkLrs
	E63IXQYZrPJJ5ehjwY1a33I4HSOWX49kR+HccuFLipnoIJlpO0r7FoGoZdy7YQvP7egGLYQ58vH
	a/Jlr1Iw+UXAjULtDngmpNkc+k6Wb4tXBJF0G5Cdok59av7dZTGqHJQStOjXpDHqkyU6640tqf+
	52It7N7RQRaUuZWmNZo051lQbiziFXIYg4+rTn+5PCu6bogmLdW9nQz8DeJSWtTd3Myx3XTmeH9
	VZl1XsfSWoYQu7y0D4k0Jv1//X797FNPwR9wTYkANmRQxRMMalwxfZjmuyl3X8a3vnmLPrKyBi2
	QUX48VuTVjTzlmmaDL3u4ZE+TZJxHMwQ5MyAbmhkVOAf9u2IO8gUhPGteTimMnFDVafeCdbRaRR
	Vl/gNORN8u/mm3ymXBHOVTV5OWIOKShGRkHax7Hza2UvbZxevAF/0B9p+6jcRTjB+2ipxJXsa/z
	Ih9p36/yAQHmHnd8MIZNt4XW61HpEA7aZjCRTo6ibQMrpBY2/P9Upss7WQRIH/OPgoqCVazakJT
	H2WusBscoHobZ2TGOkRDPJiIR1fAP4kzvEbaVDFzKqDUC3fdNu4pS9pqiMKQotP3RSPiPMwEYTM
	wRmVOdyadS6C10DIt5EWUjPTXzZnPOaxzLPzbRD3nUuwJVCrx8++bgWh+U2Yn61Ck9Zz08DftkR
	rbqA==
X-Received: by 2002:a05:6102:6892:b0:7db:21f1:67bd with SMTP id ada2fe7eead31-7dd908ca295mr645367137.36.1797715853531;
        Sat, 19 Dec 2026 13:30:53 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359166c41sm630787241.2.2026.12.19.13.30.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:30:53 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Mike Isely <isely@pobox.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] media: pvrusb2: clear class_dev on device_register() failure
Date: Sat, 19 Dec 2026 21:30:48 +0000
Message-ID: <20261219213048.21949-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In class_dev_create(), sfp->class_dev is assigned before calling
device_register(class_dev). If device_register() fails, the error path
calls put_device(class_dev) (which triggers pvr2_sysfs_release() and
frees class_dev) without clearing sfp->class_dev.

Later, when pvr2_sysfs_internal_check() calls class_dev_destroy(), the
non-NULL sfp->class_dev pointer is dereferenced and passed to
device_unregister(), resulting in a use-after-free.

Clear sfp->class_dev to NULL on the device_register() error path.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Found by static analysis; compile-tested only.

 drivers/media/usb/pvrusb2/pvrusb2-sysfs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c b/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c
index 678e069b..8d73642a 100644
--- a/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c
+++ b/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c
@@ -633,6 +633,7 @@ static void class_dev_create(struct pvr2_sysfs *sfp)
 	if (ret) {
 		pvr2_trace(PVR2_TRACE_ERROR_LEGS,
 			   "device_register failed");
+		sfp->class_dev = NULL;
 		put_device(class_dev->parent);
 		put_device(class_dev);
 		return;
-- 
2.39.5
