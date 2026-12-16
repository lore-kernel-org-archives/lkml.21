Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463153;
	b=SG6RYqIbvPXiBa6p3RobbOxe6lp1Qu8LzdYhosE+e+ENiHoGmA2BSB3QH2cXb9MW132+
	 EaCzSoDBShrUn++A37LpUIlkgkJ3o6rSRlQaE1+Vwdvx7Aqc/lI5Vk0TBGrOreD+IIkte
	 AETRWzbAsF2d204+1hIO+dymXnSKpVpb9RklSZP5Bj2DR8izFL3p30RJjAVKohY919C4t
	 +82ArBCpA7aWhLFwfWtPKR5C2WKrru0+6gBJvguupA35TA89H2D9c575mFH6Ifwcn2ztT
	 x0PXq57k9zTTWC84dVnfovBoGFu5k1TNaHFeQq6oycpNT5vbON2lPxZx/WLH+WcysxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3ZNKHNk0cdKwtu/KUovopHGB9r4vnKOMh+1LxZbncHU=;
	b=UCqRpRjLM2uYpj2VbMkxFZcVDhhtdvC1sypSY9609t8tPTXplItyN/xpYkrxgJ9XVMW4
	 /hT0ZUWckrwlPbzeAZTOGcNT3xe3XPgyvxvPOm3zJL0/4ZyGJ37qf50hthWqwz4/4jh2S
	 9zgKZ6uop2Uov5YwLNAd5tHMqwnCZNyBLxXI5az/DB+iCoMqHr7TAa5cnn1rMo3AyTDcW
	 2hf9LgkbpCtzqbqXKpTbhhmhzo7yeidG9CXEUhQeJSJC+MKGjtwKS57p7sHf9KMLyA6H5
	 T51ty/uU5nDHAdbCpDXvikzipVy6wysOcKDQNVpizmwtkJZmmZ/o7s8WekHrKob3pxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RNLMPbMm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChyQB9Qp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B2E606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RNLMPbMm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChyQB9Qp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6kgR4079044
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3ZNKHNk0cdKwtu/KUovopH
	GB9r4vnKOMh+1LxZbncHU=; b=RNLMPbMmwhbQtiDWhVdQzRMZZ1dELP/3lBB/tS
	RzEzoR0orAqvX3LJEo80k2WdO7YbxvyXhx0+U3mzxn7VmqOJlZT7mGYPJ6gwYp3g
	y85X8rH3ucc3n4ALL5FMomUKRX9aZ8u8n5H686ZrJmdGh52ILa57iIMWJJWQRWKA
	r9Uru7M3ilNP1yCq2ONH5ITMTDyz01xa81J8FDofuHZEiTAKm5oVoCAB/yUuUb/c
	P6hNIMnPZe5ActWf5XsT2AtoR/Xb4RKO3w7Nvp5qc/61nUtSjRL1R+aU/nGfyDcU
	Cb9QOiOtBSH1wb0GKfWhy5XTPTCtZZGdCkFqurx+n9sd+Haw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46ke98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:10 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b95f6de924so84226a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463149; x=1798067949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ZNKHNk0cdKwtu/KUovopHGB9r4vnKOMh+1LxZbncHU=;
        b=ChyQB9Qpq+/wQ9yIQ+Ul2E2wiFBMLqyuSmvjF55moHs6VPqEPP2WmyvgQa3Rf0is8l
         BCVtptAewxMFHuDkoEHf9y+cGftFedtNhDiagMXsdCLtOb5Jv/fMeWBAL4Cz99GikjwG
         046sdLD0CgRFWwcYf5NzZVfIJjjcu4d3zlIg46UdNK+MSeujnt+HEyek6IrN8okFfjZw
         TWSBFJxNQoyBP2GsruvgfrfwoQPhrG+pUWdstFvRFZin8RN7XVelZB96fsqgFJ/hIUIv
         h/90nb5fNTaQrCjJBlXmKJD5MIs06J2qC7HMNCpwTDs1ySFlpthouzquS5a8tXqlhX6P
         TU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463149; x=1798067949;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ZNKHNk0cdKwtu/KUovopHGB9r4vnKOMh+1LxZbncHU=;
        b=doGpxukAdaYIwDZpA/cF1izC1S459mU1a0crYtefGb8Zvryr8AMJdy3BC5TtIRjHgN
         rI3OcHV/owwYzS7fv7gzGRSS8oaSU3vIk3lOOdZ+TV3QDXrWiN1SDf3msSX8ptHAObB5
         MbB7OEIPWwKm1QhJiUkBixBvhzrB+2gH+OuBgX8NqlwTEVz+AaArobzVd3fuwJIFIWBs
         yAOuMedoGmo4rKGEK6dcjD1XomT8wrr7Zpkh1VVbSqZlvJFIKF+7hBOViSo1gNKPNES5
         AnatjvaHCofo0r/i+R3VojpI3sYj6AXGDo1ngJLD2juqRW+OJ73vLMdcCvXkws55z2Cr
         S+mA==
X-Forwarded-Encrypted: i=1; AL+hErEqA2qymFkBUtyiegdXT6n+MpFTK90sklePZrqv8uCuO9TnL6mpBF5/K/euTPdummLzkFUyri6rXAKVU4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7ADqLTemJEqWbofNUXkL7pW1hTQNZviFhriFuJratjCfp4f7B
	oq9UglemxCqF+bJr+ZLp/FqIUB4+kMsH+hqDveGYAu1E1hTpcvpnbz0WPVryR7YEPm0ak9OXxjK
	o3C/Wkh5I3Kk8sXCkbtfK+J08x7VGn7JxrEcZsPkvnls+oVrhmSKvdKHU5Amy+UGUU0A=
