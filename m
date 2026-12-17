Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530410;
	b=XTYNUDSZmn1b/7523wWoYgWrhikRPRpH1BtiE4iqqv+PkPjeN46l06RchwAexdkDOInx
	 MOccOCeO7nGN9X1CS27TsUVP1jskqz32TTlqzSW3moSReEVFL+1PhOSrSzI1iGPUXfxGR
	 qHRpG0cYa8O65B6qsKcD6ub08yDUuge38/TEdcftDBrS7w3qdJ62a27WOg92p0sUG5rKX
	 7ux8ySZVnbzn9WwcyMCCWXpILhUrZEaIx05LWW0RzhX2krZX7uWJtRtJikfbIGmVKMf0V
	 JwwV2nazhuYTrFbq2WbsK0IzIrJRIPJ2V8xFVGPYrpspzZskBw4YNm0vlgGtfzzan/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
	b=KsL0d+V/IRga/ZPVGByoy/hiMAg4TbGcsUySZ8sG2W5gdMCMgoFMR4uGzHJvZAiHOtlM
	 8AwRzWq7BgtOWoQ816rVUygSmUQdWtzSpqxXwlkjcqzb28XkQZDfZ7lssn0jR+Qgw0uib
	 2xWtHk6sK+2DVcmpW5jRP5R50CpErtTOSVIvxMWBYSgcUFFJH2hTQV3a37+FuYu81Fl6m
	 3zalmDCXKAnQkVPHrmocS4LNIDO/8xeDwvFXX0c1JC6Uu8D7slNDi2wNApa+Xhaqj7dj7
	 ZkKnBf1e6Z84lVC3CsoIjlqhLJBWS7P0sxYSEo5WyN066IvCdnPL6BezkG80klpK0EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QvF5Ds1a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CMinDVL7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE3C606A68F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE3C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QvF5Ds1a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CMinDVL7
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHHMEDL1264198
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=G+/VT3sM5Fw
	8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=; b=QvF5Ds1aD2FKRz+1996pCKfmS+4
	W8MT0eQJ1etXOB2UHUhHFz4DNS9WTg4rzrUTEC/O2hklr6x/rIw5gtIajsecrNlM
	1tDCqwblK57+RxOl90lNkP+/u5ZooarcUarCtjMZy88yBPNPGQuEer4cB2mQ7KAO
	XzWM9XBemBp8ixz2rW5Wh5EG9P9Cw4dV+pw7pC8fhwisDMaCmYpOfDCiap9Ureyb
	24bZ463zB/85b9f0yzJVh0Fi/xHFLv0c5JNk01lJCHku1gTd021ZiKbTT/J9QsR8
	/vTNylczwpZfY9wqBQupE+/B+o8NlUxR57N+jMxMy9fTtx0cG+ixqPGrZ2g==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3104pq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:08 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso737467b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530407; x=1798135207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
        b=CMinDVL7WqVlmJqITs6wgNSUOdPF68kzhw5KwCZkl0hhI+DVONMh6ng06s7hdqBa79
         Ti/mObcf5waEHk1/xqrTQRUpaiA40MxRfzdUXONItYdwxGSKyHM89y+K3IQ9y/Ly3b6p
         ed9Ax5YjzW7KaZXDSCbPmDs91pgSmGNx5cQKnNGg42aKMhhMm1IYS18VhAheFDo5dLbZ
         bHa0SaUDpSM7Qhv78aZrqJ9MFxIYi+36gq443O2D9WhrqbH2f7qu1wPaoGDWd9TLkmTA
         1qOlb9uSfXlLp9c064E4Pu0irI2zbE5F0Jm6qJ3S29U27/xyBJpDfl8fYHGIdNN4AcCG
         qo+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530407; x=1798135207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
        b=UbtKREzrXgxaJalT6B3Rxy9o2l/HnpR9m2qmSZ2LFOCFf42C2/Xx/ZUyL7AJj+NpnX
         dLQyG3J/u1/FfqbcZWR+OZC673HD3I0+Seq4cbXGODiIO+jQYjFG66GWZvO7TbfFxdeD
         05Up9vcefND2ekjrO91S3M2C7S5kXWlXEa/rgqdQMlT2P3SC861L0vx+69gyosnP0EPs
         Q4xfQuY8KeZFBR4ksbx0wISPn1ydW7jYzrOQhZpXWygb3Fg1bqjQinT0y243wBhR/5IC
         jk2KwpvJofM+Z0PomWjw5p0ij2mUtWNC9VqrsW0xiMmgmu79RuvO1CGo9gVl9Mfx+IN7
         HkbA==
