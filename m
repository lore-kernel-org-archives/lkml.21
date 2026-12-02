Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250985;
	b=R7/Rfyo1RHKLgR+9VDM7oelgdeOWTqUG06kOhWEfjmP7a6ZV5AGi2/UMj8b1uwKdx96Z
	 56gd799WI2veUCxalki5GqiXYg6vQX15nLl8y5U9vMrI9GjL3BlcmzeFW6X36+uJ9+Q2T
	 GsVnlukX+FvKO1MZls/aQqcyzqnjW2CGG9CxlO5NI5Ghp293dPeO+zNFwJw6z6b3dVEmw
	 lRd96pM0HiLlxiWyhO3P5YJdfzZOEtNtMj8hRYeTEkzSTOb6EufczusykOc7gMbRxy32r
	 +hcB9mAIemc+n0Xmil86K/OxF/M3recu0eFx2JOLcuoTBo0UPLSDiUwkWF3ulwb6kmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=sVP1IKqlWfIz4jFW6KHNXLOyB7ipBtB4m9dEW33nUNs=;
	b=LwYPI31iIfB41ZjwJAENNek3sYFCjUoVvDFIp9sRJYO/93+avoFk2iGrgXmp3GSJCcc3
	 M+AWD9AUrf3qHfTgvY+1tmmgiU2Ay15q6ITnTZ7rBsLvlDH+BsBhIJBjouogNf9822vPM
	 s5L/+fXZJFzgxlCU7BD5axlaVlZ4LnyftEgGVs4sPF1rLCILgh76o9LcNKBLowrW8taSt
	 PetRT7xb82JSGmIg6yJvjelK37n7h2WDLVHK6VtaovkvI5CgLYxS3qf8vc3/ockGjOd0n
	 QkXRnViJo/wlWUxYM+cYMnzpF+cLIKnfHrbxku7dou4itmBnEY89AapKnFTQsfemq9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmKrKnHa;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F57606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F57606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmKrKnHa
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4e2ec4b42so75638987b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796250984; x=1796855784; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sVP1IKqlWfIz4jFW6KHNXLOyB7ipBtB4m9dEW33nUNs=;
        b=gmKrKnHalE7h940d6G4scvV1ZodCgWcwDKdQLWY0nBdULNxIkj1ewY/gHbHblxeBmI
         QWlG4s7+LNnTKd7Z5hT52FBGlILph5czcsLBmml+FQdNr7AP3dXOmnwsRL75XZ56HHwv
         YM2FDaBSiiY7EA9AtTdxKa/Q5z2edweuODUq6BPw7cwZFCKeMTPVLkM2jUNRW9DVj+O+
         xUS1Osq4RlYr7gPwrTyknSYICBEEaYGNe6ia1r/+cGg//CI1FB4wDXeEBGJoPZbYlxDh
         qRokFWJuIsR5A8lTrnNrwqGdY1i6DQIlJfbRFs8+m9YV3kEMjIdCDwkkI5pKpt7Pq0U8
         YEEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250984; x=1796855784;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sVP1IKqlWfIz4jFW6KHNXLOyB7ipBtB4m9dEW33nUNs=;
        b=VZ2R6OJ1abnnXjimDJi7gb6plT83KcWt/052hykzc/PO1NlpyTJK6/1hMJuQTNGBfs
         D4awLF9Oxl1MQb/VYhOsbarna9d/WRDoOz6hxNtozU34DppDrmHP60WBjpIUvxX2UKx4
         KQ81T7n1AZhx6QllLYJJJVOyv0viv+ml2McYUExSPX+8ABw3IERX87JzZ9AIX+hBeMWH
         SUwm+wEf19zOTCn9EpVEE2XGzCn2C1Eo6sDKmXDD12fd2IP+Okt0SHQ3Pnw3k8OcrkdH
         TOIfSiGFMYnv5MVr2hQ87h0V6KshN+24lO+gd9QvqSzbXOieLQJzb1SpXAnLudGopgux
         onDQ==
X-Forwarded-Encrypted: i=1; AL+hErEneybaRcE6PEnKbwAWWOWiem84oFq0zcL1Bx+jEovP+J4E0z8PwvBbpLFVGnwLewnagXZBAlX3iCDJSdU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jCV+YB/Gt14VT3HEMQ8kcM8q+DOU1+gnfe9OjfqPNnqU3oyOQ
	wyJUl4vX6560jn6F6NAmByD++S5BHX0XBxhccFcRf7CqD8xGXYGfcvxp
