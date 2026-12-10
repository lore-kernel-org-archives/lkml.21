Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946159;
	b=xMKlGYpxhb/c+NrFIa4cZbBH94+xUJcfa7alxxMVaFclRHUruSIKv89CWie5NnI9WxI1
	 CxmDgNOw4c4qLIZ3ZCZP6m8kyyOyiSBK7xbZhDy1lw3Xmw0rMFCYh9kKADRWvsNQokgyu
	 AHXxngaHJoyL/wV+8owxbumf6bz9Yvxl7U1TNhHZQPmH+xAZ87bI58ZZtZRWPdID5B/F5
	 5ALSsBV0LkCT8159/nzExjJvT7N95GV7dxUUSz/TZBfnJuQ8ZPhnj7Ulj8aGJRta3+sTr
	 YSCrgJZyNYCfgWlxxK95+HFOSmnn0zJQYpS/2Etipw34zXs+ukuQPIkX+YDxBsdGhSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+CWInvRHDFbJILsGwwDcUZJTuEu6K5wDCkNf40LmXiE=;
	b=VuZZcCHC1IiSzmMgP3o/xh4i6oYkLehU7vrtMCTTMjqcDvMHHB8zG5y7JQzVfAMM09XK
	 M6pibbKuUyVChuXkkns3SVB6hSO8AmlaSWFeXSASvD8fKqSIdpyArowdHMzZHtfs5a8r2
	 dGOAtyxK7jzFOe7gPPoktvH+GyVxcne4Ry7W2oTsrFcddYXr1fUhITRyUCjkk26O6kMQ7
	 KbONPI4OD+BpYFf66ypXC+ipefvR5psN1Df4WN1mKgFnRxAyKwkAzWtunz3bdFAL23R5w
	 Yn6I0k0vvBd7wng4lKeIhIBuG5Ls90BeovCsIsMjjOXqY+NMcrA6VfSZSwauQJO1ORQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K5rVWsSr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kp3YbB3L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AB4606A69C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16AB4606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K5rVWsSr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kp3YbB3L
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAJk7TH1778243
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+CWInvRHDFb
	JILsGwwDcUZJTuEu6K5wDCkNf40LmXiE=; b=K5rVWsSrJ+eTrxKADLUgGGoms/O
	9J1US10C1wZytiaEaeUcM6rwibisGrjFXOIVNPnWjPeWHT7b+jmPW8qFP1wNX3HN
	9umR+X6csiLPOBerFyg6fK9cgHLYxGg71TgUgF56icE2eAMa4MbAnLz7pvjLZd48
	swu3MBsvdZaE0x588KTL8ui4uSqhszRv9QOPt+Fm00wcYSptSaGnXXXG0JZ3woPO
	PKLKuteXKH97gIR8EPSR0Vvj+pucmhwwjfNuKspgTVfwRfu1iclbhZAj1FfpChhY
	TQ7shR2sLGQBRbfdeygnryQkftAt9t7mhcMiNkL1VVe4hXTO0CP17qdHCAg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd8ssg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:38 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso249199a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946157; x=1797550957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+CWInvRHDFbJILsGwwDcUZJTuEu6K5wDCkNf40LmXiE=;
        b=kp3YbB3LM+VUOKEZieFkCYODeeHHzHUMFkNieV3NHlXTKdoAerHdE4ecJ44TRzPeZU
         PhfANv5wczHcH6dg/L76cgCrKDmVSqbo/Mdyo1xQazQsuDlKR4IS1RB/1SQrCIMCs1sO
         AIoetOKUhkvFdjBoxC1U6DR+hVvVmUxMJa7I0DMhh/gRyq6+zxglGkTvft4hFrwUfIfD
         fL/tAF31C3JjAWTXBKplXgqkP2BY4GvxEFd2OAxza9+dTo/YeiKwtXy7xhNcp1teTy/G
         wE5mEwY6FaFBLCGJHsVBDfAA6TEmOzcNg7XB6tYS52nNzaR6iRkEBl3gm4817WNAC5/4
         8/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946157; x=1797550957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+CWInvRHDFbJILsGwwDcUZJTuEu6K5wDCkNf40LmXiE=;
        b=s5ieJA30hMPT8wxB8jg+XvPQg6cYkDajVS+wBZTY6nySPUafGAEH8RJYLThdAnDKpw
         pLVHzp0v4x8tyCdxP9iABm9nHuY6DkIDdXIk7J7iOSC1VPl+RU0zj0zDTE2iQcGfk8Jf
         UQMo+j6BpoXa2gsW6HSK+mje0/3jIND/sONFETv0hht7CrIhSUgGRKurT4SXS1ZfQVqQ
         Q0UP7MBLxbx0xtiwBEqbyF8UDz5oypOepXRvVg29kX+vj0SQyDvpNOl6T/6nmhh0r3ZC
         AbLHTjzsRXzNBeBRlmTDYtRqSatkfmwseJUOAc/wtB+XumawZ/QjsEPWvh4AsNG20ztM
         vZ9Q==
X-Forwarded-Encrypted: i=1; AL+hErHzx+0X10FGJiRhAM3L3mwzZbOKOqW8eQD47i539wcQl3gB9R8XwU9anwREIngZyrBIIh541g7DLVTjR7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkR1L26FPDZRrnahv3N+LKccLq8XTyzu6vUlBhSuTytZeT50dy
	Be+dh3Chyk8mJJX/TZ24PUW5c6MYNr7FSb3jyk3odq8oez6ieDgZIGNiB5QOScUFXgoVj82Po5F
	3fLlHzCeABJ/1raG2r3kLEBXogz0g/yRZisr9eR6Uk6owkPky3fscsosfdp6a/RNcvZA=
