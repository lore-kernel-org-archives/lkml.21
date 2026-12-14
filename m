Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279362;
	b=DL2JND2Ht5HbErbfeYuqpZnowc3YRglQe9QbR0C/Bs31033KRijmiAGyIiBuNhmW0Z9V
	 CPSt5W4uAPc6DdXMdUUFz5uUwwbHrDBH/yJqXI6d/R/GS2F8cnWKvyif+DoeO8T+g9ds3
	 i3xrvjir/Tcfy8ApPdwyXSAEo2XCfeif9uEZI9ARpetpBDi3sDvGa1OqfyPG2GLTmYZjV
	 OfNuKWPr2viXdg7ji84S+8BnA+H9gY2WRe8jCb3AuV/NgD9PKTDviyi/IoW9YU5OEMfPH
	 bGEAEHrEDrBwGXD4d1mLXn4mQ/NTxEFuonWMMENRBCfsw3123iOoS7vOABdeP86Me7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
	b=Mq6gXp18eqaP+UT7n6v8lOiR1m9/mLp1ax7HSGGnjM1t4ozjbawBR5t3/RFwCVn2cfI+
	 lpJtnmOyHhZbJj663CogBohMLAXSFiiPqqovqmnGJc5cwF7zgegLPOHw6z+t0r/fkFRZ8
	 On/MBcvMQrLsIySfSia2PE4hMmpAwrlrGresJqxklvq1ROipKiGbBqigUDEcjan1AH60J
	 NHNNyVCjHyQ9UogSKoFps8oNmf3Is9tMh6FckjuZBOrJCaLApErKWPYR496ocYEOVbJVN
	 OGCHeePpyVZGxnJe0mMUHcjnN5y/8u1qTcIGXBwgFQR2nKQjCYMp7KOmnqH/RJi4+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q22YqObX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ANlNBvUL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC54606A681
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AC54606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q22YqObX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ANlNBvUL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9EPs2792844
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=G+/VT3sM5Fw
	8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=; b=Q22YqObXYYCHeST+W4Kk0CXI/zb
	t+XVRUzP4cUIZ9y+/gjA2xVRneJZDzuG2gJEHWSDe8vhJkIvJgJ7s3zxZ3GOrSWE
	5w5EeVQRkfIsgtAy99e5kOuXJKirRMGSnlmgCNYDB/kcqSbXzL8U1z8MANj0G+QR
	GA7Zg7c3zX5AUWP1EJKiiP3KTyyXyZP0jKvCVQkJmwTLFTcuzaA59gtt4myYhYSo
	Veza8j4/+gI886YWX/dX+9BiZZCfjlghLPQfBuMdws/XVgnP0SqHfnXMnG/+Dqeo
	2F5lfE4Ozr28DJGGXauhs36rlahcjilfV9c8wMBNNnfZL/IiabimbfWTKqg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98ag9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:16:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso749363a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279361; x=1797884161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
        b=ANlNBvULkPtI46iVluYDAPRTCCq3zjaUwvx3in1CC/K2wP8WE2zeWmr5LR5VKtwCdo
         a8KT5cxrXj2lls9q/loXGEYF5WQHde1JBi8045x7qiPtMz6V1kwJLyfOIYnxhvyf7jPT
         Zw8ceuUsXzyRdH6n4cVPFHa2dwBraJ5B1tJZ4XaoUZQJsYDDRC+Th5anYCC6cxL5qjlI
         WoyJ0xTJEKlF2zo2NK5umxGeJHtwZ5i1P/9uU+2ZxoX73OaxBnad+VP3A3zYyFpZblVm
         RDFnv2oB3eo3lpr+3slltYA9RNq/k/h7iNMkP+7AJMXQYqKtsF3pMGUwiSVmf7NYkfMq
         MQVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279361; x=1797884161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
        b=U4dPekae+5KXiyrcRekpJptmKMphIy6F3hyoCyy0UQaQiemZeHmI8M8YPpTeXEJdpO
         jDA5ril6Vebjp3uGv2d1GmdlKHdJgPZ2fhbXPc2G+niRK81xFvtprev2IZdAfQ7e4TOi
         59vtR9txhFgOP/sFusBIPqji8dB2AL4ZRkdv7nThCbyXpuH7XvMzKlxNO83/ESju/mR1
         iqvJhVelmx/SsGvkAm7InaK8xtK1ayboxGhvIv7YWrGX0lpa5gftA4qofkSCNcGyB2Wt
         7N65g186ml7dcD6wu4Qa26dmLBaBp7V+R3Qsbuhf8kH6Y2p1sSjaCU8Q1ULeIqwPoKWB
         NqpA==
