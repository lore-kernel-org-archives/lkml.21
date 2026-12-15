Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315710;
	b=CxVujA+Jz/N9sFqAS1Xd5b+rWY383qcIm2VnxDgw6D49Ff9w2RAUQZ6iBYid+CH2wJ8c
	 fpTeODy91jIiRAPPt63oRWjAK+P9h7IWBqtXFS4w1bbZR8zRy67v3CVW8G+hFlcMJIGeH
	 g6w4VHevpEfIv3ycjv6JKr5edyRylm+tKEeym5PC+FrCwJhIE1A7G5gk/ij8g9lzkqe3l
	 UfKd0+L2qfyp/yJi004TOm/Al73r04PRa3qcGw31+iGjS+DVYbj8+N0koMZeliN5owfPw
	 mQf7T6/7doD/yvdeNgr7snUa4w0BLMnCVveKzH3ltk5spzIFuKShaLjdl3cXnu7QZuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=DKGbfDOBZEDFIyaVfcW9xE9EM+uN6mesrxoPqN2t98M=;
	b=OTTEfKOEh0MiLia0yyij3Z556gKgSraMNRAdyiyOyxSFkyYHa68IMXYKJghWEOLWzgaY
	 VPlFY+PGiXHUHxNuRCV1gqcIxWMY5DGI3Evqz93Tc95mdLZKqLT/HNeEBKWvoTtkshIOq
	 xTjqlQBEYYF18sPcu278IKZa+PJlktpKfnJGc2UNDjhu+9Go/tDBGpM4FSsjJyK269Zv+
	 OtfIEs9CjGXxL0xdJ3Un5mM3jsVEBXrOxgbw4+k8avdW/um2WnMmkgF82/+IWYxpDLDWx
	 jI+vbjFa45JSWtNTcvfm0FUggyHxyNYrTsAeWW4t3OlvWUr1rdCZ/tvCe+wJLw6QHHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oL0rhDNq;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F6D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oL0rhDNq
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so6775325e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797315708; x=1797920508; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DKGbfDOBZEDFIyaVfcW9xE9EM+uN6mesrxoPqN2t98M=;
        b=oL0rhDNqnYTrswZR084w96OrUTZDnZHnyx7c8r3jl6EXbGGC3Z9G5bSXsJBf3M4Rk8
         4KBXri2ifM3F96ELzGK91p+T3JAdWHECNzEP83y9j7Z+J0bixSHMG/0HkO1KdBCRDAPu
         GGl0JaBvVnGrYDaA2FLvmK0ETzYtikvodkOKAkIy0anu0JHnAiEolHabduXnG8BhI9kT
         VaemB1bfF29yNT+AlMsjZ1s9wou+XmsYRml4xi8rd36nnuUze/fTwWzdvwy5kt/inQsL
         ISrfbedp45szW5UbmAZPpr5+G1VybBlyztCDnqieFOS5OpWKuk8zWRwE0qoRQAnE7J8X
         K3BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315708; x=1797920508;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DKGbfDOBZEDFIyaVfcW9xE9EM+uN6mesrxoPqN2t98M=;
        b=YNuVu00J4eTv45931j6+fTXb/0bToA1uKiWPhOhh86sF08u5HzmARfQnU7GA5e+soM
         pzbftBSXE+XIoH4WlJfPvu/5hO6ajoJfRlQYzqmKrYahEDhDa7S6BZ8KBTZhH/O7kb24
         ibkeiaGGCQTPlDgNzRICYZckIzcC+BGrphgQeTi9xhuTx2J8Dma7cDCGA0gxDBxf0dro
         Z16iknBQXbN97S7Qaw6D8OeQlDiIlnlt76x2hOdHyJ4X5QuK1NxVMNlzJm0/DrCrNP2H
         EuutZl7CwNELArQa4JSRChT+LyU7N2VTiLPH+IuSyc5ztktv6NUJkfo12GKMJ6+4cnOx
         6T0A==
X-Forwarded-Encrypted: i=1; AL+hErGP83mhO/gaDelqwEf4TAL9il4Eet8vbHs03ZlCE26HkrPTBhYWTL5St8v87FOPl6QZUBRhvLIJQvkLU7k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Tm/rf0SyIs6aiZBflg7RfhByLR5KYETN50pBu3UJNEPeNSvJ9
	KqkqIO9lXw1+s3sbaOHppPRAmDhIlx5uy/BkAtG9SXE9nev/j7kXKw6n
