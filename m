Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463157;
	b=hXMLBzHGWW1xPAp9CHMJJQv/9F2knqWvar2bafgd1zE8BchkmG4/1LpDgvLi/OSfl3H3
	 m/W84iYEIjwrRjryWajw2Netm2SvolcI7aMHVYHtAO7hW4vWI1CtBRNKgC5wWvbp3ZFp8
	 BqOVfC7YBSDUiZvBtuXNefAu7+P3ITtNnib1Q4+KU+jvUvSIGxz16sGECdCo/D5qrIxl4
	 89tEOdLmWSiOVK6hkWNRUdOTmNPRzI0JvGAf762zSLERqWfJd2A0GCuLBb5uu9DlkX2/J
	 smVZQzOEWX+487/A/Pl75DufuCGA0MdLNLPcc3QCoPrqles0PTjfjWEhdPtzrPyELgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
	b=f4Vm4Xte+4nfB9987k4ZQaw5iMtkB+2vgbLigQ+GbkfR6UXR6FfQgS0dEc07RRyF+izM
	 yJasUhKlpb6Nj/S6KvLKzi+aQyRAgp3B1uXacL0p4fbwWiprLSySPjI/hk8XtAhuBMJ6S
	 cTej5uSefoQvN3M1tgquY4HNJ6wbdyzJvcTiGugZBUiNYETSmvxB8Sf/XWPLx6U54cbKr
	 D1mD4N2KicHHw+pMVcDopnZec7EyxHWvqR3E7gFM93gLwQ+QDwM898cVIexxuYs4kiyzg
	 f4RuO41dFNrBo+2nlFFMfYWUcuP4LUHnzu1g1NJjrix4KDNsZaAt2gNNicwDcpG+kCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R30qHhVk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7GxGqBI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE30F606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE30F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R30qHhVk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7GxGqBI
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6qxD4079962
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rlUcDrmQMyG
	zh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=; b=R30qHhVkRlpSjr9NoYx+6XEbY0o
	YMKbt4R/5V/UONt6xSo8dc7LemYp2Qhoa+pWP5gaGkhGnhHVp2+omJxhz/UUf05n
	Kqo1sIvpVpgW545g3gs5jHcoZgH806b/5JfNpELy6qDu9pHoB62D8lBt6l9ZYd6R
	NlTEwJQZzaByiyevwI2VOP+PGtse51aw98IsUCqaHEdyuSkiQG4rBQdK23atrizO
	xOseF/gfJwJugnwRb+Ap7nd20k4NyxsboD1rX+RB/eBrEppInCx5ffrzjmWAeKKZ
	rHhlhNXI7ywvggXvoKsD1jgFpcFIK07dLGVQdLJYqExuK+p6iQemsDU5RAw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46kea6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so105281a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463154; x=1798067954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
        b=T7GxGqBItEHX7lAUatF4kyh2xBY0fYzzN8oDG7c8ttgj5MN10BsqIb5R+K8U3FMwL2
         aQeh8tXz6b7RuXAYtMQG7j+Qiog9/48yQbj3VB5YPqTgyo1SRfgN70viKeEul+0wgUG/
         OZBFl2kanqvScpU7LVlRxGluQu7DP2o5vv/pWlaDcIvYUvh321jsEmkcrC4FP0ahFhWC
         +Eb1YR8QYsS2dpV6Urxcq7MS9UB0o6Rh5IV2RuHxMZ7Zivc2/xM2+Jyr8/MvqY/79MPk
         HLdweu6fWm+kwAPb6VO/BBb/t4Pbo1uyVE9XaIkhJfmuua629d0o9k4+UkZOw0TwFis7
         XWwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463154; x=1798067954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
        b=td8kuQA3Vt58qQozXU6KhLCWeqr/7zuNGIgOKKvnUnmn/DBn9RDRLHV1rNTI+7yNEp
         qbv7GIxpCF2esoajaDkaRjFGIm9WSSKCTemp8xZJ9FemdMgH9TamMbfT3rlWdhRDXbq1
         ehS+/KthQ2ceNT+S+UNKL9ynozYCZaNN0Cs2EvgKwlsp86Kr7r3AmqRUizZDIe6bai2M
         1NMEwoKzzgldf2nsbhuLdsaqj8lRDlvemFYpncRfoMRUaOb4uPuvjOpdTocFZYg+Ry2x
         OMqDfyHbWWUhYSMwc2Vm5ORW2s0d8aCHDe6IZiWdjBbgau98BvTKXbBPxfiJaNfqp7fo
         tKOQ==