X-Gm-Gg: AZFdTZeguforHpgAHsoyRLnKrTqbxlRbkcdf+8FGQUP+oJGVJBXKsdSDh8Q6jIkKmDv
	fY0tR9n4rwoLR5jWLDeSZCSaaKDLVsKPs9y0ymvn1qQGGZpYcFf6zPQM3JQ/I0SbMXTIHek/Kni
	fGNJBAtbsJbkfT4kHs//q1aSf7MPA363p4kqS9HAr97kDnYvVyJFb9qPHWHWnCfQucIiWJ2WQ3H
	ucQJjOACrwQH9EoPhBCPzTUGgN9GfaFEngmwy5akpBBJU0EIBVwHr8pZxFtlADgTsE+1Gwtq6df
	EfKzlzIt32XbVU5/ShVtGFOo8eB+/rhm0vEzqXiaggUAeIcRm/qGWBp0GjWLEHwdx6JgfPkdQfb
	NC0pdSnA0viN9loe0Sj0BEzse6jxVjH5PQ83bXzspX5kGcOr2/zWHZkqbHYmF0bVadum2lILtNz
	jG0BkpTuseS73dQGwZLq4F7HV7JDwwGvpTUn/YCCDz4Yz2qw7iRWBXyfkmEd0u31MBa2sdEBqp
X-Received: by 2002:a17:90b:4a12:b0:3b9:6981:a242 with SMTP id 98e67ed59e1d1-3b96981a37emr308128a91.31.1797463149361;
        Wed, 16 Dec 2026 15:19:09 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3b9:6981:a242 with SMTP id 98e67ed59e1d1-3b96981a37emr308105a91.31.1797463148926;
        Wed, 16 Dec 2026 15:19:08 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96d777485sm7499a91.1.2026.12.16.15.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:08 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        David Airlie <airlied@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Marijn Suijten <marijn.suijten@somainline.org>,
        Philipp Stanner <phasta@kernel.org>, Sean Paul <sean@poorly.run>,
        Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH v2 0/7] drm/msm/gem: Various VM_BIND fixes
Date: Wed, 16 Dec 2026 15:18:45 -0800
Message-ID: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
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
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b231c6e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=I43Fi3qS6dOzkz3fjb4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: Bt8Z92bCokZO6WRFTCUM_Ne-JjTs6KI6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxebOH1fwQ9Xy
 3xtoqFnk3KpDeJ+AFaoVscErwZ4jceNmbSyPDjClH6d9coj3essXcCHZyA7SZtyCV27bHzOOFYp
 IP0YYGicyZbZZSQr9DMYtHGkZzVW4y0=
X-Proofpoint-ORIG-GUID: Bt8Z92bCokZO6WRFTCUM_Ne-JjTs6KI6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX0CsRZi1tMS5x
 Tu6dRWw4yrXNeX+zzH/Gk4PJ67d8lmt5eX+BpSwhD/TdCbeJ0NV0cP1CFN+s3SmtXBCXQ47oQJV
 p/5XYqd8HBp5xyFo2Eson7QBIQKpWJFlx8cSI5deS+bLsXZUdZcHbtTjHwNoibpZSyBLi8ugw6W
 eYg0Q0VQCWIoIAhIU6o52bmOCBNf6pLSDiqPuyzKo4myGx8lItaVFJEr4hGx+WC2FkjZqsO06is
 SqbZRkrr2ghxWbJDweOmfrqxRMPUBTAv4/MlZehdqidKczKJlReyP3rlsMrHeNAQ9nnFeaQNSMi
 eyjZTIuOyghI317dZuImRql39NaZdRWxqncLGfV4YqUERrlD5ovVVNGbUnNgGBflVTIsCzNeOB9
 j/zaCUeqDZNRtEAzV7u3C+0zNSdRNY/KtcOE+17djE5gecuv67150PHCS2eDCHvu3jGuDYP1WQD
 efcimh7oFN6ORNUQT+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092

The first two patches are small additions to dma_fence/sync_file used
later in the series.

v2:
- Collect tags
- Use dma_fence_get_stub()
- Link to v1: https://lore.kernel.org/dri-devel/20261215223743.233144-1-robin.clark@oss.qualcomm.com

Jiwoo Kim (1):
  drm/msm/gem: Reject VM_BIND of _NO_SHARE objects of other VMs

Rob Clark (6):
  dma-buf/dma-fence: Add cleanup helper
  dma-buf/sync-file: Allow split allocation/initialization
  drm/msm/gem: Split sync_file alloc/init
  drm/msm/gem: Fix leaked obj in error path cleanup
  drm/msm/gem: Move unusable status under the VM's lock
  drm/msm/gem: Add VMA map_fence

 drivers/dma-buf/sync_file.c       |  30 +++++-
 drivers/gpu/drm/msm/msm_gem.h     |  46 +++++++--
 drivers/gpu/drm/msm/msm_gem_vma.c | 154 ++++++++++++++++++++++++------
 include/linux/dma-fence.h         |   2 +
 include/linux/sync_file.h         |   2 +
 5 files changed, 195 insertions(+), 39 deletions(-)

-- 
2.56.1

