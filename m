Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420629;
	b=xue6hEVPsfGa1yBEZpT4XTpEhXCyu0Fp+ins6fLm+nskDr9uG55rszUKqj55nJGiIWI2
	 oqd7itcOvRDYs70D4KYCBSxRObkTQv/RAC2q+dAHtsvaqQXKP/BbP5ErJtSQN9arA6OrD
	 xCQFFkKVfhlTs2e2Fwk+5jgzVvxg1UtTS+FKCDogcS25ww7HqavlU5wTX5uD5JyocJx1w
	 gVjAcxfyrg+QWJvJUqW1V45YevbnieKNuf19guit9YVYY9motxjgfzgF/YBG4/FHiG4+M
	 GRZs5oXFRCmcy2tCbz8SBR4fO+EuuaW8gluonUWgwT4lSFUMl8Q1xvdGElI8R1I1wzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UcF69kHu7c3wZfwkb42gqsIjEs2TDeoSkH6L81eOgR4=;
	b=W/eqqnWDdgcTRBmcSFDLHJqOkVFFJyieE5m05/0Lb56eky1IJrqHh1nab+BsQrc6Cdxx
	 dFNBcCVchwWtLLIRjepuhHrkf/gtn3O5uc3sAZOMuc74EJWz0KLbuXwil/9DQb5qw0jjD
	 0zFJr6vtZTssnv31m+mdc4FuxsIeoTImSD5rto0UI7J6W5y3c6oWmovDkTU6aZhBWMyH8
	 FjVubEBfxoyCrx2VbWD+JnRcZ8b99P2+PFs0w+nLaHmEuxSbFd3dkz5fUrWBDVVEyiT8E
	 KpoT8VchItszWH9mFDKmAPQ2pxVB38+R5Y7HknvW6tA77XWA2UhScbcXfbgrCU0nNhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYl2utKW;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADBA606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADBA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYl2utKW
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f4f5bf835dso13738815ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420629; x=1798025429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UcF69kHu7c3wZfwkb42gqsIjEs2TDeoSkH6L81eOgR4=;
        b=zYl2utKWm1sO/KYsuEKj+0/eB0k2lrf9TJhllNwzM+BRl1FmQ8tllEik4Li0zqtfKH
         ctI+vD7vWqVoRYRvkcF++USBD8zDOYoukqdn/boc7irisKLBrQ9Eo+BHzpcEImbJgIsp
         1BlXOYC9jMYVgj+LF2Xy67JrxY/H2LGqJcg1YPG9bE8IELAT2qKgToPaxZeDsd0rhneK
         JumnLh8qR3KsizgVrTOtGGTnNLkrD8e/8XINo0zgz6RwqaEIdhN2Td4YdlBdUdIIfjHR
         emcbT8HU40dpFjrEDbNSpb9CMojdR69r3CcDpuEzVuKriw2RqrYm8ryUdm+NHD7eNLi1
         dEkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420629; x=1798025429;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UcF69kHu7c3wZfwkb42gqsIjEs2TDeoSkH6L81eOgR4=;
        b=VHpIxK3mlcZ/5Jl1GoRrVbrHWlq17cGi5ZceANb1Q36UzHO8yZvk6Uq/ZeVzQMyvLH
         F/bURm/kFCat0YxnGkygh2OLLetYjo84FD+qjXMAJpsNA4JqPJEhaxxLN1zxYOgz33+d
         /HIypseSThrjCdkbRiRFFS8GfrBWSWWf+wjmaooj1J91wQHDpOV0ZMJk58IFZp8+xbMg
         eqTS+lMpUsycNUmNrVBgukWLQ9zLPJTR+FiAKCqF/b0jG945Lc6Vl7xosZ0BZW3FSNHZ
         7embZqJy51nxzEsLQttpTnje9B61vtoDuNpSHmoCGQ9l9c2A9zxhB8o/WLfPB9pBbC7e
         jOiw==
X-Forwarded-Encrypted: i=1; AL+hErGBjY8LlyzeF8gutzHEQioE04fO+QoujvF6lclLNxsLo2an6j4IbR8iOCIWdlR3GN9e3wRowgKYKEjQiiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGewsa2ccYhTsOaLRaXeqGbSkTeleL5znJydlGcDj3CXXYXY8tb
	EOGY2M5M1PgUInQ+cKpy2f5MNK+ZJDP8nX1JnFmijPDIkhWzjZrykCdp
