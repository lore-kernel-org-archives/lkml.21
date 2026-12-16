Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463155;
	b=0/dIUqLr7ugBKVsaTKK3gTUUg9W9S6+JAqwag/4b86F/nuAkoIEeT7JQgDEF4ai4oCYs
	 qmBupppvGTfGgSY9hdIKH0zc0lskZA2crGq+YM5oXQJD678OjtAb0DXDZsy8CVA5qKMPZ
	 rXs8c4KtWviHkKJyOttcdN6iDxiDbYanyC2ejcKqq4I4YyDPi6T9BYBWg+Dek82YYMqr1
	 9a58re9NpIz1qJ7CCchcEonJ39atoWiMa0RofSH/ucssx/OLFjaX0EIQpXQm5f4qhH5LN
	 D8LYS2gQiiJddd5V3QCxclhGs3IMkLdOrcj2H8E2WYbYjYGyLb8vQlRZBGFqnRfpJKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=;
	b=Ia56i+s0C75CDZANN2wrLbZaM0XOcP9mcIX4JxCalWe7sxuwWpxgzxpAzp75Eh+Hua4e
	 Bd/EGod4fC11GL0jzwPbv15u6j8W30Ugtnb9ZdOw5lTFxrLxfhxmKv3y9H0y2NUEJ3KLT
	 csoRZgikeW/U17vYrNM+oORALXnVnEZX3xynkHdkwszsbjh0A12NEfaWjXqh/Kn2QgEah
	 h//hr3PWUqwOYyH/SjooN8IQ2ohPKDWAUd3oBtmGE+9j/bVIwXHyckFNZV7F7WsWKCX5F
	 bwNzQ1uFSie5QXp1GDQPD8adrWPbkm9mGQlFUjQprvD9BXrP6Y9CdPkTb4b4UUH0QYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFUVwGSR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P3QjoSX+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500A3606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 500A3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFUVwGSR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P3QjoSX+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6gva1238314
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=; b=HFUVwGSR6r/+imjY
	FAUUtfbnobY4zLC59dUq3vy8gxP4EVZyjfPhrB78l9zYtAOkNLJbyNpTsRx+lCxp
	WGMykSnYIWktT667U2NpT2IQxey6opl64jsApDfTmdEy3CjttntlEJsE/f8Ck1JV
	H/QgvfI3u9YAfCHhi8We7xMQb65CAwMhSCxNr5UNWZMqoA353FhEtqBDHjj979Pf
	zv1Izl9r0RMZEDFzyiPhmYbOprFmWy2RJ5pnB4IB0dLSFuujs3dmV/CvLYCAyHQq
	RAgDGpg4dEvcv5z6ZJ1gH3Gau87Srv9I46Cmum0N3qt/hbhX3REmnEXdx+7kwMI6
	QH6oNA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e12fd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:14 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso83354a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463153; x=1798067953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=;
        b=P3QjoSX+8ULPf5IoDjQiG4uixAeFWJiJLQUElW259zjBAx2eeC8v/iq0V2ToL/bH1I
         IJF6wpsIvp2TLAnwBuAjTfzfxZTYxljsQeYCBDYtHhyQspn/TPDJTMTOAKIYdEbqyGb1
         JECBoeJJ6qjRMcfmtmWKIdVGuNaE6JnBls3J8Sa/zPBClyiZuCQB3fd+IEn7JisI3bRx
         Yww2CqORb/tqbwS4oG4PSh4W2d1Jv3vSXApnXu0UDgkle4t4aQAF0GdD2+Ao7s+FsXIw
         d7YHKehf7EZD18QupG67XrE7LjwaC5ii/8H5LANp4iVfpke18jnkHkuNKjOe5nHL9wFl
         FA0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463153; x=1798067953;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=;
        b=byl2eRAcalnQ2rZvO4SKGVoYryrGFcbL4iyH0j5LS4Hm1L6YI0KpnaoHD/QB+kusGA
         XMHAmvF80lX4qxtPqkrmP76lq7XKk0o69iBKS+10PuP3BzjPip8dSxDA+ZwLQ2SQK1LK
         8h7sVJAX/nrlBMxLKybxmqJ7UFhGBT8Cf1axjycSbEF//8E7mwIoBC+b/5jf/TuF5XY+
         AcTrqFhSzUMDo7GFtl03irpzewzGBuYcpSDYQymqg8uwKhh4SsNnUKDkb+eKN3B6OL7t
         TFjgOBTb4C/Xuk4VttbIGlPwrL6jIxuQTQqBNeydl8b60YNBLd0UN97jti/pO1M1hVVY
         LKGQ==
