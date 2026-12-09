Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832961;
	b=HXpXiM8RtSsOEN392Uae7aEnBzMkSUrzHPqhiCox5XwL5NbqJUeQBCv/SVL4QAw+IyyP
	 GHilo8I+AlZpbhxhzn05dPDj6e2HfZX46v/iImQos+5nk+WE92huCalDg/o1OPDNzC4L6
	 MZcnY5jW69KpGNrGbU58V6aZSyk+f77WF3bF6aBSvHMvvdBqIsx+/hbxgKFW/7xsn6Feh
	 yShr6m64vhYfNcD4q34LenpvrmmQja5nIYnCln0DKmHrhtYOy6edOMLoVn/G04fHDBQQT
	 GpZ4/F/nCQRFOpPhRMJ+vsuHwbi3I4tlqd4wLKLfYAlEwwLcoWezj2+DiPbDwre6xYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8VMp9wBnTmgKWHJNDNaedy0shIdgff5wSH6JjrFZFDw=;
	b=jcq4KX7UMuyxlpt5eZYN6TlmlTZryweSylfoVHfW2gJmI8YjNcs+WdP85YWqEjAWDr9l
	 f/3RYcbqQa4vFz/5fRCoDURoStfdbnAANIFuuyce6A3RAWis5k+e+IM45wmECMJbi0jRk
	 QZN2QoeQkEOo1lfDYUu04E9XX4iO9mtoULCdLgkf/DKcAindWTx8jyY+bL/0ZakRHg6PM
	 B0ZIEoHVF0tM7Pw1S//b8qeNeNy6EH5DONJz9YINP2ux3g3nssQWLcaFUY0/lxIqwlys7
	 uprZbEh127YJJ3Yz5XBhfBlcdBmqk4O/syfuyeNG6KjKynyLKy98/0sX4iJrx0WPwcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2Y4jxn0;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3A6606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B3A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2Y4jxn0
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso652160f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832959; x=1797437759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8VMp9wBnTmgKWHJNDNaedy0shIdgff5wSH6JjrFZFDw=;
        b=Y2Y4jxn077SpLhMVlpQ0bK85+4LhKsY2U0oAreXEOwEJ+TUY8KVMC+p+qeQbNUIN+2
         QjGvcCpDcLiSMn6/uc/5gOTq+a9eOEQSmiIuPev45bsW9BGP1YIzifmnHQJiRXbbG0S8
         0s/b/afddbQXuGazCy36didqeazg82jyYvGKZD0qx+uoBfq09nB/xi127egCXIPewXV6
         PAPwHr++WF+aCZRdvm7jA3oDu9NgzEd5dpQE58UrZTibVsVp5zGNN+Rr52fHBbTPB6ay
         PlLEDPVb9xUvUt4BOOFTgvzd2falueB3axgKucUorRqUxiiBNVbENjS7KhT6nFaaYNmh
         c/oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832959; x=1797437759;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8VMp9wBnTmgKWHJNDNaedy0shIdgff5wSH6JjrFZFDw=;
        b=RhbAN6XR2cG6NucQrK8hC545uqE5L+TLzWo1I+3lQ9JBQK9rY/wficbidspZYgi5O4
         hfTVtNLnOoVjPU3ksDRVZY6bye3YtPrqzW8Af97AYuvrlMD9ibE08h5zLtYhxr7sOf4W
         Nu8x52gXkQtn2KrRCM5hSagv8kkS4BBvrCZkW5DP/lOv8+3dNFoLfsEr6E0F8M13nKG8
         ieK/mCQT0qUAyFt4NzEuoHGrxpotnY/T4DPEmPcITChs9DxawSVi8PVA6CzPywo7SVKq
         UHR+50/mzQJxIvKTt/3QXKj4UjLN2Z8Xa23haxhQ85DSZhkSwa7FF1PSu0AuKSv0i+i8
         GxJg==
