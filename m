Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458843;
	b=lTuLk9DC0AP8WDEevNAnVq77epiJNGQbKdf8w8aBzPj+l0utcH4HRsTN+9ywX9zcwwe9
	 3roPPLmcLwq66enMpLOYu7yr1ZZJsyaBdoUth4175HdqPYuIaIs+E5tg8MtaF1u5EPyeE
	 aiZGcKomgO6Y+WU+6n1YFnswEnMbK0OrwqdzLYTBJmdxbil+KCklDjoFL3ztAzQGpua/X
	 jLQgE5fRwRbaMO5Skd4iOtJ7gxT95yj/ClOgcxu2tAuGGKtlAaKtU54gx6QYQlAEsabaB
	 62GPCUop5Z3sipKcvEeiI4zdNPSNpC4uVfyqM8PMHA7VX0XROKcJss0OC+PQgOXFx3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
	b=E5eeD8FbC8jS/S0xVWm4O/U9jqQICitzR+t49/8z7FVCJFgkbNc4kv8iz6lNY//rZnv9
	 JJuu3SfNBX4jjiLOiAZyd/CavuwInLlH0MaNQ/mMR60LWd0dowsdazqi6Y7keBN4ZCWOn
	 H1ERHmL3k37AS0x960cFm1tmSVCaQkQYBe2mQtJMHQJVOSyPP25Jf3QvmSdaQ75yi5mgW
	 bHOHPBnb0o7Lnt2CTr6k6tGqfVihgNvrX0FdKNn7npnNgRtKwaZebFOevQGKEnc52A+AS
	 MoG/prC+zOW5tQ76kKJk5D2sRekK1DA+YB8AJhJVb7fes7Rbuwb4K+7ABCwqbrHGDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXSHQ7AA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWyfz5Vc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA96060A263A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA96060A263A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXSHQ7AA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWyfz5Vc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6id32540305
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=G+/VT3sM5Fw
	8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=; b=CXSHQ7AA5KG4ssNIYBQ9Jssb0cE
	ronjSJwpfjdwcJjbLerz4sZWYH7kTkNuSFuUNf0Tm2DM8028AkwKo5C7tam7VWeH
	Vrltk0E+GaDUGRqzKyPK40SyenHU0eukUmAIoQpyWUBDUx4eGseOXsLJP2teVL87
	3q3NEDCPI4hy/CF/g6K5dooFxAvzz5V8J6bCULh7K4aYFQLzs0WOeQ33URBh+NcK
	ocFXHz1onSkTFJ9virhtnSd9f2swOVEa3xdbo77MpwigNkSsQUtJ7Krw3JhnQjU/
	vW4WuO9YNOS+7ot0VgY8X5XbVgf1m7gw+MUsTDhWnUPGlaPTki+O4qEMEvg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h1y2x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:21 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f3fd180b58so1343735ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458841; x=1798063641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
        b=JWyfz5Vc36rJk6V7IyM3Wo6s14DBcNgTS2nsh7iuKzCqmunVfl/qdUuB+N6d0dvZxw
         kkgLfSAqT9i+4ym/zI0/0RNE7SOgdHXdgKfSufcS6ZcYvFBbW2zkH0Jk6TLlE+5uKxrU
         0VUvRh8le8bdvgMiNWiQ8dZVSNGHZqCEhpBJ59rA7cQGN4/FFrOqKY+XaoqTgqN0kP2q
         8s+D4AYRSwYvqh3XZdQr7ElaB4ryr15DPAkgejNMRFtTrgj6t0fD+eGwzKQWo+glYxpl
         fLsf2YqwD0a+65/BETJhl5C1VGiVUVdUzC0YTJgOMB4T7UtnKH3xUNbVyBEBOYU4u2eR
         4XSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458841; x=1798063641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
        b=xKrPgS1cl5h4KgbBD0KPsawlk/jteJCdqXfuPaaBqYJY0R7m+jXs2NHmkkf91jDxQB
         zk2XSTrPRYzwTdWrgJFFL3h9nYMMdKvf27RcFUi2N1vROhQy63BQ5WO/0iKEEHeORr4D
         3e4CrZiaOwXoQgzWAnnEm/uF/iBdS5lHi7gxzLnLym+74KDBS0qRhSj2apFAM3IaVCC4
         xkufAE7lXd07vmIdAY1clhE6nwnTm5kj4gE1G94dicdRhVPoCH6MDg1IXpsZjvdlgPHH
         o8GTt9JfDThgi76ukuOQDroX9HqycuxyXoutugmJ3IeCK4WsupocQ/XXsfH+YP6MkgZR
         hm6w==
X-Forwarded-Encrypted: i=1; AL+hErH+uZgcaI8svZkiBsArC+DUfnO6pG9GvTriVq9CYSjWdjEYZ+2sm0cwUxkfqZk9XDpBlo5FeMovbWOhR+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh/wYyrbcq/cEkJ7HmeAUpP0A5nvEMLvWNicFsgpbe5IYNSP0s
	tVEUAw6bRwc+m18ZwqUo7DOBf8gVVzIcW1pB2LH5DGoBOTqNFCRmy4QADm/JodMV9GhK2GHD/0J
	1MIfrnSTCfO4KtaO66w3I/N1HtEK9Mx2IOSy2SkrnPsgWy5Gm/J2sJu5wPDTj1aq2FO4=
