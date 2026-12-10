Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946154;
	b=y2tItWqZ4ioC/0/eOpPSla74E1eTXhr+u3rVaNt97A7/djbHWSf6ayG5BC/3zsNbXPkD
	 GKHZIFL71ACw4MIPuLgUg6VdlEMkexIfbaNVV1OXAgHr8Yr2ML6G4zkZEdMaGEzdM95h2
	 Wx2PDUS85C8prSVW6EG6BrutOOROx02p0j7rdfH95JRwmLS8sxq5FuykPkcDwkRo79QwP
	 Zvc8WnanlZ4164vazY20VYTlAUPvvVubPCu4e7cK2IN+LeSqPU/Oa6qQHJAiYD1oFMBGL
	 Esn9t+XIHI9bmna2RuYQbHVuPBnT5AkuEE5ryvTDesUbDFljAJg3/5xt5o/pjeV+ciA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7q393G+78=;
	b=UmSOwtv2x2mEvaD0RJC6ihNOjlMa/vYYfaskDCLtm4uwNoVK+VJc9GmyhCfZVUhsfone
	 hREU7tgmjomJYRF3VB7vJcOsjc8+1tdsK86tRccEh74H8T8o6tBq6ReD7zXcO7QYMsdkm
	 rCPVZVhayTPPlwFLBQsGMxWfaTicbT981DrFrCUgoj8LOb6J5vrpB/YxnMbyvSzFEPaoT
	 KRGApFD2cVs2RLuO7Vc150LVFXuAPq5cKJKzFhEFMNX1uAI1xXOKx3Lh4SDj4oqvUdN5H
	 c7P5+UnB4cv1p9eWxNYI0cRNh94sL+i7tzJt+tHH0q0+IJsGnQTKO5hIBC2IkMXaySA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aIDypvbm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0Jgo+xr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F958606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F958606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aIDypvbm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0Jgo+xr
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAJk6xo1778240
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7
	q393G+78=; b=aIDypvbmkQtby9QspKvgBkPRv2GpEnKyWAwgyx/8nj9/rKYO7rA
	tZic8gvKxaeTh1jYAheHMSyYOneqsvreXEmjwavEHSBZgnmDKKa+xbL4OahlWmRQ
	j3NxbSI5SPwtwBKEaNgc/sQMnYQZNtynwW3013iq41ZWYy47NLrTMswJtUDazPYT
	yj6le9FEgNHDH0b0TPNRE2rJWmOmp6zqIPBMsEvXgvJn0BVRBJ3cFiEMW0KiAflv
	+jb8eXVD2a8XqwkZt3v1ZT7kzisZV86taYYh6PCyKpqhab7g0KFp5jOBOwZega5C
	c9QZC28O63dzo8NbUjQZh1Qzrvg/HzOE31Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd8sry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:31 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so2932905ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946151; x=1797550951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7q393G+78=;
        b=K0Jgo+xrYcWYrK/VEJ9YE9pO+IvvL66BgtfHhXq22htxbYxexc6Lp7cq8d7xZj2FB7
         4wNqaN0ZxRNFJW8sTRWjq1O1TscII72EqKEfhmf3OOZ0061kc+5rvDKYbHOb2kLYYAnx
         Sj3xNao6xTLAh5YSbAMw61hxkhGwrikkEHOWkxdTG+CM+WxHo7AuJDX9VC0oRVZEnl9x
         JoASkJ/UNppSYc/qT9c0v+B5c734I11j48+hHdh7sKapQKlyyKYYtzxpv0sqUqb52cFr
         iAiej36z2LqRKZE20qPvSruK2YmKEM46WSfl8Z1/WHBrajzIt2rFqspLgnl/DPQz/a2F
         fXuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946151; x=1797550951;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7q393G+78=;
        b=mSFE9vqAOjnDYO2/GZJSALtYofit+X2NJkJMPrQ1mcgzy6KyLpE2uSAZX0A5XosOTo
         DsjD2KeNoZTs0U3Vn5o/okyKt9w62V3US5gKkR1rw/cDzKuchahd+0NrH+yHFCFRmcbz
         raF4GxglcG/osMSYa017NkEaIdSntW93JV5MwF6IFWftJgrUV7tfUespZrRSupmDTYua
         jXA1jQCQObcqlVQRgiHy3S6XOQNqjUHVGCH0TQoD5evK5KwSURShfCELZ3hL2Dv68Z42
         3954USRJq9z+TKKvLkw+DSSjguWNlaEBVdxIzGGTRaSdRoAFzOvm/IMHD1ku2lIB5L7G
         fZHQ==
