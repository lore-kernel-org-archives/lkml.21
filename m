Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807244;
	b=OEJjkIZl+5rBnhR0ZQDTB45fPdy9RNq6C2O3i2va1KeOybiAZNr9dB12tuk1GgpNyUux
	 KGi6cJ25rzFc8Qpat1ELQuMAbbb3kwr+YWg6zeBHnJPXHa7vNpmLUoajJ8HqjkdO+0Wxg
	 SWpOjTZCPchTnmVvWpJgTmF/vqyUjDW2u4ZzS3JBc5C4VXFoqRU6QYLhRWhezBoLtZKrL
	 AzzXe1w4l47tDp9JkjGtaX75GjXuUa+Z+V8xchOKNeVTb2CR5NbiAMPXPh1z5H8Wb9Lu5
	 OfY3S1h1U/z9n7Gj4LjQIr9/RxT/JcSwhj/rdnn8NS5yul6jaO1NjH2y6cvIQysNkRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RZ3aCbZyqbMpWGAIfn/OE1mGGW1/cdWO97figTNcQyE=;
	b=f/LsKTYC0iviJX5ZQzaYu+ki5xyHAGpJn6XwxdV0Ba4oBZcA+GGVYVmG4/e4JLz1wivt
	 GPqoe4FyeAav6HFOsPZiN27u2wHsaGZbEbbmowjr4sm+no9MIk3CX5+TuFXX4M0uHj57u
	 Oplg2YTuq947NyINJkz9jutE7JXQZ4Yd9A03Glmdx09HM/hw+gchG/Dv6lhSrHmYTrISd
	 lyAComU2mr9kBrPMiqb6qjxNPl43N+TGvUkTHd4nTrKYO/Ct+hNVeIg5Ra3MSOgTpYWo2
	 op8ss650fAambvAyGzMRJFsYxS5qkW5EZc4c83DJMdfQkiERz/wkrHLZjs9RfH0GnNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZ7myMwV;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE1B606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE1B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZ7myMwV
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso6015935e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807243; x=1797412043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RZ3aCbZyqbMpWGAIfn/OE1mGGW1/cdWO97figTNcQyE=;
        b=fZ7myMwV5fL6+46ZDYmjLdTEC/zwXQ2WobIsO6GPeJoE9v0h3NogBOpEqTAPREdbc0
         aRwa/l4gfe3qpsnkw+uxmAqcYyAhtYmBPzQC0IOxUKBK/7VrXNwMt7dPpczm7g3XKcv4
         4Molb4YdVqMbSDwlLe8xYdCUljFXlbLM0I6Fofm/g7V/28SyNRSp3d4NbctX7VIMyzbR
         ehQedFOZbr6GSqttvVD8T9QQ1EEp4AuOcoddRWIkNBm4UHysAejBhVz02jhcnQpzyqsG
         Fv18qfnnx/X/S8s8hoAbdwUso+zFmogXCTlwihzR+7R5Qlv+EchTbX88SD9UvbSbhrtx
         3AUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807243; x=1797412043;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RZ3aCbZyqbMpWGAIfn/OE1mGGW1/cdWO97figTNcQyE=;
        b=j6WVFzarBh3W2R/8hVBcv1nLACbBarjeky4+c3ngfqoxasjHEvA8EaFowpTzrBfjOI
         kwyFTiDgXv4h22PWMVqzvH2+ZB8OCk30m4doHEdBZx0y6ZS8HqCHY/mwGJ+RmyaF6Bor
         TYt591mx13YSIUwNnchgVf9dsKo5l9O7vSjXcbpIAQeWSneK9NlJiGNXPabxS7v7TpgW
         ff/93P/B8FgfTTj9J/IcGP8nh0PT2ku/BwQgICothE+1hXXxXlTZ6oyfpzz2v2iHzdfj
         f6KCaLuh8OpTbv5HTxkg3dWMECSE70igS36VSv9QwhfLjKpaAkdKvFEIBQGimZ5NNXAr
         yn+Q==