X-Forwarded-Encrypted: i=1; AL+hErF15MAvESH/xx63okS2A0AWs6jGAxo17TeOCmGmE7AHTaIY/9ewfD+MV+y7pYENgl9OvHErSPROBUgywpc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sAV70nLi9HamvlbAk5eqTNTMV6PYqDl6WNNs7EZ9FHAU7efYu
	LGDQXgOAkgwRWfYaMmWKZ+T+ZX/d5aCkyV4n07GUsY3OdR3Afkc0Iqnb
X-Gm-Gg: AZFdTZcxNkhPQY1fO4FZa7leMKuNSru3zWwRveUEKylPxbxo7mctnxG3xc5V6SfQEoN
	3TIu/5TY73O7fAhTbTeNJWeZX/cq7srAQkXBpfv4Ovl7+ENaD8ijxP66GA194iVfCP/GI7T1sDh
	e6uFrnsEcBsdrv60C4rhAbOOX0cYkOayHGOHWzEGvTefJNKeUCj7FJY3yBXOZ1DFB3C6AbNpMTF
	zLBlLFjfS1zk84Bemdg0bDDdok7Ko6a/6JwKA3tQ7B211P8eirwh/9TnXbZhrO+/+KC1uzORCtE
	izAgCFzE4bmkJ/+vgt7+rhTKPq9OL4AIppR/7sFHzYoU/tlM4miUudcake9intHwS05v/hScIHi
	csPt9UoRPKM3MEo08xIQDIlQj+6gFtLnLeYIPM9OQ9koFbUUCywbdmt2LoimZ+2utt6k2VIxETq
	eEp8YyZ3vQ/q1uNrcqTFUMbyF5W8UnjGzBmHzz6Tgg51j69MZRlAOZYZsjN7nBI3tL8XOkSCKbO
	MriFlgHOiZZC2d+LX5+eX/shR28xDQKBELhz0/ocrlT6Fv85ujyHDzbz8hIMnrTnzQRrASyHSn7
	JlbsN4SYxplJ30KQoc6xxejIXqH755o=
X-Received: by 2002:a05:600c:4e8b:b0:4bb:6a5a:782d with SMTP id 5b1f17b1804b1-4bc0ed1e1c4mr69282855e9.17.1796832959475;
        Wed, 09 Dec 2026 08:15:59 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d99986sm47546595e9.7.2026.12.09.08.15.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:15:58 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/vkms: stop the composer before the vblank state is released
Date: Wed,  9 Dec 2026 17:15:51 +0100
Message-ID: <20261209161551.560226-1-oaroraetimis@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The writeback cleanup runs after dev->vblank is freed and calls
vkms_set_composer(out, false), which can put the vblank reference on
freed memory. Drop the composer reference in vkms_destroy() while the
array is still allocated, so that cleanup observes composer_enabled ==
false and skips the put.

Fixes: 45fbe4a3df44 ("drm/vkms: init vblank after modeset")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Changes in v2:
- Drop the drm_crtc_vblank_put() rework under out->lock. A put there can
  take dev->vbl_lock while the vblank timer callback takes out->lock,
  which deadlocks with drm.vblankoffdelay < 0.
- Link to v1: https://patch.msgid.link/20261209154734.552453-1-oaroraetimis@gmail.com
---
 drivers/gpu/drm/vkms/vkms_drv.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index 4458f063fd96..99bbc7436b0b 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -251,6 +251,7 @@ static int __init vkms_init(void)
 
 void vkms_destroy(struct vkms_config *config)
 {
+	struct drm_crtc *crtc;
 	struct faux_device *fdev;
 
 	if (!config->dev) {
@@ -262,6 +263,10 @@ void vkms_destroy(struct vkms_config *config)
 
 	drm_dev_unregister(&config->dev->drm);
 	drm_atomic_helper_shutdown(&config->dev->drm);
+
+	drm_for_each_crtc(crtc, &config->dev->drm)
+		vkms_set_composer(drm_crtc_to_vkms_output(crtc), false);
+
 	devres_release_group(&fdev->dev, NULL);
 	faux_device_destroy(fdev);
 
-- 
2.56.1