X-Forwarded-Encrypted: i=1; AL+hErE2g/mhwzcP2M/hYndpC9Gxt3osBaJb4pNhwhymcMTw3OY3I7BGyJFsgHBElZv8BG6C4YIat0J3X57ek8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbGR5u54iAHDa8DQgEnrzrWJI/Pxcwl3fOlrDxF5y+KNXMhWZx
	wXrN7+FlUME6rtziNw0xn+l9iHi8/QgfWfRm85cE2QBYgJuIFoY0DtOjSC5FInn6NOBoumDuucp
	UlTMJ4XxRcvDrluhH/skpAf0FEuD5TgF+ZLtW4NvkSHszp0BFoBHhyTqgupURVL5BFkk=
X-Gm-Gg: AZFdTZfBA578czlDscwbh8F8gw8Bl1p1XLGquJEwq3Z3QHei3ylGfz1ixnWVLLjSPOc
	T1KUYONXJyfPI26lqlGhQY1qYT/+dWosLKl+BGUyKxgZWLjXgPQIiBwJXxvJMzXzQWBo8rvmmZU
	u2QrwG9FvSnfuz7JwYlum+fLhDNn1AQ+J4LBQNSpeie49px+RD3cqTcc60ASMHP/IQrNm/F+NTY
	YgDMKrlUrVVlidgfi3Di2ZZqSSJY+qPUYnoa42FQTJqgH45LKeMTuk9Qcyja30CzK7Z5IXz9gqt
	imTctTxA6NXXTHY5Z49YYLTyKIkQvcRBz2hPAcSlUXa77DWMpXyd7Mvy9yWyrL0tsi1ylB8h8ON
	lId6lv7HB80q3VzXmkkonJGIMeZDN+Fpm9gUN7swBg6oQO1Ljfx8LRPR/f3P5AMW8YQVdN6bcy6
	T3D2MPv4br4309N3ZFM9ugo79ZP7h9ZZVG6dNTVWhEb3rN1eo0E5S9EiJgA6VCVJiFO3xF6pa2
X-Received: by 2002:a17:90b:3b8a:b0:3b3:be94:8ddc with SMTP id 98e67ed59e1d1-3b96fe5ea41mr2300775a91.12.1797530406858;
        Thu, 17 Dec 2026 10:00:06 -0800 (PST)
X-Received: by 2002:a17:90b:3b8a:b0:3b3:be94:8ddc with SMTP id 98e67ed59e1d1-3b96fe5ea41mr2300721a91.12.1797530406157;
        Thu, 17 Dec 2026 10:00:06 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm8691149b3a.34.2026.12.17.10.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:05 -0800 (PST)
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
Subject: [PATCH v6 4/7] drm/client: Use cleanup helpers
Date: Thu, 17 Dec 2026 09:59:50 -0800
Message-ID: <20261217175957.31567-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX4hWpZWPGFJ1U
 AqwcHKaWGd8O9y+4Eo+GIGLSlb4sdLl+m0O3cX4M0ja1w707+o0eZW6LTN2mLyPcHUE/g0VX7oE
 OBtRYqxHHHU4h8A2Rc85QJtEwiP//x0=
X-Proofpoint-GUID: kdjFHMeNTBICHzqOVPjPGByJ9hxMOzb6
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b242328 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=lSCLCdfv0xeo2TrFV9QA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX/gal1UG+8e1C
 SZWkeDXPRVzVRvrUNIk/fMO/QjJkikEDQMnz6wpc3qUQzgru/GNzGXyOrRcdKFt5VUAGiU60oPA
 HHbGJxzmUfu+eEsAzKqBSrOk/n4KcidGxGKPGJEmqnonRzew9N4xvdEDc71Ji1gnfiBJCE63/bb
 m03r2bc5MT7FKdT59IleSE2Y1qnXpehRm8Kh+4j3pdQ5mUMXkG3STZaYsHveMytubREWggXFQKJ
 EOKbFjJHia4G0ffITCjoYpk7tBY9wurImLu1at4JuIdxQOtM6HCGylSzKt8wPX2LxeLnrlymCN7
 LjHwsoU8C5PlZiu+lsgy0UxTe3BuQJYwjXgytyxJFZ/ovCvMUAV+HSPxe6Swd1xlz77EbT63WQp
 j+xAmL+D2TbtIbOJbXegYeI8QrbhW+u+mwbnvP4H8qWevT+pXgcH4tPzYwtZ+nc8RG/w5l3Bizb
 /g6VWOTuUScU0E3AfcA==
X-Proofpoint-ORIG-GUID: kdjFHMeNTBICHzqOVPjPGByJ9hxMOzb6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071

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

