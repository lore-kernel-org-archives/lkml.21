Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374273;
	b=P3idWKe90RdUZt8EUszPLuF6yGvSZRj4XfaJ4eW5iWlZaB/xb8fsXRC95B1TMnvZbxWQ
	 0rWH1fbxMw3LzCWiVg36XxjxX06yNflsIzm6w/15kO4j4T59aaAGMhTLpVfxCTAVD3VpU
	 F/fBpU8ZJeE1inC9c0CdUfKrj4gwmyneYrpRqKzVs3pEdq8IWqwtVKq0RVkSmnSPFPHPF
	 8TwOUHb6uzknUTKvOnXgd1Y0V7O5l8uHalWU+S+SjMhlixsFevQGZ37NrRrEli8Klffhq
	 YzHnLAnmD4al1l8psTOLs4r0d+emniytdAqxSqITkPsZIw/RSEYbzXC35XgUq0T1Z6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEymxUA1N1Os=;
	b=GwR/UjmnYkisO0YcMS50vDVHaizln8i7wkqg8dW+5RurSS/oQdJndRFlEKq4Qj+/lD5o
	 TOhjTXF2pbMEhRfW4+KVkL6wSpJxQ8CfaeOkrXxCvbQedNdnnlHNhBIrkubgCRnrELKM4
	 6snA0iUyTMtGa+XaeL6CklnFdUmqdyOuFGsd/Qk4I+soaTsyh3rcNxs/jClJbx4GvbcNv
	 kwtY8OEg6UQ3nMBVTMHg703QsKGz9Eu2JhkBxMNBoLlq/sOGlPYSgbAuMeAD3twO8EtRE
	 Q8/dyENDPw7R/Uf9IO2N7QvMNLggbJ8tRO6RGMRBtV3kWHfauIjClRA8fSubtIK5W/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWyC3cAU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihiRDlRq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98533606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98533606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWyC3cAU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihiRDlRq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLHEuQ1584025
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEym
	xUA1N1Os=; b=nWyC3cAUqB7Fi4/7xYz/SL871jSckt8MOIgkN3WkOfZ4DtPV8CT
	EEpvEebo78TCOCcYv6eyawteXLGJ9uiFYvYZM5ZJ7kxnN/o/cfdXTZSyLpNJuhW3
	EuPe1/sYiwQ0GAWpILnAqQm/5vD+ZhAQBH1VwNAKHn4cLtuh6M2Jt3DRTJm3gUHz
	FF5LTt1eyFcAUhxsM2YqetUEpGsDo0irn/Jd5wJaNQnaeNaXEqIewpxG74alzi/E
	y79TSUAVbm34HMb1Ti6ru5+h4FaMfcGMsc3fZwTSWh0XXjNBnyFC/D3YavLc78GK
	con1YiVqFLiHKJMJmsR6UeJMmDT+O2GITgQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgurpb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:51 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17334f36fso12522995ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374270; x=1797979070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEymxUA1N1Os=;
        b=ihiRDlRqyZ1P5YmEcO8QVteMYhGEIwNsFF4iKghFUL+gtbI2i/idmvpXTrHG6Fix1D
         7kKQ2mBGv5XSGxcclFZwTHwtXZj+3PWcprEbxSJNNs1rs2NQ+fryLFH2mcssDtrOUb8e
         Ph17Iwm9Ffll3z0bSrmxyItdg31Nk1LG6B5BOaliYemPVgyHTsiwe6HndUvtysQlostV
         xPIPcMac+cb7pttWhD4NHoeTPNl4ssAGerZZKCEtHKDjMomT+QfOOX8WTtisxda58D7j
         u7IjR5UVEHdDMlDdpbv9sSMW5S7ZsjGf0d5os7Bgf8+py1k/QSvls4PUh+mgbtDJw3vW
         pihA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374270; x=1797979070;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEymxUA1N1Os=;
        b=ASukNaBC/Lozid4UELSXEIcufdHeo5yeIukB/Au0pqkZTf8jNMUvSDOG6ScQ49MiUX
         3jFZ9KdMA5M6NFlAnw2QRXUFILvORJp/+IAJQP6qi4ezDjLJKSeZUcVER8+/Q8zTozRz
         IT5UALy/nwIjriugWsWixlx8KE8FuFbjTmhwjDX4ShHHfPQj2uqRTA1dUBVkZVGS0uyo
         Q0PPVRfjNYDYXPCcu3wYypxwXDXM6zb1rsQtX0DxcDodyY2AQHycL7TwtbDR2SvMmsQp
         dMYA4XHH2VVZ8X1qX/M9UmjaUceULpfC1tFQ035qwuW5gK8hRmB/1QRS9q5SIqV3YkUl
         pD/w==
