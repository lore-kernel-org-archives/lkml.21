Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374278;
	b=PvcUxZ2sgegJ4xD9/lsLpd+4MpZYXNJqhejcmUFaL18ZlCnIfNsbVx2OCoJPsf3U8Gb9
	 x9siV55jwi9QKHsFtE5TKttpa/sDuAox1bjB3IpzNVAmor7CKlFLwcmTp+bjquakNHHCl
	 CQDQFPE6jWW9UATjkHLygcOp+wc75SrwFVB8zbzlkKpdBo/5oRY7H8tlzDAhxFNO59/8a
	 Gl32tsxrWZH3VioN5FnNVJ9xSi6rmdLTV+hvshshCXgd46uOmcYSLxTfiDS+xBIsgIThu
	 l0eibIim1OjV+fs58Bd11sj80YIwNeHmZ+nA34gAxc0zswmOEagO+2LsHZWMLZ9MtgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
	b=oP5LtWF3N1/g9mHIuS3JYq0vYbWR6d+OMZUSKtuJLcIEXTKxLJuOkra/Ig+8tCk5BjP5
	 fZ8yIemv8dP/OyPJZXcBiIW7tNkLIigcOTbhX3UgN+CMTYuNat97ZU3hADRHu0Ph/R8q3
	 RdvmGFKDpzDxyQ9OUW/Ww1GalVroYwHuAOyYjY7fX8eCQ1CR3m+Q3IVDyq67cSgl1VQrY
	 PlkAcoE9iDBv0NFsDW+cliCizcDwqlTS5xWo4LGOtdUkOiWsyTDCJ1jFFeaelacvan+QI
	 11Ja7jX/PEDS5zvHGoqEvMeA88KVYloqM99Btyfw35RqLPUHncRT5ESjvcuNZg+Lt1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZpxh8VU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrRNRfGz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9149606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9149606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZpxh8VU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrRNRfGz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGrhE1462202
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rlUcDrmQMyG
	zh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=; b=pZpxh8VUcZqnzZF3uaIOtwhum/l
	bPkWR81PPI3YS/PXWff8L5smqSI7AHlJBYnlpaeAT32D/as1wuxTgeLNM5a8E0dW
	ste4AqDuYI6FOt+kMwoKCKBOrlvbpFL5HNurmlNPUsheJYV43Yb2XUZT1Yqy158D
	S9aujglOqYW1FDh7gAodsV8tO8/DxS9dAO+qL/qMsRuLIkHrWXR6zlZBJZverbHj
	k7G8kuofou34yR8fWXKf7v4O+LVxCKK5dGBTbn3tMgqbNtf80CcIM/2MLVDG2of1
	t1knluqxBjLSL0c7FzjXtGHl9++JC410EH5A5suxo9DcbZiPfe12a5WOvSA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m49e4m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:56 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e119cacab1so1066499b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374276; x=1797979076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
        b=NrRNRfGzOAb3kp87QZWLnka0WK7FRcJ9ECuIw2zwi5dICn3rLQgMBavVvYNfCX7jFZ
         qf4YgtUVqM9CSBUXamv5RXNBC9t85NcbD2K/QTe27pybZ8kGCZElJuS2XCxa2JgwlUm8
         EsIQ03UjhCt9ZwKAYGkVDqrNg7X6AL15Ulsyvj2CdgISOy3EHXXcwS0z9ciR+knMxKEF
         u/Z06JxGDtfS9YRlHs7Cg3fEuwVXQCVcaKmUAQBdaL7vXvtyARIChCedsW8L8xBn2TAk
         WQcl24d7qQoBRwSlrSpqAmFulT5WsTSFPQWLtq2XC0GWjY3Rs0b24YkEizJD6jyIwXFg
         Bwig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374276; x=1797979076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
        b=so2vX/CGq/SaCBC4mc2y5oCrxK2UP+augq436VJKujG9239YJ6seyP9YM3HyIiEy1Q
         hfYh/lDU9kg+bgd6tNlnfZmXoG69lMG8oHhN4QsIljeANZJXaKohykxhi+XZ+M9yfofa
         k3LTNhTNhc36oRazIozG2v+XXyrpU3t5xE2ZTETwDvAVY28qxECcc/Qo7ukAJ11eRbGd
         lU1cQSPsmCAvaqcq4jyVMTwCydyMSKVqFMEnGnMRtalzS+x9R8nLO8O49TEcNSIxkDpc
         V9RFTWr0PX6loSas651a6Qvv54SW4iLz4TvxyzYgZtTPHQLvctqfbHLId8yeA7wnKQ+K
         aE0w==
X-Forwarded-Encrypted: i=1; AL+hErFGaRGqAs98MON56YqxNcQDBoB9AdrYBgaP8Pf6ggMBSmCn9awY4r79Y2ygz3334F2DtburHole2CHkwKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVgFtpL808TrEBhKhlre1+3RN1S8bYIVWNZ7WOgf5oN1xB1pT5
	PZymbRg/6QhzCoBxJZWqCnHoOEfajnZRaAi2D5irFISKSZz2iUFUP5u8VHBcbv7BYE8oSAdPllv
	rsceCaheqB4obZRVAwWwRNM5588rdn/8feLNmqewtFc6KNuu7NUeRVKjCIIjCjXmGmdA=