X-Gm-Gg: AZFdTZfkrNbzRzTrPGFgJP5204WFxW+oKyGSxfp6hBN0K7qhfLvvH6/EK1DvGQoUF2f
	oTQH+IPjQ2pjRN1SafIjTB0ZCMN27rMIOkBy71LJIvg9UY8zS4CQU6+BfmRpMwsOk2PdTRT3bjc
	VM5uow5VQmHdTBgonOQBaNeIlQ0455FOBQohnA6u0e4EvH2IcfIHVntrPnEDf5lB7bXBgrR1ay+
	6fhrcrlXRWbcYbwahgwbZ1WiY+QjBbB+xSz7Z6N6aNPLeqrF2NaAgtxRlWK+Me/dAWXUr8Cc1ps
	iDr/OPig0TheQG+JtyvzFk+VNs84IAWnG7x3/KixDqaUUNHzd6nn8fdRaVBt/HI3tN+/Rq6hQ1j
	RH5CYt0BrpiOnyaBCmShtu3d79Nau7c49W3Ye9bxALi7ZI/3zQDjvA6TM/PLPtc3u3tshq3qY8M
	m6WxLP4scQ+/J2oaMnQ7Jzhn0FpEa8ap0Xmv0Amtodc48IV6VEh1A5EjTfeY8GGZwXzC1ePWyaU
	QilDLRkxPZAWPWu3hV8Kz05u0RRQvw0JF8IJZf5cqWzrVXAtBvBxQlckCo/2hHE0K0xHjF57aua
	ox1nFAbssnz/om2MeGZyV6+tD9JaxuXwRViC7URuqW2TsiWWdhxs
X-Received: by 2002:a17:902:cf0d:b0:2f1:5992:73ee with SMTP id d9443c01a7336-2f51f2cd3c5mr19993745ad.52.1797420628459;
        Wed, 16 Dec 2026 03:30:28 -0800 (PST)
Received: from operator.. ([59.152.121.5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm41371115ad.45.2026.12.16.03.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:30:27 -0800 (PST)
From: Ashutosh Yadav <yadavxashutosh@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ashutosh Yadav <yadavxashutosh@gmail.com>
Subject: [PATCH] drm/amdgpu: Replace deprecated strcpy() with strscpy()
Date: Wed, 16 Dec 2026 16:59:22 +0530
Message-ID: <20261216112922.33846-1-yadavxashutosh@gmail.com>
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

Replace deprecated strcpy() calls used to populate ras_comm.name
across AMDGPU RAS blocks with safer 2 argument strscpy() helper.

Signed-off-by: Ashutosh Yadav <yadavxashutosh@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c   | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_hdp.c   | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c  | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.c | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_nbio.c  | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_sdma.c  | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c   | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c   | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c  | 2 +-
 9 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 225815e98098..86e799299a7e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -1223,7 +1223,7 @@ int amdgpu_gfx_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "gfx");
+	strscpy(ras->ras_block.ras_comm.name, "gfx");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__GFX;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->gfx.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hdp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_hdp.c
index 5a60d69a3e1f..3fa533d5b18c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hdp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hdp.c
@@ -39,7 +39,7 @@ int amdgpu_hdp_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "hdp");
+	strscpy(ras->ras_block.ras_comm.name, "hdp");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__HDP;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->hdp.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
index ec3833c79a01..34e4c6eb22cb 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
@@ -348,7 +348,7 @@ int amdgpu_jpeg_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "jpeg");
+	strscpy(ras->ras_block.ras_comm.name, "jpeg");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__JPEG;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__POISON;
 	adev->jpeg.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.c
index 0f6b1021fef3..9796428e44e5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.c
@@ -36,7 +36,7 @@ int amdgpu_mmhub_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "mmhub");
+	strscpy(ras->ras_block.ras_comm.name, "mmhub");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__MMHUB;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->mmhub.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nbio.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_nbio.c
index 55049a8635bd..8358f3f23be2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_nbio.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nbio.c
@@ -38,7 +38,7 @@ int amdgpu_nbio_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "pcie_bif");
+	strscpy(ras->ras_block.ras_comm.name, "pcie_bif");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__PCIE_BIF;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->nbio.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_sdma.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_sdma.c
index 87ecbd429f95..2e9f329e78a0 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_sdma.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_sdma.c
@@ -306,7 +306,7 @@ int amdgpu_sdma_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "sdma");
+	strscpy(ras->ras_block.ras_comm.name, "sdma");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__SDMA;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->sdma.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
index 31267be2bc7e..1cd0ce73dcc4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
@@ -319,7 +319,7 @@ int amdgpu_umc_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(adev->umc.ras->ras_block.ras_comm.name, "umc");
+	strscpy(adev->umc.ras->ras_block.ras_comm.name, "umc");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__UMC;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->umc.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c
index 1df2725d31e0..a3a73d1ec12e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c
@@ -1371,7 +1371,7 @@ int amdgpu_vcn_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "vcn");
+	strscpy(ras->ras_block.ras_comm.name, "vcn");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__VCN;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__POISON;
 	adev->vcn.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c
index ccd6429ad7b2..3e20a7250d96 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c
@@ -1344,7 +1344,7 @@ int amdgpu_xgmi_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "xgmi_wafl");
+	strscpy(ras->ras_block.ras_comm.name, "xgmi_wafl");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__XGMI_WAFL;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->gmc.xgmi.ras_if = &ras->ras_block.ras_comm;
-- 
2.43.0