X-Forwarded-Encrypted: i=1; AL+hErF0o6apn6cnuMnLn79ArJLnPyj09Hw0B1ruPle1WuUptR6GbwCTvFrd6z4H6aQfeLaOXD/zs7eH3z9Qhp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZb/tCfITedUzHH/3yKHEQgdwAY8q5ta79puSSnvC6xXv6p2Wh
	WbV2fLT8eV9bdZu2p9ytBt5FBAfzvqrfQLpmMF8Y9tG1eVZ7dexeFzWSeCH1tL5udgZzzUQuXCL
	sWv3aW8IkKr6vzeSgd46dEnslZMJrSFOdUhd33f6fLUm6AjEt1eZ8+DJtuXe33wlf7Ho=
X-Gm-Gg: AZFdTZdDSwpMmZnPwTC50b5f1ls8MCdj4gL38ToBHgqXHiCOrLwhuV45Ucy8LyFwe17
	7gyRpfTu/pfCZeOPjGt3e8v+VbrHpedhL/gfD+UM+7nfHc2Qwf9FvUS9jmTt2ggVBg8CYPFZ/9T
	tLPLtRHilTbjD6gJsck7EZYalpGdeX3jQ6mo4OabNF4xWvYkOWyR4wWj44vxtphUZoS9bVJSEHE
	8wnEkCdB6GaOoXe6kP1FsMkqrWEhpSrIariyVjqCCC6bwvYXc/x19Kznk7gNYt5XRdgeoJ+yQsp
	DD3Tg4EKLLMW9PvhZ8Qx6r7xO6MehDJg4JVolSrpU6JZTnSa4K2PT8alM+rV94/tRZcXzCBoPTX
	/0ZBrOuPolVwpofp+ABPhwL/mZt6zvlT8zj+pJwekGYobXb7Zuber+VE2SFZD5ZNdfkJZh5ioU2
	Xu23rAersEcq8DIFucqMsrD/GiNsOqL1zYooDci5t9VkmE9YhT1MX6vuc/D+9m
X-Received: by 2002:a17:903:3204:b0:2df:a4d8:57ad with SMTP id d9443c01a7336-2f51f2f85dbmr5615565ad.72.1797374270510;
        Tue, 15 Dec 2026 14:37:50 -0800 (PST)
X-Received: by 2002:a17:903:3204:b0:2df:a4d8:57ad with SMTP id d9443c01a7336-2f51f2f85dbmr5615465ad.72.1797374269984;
        Tue, 15 Dec 2026 14:37:49 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e4b3asm28605295ad.8.2026.12.15.14.37.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:49 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        David Airlie <airlied@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Marijn Suijten <marijn.suijten@somainline.org>,
        Philipp Stanner <phasta@kernel.org>, Sean Paul <sean@poorly.run>,
        Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH 0/7] drm/msm/gem: Various VM_BIND fixes
Date: Tue, 15 Dec 2026 14:37:31 -0800
Message-ID: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: HWzDBfubVBV4fnewRRLl94JiZCLT5VBN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX6WJioou/68kc
 R3qQ7nNvX0fGI+qZj6CZM0f237bKZYqp8NjW2CC1IWnabSTBKL9V47/Htp20giJuWQMdQlnKiPd
 xpxnr4NsSwLi/1TVyz+9i0fUKTVZxXc=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21c13f cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=I43Fi3qS6dOzkz3fjb4A:9
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX6cVAwU6NZ7tX
 tQEhPYWDb2YlTbxC5m4q3XBap8hAluJluB/j4U3uq7odOmWTirVm0KmSiZOGdbOZwawKvnoi+Zt
 JoR80Is713kE5M3YRsX2Wu25SDZXvF3E/bF0BvmhpJ9SL1VvDF2J+HtQ9houxy+NtWyDPS+InJL
 2yLEbIhxAf6zovnMFgP9YbOXyuYkEY7W+wiQlEdXgyFZfKUkccOkM1hb7433Ptbtwq4bkL3VzR8
 pMHQJFUIpKgmdJlHEm7QOLmvFYdcDWwN/E4ry4EIorQehZ22Wg01KW1qemqUAv7SRhBkBRMJh/m
 YvkIAbOfWQmv+ctg6vP75eQ3qVGHG0KoEZeLBP0MOv1LfD24NNbcNlSB+BVNJAc9Nz2DEx8j4a3
 1UZA1Vke7hSKHhO740z9nGQbiVvXaAUaapVTUTDPh3pcatxolVxoBIXGU6UdMDe2mM51LZ5ZZk5
 3Iij05qeQaIasajQh5Q==
X-Proofpoint-ORIG-GUID: HWzDBfubVBV4fnewRRLl94JiZCLT5VBN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150090

The first two patches are small additions to dma_fence/sync_file used
later in the series.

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