X-Forwarded-Encrypted: i=1; AL+hErHy6oJIq+IGPmHjzq17ROo/j4nSFjrUqMDgsUfz5HbmrSJWvimDIpSmZuVDY074WRUaIVtviRQxZY9iZsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwNvAjZqdcXXvqtC6UZe+cqIfW/HMN918Wxdc1jyf5yCfULp4/
	siKmbGqNW2gy6ooGohUvXnABG72Xgi6yAjrn+Uz7BLNnxI4qLnOWBwjWksdbweA09MqnxfOjsCm
	bx4dwTBK+Ulw5nGxzCXVHCImB+iT3Kaq+GAWRJDxFLNA+4cV5uNJh+KIXtWH6qpL+L7M=
X-Gm-Gg: AZFdTZdvHmgmflcIGLfB5ttoUHKAb+Wg9pQ00VsKiBQG/ivKNFFA7WEnwDWqvgHTHKJ
	u0aHrTnkeGM4K8f2lpKiAGJAL7Otv36TKR4qWU20hSVbn9vO0G0w888RNLS1tmE7mUDlzLljCo4
	D++2Vh32pn8jIsST1huvMthKNWIOMB4x8+dcCMYDy0rIaJCyMQd2birof7TP2HH813gYEUXBDm5
	bqpuAMwt7eGjD0GH4T0Gw7Ud1aVo0WQzJFTLkml3tge8ByvB1BI+PWP+uVwLG2sOC56igfqObFs
	ofpYjQHFTE+6z5SuTWVLZuT3/mrZtN30D83creicKiTzZSKzOXQbMynmg6ssuVxPHOS+SK/UB9O
	EGPr4WLNrwgvsvlnyXqj8EHAQx9wnoaEtW8111oCJe54c7WFp5ouWB3HlgIj2HTkFbFB1olEW1+
	jV0idaHGDIR/yvIwLRUmISX78EbHhJmEKY6AlviyUnJKN8t0ZlEQPQNC33pMn/qeoHxitCLQzu
X-Received: by 2002:a17:90b:390c:b0:3b9:4809:894f with SMTP id 98e67ed59e1d1-3b94c904cfdmr3385118a91.19.1797463154257;
        Wed, 16 Dec 2026 15:19:14 -0800 (PST)
X-Received: by 2002:a17:90b:390c:b0:3b9:4809:894f with SMTP id 98e67ed59e1d1-3b94c904cfdmr3385096a91.19.1797463153762;
        Wed, 16 Dec 2026 15:19:13 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm12495141a91.5.2026.12.16.15.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:13 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 3/7] drm/msm/gem: Split sync_file alloc/init
Date: Wed, 16 Dec 2026 15:18:48 -0800
Message-ID: <20261216231856.42175-4-robin.clark@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b231c73 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=j0mKlIp9UV_0UZumASYA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: CTf_tnp93jpUj87aXBJzBYkuNzrzh5mU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX0HP1ebm9RXgw
 cwtDOof70AUFJcg6pNYUfin81g1nWYrJmKKxsK3jSHngx+dBAuc/uQCpQqq421U42d+KRKfkFOO
 VKEE4tHMmkLO2kbgq7f6l4piEGCqWAo=
X-Proofpoint-ORIG-GUID: CTf_tnp93jpUj87aXBJzBYkuNzrzh5mU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX8UhvUjd/AF/L
 mmHhPryF5OmWv3xiUnoVWRsbm8Qb74pcsq9Br24828qq129QVApD6BxAoTRvLGkAaxM9Dp8CTcI
 XdFCVUTF4gGKPRvwWBhY/Z/wHbJgmpUqB7G/e2fvG2yabbOBa6QN/gKY+VibP7r+takfIU3DMIu
 uxxP5v7QC2vOK1Psw98RH7n/pxQFYR0E1U1iXKF3uo60KrXBOOOShUUt7hnFq4qzuTsEajnqeDN
 3PwjLAGW0+x2K0Zy9L0UIiwSBmnwkYbsUOFd+LstafJsAHmzgBtP3AQZqzm2Zh4X2Ps1quI2pJB
 BBDZDhSlzJM/satbhiVPn0k5vYz/+bc3zqJHH8wBQAtYiOsr+fma2lPWr/CHmNYfyRkOB0ICVgM
 01X+kXW4UlLvpLPLz9xy3ny4nSVUFv4WUnHjN7M55xRUE1uHvzPxbkMWZzl0/5fILaX0X7b8Gp4
 UC3/DWsWRnzty3q5A7A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092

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