X-Gm-Gg: AZFdTZcU4EbKodGAZwiN27GtAsl1A0p6qTrGBN2P7/f8PUsZIdU6tBMn8hyG9/rLiCS
	r0ZVL9lf0zHYWxJIgaP6bMi+awUP90Rxw1t0LwZal3vzrATo/JhH28WAmpTQMIxJzIYaYO0+skd
	gjggFFoC3jPitGe0jsK0eZvUkvvdoxOCw2mtJXFavho28NUUJhmAwkmIQ7VZpI6hWOBrLhxN286
	VgaB91MLO5j5D9rtuLyF9tkMkipWzaDsqeRCzMllFKmF4xT8idkcMxhzHPHDV2k+/UbxrNVopEv
	KdegkY8DG0uC1WFU+nF0eINkstHe8MAadMbJw1NqOYtFlV/Oj/XQgklcfcD0L7FSsW0YQA3gY9y
	/kMf9c8g71WQpcGrBSTVJeq6x8Tgl74IjB9Sh07zv25PZxSlg9SoEpvwAZYTkf01SrgpMwDITiF
	nTjyDw0681gHBP6RWM1ojpihU5ndjRm+nRcIK6cI7bv3p62X/yqEUkWxIq3c4s86QVgxUGQlZvF
	gbV2jEi1vu3ZcaKlQWR0lpzHuRIkcsDtRQfOMzBgLVPMYhPjM03Fwq5cZ/Twp8DVBhlhsH2boup
	H9huuaKvykv1mOO6biFHb/FOBItmWdH5I3vnMMqYgh+C9p3ga1SkcxfIE+BG+v63NGRfsRhT1Ty
	9TQgSeqD8YggbesPVxsO4rKD+LMSvQGY67jPLS2nsFWZHk3FKNUvrFbRnBIzqqQ/6Xc0UoD0Qs1
	plYLvRENIjxAqnNeR2Zw==
X-Received: by 2002:a05:690c:31e:b0:8b4:cd7c:fac9 with SMTP id 00721157ae682-8b5204f112fmr181020477b3.54.1796250983867;
        Wed, 02 Dec 2026 14:36:23 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52030d5c3sm165000847b3.32.2026.12.02.14.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:36:22 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:12 -0500
Subject: [PATCH 06/14] drm/amdgpu/gfx10-12: dump CP_STAT and the IB2 state
 of each gfx queue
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
Message-Id: <20261202-amdgpu-devcoredump-v1-6-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4736; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=MZuVifbboKvZG2smceu/eaw6CyZzsv8ICxQbpBhknuI=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kY09eQaGly4cWHpZyFJ0U5Zl2/Od7LlVhzYUrKqw
 vmCp/Xjjo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLnmyjOG/1nzXF2fbf
 l60tBtydYFbm+2Z/jWcb2P/7Gp/M4GG76b0X8ZGd6svOv8rMWyUaE97iFbvnmj9lnj1Y3577P9U
 ideebV5Ow8A
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Add CP_STAT to the GC IP dump, for which CP blocks are busy when the
hang is detected.

How far the CP has fetched into an IB is already in the dump, as
CP_IB1_CMD_BUFSZ minus CP_IB1_BUFSZ (and the same for IB2), but the per
gfx queue lists on gfx11 and gfx12 only have the IB1 state. Add the IB2
base and sizes there too, so the fetch point can be found for IB2 as
well. GC 12.1 has no gfx queues, so it only gets CP_STAT.

CP_IB1_OFFSET and CP_IB2_OFFSET are not added: on gfx1151 they read 0
even when the CP is part way through the IB, so they are not the fetch
point.

Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c | 1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 5 +++++
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 5 +++++
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 1 +
 4 files changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
index b28dd5eaf1bb..61accb360589 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
@@ -320,6 +320,7 @@ static const struct amdgpu_hwip_reg_entry gc_reg_list_10_1[] = {
 	SOC15_REG_ENTRY_STR(GC, 0, mmCP_IB2_BASE_LO),
 	SOC15_REG_ENTRY_STR(GC, 0, mmCP_IB2_BASE_HI),
 	SOC15_REG_ENTRY_STR(GC, 0, mmCP_IB2_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, mmCP_STAT),
 	SOC15_REG_ENTRY_STR(GC, 0, mmCPF_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, mmCPC_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, mmCPG_UTCL1_STATUS),
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 570f0f3a2ea5..76b80f243dd2 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -192,6 +192,7 @@ static const struct amdgpu_hwip_reg_entry gc_reg_list_11_0[] = {
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_LO),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_HI),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_STAT),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPF_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPC_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPG_UTCL1_STATUS),
@@ -313,6 +314,10 @@ static const struct amdgpu_hwip_reg_entry gc_gfx_queue_reg_list_11[] = {
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB1_BASE_HI),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB1_CMD_BUFSZ),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB1_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_LO),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_HI),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_CMD_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BUFSZ),
 	/* cp header registers */
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_PFP_HEADER_DUMP),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_PFP_HEADER_DUMP),
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index 09a27c3f6921..b31b1778b918 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -113,6 +113,7 @@ static const struct amdgpu_hwip_reg_entry gc_reg_list_12_0[] = {
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_LO),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_HI),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_STAT),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPF_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPC_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPG_UTCL1_STATUS),
@@ -231,6 +232,10 @@ static const struct amdgpu_hwip_reg_entry gc_gfx_queue_reg_list_12[] = {
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB1_BASE_HI),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB1_CMD_BUFSZ),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB1_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_LO),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_HI),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_CMD_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BUFSZ),
 	/* cp header registers */
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_PFP_HEADER_DUMP),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_PFP_HEADER_DUMP),
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index c5d9d0dea4da..284258e56de4 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -104,6 +104,7 @@ static const struct amdgpu_hwip_reg_entry gc_reg_list_12_1[] = {
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_LO),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BASE_HI),
 	SOC15_REG_ENTRY_STR(GC, 0, regCP_IB2_BUFSZ),
+	SOC15_REG_ENTRY_STR(GC, 0, regCP_STAT),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPF_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPC_UTCL1_STATUS),
 	SOC15_REG_ENTRY_STR(GC, 0, regCPG_UTCL1_STATUS),

-- 
2.56.1