X-Gm-Gg: AZFdTZfX3n2jYpC1sfINRR6peTqU35xzpGI4+qMhsRlTAgdVk1m3aBE79tCPR3me7cH
	bTisCT8G/WBAp7VWZ4o4wD37pt6zVs8CeQe63ZoyqWc6dW2W1aoEgvqUwXmv8hX0XF+9r6AXSYe
	e9+bkf6/nodAiJMH1FeKd1507uUROPTLdXcXVrEHTvjWlSleB+wh2PEz6QvBqez4pAIYCbg9AfO
	T8rkOSSLAXNiyJza5kTgSuoVs6ecwCoS/MfFKkphXqfoJqHVsBFr+K+abApwGxyogPudb4tYp2y
	0VrverzO5cYAispzPcDgIZuN32QnYQ6cE1hMBZPSxjkik5J9uvPaVAUbLsqDtSr2266nVoD/uMG
	6erTWuC99wL7c50+uu70YGvH8rUa0uPq+AD+KFvdThD57BtUDvPRNGCA0tfQRWROnoe1FiJu+xy
	I+Rt7/+NZ1ALiuZsDYPEBExvGHu5+eeTGt0J3zCDhOIxhP0VPaxoJa2Dxnpw1Z
X-Received: by 2002:a17:90b:37c5:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b8ba83887emr554711a91.49.1796946156591;
        Thu, 10 Dec 2026 15:42:36 -0800 (PST)
X-Received: by 2002:a17:90b:37c5:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b8ba83887emr554690a91.49.1796946156006;
        Thu, 10 Dec 2026 15:42:36 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c58d9sm249507a91.15.2026.12.10.15.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:35 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 4/7] drm/client: Use cleanup helpers
Date: Thu, 10 Dec 2026 15:42:11 -0800
Message-ID: <20261210234218.19900-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: ZFx8Dmp6ojW1kLfZVIqKmzk6frMeqe5T
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b38ee cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=wSc1eUmyZM4tkEfhCooA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: ZFx8Dmp6ojW1kLfZVIqKmzk6frMeqe5T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX7A2JVoBWoMZK
 vc0tOIYDmWR95zx5bDUv6mHmHJYJtUTRJa3ZO6NsalAPa6SuQ4XEcqBos2E08w9OflUT65pBFZo
 +m5EmaFif9xyf5DAltlY5flzeFRpY+i0hxehJohSfnthJmHZMGHPz9j1nX20nfaNeaIAE4KH0M2
 thZidwzRoiIAqurdxKHcIRZvzFo64zluq34DWjxBxERD3Z/7SfTi2G4JfitzQZX5dWB5p8Q0NLW
 rK87i9sDQsKPasFIUS9dQoV+QH/6jpflvFx5ahj5JFFwSQL0ApqdT1o/LHlxdo6a3HJ4dZBVc4Y
 bSMr4JHPV5appZd2pNsMgnNEvWJNalESIH9Ho33mEC7omNmnVg8QN9pynYNz5SN+BTKFbLxJmUb
 azpqTVW3nEEAPx4rCMRsVS5VXZRl0VD2IJDyZcik2YHRumWBU9/leLU4pTFQguX28E0Efc4ypwy
 chVXwgFXxsgQ9LW12kA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX0rlgsyjerimj
 2Yx4K0aRq0p0onbIdQVDUQmsTRsyfjvXg/cXv/45rWT1F3/uln5otKC+pNXNiwnRZ48uCfBWzPa
 f1WdiSGvvwi7b44cFQDD8FvZpItE/tk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

Use cleanup helpers to simplify the error paths in
drm_client_buffer_create()

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_client.c | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_client.c b/drivers/gpu/drm/drm_client.c
index 46c465bce98c..268566ee339d 100644
--- a/drivers/gpu/drm/drm_client.c
+++ b/drivers/gpu/drm/drm_client.c
@@ -220,8 +220,8 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 		},
 	};
 	struct drm_device *dev = client->dev;
-	struct drm_client_buffer *buffer;
-	struct drm_gem_object *obj;
+	struct drm_client_buffer *buffer __free(kfree) = NULL;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	struct drm_framebuffer *fb;
 	int ret;
 
@@ -232,14 +232,12 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 	buffer->client = client;
 
 	obj = drm_gem_object_lookup(client->file, handle);
-	if (!obj)  {
-		ret = -ENOENT;
-		goto err_delete;
-	}
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
 	ret = drm_mode_addfb2(dev, &fb_req, client->file);
 	if (ret)
-		goto err_drm_gem_object_put;
+		return ERR_PTR(ret);
 
 	fb = drm_framebuffer_lookup(dev, client->file, fb_req.fb_id);
 	if (drm_WARN_ON(dev, !fb)) {
@@ -252,17 +250,13 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 
 	strscpy(fb->comm, client->name, TASK_COMM_LEN);
 
-	buffer->gem = obj;
+	buffer->gem = no_free_ptr(obj);
 	buffer->fb = fb;
 
-	return buffer;
+	return no_free_ptr(buffer);
 
 err_drm_mode_rmfb:
 	drm_mode_rmfb(dev, fb_req.fb_id, client->file);
-err_drm_gem_object_put:
-	drm_gem_object_put(obj);
-err_delete:
-	kfree(buffer);
 	return ERR_PTR(ret);
 }
 EXPORT_SYMBOL(drm_client_buffer_create);
-- 
2.56.1

