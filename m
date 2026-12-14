Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279356;
	b=KJC2nQljrHB8XDYOlrt3oGsEEid1CGy+ej2Il6AcLyX2M8VS3pWSUWQdADC4HD8FBetZ
	 IIyHXjTl6oEp6igNETPVnEtMQ9a3cA/Hn4mWgyY/RqGrkRozsupYVphRt8ohfkvS+QsXG
	 JIMJ+2VK4XqvNHppN4L+sfhtKXTvlPec13NPaKsDWfh0Mdx6LYSfJtWLikLnpI9cxo64m
	 6E4UxVdqibQTHq7deDhTw1ITd9+lhK76CVAWcH5VHc95VEldWNyDpZgfiAsQm9xEXRrWB
	 2V+Yv6gT3KQnsLeh/CNEdaGLKvEIB6746Yj15DRywakCNZnLpL6yD/GmxjBi0sGJ9fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQk8oLHRg0=;
	b=naT0KifswuIdRR7Z4X96RU2/v58HdrHkpg6iApiobS+EEC+MeSCAuCkFgaP6aCtwH3gQ
	 cgQS4pxpENpL6r0ifSuDQndsEdsNXj7gzLnrXTVTih0ncgwO2OLqKw2lZ+29Y4ePzzBWv
	 Nsxq5i3e2zVGzrEJTktb2t9xZqv6mwMhrvnkzkSf8Xiu01j05XsaVXB5tZZS3sry7Mxus
	 TfbTQAXJjZL1cCWBpeNGShknC8pGBbQOD8JHc45wOT6Uucf9Nk72HBSNDmvoYjJLmfdQo
	 SJkOV1ELy0AT52f3LNA9oVxaznOJ9FhpM4eqbDty2EYdDL9whjhze/mqfOcvmlNimRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDflk0VM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTYEWEZt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AACF606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AACF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDflk0VM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTYEWEZt
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9R5m3194320
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:15:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQ
	k8oLHRg0=; b=FDflk0VMWTRTHO/4BJ04V8DtIiJt/CvTpEzupy1p39gwSWswDCw
	C2JJgmvryNyZ1ZlnzgZOAxizS6FTyKcA+neaCKE1dXR7nn80qYki+p+r2NotxsSR
	UCemqNoY5EQU3jpU8bdufw36JwYlQAoA5ZDVwDTURNx6x56Ux5YaAQ7w9XCbkNA5
	muThLzDp/MZPyKLZq1nN8G/k3XXCnOtLpcCUEpl8BbbbR0glZEeUbrQOwq7DuCjN
	FqbdpdCOSLnWraaw3qC3efdQa8UF60MOXtxI/iJXPdtuP5LcovahIgXjL0xhNvlF
	0KCzkx8Mtj5xkNcsgMVOM/ATDXVAmIfwwDw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw2xtk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:15:54 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so4531078a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279354; x=1797884154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQk8oLHRg0=;
        b=cTYEWEZtR75XXF4FG8wpEEQs/XwGKDaBHFQh4PjxK5s3cxpxfeGSJ3xqaq63G9brp8
         qQYBfDzyPk3pEJI9SgeARGDXlxpVbhJftEkD4zrMEiBVoG1DvGhqsoC8aytN58t9323d
         lhqZFicYvd3DlpFiRk7Tx7TpK3c070U+aIxtKHRCnESUfpLiS7CZi70oE8w9Z3pEoLyR
         g1yFmWXEuvLl+wbILQXMOgeTeeB0Z6PFm3KfUrOlN2Q0sm2nthHa5hSpgfgDQ8/txzUi
         ut8hJnOgkzEqnVU4kXoWUTkPja14CpC9hM6ABQ2hZQh7khYn7yJCSSP4AgUBmJWr0rMG
         IHHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279354; x=1797884154;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQk8oLHRg0=;
        b=tVstQjEOXdFoSDbfV+JmsYAvqXszmKhh2Vryoda78XAy/GRgJliQwx4hnt3QNKSInP
         XH5Pb4iMXnm+lBtrtjLc1A7N2MH1y7n4d3wbWHbJDdxlMkMa+JhG9xK2yd1xF64bcL1L
         TwyWzXtneexG6oNjgSxRSxZiQrlyzqghUTokZyyQSMjHGUmIrFpAP0QUyHa11kChGF8D
         E6QKcaSMxS1jNdBTc8JnIqeDstgtefu+WHt3C8LxHRO8e60nMqh/5egZ5ex1LsXhAUrM
         rq9mfhDvpJ9lROxI0KRpODawdQ8iBHvRucGgUxg/68S8age8/FKt6WlfKESMF3K2MRJ0
         Z1HA==
