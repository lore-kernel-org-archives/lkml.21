Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344119;
	b=hNGmRYyBwXUhpDbqU8rKODkmNA6Sg1TKQHllNSZatKKXr9+1dbRtXFgUac9+0pxzSOFL
	 rEk+EKuuJHkwh26ao6OUTCJPWpdrTtAsyT65ZQUoOLHEZB9Q8HWMnquCj2jbPO+UAZ+A4
	 /zNERzbudLsWDId6ktbY7vNKQKKayjKQ47kt6bBSk1VKbEKzQCeHv/KhMpZBATkE2uXvm
	 L8WF8c7IZo785Mh/uEWEfFv399LGcpzMJ6NkLzW9rGWXNnIGlCWBgcsOBENE3gr3ZiAhF
	 0ivdVyw4tT8ovxYx/yTokWDNTve/NNlUp8b9lVqQBHnixCaVCWvM0ETBz229ZCj5Unw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rgk/Dhsi0mUZe1qiJqTxxEiCpt11YXR8x0csxhKEs2o=;
	b=W6m6VNTgYZdtf7bV1XmubG4wDmnIUaaSkhNjiDykyyjENZa8/XZRm+4jVlzJmOo6TXwF
	 SUl5ng/s4Nqnhtg2cDHmHGs21LuBjlOiVholxT8AWFYFXg2pMWgXn7oo+9k7+6iI18q+u
	 O7YPh7HzhoytYETuNd7qdvUKeUqt93QKzchcwB81PU9R7x+Gw7AqrlqHBFFbmsMsl66xj
	 ihPVYyghU4Xwq7KMA+KLpcBm745Hm5e2WZl/1acPzh93uC/Ebc2QQcAiyUu2Wz5OCXXI8
	 bGlbda6WK3QBHN0qyUGX2gIBkfREpFECYrSQeYKmn58fgke+Ak/7DKNhGDnWCyv0x0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAFtJQFK;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746BD606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAFtJQFK
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f9938cso506696c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796344118; x=1796948918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rgk/Dhsi0mUZe1qiJqTxxEiCpt11YXR8x0csxhKEs2o=;
        b=wAFtJQFKlsDop3BMu8k6QShL4wnTnhP9f6LkG2tXTHQdiZ/E6dahzhMtT1osGNNr5C
         m4OOTh8hTu8wmwmxjsNWJom7F52yVSHWxbyAdW7JTtBP+Hb1F5XZz4faYRDe3K/SVMza
         Z1QL/hsPGUQEYGE3C7A7TvWtszvggs/xQ+Z7LaRyIWOJv1QUp1JLnO1Rqk5eOZBaZQeA
         whpelw8oi81z8flWGtq96r0SzDr/PYb2XBBVo/csK3JSk7bzs1jFNBHk+CIZ1WPvYzFH
         7eiHbER0hUYL65r8ew5MPcyI+z94923eSTgokARAy6cQ1JuSxQVP0J6kqJ4I4qQOU2sQ
         fiJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344118; x=1796948918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rgk/Dhsi0mUZe1qiJqTxxEiCpt11YXR8x0csxhKEs2o=;
        b=b+Aw9NTONAOvgJ0s6En4VH0Wgf2NoDQpfBr6XhhXySaImyjaXYBtJ6N6RsfWnzZoe0
         Y0jrDl/Y6OrxIZoZZgQhl65UwbcHYtZNQJb7+FulsocfdvcwXJypKKgKV/ZRZ7yuO13H
         bDoLQfDSZs/TSNMVa0xA0V9znbDpWh4DIAy3+xiWZLMrscr7zt9BF7NaOQDEl1Tdmjm3
         wbe7d8zGv9Hxf7mQOYDipSlSWErLkt9OCUDy/pxezY0RMemA8JO4kX4UWgNZRjIDZjbr
         OJ/h1GIC3VCcfjqrh1z1I47KhRSBKFvl/dTjitjRFMpkLI3XI1wmtA40ZuNRzOgWg7oH
         Oa1g==
X-Forwarded-Encrypted: i=1; AL+hErERV/lB9Ddadw4xJdAIE5RuRbOdoeNrkf2ORowE5mPjnnrHW24z0youyqQC34Pkqia0DHjJo9AZn76/GZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z85q1sNh5kCK6g7z2bsSn5odu7QL7pU/lZlYmEyI1eaXceHWfUn
	C0qrSoGRUx+ljpHoudu5JHmq/XDLRlchAQBPcSXH31vPaGL+ZaWwVuoA5ceblTUs
