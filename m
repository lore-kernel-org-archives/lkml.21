Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963658;
	b=yss2fpKS3YtM6OVrkmZyyT8j6TxyPe/2KxmC4+X69UFpo9Ui+OKCa/aQmDcPs2dtalyn
	 hcszSMpDxa6uUzxdD96sCkIndye4Q31W44u0R+fvGz6un3znBGOIZONLtTMIGV1OtH0SI
	 PAe3eogBRGc8zKOwxRlXF3M+lW5dEb9F16NWLy8uYhRfEUmcpFuJDze2+c4ForE/fNa/6
	 nyE1r3YPzvQzJectyutfe+TQ//vm2xO4F3r9S+en3pYKL9NkuRRBwpzsa9zTsWDNJWjn+
	 OQe9u7L2T/lDDtrG9lLal3FHoZDZD2VU29T31DIqdCy52gZwcScXb39codw5IPwA5mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5A4KB1mf8CKo9s2bH9Z+qmVIrQ6DAJPSeSFAgK7KHAU=;
	b=vu4OeNB6ADIAVCPLKxn2l+9+5rqvo2EZ8xTkIMn0+L4fCNqtIJMi4msyheWV/LoYC+11
	 tSaY5X0nJ3YYmSnFNwuUgHECRxfqYcLyjgp9uPpTMEGH05eWPUI2QAwXKwkX0KeaIc29c
	 rzDeDJrKPnQ1ltvdavjTiZf0x68VoC3Oe65G3PXWYt65gay4jsx5+CDTuyDF/r4wYCXev
	 aumKC+cpSNYjqQ/u69zSa3CcxPB+TYpZ1QAOxo6ILi1kl1BbEqSAI/7y3VF5j1I7pGd55
	 BZfS0DodNEWquu3qZZQWKMWH9RMfBU9mPe8enXeeJFlQ7l4/A0b+fBZSD7nQZVreMQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F42Vfa86;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7E7606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7E7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F42Vfa86
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386b8f2f671so5601973eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963657; x=1796568457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5A4KB1mf8CKo9s2bH9Z+qmVIrQ6DAJPSeSFAgK7KHAU=;
        b=F42Vfa8684JlYQFgSTtzc7JiG+uOD4f/kh57QgCprnlO1QWc02/MTSVJZvza6xn7Ul
         Idw4XNnrNTc8eEDKhgjY2zvkpNRrZ3KpkMt8aCbyQbw/WI+A2FiyYRwyeQUvTCb3TgP4
         +C/HdEzpDcvdBIj/HMAj7Y69HEdNeKw302AT8m6SdWsCQNs9nOofBR9+UmrLCBvQW+Cf
         4C6cOnxuFHh6EPEn9/lugmBeV4RoWV47aEmwC1kRz4q6CEotZFKRMA6y5t3hLTL32P7p
         jKXgzA4dMi/0CRQHdoAxnkgxCjN7Q7biF+U3P+8yO8j7D0B3y7RC+qjnObukILkzUezs
         IScA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963657; x=1796568457;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5A4KB1mf8CKo9s2bH9Z+qmVIrQ6DAJPSeSFAgK7KHAU=;
        b=mkin6dCbW8wc25jR/smW2CvHN51A4BssvaJDUXqAK9wBA8xprgO+L9dDp9iCKHxFze
         Vy4Wzd4jzWQZuxr/JT/mNjAjDGJ4Fm065DV/BX7zBz0TSQcPguVkipEjfSFZz+lO+Oki
         3xr23H97VzZA56tF3rHrfhZV5HV42jvaaiL5iitSOTCv0YdAyM7izdy3ZhWNTDJPiuIc
         TKR14WnBHvtTxdkUXiCjYppPxi3JGn6jduvlsEbH4D4sIi53R7BGXwyHleOl5lqlMLR0
         Ch3pThaUGbiQdWBS/VTO6z1JI5YSkyPjd9lRI+oLiH3Qae9sJp1y1G32FUe+UebQkxZi
         TdBg==
X-Forwarded-Encrypted: i=1; AL+hErFbHS2BqaBWz+zTPyohfWcd1xcHOHOEs77EYo5sgTFHDMC1jmF0EKuEo+8VAMA7Y+l2v5/y2JrtBIZSDqg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7JX/c0OAg3gTeL0lqtcbig56xWP8q2FxNuKdP0kxpUsXjFJiy
	+l1F+DR5bGunRrkj3M3X9NORLGU3Ui3dFb9c9HEzrjGTQ/nyjQJ9m91UpeAHK/zEhvM=