X-Gm-Gg: AZFdTZcUlCj+e/Ye/HPdxxxaEebrvXGTg4Kn9imkq1YssBL6gc0Tivz4O7BOK6z9UZd
	n0ZfAstMWvipPv7WdNmarKG/101JvtYEfPitVqbAe6c++6tOJpcG2AYzC0+OsOGlnanS+NSzjYq
	VBJclwYo/yzP9PEdQRpbd7wtf4NBoI3a7q1ZlKqKTEDSJ4GwcWYHWKDeIjxpnbIt/vbxZMqefya
	RHxXtZkGvoKz+68lwjUMSP0HYDuTSOiFUs/R814IZgBKnjndudePm/1m4RdFWMN6/fWrpl54vQh
	6KeTULCy6ZUFuKZ8CZiZluxZHrfIK1zLCTYfdVPPCyF41yVuiClRCYOzw/sVS9QjQgbrvoIipUs
	PyscKa5jWSFAaImuH3pWkEq1gagjbqUnyCz9edYqcp+hphcgLtmyY8BQOyploPMIqH9rEESSFBQ
	UQrVCHp8nV6RLg9Er0Eo/zrEuqndy9Qi4a++8ja5VjyLs8gbgbLkctWByddP6AQyYYMiINzTs3O
	08/2EwMUfZ/e+Qym2/+v9ljdDQbd+0r6YDFGOrl29DtCvT9D5SgYc3pKmWlq3whhEaI49RXiAPk
	qJLYxGJH5Y9GT+53zVYtHXaNwv05OId5kVsmrFyKC4zJ/uQl8bYMU9o6djDamA==
X-Received: by 2002:a05:600c:a49:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bd8b815ebdmr21289385e9.8.1797315708152;
        Mon, 14 Dec 2026 22:21:48 -0800 (PST)
Received: from [172.28.226.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm27483785e9.13.2026.12.14.22.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:21:47 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH 0/3] drm/vkms: split the modeset setup and the reset stage
Date: Tue, 15 Dec 2026 07:21:30 +0100
Message-Id: <20261215-vkms-init-decouple-v1-0-bc7eec579815@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTNJpxE1XoWwKO2gI1BIB4gJ4
 e5UXb7F/zsoJ2GFR7FD4k1UpphBZQH+5eKTUUI2WGOvZMng1o+KEmXBwH5a54GxurtgiC7h5jr
 I4Zy4k89vWjd/69q+2S/fExzHCZtvXNl2AAAA
X-Change-ID: 20261210-vkms-init-decouple-58ad0114d7af
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

vkms builds the pipeline objects, the output components (composer
workqueue, writeback connectors, encoders, connectors) and the initial
atomic state in one pass, and creates the vblank array only afterwards.

Separate the two concerns: vkms_modeset_init() builds the mode objects
in ordered stages (vkms_modeset_init_pipeline(), drm_vblank_init(),
vkms_modeset_init_output()), and vkms_reset() creates the initial
atomic state after it.

The ordering inside the modeset stage matters for teardown: drmm
releases in reverse registration order, so any resource whose release
calls drm_crtc_vblank_put() must be registered after drm_vblank_init(),
and the vblank release must run before the CRTCs are freed.

The first patch is a refactor. The second moves drm_vblank_init()
between the pipeline and output stages. The third moves the initial
state creation out of the modeset setup.

Tested with vng:
- KUnit: vkms-config 20/20, vkms-format 6/6, vkms-color 7/7
- IGT: kms_plane --run-subtest pixel-format: SUCCESS

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Oarora Etimis (3):
      drm/vkms: split the modeset init into pipeline and output stages
      drm/vkms: create the output components after drm_vblank_init()
      drm/vkms: move the reset out of the modeset setup

 drivers/gpu/drm/vkms/vkms_crtc.c   | 10 ++----
 drivers/gpu/drm/vkms/vkms_drv.c    | 68 ++++++++++++++++++++++++++++++++++----
 drivers/gpu/drm/vkms/vkms_drv.h    |  6 ++--
 drivers/gpu/drm/vkms/vkms_output.c | 40 ++++------------------
 4 files changed, 76 insertions(+), 48 deletions(-)
---
base-commit: a2ed11ba63f14b369c5d52b524e83a796338218f
change-id: 20261210-vkms-init-decouple-58ad0114d7af

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