X-Gm-Gg: AZFdTZfzNycFz/KiEEfFduhUBH/4OoSEuKSJUQ/j39PPqmKECGejTIlflVcxNFnGIBf
	rhC8oapuzbx4vYJLSjhaGy80MYQcWlVqoqE3DBGXxLyQ9j+eT4vUWxfV6/7uo2I6rjSgi5finXZ
	ZmBG+NgNgyQug+w8i07pQaziKKXlBvLUPznofRhYmri7AG4VRO53MX/sPLBk/l/fEttHw7f68dc
	Z+FqfsnbcPFhLRbi2Xjwk8F0l0HmKhbVf/V5vnLgTb1BqV4kymrLi86U6MKtMArIzu9Se/KaZc2
	Vk1fOaA4AMehO5o9YWaBS2PkSjLnJ8QRyYJO7NG+D2SO7OYjCi5t11mI4b/PG8WKSGl/GRI3AEX
	L93T1pgiMgjwzboy5bMfnJvIVepP+UqhJJesveeAnvEGkEPbZfy4WO7bqQgZeIcHYiEyNRlq7gU
	pLIz+7l7FID271+2sBpHTThUGq4FIPxIL9pZy/9FXL7sKtrMNhUG13xQjpd7UMyg==
X-Received: by 2002:a05:6a00:4215:b0:8df:c787:506 with SMTP id d2e1a72fcca58-8f0a3705e3fmr204815b3a.32.1797374276095;
        Tue, 15 Dec 2026 14:37:56 -0800 (PST)
X-Received: by 2002:a05:6a00:4215:b0:8df:c787:506 with SMTP id d2e1a72fcca58-8f0a3705e3fmr204799b3a.32.1797374275581;
        Tue, 15 Dec 2026 14:37:55 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm3105083b3a.34.2026.12.15.14.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:55 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 3/7] drm/msm/gem: Split sync_file alloc/init
Date: Tue, 15 Dec 2026 14:37:34 -0800
Message-ID: <20261215223743.233144-4-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXx5fe6DMWhHF5
 Tgz3IpUw6uIIJ9c+A3Ijz8V0ucNYE/PsddkO2VKAD4zN3Sya3lh3qRFB1hpZvJ5JPmk7FAufZuQ
 hxEdAHn4chVtbmfZT4E7IdULiDPz8yQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXxn4/0LzPalfI
 ubTHX+uDPrZu3GE9OzgSBvVu8dSlpa8+m/ORdw5y4Av0/EOt7dPaDib00l25i4QhYevEFelCg9b
 xroax7BMrBErpD1VBfue+lWNwNHmpaSc7YSJA/iCcxUyoBJzf+cbwTeoj1AlzncmdAOUR//uwQQ
 TIDNdZaWnD6VXQyd3vp1N1WQKMrbmrgDjCGna7ImAhJepAJ0aMJt2F7k1exKL7UZ6bhm3TDNVW6
 eIALdQmIehtLPiFUzZmdlsM9+qq4n6Z4p+4RfwEfRdlOLuAOhwyJ2DhP7dbcLtEAyqoKbizHJ/s
 TKQlC9xJVVa6acSgzHkHDU1jVZ+gB6X+pjfLtUjn9OS8wtocYaS0aLTB5kFMy8mR2WpEMqAed5p
 eoeVEtt+Zx7CQpg+8Z7sYKCitsPyTbe7yW2DtOovdExACi3/rKcTM95eCmS/ih20MDcNVhKHEg/
 u9+53jZC0RgeI/WQFSQ==
X-Proofpoint-ORIG-GUID: ZYPTTh7IEtwEzfazKGVfOUARNqPUSmlb
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21c144 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=j0mKlIp9UV_0UZumASYA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: ZYPTTh7IEtwEzfazKGVfOUARNqPUSmlb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

Use the newly exposed/added sync_file_alloc()/_init() to move the
allocation ahead of arming the job fence.  This removes the remaining
point of failure after drm_sched_job_arm().

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 69e362b8231b..289c6f34d45a 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1493,6 +1493,11 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 			ret = out_fence_fd;
 			goto out_post_unlock;
 		}
+		sync_file = sync_file_alloc();
+		if (!sync_file) {
+			ret = -ENOMEM;
+			goto out_post_unlock;
+		}
 	}
 
 	job = vm_bind_job_create(dev, file, vm, queue, args->nr_ops);
@@ -1570,17 +1575,11 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 
 	job->fence = dma_fence_get(&job->base.s_fence->finished);
 
-	if (args->flags & MSM_VM_BIND_FENCE_FD_OUT) {
-		sync_file = sync_file_create(job->fence);
-		if (!sync_file)
-			ret = -ENOMEM;
-	}
-
-	if (ret)
-		goto out;
-
 	vm_bind_job_attach_fences(job);
 
+	if (sync_file)
+		sync_file_init(sync_file, job->fence);
+
 	/*
 	 * The job can be free'd (and fence unref'd) at any point after
 	 * drm_sched_entity_push_job(), so we need to hold our own ref
-- 
2.56.1