X-Gm-Gg: AZFdTZfZyvFce3Ifx4AxARUzMdbzM81LO7dvZ0J9UI8WU27A/WC6UNDRnIaYvCkhowB
	eZzm6jqFGjW+QLxukoNnqWnaA5rt7IA6GyEhauIcvThTF+PsON0BBLZtOXkEHCcuUJxYptS03LN
	jTza3sl8e6b8tCFtXXlSUGIxRJYfvSHMQp5cs4lCjSOTyHkCDLl6O36U9zYGTMSrNwvP0bvZ0M6
	pCN+rlG5E/EaBb5ylHM4JNB/UvuWRzpi6fzpyA6M1t1JwI80OshztUVTq1gAu0Oau6zz6Y2JU03
	172XtPbkoAwHWWvC7rS7gjvm5yuRklIpiMMXNMV4ImzScf1TSFqngrnnsHrX2+k2D4YuVlecMDc
	caqKh5rtJ4wVf5E2WU8vZjs66Zx58rJSZNdRfIoRscezQXhQeoWV226XBt8a2/esz3yCeyCZSUR
	gy/SmVGP/feXc7v/1lQhqGzQ3uzp5SYeE7piDL74SMOCM1we9CW/7DmLHTIY7Bt9rCCCPdWYYMf
	fwCvocHDtuTjFrChZ332zp3Vkvaajwce81meC78mXBsxyPgBqKgs3GjobSnCECCYmAJuoKB+nef
	eKL7lIHgm5bKe2YnWzzLdThju/cM8O1eSVzLCfSLdFJOqTqYmi7x/+2nYZknEbHa3j0YdEw=
X-Received: by 2002:a05:7301:2222:b0:384:2662:a7fe with SMTP id 5a478bee46e88-3856c9a1180mr27368530eec.1.1795963657360;
        Sun, 29 Nov 2026 06:47:37 -0800 (PST)
Received: from localhost.localdomain ([210.3.201.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm58430255eec.9.2026.11.29.06.47.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 06:47:37 -0800 (PST)
From: Ruoyu Wang <ruoyuw560@gmail.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	Ivy Lopez <skunkolee@gmail.com>
Subject: [PATCH v2] drm/omap: check IRQ wait allocation
Date: Sun, 29 Nov 2026 22:47:21 +0800
Message-Id: <20261129144721.16396-1-ruoyuw560@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

omap_irq_wait_init() allocates an omap_irq_wait object and initializes
its waitqueue and list node immediately. If the allocation fails, the
waitqueue initialization dereferences NULL.

Return NULL when the wait object cannot be allocated and make
omap_irq_wait() report -ENOMEM if it is asked to wait on a missing
object. No wait entry has been installed in that case, so there is
nothing to remove from the wait list.

Fixes: f5f9454c2145 ("staging: drm/omap: use omapdss low level API")
Signed-off-by: Ruoyu Wang <ruoyuw560@gmail.com>
Reviewed-by: Ivy Lopez <skunkolee@gmail.com>
---
Changes in v2:
- Add Fixes tag, as suggested by Ivy Lopez.

v1: https://lore.kernel.org/r/20260606040620.13-1-ruoyuw560@gmail.com/

 drivers/gpu/drm/omapdrm/omap_irq.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/omapdrm/omap_irq.c b/drivers/gpu/drm/omapdrm/omap_irq.c
index d0f895c..e0fa961 100644
--- a/drivers/gpu/drm/omapdrm/omap_irq.c
+++ b/drivers/gpu/drm/omapdrm/omap_irq.c
@@ -46,6 +46,9 @@ struct omap_irq_wait * omap_irq_wait_init(struct drm_device *dev,
 	struct omap_irq_wait *wait = kzalloc_obj(*wait);
 	unsigned long flags;
 
+	if (!wait)
+		return NULL;
+
 	init_waitqueue_head(&wait->wq);
 	wait->irqmask = irqmask;
 	wait->count = count;
@@ -65,6 +68,9 @@ int omap_irq_wait(struct drm_device *dev, struct omap_irq_wait *wait,
 	unsigned long flags;
 	int ret;
 
+	if (!wait)
+		return -ENOMEM;
+
 	ret = wait_event_timeout(wait->wq, (wait->count <= 0), timeout);
 
 	spin_lock_irqsave(&priv->wait_lock, flags);

base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
-- 
2.39.5 (Apple Git-154)