X-Gm-Gg: AZFdTZfWP/7B7ms/rZfH+CU+1XkZvGTYvQgFWX8uEWZyNCOEarKZdq74kDlRL5m7c6A
	DhkZmd6ULM/A2bPIwFVy5Ei/xDSSZpqYTofYN/xWrUFG02ilWnaxhQ83hge8cuk2ptPMkszqdBC
	cJ8XSnpt+ifotTiepPEjNRLgJkHLUMu2dt07ccIuRY30M1L03wWoFMtcn/jVjg++9Gm/bQrfPmE
	zFOvI6sdKa3ikLbLY69jkax8TFRG5l/PSqZAw9tcNcK2DYcQ3B/N7yGBysKPHA/nFQfFXjkczsM
	UoUJQtzFWRJPH4Ip7G688Q4AQEW+fldTBidwcJ1H3zQ1zj4csIYU3U81KbDLiOZVuO+WP7Kqvsj
	GcFJjrsZNgdiJYhHoTlPmcK/GDEBAKRYrQE8U4Wkv48KA8Lf54lQ27KZRDHGNx417QGZ/nhLzVV
	2tU4KIN9BIhvjGUzdOMV/igs1WCwUGN9ZsN71RI28+l3ji30k4K8PFHbU5W3gPKsUF7ZfpKVk=
X-Received: by 2002:a17:903:1905:b0:2f4:98f6:1e69 with SMTP id d9443c01a7336-2f521263cdcmr38070475ad.37.1797458841292;
        Wed, 16 Dec 2026 14:07:21 -0800 (PST)
X-Received: by 2002:a17:903:1905:b0:2f4:98f6:1e69 with SMTP id d9443c01a7336-2f521263cdcmr38070175ad.37.1797458840801;
        Wed, 16 Dec 2026 14:07:20 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm18909555ad.25.2026.12.16.14.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:20 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 4/7] drm/client: Use cleanup helpers
Date: Wed, 16 Dec 2026 14:06:54 -0800
Message-ID: <20261216220702.836602-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX4qOfNyO9CoPW
 WVOV61Ehy4LWCoqKL/KiVm7mmkUGP4gvbIPB6q1EI0/y2mnh9UdnwnmPHnxHQN1Ov96wvk1eDiV
 J2QDfwrsjhhFLjIB2hP67TZsun1vAANulGENio4YTLdR6OXpQx3w82nFSRDFKu4vMfG669BL/1J
 YO5dqbAAa6PdM8cR+MYJrAy9Uevo5Ajscqayg032s40xQHPBIRslEep12cUz10Rn8wJeWQ3j4x+
 Ec9z2VAx+6SRY+aO+/wkZrTB81nxHltYnOoezwuZabwPSq9VGb+K4stgR2lvkkw55wgndE3SxLc
 R5pahYCHJzkV6czO/VeszXNUCFsRpbmsPXqCxg5h3ccGAam5LMy1n78t7h46HPnE0asWkjK+wJM
 DtF2tqlTgZLB0DjLlgkw8QzWja3u89BiIutDV820bwlmo8Xur70sumF/DZcnWpYVzyQKeI6rbz6
 OtQTiHANlGDSYrh20pw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX9p8QMWHzapyg
 QJc472CxQQo5Z242PHxstECzSfyB2IuJgbqiqggeVKJxp0FvbMSxr1VGNyzGJBQ90FiWcGvsOeE
 CNA9dzjr9l7HzodDJ+uDxm2IagzBq/4=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b230b9a cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=lSCLCdfv0xeo2TrFV9QA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: 6aHOFKX6HUCIDP9jThsm8PntG45rQFGK
X-Proofpoint-GUID: 6aHOFKX6HUCIDP9jThsm8PntG45rQFGK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

Use cleanup helpers to simplify the error paths in
drm_client_buffer_create()

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_client.c | 31 ++++++++++---------------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/drm_client.c b/drivers/gpu/drm/drm_client.c
index 46c465bce98c..8309de0b5182 100644
--- a/drivers/gpu/drm/drm_client.c
+++ b/drivers/gpu/drm/drm_client.c
@@ -220,31 +220,28 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 		},
 	};
 	struct drm_device *dev = client->dev;
-	struct drm_client_buffer *buffer;
-	struct drm_gem_object *obj;
 	struct drm_framebuffer *fb;
 	int ret;
 
-	buffer = kzalloc_obj(*buffer);
+	struct drm_client_buffer *buffer __free(kfree) = kzalloc_obj(*buffer);
 	if (!buffer)
 		return ERR_PTR(-ENOMEM);
 
 	buffer->client = client;
 
-	obj = drm_gem_object_lookup(client->file, handle);
-	if (!obj)  {
-		ret = -ENOENT;
-		goto err_delete;
-	}
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		 drm_gem_object_lookup(client->file, handle);
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
 	ret = drm_mode_addfb2(dev, &fb_req, client->file);
 	if (ret)
-		goto err_drm_gem_object_put;
+		return ERR_PTR(ret);
 
 	fb = drm_framebuffer_lookup(dev, client->file, fb_req.fb_id);
 	if (drm_WARN_ON(dev, !fb)) {
-		ret = -ENOENT;
-		goto err_drm_mode_rmfb;
+		drm_mode_rmfb(dev, fb_req.fb_id, client->file);
+		return ERR_PTR(-ENOENT);
 	}
 
 	/* drop the reference we picked up in framebuffer lookup */
@@ -252,18 +249,10 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 
 	strscpy(fb->comm, client->name, TASK_COMM_LEN);
 
-	buffer->gem = obj;
+	buffer->gem = no_free_ptr(obj);
 	buffer->fb = fb;
 
-	return buffer;
-
-err_drm_mode_rmfb:
-	drm_mode_rmfb(dev, fb_req.fb_id, client->file);
-err_drm_gem_object_put:
-	drm_gem_object_put(obj);
-err_delete:
-	kfree(buffer);
-	return ERR_PTR(ret);
+	return no_free_ptr(buffer);
 }
 EXPORT_SYMBOL(drm_client_buffer_create);
 
-- 
2.56.1

