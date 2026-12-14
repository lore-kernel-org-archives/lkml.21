Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258243;
	b=z+Nw1+Kqi0OcXtVDXPd9D/cAFp4/SveAxjIJr0KiXBel+N2gvWm3n0EyXOOh+QEDtjJp
	 +wSnbSds/iHTdYYhKI+TJCmUHzMGjy3KI2bifpqSoPfkZ8LaK/jtKriaOvczA5cs1KuxJ
	 Bs/Z7nQzfxK9aLubEg+47x1Z9lBfsuo+3rESjK4MWgAfiPnd6MB0GTL4ZEFF74rO/WN7P
	 vlyKFlmhqR5hprtufotGjZpsUCY3JpF1Nws8COEw/Oyv0Cv9xuRe0SRUD674L1QOk2tUL
	 73IrFrOhnluf+A0UnDo+fu3EPXRADy5mIn+8kOYXipG93EXCNMZMnYa+hjpf+UAMXYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WOufqQOCYcCztxT+lVxdizividyOVJe9iJL0rvWHNRY=;
	b=D5N1HcOpfLaz8j4VxIC37nqjekARGCOxOmZVw2Yh9cJu1vsDmjaXIM4H9sJVaPy0e01e
	 KuxmHQit+BHAiJwFBMNoTWvAAY6bicEqd50ow4gDxAUHR19dLhKXtOlAPrf6L2i1vXWTM
	 rATHCNc9sHi70WqOOFuWmUeQIzGdCLhiow7PZv9RS9i1tZ++u9icjs3wPL2hjQL1y1oZG
	 5zSOM2Mg/ataxiF37ZTBkjhxsgn6SG62HOHpnCPborW0lrEK5XJ+yhfYuVb7Puu2wwEfl
	 eiAf7ayEI+uEZYhuzGII4stF7pa8paYert5trLNuaNtuW+2TW/aotiURQ4DQghXZ3pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXZjIQ0z;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E940606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E940606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXZjIQ0z
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d6981c67so23379217b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258242; x=1797863042; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WOufqQOCYcCztxT+lVxdizividyOVJe9iJL0rvWHNRY=;
        b=uXZjIQ0z5EMIcQ2xa5T7Jzz8huDBnWfCOqXKUS2fnZc9Nkzejv20JmWU4tSBfBockR
         h2OM4GOANX3/+Xfr1MR+BK0EwsEHx3+cYlV8ZQ6sKkpDbCAwwYfkNXB2ICqlz24hNT7y
         kowjukCHVftI4IBnIVO52njqnIBgi2QFwAQuTC95W+3T10sxm9ac/Sf9tLaoBnqkMNPi
         8tUqLr/vlKCGgGgNQdP4x8476hWDm/IpjMBSzE4gyFvtj+dExUvjxl1d/nTCg+EtRZbV
         LjPABTdob/BZ5teBjbw9cAlkmWYqWeUZsSzPxB4hHuRy1+brD0tiwK77gBhZjc8wOEVb
         dHDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258242; x=1797863042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WOufqQOCYcCztxT+lVxdizividyOVJe9iJL0rvWHNRY=;
        b=R7q3yyUC/75+bhtWQpP3O1v+f531IMAYlDe9xhlHmTtNTBZOyOXZjwBinJMw0tnfnq
         wRh2RfjH2lDBZag1/2PM8Z9eHM/eVd+OYfQQPUDV0BA5n2cSAvyjBTnVP93HSSdzMMCb
         11Y07FTXy7axdinJnaumbu5dsOw0mb/v7TaYNobJTvIE2SR2xg4U8FX3QCRkTAnngOVj
         kIiwUwq3Nx67XoWsI89Tw/AyUn9HWyJD84ot7fmq+E5eEo+HiJhvrujvC9sDLtwxYOpk
         9x4iWaKoMLmNsqa4TX6ZOCcFO6NZbn/dxfuEeVLPyYWAZOuHz5vqmkTpBVtvk0//t2ku
         Zfow==
X-Forwarded-Encrypted: i=1; AL+hErHg/SJJ3EIHacOF2YDBc+vcZsx1qLyNN7c5tUordfo/6FwAFV6H+RS2kKf2kPo0CIIODifMH1wnrREg5dM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHZ4hQpdFQKLqxsPfT43OlbISkisdklqAjnFW0gre3V5eEQVQI
	i2+2NLpe65qc7Es7v2eLqwJeJYn6BeQDUbbEPktsmCh10XCMj7BVgLoNuQGbfnd0tTo=