X-Forwarded-Encrypted: i=1; AL+hErH4lNcTvW9JbHcClO7xnNVY5hmkHbJQdsGjmeLBpIkYpgD8OxPpwtkBFvr3JaX4fpi0kfyx1WM2vpQojdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrm6GzAKqcexMtj2rSruuLeSgW2ri2uU2Q7gbwK0HOFD3bk5hw
	+l21LhIZpFBQ4IqlFMU+42pQbdG0UeYod5oX8TRdmebB8V+ojwr++mMVYoUyKuYuFlib5julACN
	Os4x0utRG+3Plm2xIn8EwXjNtEXHQV9uL/i4et/sOLDqJ58Uo29EoioqYBxa/V3uxclE=
X-Gm-Gg: AZFdTZe0WGBoBOzeMuBUvJSeSYDOUdkKh3PQHXEknoUmcxhQ8sgQa2Mubq08xKo7TP3
	gz9SbqFuQLOPs0J0nNzCJLp7y+K4LBVtkVTCCAO0sd6BXeiYqtzqRrW4nlad5XkkTsIMQHC5YMN
	uPWAcqhzYcN6UHf1S8hwbtjqVENP8Jt1FpfBNFAk8hIswLbKAdy4kzPWCff2F1P4/5U3BZEX11n
	GI5SnL7IrKPyuEptD42hZb5tlimaNsqUup0b7hxZ6KJDRbg/FGddRhwu+ZorN0JKOjCzc/iZrle
	V1a/obg2YBk4jH2zG4wkN5ZviGiIlNSbWCJl3hsBvH2FXeaG52Aob2SPont6RjkC6a4Mebgh4A1
	Zc13mcoV/CEiEwt0kpW1auqbSd9j02Cma6xD9bpWpmVgo4OSNpfb5SAscMaYWKd+FHFfuhdkNN+
	N+EI9GRFbeJAA3ihIy25iDpWP0LBNrKjSWRF3WnKNOz+RICssyc0UPIOhs09ABtQ==
X-Received: by 2002:a17:90b:3f44:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b931b14ef2mr44998a91.29.1797279361009;
        Mon, 14 Dec 2026 12:16:01 -0800 (PST)
X-Received: by 2002:a17:90b:3f44:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b931b14ef2mr44978a91.29.1797279360524;
        Mon, 14 Dec 2026 12:16:00 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5582a5sm1442335a91.2.2026.12.14.12.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:16:00 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v4 4/7] drm/client: Use cleanup helpers
Date: Mon, 14 Dec 2026 12:15:39 -0800
Message-ID: <20261214201546.1569466-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b204e81 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=lSCLCdfv0xeo2TrFV9QA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: URaThYAhtGnAZk044M-q_ndRkd6sWCmt
X-Proofpoint-ORIG-GUID: URaThYAhtGnAZk044M-q_ndRkd6sWCmt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfXx52pTSvLZuIS
 dlu7PcXfPqDtT3XT//Ipqeo8v7mwvR9nfW5gTFHaumUOXCc9SySiXK69Vo2pmgO9V8CenYWMsEq
 0UCyN22ARSy/i2RCJi3X44aqyl4L17lL9mkCISuxdpKt96TKcOkvkCvT/gFK1zrZsUw9Ur/90Nz
 5hLKLKa9Byt2UZteWwQyspIHajR2vNXkyTdR2CNLT6AldT7vO6EKUBfWJqcygrnOJXvl4P6TfHH
 Ab9JyKiejAfWHrVE008DX42GDMKTfqtrLZEYfq9Ipn/ccmgtJ8ZYiZNkQ+cU8hvZ0BufCBdAH+7
 G3jEepeqoMyQ5lGqPONnVm33EAb7JgPxacVghUcCSecMb1EQTG8XxyBGkv/Xqj4bAJLLS1dma6u
 EuzZPsNTgjspkakfp0ol5r/W418b7QpNAdSiQ5Fh48EzXlsnKf3S9iXEyItj+z5RcXFX0AWmsY4
 qYKIO4GVPh2XZ9Dd3CA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX7sA50Kqu9gnW
 hW8sgwq1/fT1h7awqgpMX68H6axCEcRf7Dv+ycKZGezxM+YXwTO6/KzSEVFhDHecksKbgtvX78X
 RU06XdGQkv2fzz+QeWYQ/kMwlo6BFrI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140080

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