X-Forwarded-Encrypted: i=1; AL+hErFnqc7B5hrIr3MwqL+MugYQ6qFuWSjWu8ompeZveDMcx542LTL6KoIAS2Yqtfe1KwXh3TYwm95MJW14Lh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt6+ziZnRTbSdFlkneLliz3VUjr6FlJvUSgxrL5RsGeZIhrBlO
	v11nAuF5oFH1ZZrDQYcQuyEQk8k0gceqPjmGh+7qBslLLSEz3ng0jijpSl2IIcgSV2OkzD3jY4A
	My/0bfFEpNAEBmjW7aev+AGA3CFR5/shAb70JHh34Nf2uP15Uc2w8WbSh1Ces2cW2lVU=
X-Gm-Gg: AZFdTZd4jyQi0g9XqW3kR5AOPuaG3+m1d8cma5zt77KyyrtA/xgYPfYA9YANmDHL2Xh
	+2xh21DWVo0YT6x998XeZuiziicd6V31o4Xh6P6NOJ79fqTiRQt9EpMidbkuNOQzGbndf4UdAFw
	e4GINPfOpaFPMiVLM+5myy7nDC7GErvs4np1QPHKWhxDiR7/LTZoCSyKwE0t0vZoVrK/gWVKhnO
	u2Zb+q9kFH7gj8mSVoh9ltOHlgKojDlosaO3F9Cruo+vne/Pju7K8qoFz0DZlHRQpGhpxDbfuNE
	6On9SMtLt1e35liCe6eRoTZzr5rTT1e7Z1nWNMRWPdMgGjnyfBV/inpo6OXnUvTuZ+USYUJW/lY
	NUAqkFm3T2UH8UZI7SSr57+jxu5IetweT/tHWw23rtKJ+Q+clDSFdywvfSktbTVEHSPwK01IU5s
	BTZK9Se/BkVDnhYnQ02fgNguzhp6GI6ZDtBKnwkY1LqJ6nQ4/iWYqPiT8eQ56msNPs+IKSPZA=
X-Received: by 2002:a17:90b:4c41:b0:3b9:57dc:fd09 with SMTP id 98e67ed59e1d1-3b957dcfd7cmr2334781a91.14.1797463152982;
        Wed, 16 Dec 2026 15:19:12 -0800 (PST)
X-Received: by 2002:a17:90b:4c41:b0:3b9:57dc:fd09 with SMTP id 98e67ed59e1d1-3b957dcfd7cmr2334759a91.14.1797463152441;
        Wed, 16 Dec 2026 15:19:12 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f8b5esm4152353a91.0.2026.12.16.15.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:11 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:SYNC FILE FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 2/7] dma-buf/sync-file: Allow split allocation/initialization
Date: Wed, 16 Dec 2026 15:18:47 -0800
Message-ID: <20261216231856.42175-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b231c72 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=zd2uoN0lAAAA:8 a=GxDa2rdL_yf8__fSuBgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: OBPt8hy2DjWYK82-_BSaoEAEOyHtshz7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9PltnHaVgR08
 RFigbrdh4nlNlQolH+RvNslaGgD7W2MbyfQaaI/2ognEivANd25fFZxOGl+ehwvewAvOvj9sKx9
 39SBbrSlbekl3N2yFg4zytzkncyM+kk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxX5PWpnLPO1J
 fD+lRrbnVwfDzMU6VL3ETSgxner8d6Ll2SOQnpJ0eA5aN710dqzkb77Lc9pu5x+BRMkzZM+pEo4
 Jxv6qEJ33ibP6YGmKowo/ei3FLWlOd4GsoE5WioROUlgsZbUNlhjBR70kpZEPxcRlgtzxcodMkE
 YN/IuZLkQPeTmpB2fMj0aOfl3dR+6SM+SKBHGhh++19jUG7gI/Ew3JsfC3knjJWVr5U8nQETSld
 TytcJBcefAgdPWeALrp0NbOFmAfUHlT2zZIKeGfNjFOXI8FfXSGjRbbZ39d4VGndARXoQMcbMHQ
 GlGGHc/wX5EAlbVZTCndvCC1AekhcskdCKODxyTuult5g6T2gt2Uph4ku7tbrqfO90i1AXn6cu/
 DcO16usx9FdkSUHd0zqu+1lijbqFbzBgyj8cIMfkgUJ7J/AtnokQMq0psDwcBGDuc43lIRJHZXc
 cLLdPHeg2peX85HCpAA==