X-Gm-Gg: AZFdTZfGM4sDSqfvyJY07wQ0yz+djqJ8VT8XQ9NLcPiRiZbDGazqpC7M7wZmA6N7PQR
	TH+FtUnYM+054WFYVdLCfIeLAoDjcHrBgm+TEsaOlcyWcEpAJsqM2ncId94xofamoCNwrPzbYkF
	O7wtTagZJVYBoFE6o7+B2apgxFpM5VFBZGMposa4Slku1ED5vAgemgxRvz5luvKm3D4kEv6VViA
	8VaBfMrxm7X9ZQN1decn6+UbesgoibVBTtd4eqTDIQl0MzC30N+It83d6ojd5VuYq50WcPT4/hZ
	+0TAhmcQUHyPjSbaN0AmoFNkQKrjxHH8p7P3Fqyo92cgpqMcrtIHcpGFGEUch3LVrE7K/6Pznls
	yugnVd/BKe+K46D3WhUmlR6i0VhiRT4GUUJs7Ig/eNFBEiD6HdqDBgXDZJAqU9O8tls9xuQA7Tl
	t3x7xDyAi/Xz2TR8ePC4VB8eLiJr0Cf//KSIqsP1XJMVNkUS9rHiS4Vcm/+Z8heV+7dCDjfsxnl
	KCxHWtQRJdaR8eZBXhICnjAlgg1nnvgGRnZmq3RfEYIlTXZPsx1ZO71vCzm9p4hAVYCl8Kqmw9C
	ANocSszrxdS/LCOWVf/RiiA2ZMomWXModGrutCWE9GV9ZIMzzYVo2B/V5lW0eZajri1WcxHSEHw
	GYT6tLq/8JNn6wBNtdG1C9gW/qKEMbWDhhK0YOBkIBA==
X-Received: by 2002:a05:690e:169d:b0:67e:ce4b:3385 with SMTP id 956f58d0204a3-68064549e8emr2949817d50.47.1797258242065;
        Mon, 14 Dec 2026 06:24:02 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069545443sm3035656d50.3.2026.12.14.06.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:24:01 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 09:23:58 -0500
Subject: [PATCH v3 2/2] drm/amdgpu: don't unmap legacy queues through MES
 during reset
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
Message-Id: <20261214-amdgpu-devcoredump-fixes-v3-2-27bdb51dc5af@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jack Xiao <Jack.Xiao@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3524; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=tOXdGCU6pIALZgvu8WvArKoQX+l+p9O/mHwZpq6W1gE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLlf//5Krcypn3q9WIG+Tc7nGTMvlzKT3p/ODIiVNUgY
 7eOPE9Zx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFzD8obhn82J6Xd2m+
 7Ru7bj4NFqpmPZE+YV3br5kHOHa3Pn/6jInmeMDJ/m7Gp9qaQ5y5ih7lO42dH/6YIuKxavTxS4Z
 DtXYInCEkYA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") added a
MES branch to amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq()
that unmaps the legacy queues through MES and returns before the KIQ
path, bypassing its check that skips the unmap after a job hang. That
check later became amdgpu_in_reset(), in commit 7b1ebbe856fc
("drm/amdgpu: Avoid kcq disable during reset") for
amdgpu_gfx_disable_kcq() and in commit 11815bb0e309 ("drm/amdgpu:
partially revert "reduce reset time"") for amdgpu_gfx_disable_kgq(),
since the reset tears down and rebuilds the queues anyway. The MES
branch never got a check at all.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, so recovery stalls for that long per queue for
nothing.

Skip the MES unmap during reset as well, matching the KIQ path.

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps a gfx ring for a
moment to set up the clear state, then unmaps it again so that its HQD
is free for user queues. That runs after a reset too, when MES is back
up, and has to happen then as well, so do it through MES directly.

Fixes: f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c |  8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 12 +++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index c5a2dcff5058..0e9456b57577 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -586,6 +586,10 @@ int amdgpu_gfx_disable_kcq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		for (i = 0; i < adev->gfx.num_compute_rings; i++) {
 			j = i + xcc_id * adev->gfx.num_compute_rings;
 			amdgpu_mes_unmap_legacy_queue(adev,
@@ -636,6 +640,10 @@ int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		if (amdgpu_gfx_is_master_xcc(adev, xcc_id)) {
 			for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 				j = i + xcc_id * adev->gfx.num_gfx_rings;
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 570f0f3a2ea5..09a0cd8f7254 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4661,7 +4661,17 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
 			if (r)
 				return r;
 		}
-		amdgpu_gfx_disable_kgq(adev, 0);
+		/*
+		 * amdgpu_gfx_disable_kgq() skips the MES unmap during a reset,
+		 * but this also runs after the reset, when MES is back up, and
+		 * the HQD belongs to the user queues.
+		 */
+		if (adev->enable_mes)
+			amdgpu_mes_unmap_legacy_queue(adev,
+						      &adev->gfx.gfx_ring[0],
+						      PREEMPT_QUEUES, 0, 0, 0);
+		else
+			amdgpu_gfx_disable_kgq(adev, 0);
 	} else {
 		for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 			ring = &adev->gfx.gfx_ring[i];

-- 
2.56.1

