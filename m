Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374277;
	b=XBD6d0wkbQXNewhyID6S7EyrfJiwIYu+db/2p/Zdei5hrnj/ka+TjeJ29C1tU4OSsuD1
	 wcNoyK0s9EIQCPaLBSVgdntNC+3dvP1mwtLv2o/FdPdsJ47q8lYcwGREbsm02dv4CzXej
	 FX8DHMNyXLMKKsaSrPAKP1eoC0V5j3632VpKUna2i9B4fIKnnx2yscNnYBKptxn6wztzH
	 jdlUKuINxfpyUMf2Fyxy38bLibScukC76VBClU2YNofU2RC702vlD4okf/wuYRtbzNLFA
	 qsDAcX6tIxky0mV3XLzQ6fWvFc69YALAEPO3I3dbdEB+Rb6WwU7RyWgW6Thj06ET1gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IUj68WNmdogFtzlWBeta5fBIQPaSo5VloDejUSy1qsE=;
	b=NcCnQGebvwIVd03x8lzaZmEj/TgoBrpAXDPIPJFOQko42ZY9DqoLfNsWFHC/xouos66S
	 wXzHAamQfSdKTv6wCsz3IVB1l+/tCsJVhCIiwHM+ntCNNYhlVAO0fgBddeNXqj4Eow9Bf
	 fe/zAkEeknGNLN0UdvB8cIu4RzR5N/TaXwT1J/HsZcZ7IdOzoFs5xWdLIUHIuuDZr/ZS1
	 VtN58zO1iJoJfuV61MXazfPcgrZ5BtW9Q9/K0uleTNTgEN2PUemvB2UvO3VtHcYCdHk99
	 yk26C6X+VAFP3VIhr6c1WjUQMKzZ06HU1j/Lj2BnfG1Vl/N0d9BmjFvUJNn8ZNdfE9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7R3xrOP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A+Xp/DbJ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AEC606A339
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1AEC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7R3xrOP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+Xp/DbJ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLHFnC1584053
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IUj68WNmdog
	FtzlWBeta5fBIQPaSo5VloDejUSy1qsE=; b=m7R3xrOPyTHD1F0sp3qj4KxDTQ2
	04XbWasJA7QMCj43s+XOPxRPXf4QcAkIx0id7GmMUWIMjO3rjIQOGBWpnhRzIwa3
	W4JaUATPwwU+5KnPGdn2Y5DBInZLJ5y2KRNjlVnKh64iRZSFqq08vCf+Q0e87JNF
	5cpr7hmSXgPLy5f6tYLa4jCSkBD2HJDt16SvnZQVgx1h5dExT6oQQL/XX1f6Z8s+
	6AJYeC4SmCeopAoVKyesb+VNo/qF+Iz3fQjxpYW76stHAe8JHMwys1tuRwy7TSuS
	C0iyjIF6n29n6XZ3GR+Q8z6hw7GCe1UAz416F6hM+zXq9FhRk6Yg4XPNKBQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgurpu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:55 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso1419289b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374275; x=1797979075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IUj68WNmdogFtzlWBeta5fBIQPaSo5VloDejUSy1qsE=;
        b=A+Xp/DbJi2iLzJeQNIiCjqTGW5AKczUcAsbgj6BeUVrH+fIyAEJp2THQHT0DmPyepp
         iC0Y0GhYrbt3R8BMF+inq8QquLbQuwkzmm3qmlfzlSXxR7IfG8Dso1GuV0Cxw/X1Wr3Y
         lhGyGemC5rQJJpbghT8ugM3qWUBmZMUoW97unnZZck+bfdkrelb1K29W8dNKLILLOyqd
         mWTs0RS1PfRK8uFUiAiTZxTU/lJGV0SzSZMOslOKfm5exeCUEUJjKp7eZ9ORQL/zrTit
         IEkCvShx1ZegDADhOD0tjduUzs45ogGa/Nb8q8guqGvUdIXRztrtpRgkLc0KDYNXEIp+
         tRrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374275; x=1797979075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IUj68WNmdogFtzlWBeta5fBIQPaSo5VloDejUSy1qsE=;
        b=IlQK1R45P20mN4WNBk+8DZ0q688LiOOHhyfcyGCAjLeFEc/2YcESLYRlLc7MW1j2O6
         ZX7g32cQQ4Ot9NnYx6p2IHTS0igNkJPQoLjwhZDB2WiDlwuIr9zNPUTyG0lvVtXzO1UU
         ysTxao+bIaleuEh29pxTXe3RIH8uW/gv53Fp3FsJ0VEYkjSfl2/Zfl7Iv2Gm5Pgx4HPr
         GcodI9SMcnMGHE93AmKC1ilPU2BhxuSHG5JzUDUV108W1HE/ScckKT6kXtDO5g64eM+h
         waJCiovEDJpD88rJFgDuEasDvFjXZ2g0IpIs+iC5L+4+VSJ3D+QK/4wBj9IvpX1awoAJ
         vXPg==