X-Forwarded-Encrypted: i=1; AL+hErGjAH9+T0vr9DcNSXCfVSbk/x8Z8REMaKA7rRGF+tDIo5ymfkqFseKKS+6AuC+e2hEMdKV9wrWIYzOawq8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SNtE1c7ZuilhQEWIb7NnU1gWPvyV5o+TnMhxLEOgjgWOuN53B
	3Sg1L5yZ9R0FJ9T6DgxzrNmRhJdjIwcDCdAdH1nQlxURKNb67kVQQKGK
X-Gm-Gg: AZFdTZdoST5F8L/oZw1Wosv9g3kmnPkvxJNaTFw2v2IQ4UdAgzD3BBXUT/UgNuwub0N
	908A0BgfpKmK/mF758FmL4e8y0x+gDoDGVE9Fb3g8ZU7Rx6KAYvOOU1r4sRbGxyskPukj/y+IiW
	Jb/fakOdP6pf6CasuXOcpykV4opqNrijCMA2OCS9nRlp3bZ4PnltEHeM79fBmGLVFLbZ2qQLO56
	NzuTh03FRgDUkjZ2ibFXJV1p8sMqWYPiDoQXGVdgCcOKcQJoWMKDzL40jD7jkzuk9g8ECyo/jf1
	6Vw1+LFlJyXUI2TUwsshpalvGT3AqYN/Azqk4oEqP96R/RCZEwWqtJ1/TDfSSG4pVi6mzlYyfeG
	GEWmPpQUoiQ2uFI4HTiLA/mFT39svdzI76vcalS8MKhhZvQpssyYyo1ZeMjM8UUfNrK/eDKRxyD
	A02v8X1gDx71OY54k8T59Kbyux0AdLDTnk4WENtraJX+OApriMKBWbQaEICz1cOG0WkB/q5GprG
	22MJ2xm/LlAT23VjF4ZZ5YFI/XDavP8Iosv3qr6AAGCDiMcwY22L/M1ykca1XRSA7SccabHGgzq
	IcAOJDrgxSU5jJneHnXl1ZuG/dwYsdY=
X-Received: by 2002:a05:600c:3b1a:b0:4a2:1a:a120 with SMTP id 5b1f17b1804b1-4bc0ed05378mr38686465e9.6.1796807242337;
        Wed, 09 Dec 2026 01:07:22 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11da44e0sm20227985e9.10.2026.12.09.01.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:07:21 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Harry Wentland <harry.wentland@amd.com>,
	=?UTF-8?q?Jos=C3=A9=20Exp=C3=B3sito?= <jose.exposito89@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/vkms: init vblank after modeset
Date: Wed,  9 Dec 2026 10:07:11 +0100
Message-ID: <20261209090712.478143-1-oaroraetimis@gmail.com>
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

drm_vblank_init() registers its drmm release before vkms_modeset_init()
allocates the CRTCs, so the CRTCs are freed before the vblank timer is
canceled. An in-flight commit can re-enable a CRTC after
drm_atomic_helper_shutdown() and re-arm the timer; the timer callback
then runs on freed memory at the final drm_dev_put().

Call drm_vblank_init() after vkms_modeset_init().

Fixes: 13fc9b9745cc ("drm/vkms: Add and remove VKMS instances via configfs")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_drv.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index 28b99511f186..6b44ad9cecad 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -192,6 +192,10 @@ int vkms_create(struct vkms_config *config)
 		goto out_devres;
 	}
 
+	ret = vkms_modeset_init(vkms_device);
+	if (ret)
+		goto out_devres;
+
 	ret = drm_vblank_init(&vkms_device->drm,
 			      vkms_config_get_num_crtcs(config));
 	if (ret) {
@@ -199,10 +203,6 @@ int vkms_create(struct vkms_config *config)
 		goto out_devres;
 	}
 
-	ret = vkms_modeset_init(vkms_device);
-	if (ret)
-		goto out_devres;
-
 	vkms_config_register_debugfs(vkms_device);
 
 	ret = drm_dev_register(&vkms_device->drm, 0);
-- 
2.56.1