X-Forwarded-Encrypted: i=1; AL+hErFfiVGMRJv29AdmCqrlVXpdi0IrdraW56iZTpSaL1FoeLrF1SrSBsLe2KJ+PslxGJeLvoiV1Fv85XLEK7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG0csprjDWqZIZzcoK3TdZ9HZ6e9GOOU6jUhjWYAVlaipKS8bn
	VHskAkJFwnnzuQbXAL1C1f+aNVEsF7CMUYoD1Blg7g0P9vjSZfBmqyJxDAarsgdxPzjo1QSvtmZ
	6RhooTcwyBMNqsRIVLIEvTZTuF8s2cQcCVev+/1e+HQfFFnM++MuIjUwc2Dl+/guK8YA=
X-Gm-Gg: AZFdTZcsxoZoBjHv0Ztd5GlqCZP0EnC1RlNZJr+JaC13tC8Z+5RYospuzx8kAm8hMKS
	B5YimB/MbkJVIKPszN1ePfIG4zZxGKYnW4C/GyKkRCtEYffWe8RbQXbSF6bq9zSWCCuLj5DuVZI
	C/zY/6Y1UL/Q8TKSUuqkwizacLLL71LT5SNOO9DLLuO91Wd4IDmyEx/IIQclgEGZu+NFyyw0c+j
	FzVAVz+WxD19rrhzzPtI7NU9YoVQ2cBSvxVsn8WVbdDoUr2GMPBQx/dmKmfRXknEe/aDKNoekPY
	DRLZ4YHb0IgrlfPnWjOiM7ch/O5bzqIIRnb3S90Nn2hjXODbPBNUS5jeu+YqQBQ0vhbjSaqPkRF
	ooKtXc22uxkzjNu8ce8/tTP9/2mutIVRLPelHZgCpGrQT+aHdJkDozeuUawTDoKci5G9t6ohiAf
	4INWZnGjbIbLm+hTu2nexyktbeDYXrLwQ9dOouEzi/MkfvhPWiTureMeZz8cnL
X-Received: by 2002:a17:902:fd83:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f47ba08ee5mr9093385ad.45.1796946150898;
        Thu, 10 Dec 2026 15:42:30 -0800 (PST)
X-Received: by 2002:a17:902:fd83:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f47ba08ee5mr9093145ad.45.1796946150458;
        Thu, 10 Dec 2026 15:42:30 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d0511sm3130245ad.5.2026.12.10.15.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:29 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        David Airlie <airlied@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Philipp Stanner <phasta@kernel.org>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH v3 0/7] drm/gem: Add some cleanup
Date: Thu, 10 Dec 2026 15:42:07 -0800
Message-ID: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: wsk0ClK9aEluCJhwTrGsw-9IJZliDufV
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b38e7 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=pmFJFYhysnllom5_MlAA:9
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: wsk0ClK9aEluCJhwTrGsw-9IJZliDufV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfXzCzwSK7fISTv
 q/6ZPKGmSkKDHRd/gdI+NHnN4JA8Z2kQaD4TkN//Ee60MRnmXBe7CVMEzfHmsZ7S5mChEURAylC
 QWGN2aCtN0mCOysnMJJEYyRU+SdZN2iY/G6wgHONyOV/810jTdcbZDgYkEpd5h9SEdjFhyRHNrG
 jIQEZVMApPkjDi29UEneilfcjZo4uFV9ygYTIWqrd1y8oNJV0kkF+zxxVM+qK0MigOMUOVp48n9
 v21Mbs4V+35E+25HKSidNSyFYS32e0CKom1wir1GOP2MY28Z8ztlgPrHdEqvQs8j+TNmZh4jO3R
 0lusKQXSfewabsyWx3bLSPUzr7PrgURgXuRdLEqKxsgzMYdwI9a+hGzLm7CSNPNs1TqppfhNH6x
 0vur8iIL7KcvR0+MzAhDSCDQwJmF/oj3veENo2vCZM7KtzunfLN8Rc4ET/WrEz+7lU3in/Vna8v
 9iYNiNrA4TeNPaNbrgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX46hJ/G1bjR0p
 WrLw4xtIloFpaiL6tsubvQ98hmtKGfvNKz8+YlXrJFEXlsfx8CdtWIydz0HSZlSJ6CJUC4nBjZo
 ykkzQGrqB/8VrQYzD3hy1Yuex4IdwXc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

I've converted some parts of core GEM related bits to use the cleanup
helpers.  I also added __free(dma_buf) which was useful in some of
the prime code.

Rob Clark (7):
  drm/gem: Add some cleanup
  dma-buf: Add some cleanup
  drm/gem: Use cleanup helpers
  drm/client: Use cleanup helpers
  drm/prime: drm_gem_prime_mmap() cleanup
  drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
  drm/prime: drm_gem_prime_fd_to_handle() cleanup

 drivers/gpu/drm/drm_client.c |  20 +++----
 drivers/gpu/drm/drm_gem.c    | 102 ++++++++++++-----------------------
 drivers/gpu/drm/drm_prime.c  |  62 ++++++++-------------
 include/drm/drm_gem.h        |   4 ++
 include/linux/dma-buf.h      |   2 +
 5 files changed, 67 insertions(+), 123 deletions(-)

-- 
2.56.1