X-Forwarded-Encrypted: i=1; AL+hErF+DPiyHAQkpM/0mn4KlESIsZmiQL+f27FNPyXj2uBF0eZIJWCb0PKcEvJIUknHocLhuC9YoIYs7KjEnwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1w8015WiGlZ04eigtIVlmr5itSMAgCyMQtQ8X+OQnbJnrTgHs
	sysiryprGK/vse0+ZTJMpadTiVjDpGi0MFch7YEg/IuZ5WbGT/+0w8PAuAh2hM0rsxyT6bZgAqN
	kiXOVIVo8Va3VuGC/0gj7FSeJaYr4pdbQXkRfkcc7FUMW6z74Szb8NBRRukYtB+5+xY8=
X-Gm-Gg: AZFdTZfhvoFpHICJ0XirbMC1pUtWLV7tFMGFrwPeJpDsUh2DF07mOmkKyvO2tyOiZSL
	WvXn1AHyM/ZHpuMfxqlFd9t520AlItXZFV9SwvPh//Dr0ffQYU3JEjlsWAMgNwzudeoD0LxlPqv
	CATFnqVnVK/eZSiXvzIt+u9CRItja4v6Z1hU49Y8hDZdu/fTeVbX7PrEsvMB2lTbulWcUjsJaI2
	DNHqllohB55zHkP6IKtWhTmXc1Em/L96Eyyo3W0l2JRuBDTcjExEFUJeoNLk6ntOhhLp3ssyYZb
	xqP5mkSCpAbhETOL2eWSvHWMjfGgrX6laGmWYRrgFXt9jIJumz5SHtmLi6/Lczll5KYJbs1lkWf
	MVnXqsGhxTy1ZGtXQ9NQ0iEJ/wpiWL2J7TaJHDgYIYvaYnUWTMnqiono5IaJ10S306vSj7cbFKu
	O7EQnKzi1TmBFayhbfwI/Zb75MlzoFrCqKECEIiD5QSkwe92wP6xlxZCQqF568
X-Received: by 2002:a05:6a00:4b51:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8f0a287d765mr134457b3a.30.1797374274708;
        Tue, 15 Dec 2026 14:37:54 -0800 (PST)
X-Received: by 2002:a05:6a00:4b51:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8f0a287d765mr134443b3a.30.1797374274199;
        Tue, 15 Dec 2026 14:37:54 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef8885f3cfsm3065291b3a.32.2026.12.15.14.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:53 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:SYNC FILE FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 2/7] dma-buf/sync-file: Allow split allocation/initialization
Date: Tue, 15 Dec 2026 14:37:33 -0800
Message-ID: <20261215223743.233144-3-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: an3sDba92V8V4So-Yf1tSEqyyRtxXmqa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXxx3Wodh4gSDv
 wCQRsYwcySs0m+mQ3vyEZ+YvyKpySkGhquo973nA5bBmIj6Ibo4+WjBzniZM9/c55Rs9xMmgJn0
 qCGYNTJjo6WCWJyq6ElkdBafXyXRcNA=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21c143 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=GxDa2rdL_yf8__fSuBgA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX4yGjpO3SM5pv
 kSx361VrIpzMtwLN1jzs1f+QUgDWXZJOUuiVdOWkQUaW2755vA1vkAfQUlS2lSCkL2zxUY3L0fG
 boXMQD8XDVyyNo6VnxobmE344A2vHeb9lJQZZWBypErGvHO5fDGxadS9AJUXPOi/I9+Kr0tn6eH
 wnTvbON3BsTWAbSvZYimIt9oC9OXx6COe3eCveOTfFOvF5t5eXEg+bFAYGRB+q/4wVjsHP6l64w
 9lnoPx/bHhDgBTOUoqg1olz/NKzW1QXZdOa/hrlDJuegxLE2XrjuJfhRuZO8Acs1THFyxDZJLAM
 1F6UiXa2WWDm6hsetRPPeRF9UzafNaW9QAmWGB+JtYk3h3VXgAQcLlcl0q0WmF2CIDX8+L/i+fW
 xCd12DwuYWDoFS99roFzBYvTG+G4sv0ihOy6cB/8HqPBys2rYlhryC8ZqkVF/IsgNKz195aU0oQ
 ioBbqvF94CrGYPjkKRg==
X-Proofpoint-ORIG-GUID: an3sDba92V8V4So-Yf1tSEqyyRtxXmqa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150090

In some cases, such as drivers utilizing drm/sched, we'd like to move
all potential failure points ahead of drm_sched_job_arm(), which is
supposed to be beyond the last point of failure.

Enable this by exposing the existing sync_file_alloc(), which can fail,
and adding sync_file_init() which cannot fail.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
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