X-Forwarded-Encrypted: i=1; AL+hErFup3+qcLAyvEai5QqqLiaeQE1k5l00NlrQwsQzN/ZSNsmtK3TsbJasopjkf3BHzMuYCoo3v3rVrGHtbbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkV5nbVsBVmFXTUZNuBYbW+vlmncm/sxbtaCdgfGtmgijCXoMd
	mIeRvjLwvge88u5glG0KEGhs2+p6siRFI75qXZSki1uXLapby5mTM5g7VjGwxJRdldlnB/8KWuV
	uHP67gXnrSc0i9WfZGpn+nDN2ChP4KbgeGUf9jwR7V8kWKLv9eYYjZbjIjOZToyZya+w=
X-Gm-Gg: AZFdTZeNgklNVgpTRiz/pMUdqo6birWHWgfJRKQhASeBX1UFF13QdKkAeDgycjHuCW3
	FX17hfJdnn7+wQNDr8ZTc6eg/C4GoSSi5O7AVLm/JyQwbm+eLyIb55y0KTlEAyTLY2tmgOAGZVX
	HTzFz+4grh4iyfwFjZe4670neT1WFmOzgaxSSPDHC4v58hHel7AzJnMT4Bofu1RVwP/tmG7VUi9
	zhueDeVzdqPNM+hzKfepActQCWhC94r6ok8YGnW2yAp9Rb0/2Hx5178onTZSd/dzSGrXCtFafXs
	p+gthseKJaIW25ffOayKEV8v04twtLtJ5bY0jO7SkVHYzeiVQFO+pUbGjiZGpjhhINAzCg0mD9T
	AekIgIiQnFxTxA5usBm24DLZx1Q2/iKSlIvuNstAk0UaSVFB1I3GxeFtZPIBVP9cHcF6jIQ/MSJ
	7JUQcPsYly+ST4U63Nlj206ob6xDnoiIEiKv3gg7wE1vBSRQ==
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b8ea002959mr5650570a91.29.1797279353791;
        Mon, 14 Dec 2026 12:15:53 -0800 (PST)
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b8ea002959mr5650541a91.29.1797279353257;
        Mon, 14 Dec 2026 12:15:53 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5ed3f1sm1484627a91.9.2026.12.14.12.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:15:52 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        David Airlie <airlied@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Philipp Stanner <phasta@kernel.org>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH v4 0/7] drm/gem: Add some cleanup
Date: Mon, 14 Dec 2026 12:15:35 -0800
Message-ID: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: u53tzXIMM2N87Of-SZf1PktUdASzt8kJ
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b204e7a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pmFJFYhysnllom5_MlAA:9
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: u53tzXIMM2N87Of-SZf1PktUdASzt8kJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX2Gd3Zc7qFVgo
 uxo0WGaT5t4crcQ7fa83F4UVljxj8T8w+w63nX3/3SLy2KfERJh7ckom3bbdvBAhwWuD0V0xjyN
 cNSen+unbftGFEYYBWcd1UsHmS9fHQtVS04qCFcq4xCwc4Q7TgZZYV8x9HvE8fA8GRkdEhfUj70
 uyynuId9WlEnCohj2OxRFp1ixBupVTqNBo+0llsZ9Zsu9baNlEYiKXbdrI/gra+pIjF7UIldJQl
 mbbblKYndjc+rs2hyyvZa3F5LxQVUsHna59xCr8GvWOnk2e5qWLzx0H0q5uyTOkWAGnafkocD02
 gpNIJ/8erL0my/ZqCnYjblSx79th3ebH268aAPaUSKxwC/1JsSBxi318Xum3Z9a7Jwcfr5+XMU5
 7+hKfvwZG6PVQ8ZXyFk7nAEg39oe23bhayog8bXIVJVFjcWX6LOe15MScDaMGq3p32n/Z/6TKSi
 ytxN7s6nNG+vd3J3Fig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX6z81GT6BM9N3
 aIGBOnHFy07mV4uBsOjiyXdIfZqlOmTH9oSaRRC5HIoPt5pRja9ggrC8L+nhix+BAK4/p7vduoR
 ZSV8zyp+isSMtPeNkUySn09gyGTJCAg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140080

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

 drivers/gpu/drm/drm_client.c |  31 +++----
 drivers/gpu/drm/drm_gem.c    | 122 +++++++++----------------
 drivers/gpu/drm/drm_prime.c  | 168 ++++++++++++++---------------------
 include/drm/drm_gem.h        |   3 +
 include/linux/dma-buf.h      |   2 +
 5 files changed, 124 insertions(+), 202 deletions(-)

-- 
2.56.1