X-Gm-Gg: AZFdTZezJ1VttipMjD049OR8qHFumE6QcWBlL1Uh96U4mFu/us/FFRn15mbBVQGUIme
	6MkqWcjJ01urbbEpvC8tHlfR9tPrQ/DD7vUXB9a77HPsWfeJA7ZuWIh68PEVJc4XpzwaDgtTGIO
	c7QUCi9xPEig2UsML5X2b39ka2E3bx5qGM9RKNLmxhmlWGBgPM+SdjpFAd3bZWsc92w/3k52CA1
	0Acv3TrMTtIGOCNBdUSkfTEuCJRCZdy7YLsgAmqz+UTH5chru11xTmELyYTNhnFlSE+Kc1ng5/Y
	QhhK+oIvJzwl8qihOkfsnohHj/C9ZxiAVDOVrCQRsS3M86+mrGqXoAjKB+Desi7jbtYCCcBvoyt
	Fc+kcSWB8W+ZC4VK0yFoT76AbD7KWM4F5pkv+EN9SPE88ouhNjsw1dTdMWbFDZYLrGqTQ00HX08
	9Y+I0jjkeTjyKdYppS7YwaUBh0+BC953v76OkcbXocINxK5lOKXrVp1cWfPIbmPmyAbt+AS1XWF
	3YCSz/IhlJ7CKDPjMb4XNR6REbnuCSBOJg/jB/jdsNAB2tl4MuHWH8VK9YSitLvMDd3AViSnA4M
	cE9Bjgrhp89h035h9DegdBMiPZaCm0rHBWtM4lAWV1LA4OFDFHD+PUG3U+wtvLIW
X-Received: by 2002:a05:701a:844e:20b0:149:1b5b:1f25 with SMTP id a92af1059eb24-1b5d711253amr443034c88.15.1796344118442;
        Thu, 03 Dec 2026 16:28:38 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm1887134c88.4.2026.12.03.16.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:28:38 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: p.zabel@pengutronix.de,
	mchehab@kernel.org
Cc: m.tretter@pengutronix.de,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prasanth R <ragaprasanth@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] media: coda: link to the VDOA to fix use-after-free on unbind
Date: Fri,  4 Dec 2026 09:28:22 +0900
Message-Id: <20261204002822.4067915-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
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

coda keeps a pointer to the VDOA driver data from probe, but nothing
keeps the VDOA bound. After the VDOA is unbound, its devres data is
freed, and the next open of a coda video node uses it. On the i.MX6Q
SABRE-SD:

  echo 21e4000.vdoa > /sys/bus/platform/drivers/imx-vdoa/unbind
  : < /dev/video10

  BUG: KASAN: slab-use-after-free in vdoa_context_create+0x34/0xbc
  Read of size 4 at addr c9bd9448

Add a device link from coda to the VDOA, so unbinding the VDOA unbinds
coda first.

Fixes: e7f3c5481035 ("[media] coda: use VDOA for un-tiling custom macroblock format")
Cc: stable@vger.kernel.org
Signed-off-by: Prasanth R <ragaprasanth@gmail.com>
---
v2:
- Signed-off-by now matches the author
- Cc stable

Tested on the i.MX6Q SABRE-SD with KASAN: no crash after the fix,
and coda binds again after the VDOA is bound again.
Suspend to RAM and resume still work.

I used an AI assistant (Claude) to find this and write the change.

 drivers/media/platform/chips-media/coda/coda-common.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/chips-media/coda/coda-common.c b/drivers/media/platform/chips-media/coda/coda-common.c
index be37ea568..48c18533e 100644
--- a/drivers/media/platform/chips-media/coda/coda-common.c
+++ b/drivers/media/platform/chips-media/coda/coda-common.c
@@ -396,7 +396,7 @@ const char *coda_product_name(int product)
 	}
 }
 
-static struct vdoa_data *coda_get_vdoa_data(void)
+static struct vdoa_data *coda_get_vdoa_data(struct device *dev)
 {
 	struct device_node *vdoa_node;
 	struct platform_device *vdoa_pdev;
@@ -411,8 +411,13 @@ static struct vdoa_data *coda_get_vdoa_data(void)
 		goto out;
 
 	vdoa_data = platform_get_drvdata(vdoa_pdev);
-	if (!vdoa_data)
+	if (!vdoa_data) {
 		vdoa_data = ERR_PTR(-EPROBE_DEFER);
+	} else if (!device_link_add(dev, &vdoa_pdev->dev,
+				    DL_FLAG_AUTOREMOVE_CONSUMER)) {
+		dev_warn(dev, "failed to link to VDOA, not using it\n");
+		vdoa_data = NULL;
+	}
 
 	put_device(&vdoa_pdev->dev);
 out:
@@ -3220,7 +3225,7 @@ static int coda_probe(struct platform_device *pdev)
 	dev->iram_pool = pool;
 
 	/* Get vdoa_data if supported by the platform */
-	dev->vdoa = coda_get_vdoa_data();
+	dev->vdoa = coda_get_vdoa_data(&pdev->dev);
 	if (PTR_ERR(dev->vdoa) == -EPROBE_DEFER)
 		return -EPROBE_DEFER;
 
-- 
2.34.1