X-Proofpoint-ORIG-GUID: OBPt8hy2DjWYK82-_BSaoEAEOyHtshz7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

In some cases, such as drivers utilizing drm/sched, we'd like to move
all potential failure points ahead of drm_sched_job_arm(), which is
supposed to be beyond the last point of failure.

Enable this by exposing the existing sync_file_alloc(), which can fail,
and adding sync_file_init() which cannot fail.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
---
 drivers/dma-buf/sync_file.c | 30 ++++++++++++++++++++++++++++--
 include/linux/sync_file.h   |  2 ++
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
index 2166bbdf7e4a..18244bb68914 100644
--- a/drivers/dma-buf/sync_file.c
+++ b/drivers/dma-buf/sync_file.c
@@ -20,7 +20,17 @@
 
 static const struct file_operations sync_file_fops;
 
-static struct sync_file *sync_file_alloc(void)
+/**
+ * sync_file_alloc() - create an uninitialized sync_file
+ *
+ * Creates an uninitialized sync_file.  The sync_file must be initialized
+ * with sync_file_init() before it is exposed to userspace.
+ *
+ * This is useful for drivers that need to move potential failure points
+ * to prior to arming a fence, as the allocation step can fail, but
+ * sync_file_init() will not.
+ */
+struct sync_file *sync_file_alloc(void)
 {
 	struct sync_file *sync_file;
 
@@ -43,6 +53,22 @@ static struct sync_file *sync_file_alloc(void)
 	kfree(sync_file);
 	return NULL;
 }
+EXPORT_SYMBOL(sync_file_alloc);
+
+/**
+ * sync_file_init() - initialize a previous allocated sync_file
+ * @sync_file:	previously allocated, but unintialized sync_file
+ * @fence:	fence to add to the sync_fence
+ *
+ * An unitialized sync_file created with sync_file_alloc() must be initialized
+ * with sync_file_init().
+ */
+void sync_file_init(struct sync_file *sync_file, struct dma_fence *fence)
+{
+	WARN_ON(sync_file->fence);
+	sync_file->fence = dma_fence_get(fence);
+}
+EXPORT_SYMBOL(sync_file_init);
 
 static void fence_check_cb_func(struct dma_fence *f, struct dma_fence_cb *cb)
 {
@@ -70,7 +96,7 @@ struct sync_file *sync_file_create(struct dma_fence *fence)
 	if (!sync_file)
 		return NULL;
 
-	sync_file->fence = dma_fence_get(fence);
+	sync_file_init(sync_file, fence);
 
 	return sync_file;
 }
diff --git a/include/linux/sync_file.h b/include/linux/sync_file.h
index 790ca021203a..da0ab3dc1d1b 100644
--- a/include/linux/sync_file.h
+++ b/include/linux/sync_file.h
@@ -55,6 +55,8 @@ struct sync_file {
 
 #define POLL_ENABLED 0
 
+struct sync_file *sync_file_alloc(void);
+void sync_file_init(struct sync_file *sync_file, struct dma_fence *fence);
 struct sync_file *sync_file_create(struct dma_fence *fence);
 struct dma_fence *sync_file_get_fence(int fd);
 char *sync_file_get_name(struct sync_file *sync_file, char *buf, int len);
-- 
2.56.1

