Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458839;
	b=Mv+6M9WzVAKEatqZCcjQexdtpgntFfLOI44kPjU79xv/42Xg3ie5DgLuCrO4UVF/glO6
	 XXyK2ftXH3YgNtp1kk8BY0G5crDnnIgOhDmIM/ArvhM54wn8fUbvZ1xrkSFhkcFT1xrvC
	 lQx9VY7JjqtJC3ZOAyMeEeND+3nJmosV0m1Cb122NHErlr5JsNKutkJ1B4X1g3zKsOiAI
	 eDw2sfLF9OoY1/jtDey7oQFbgldFXInym5oZpOSDhDUo47XcRdA5rjTuc4XtO5pkEZLjx
	 8/reepr3+QhcYurDF8ZIwDTV/y/l+OKseVwFk1PeQ5inCcRboYUc2YFKFCNXAaxsKig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
	b=GSznUqjSO9Kx2tEurlH4rpQsFjauTSy+NkKaQL+8gfTuhj32K15+irR6RV9fIwdrRmGm
	 seaQveqKocO8c+L/l1reqBpr5swxN0T5SxG0j5IW/0vxRR4dCJ/C6YalH76KtszeVfhuQ
	 kE615dGodVp/qDEk+I9c5vVgLei7CGrSfLiULc/+U08UPfhZuuRwOvGcisTOeCtVQGv2u
	 Igxs/lWoVqAO+lGPRsvLRHIvU70C3fUE0rgxm4mfeJr8y8+UHQoQSonvbaBsBrTvsn4uu
	 XjRVpq+5zWgAJ3nGOMqWdmbgpxGmol1Vy5StJ11sXKXEeJFMLcC+RuVNqZQJIxQesVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJeElU2I;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bqspMwcY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EDE60A2611
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77EDE60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJeElU2I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bqspMwcY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6auZ854774
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=; b=jJeElU2IJm8ZGOwE
	vDQjmcDhtLCkhj3eCKDUO3pVwmd77Qavk/81tJz+boHWAFtdmQXXrLT5p/kE4Sx2
	g5trU75xoS71GyDHVECxbQQ9/n/QX99KXNqFC29nTtX01U6wEOPaNa200cdCWVK9
	zlKlYin1VnKRhPUp1egv4zqVEJ3U4sLNfDwqqwgrqJI9Lu4UFbIYNTKi7gTf6Fpq
	T1quBC3H/eYEqByIbXzI+SnWGVCJJ3fERmH5SPy0/sZ6mt6F8FoK2iCGZYwpdYbc
	h6TUMpNZVV7ZRNLu/VTOqLz4JxgK4YAUGH7XvM58hoo5b6tdS/3b+yfxNX860ALR
	0UEfWQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxh7se-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so39879a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458838; x=1798063638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
        b=bqspMwcYQcUfvLCTx6+BZsuC7qadL+XpuPQIMDMXEdR8Qm82ILj9NfhlNsz+O/CK9L
         bJC5waAoNhzoIJ8ynM0n164ah7KseWjSRUypnyO3pJ+e97nU7VfQgH47fJ8tgkOyES+j
         C45zn+YM8I+nuAp0nE4rxLCLHNQUJnoecrEFOSr9n7h5a02VdMtF2NnM5/Dlgvh0f0iz
         n7uY2JHi3DgPWoZaxydSZUuPmrtjDy5ZxHzM8Cu/nDARj0I7S4YM9SAtkfhohln4MWY7
         kz2+8ZOe7/9iM+ZOUM0hcQfXrjeFltWvnp6kjnnHE2mK2Yh1n6Q+4blg+N/BNetlQOH7
         fsjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458838; x=1798063638;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
        b=1cgF3irPQD0p4255ihNTL97w8t6Lzr8BdKu9AeveGK+i37G5ptB0qlcPMTADWxjs6/
         LivZFJLv6fXNn5ZwwPPnyA4ZGAM7Jm203liQTFoim8qtaNsCCuG2uNpybc+JL5wnbPhF
         AFVcjVwtWWHZggOZp5PDOGCWaIsOSb8LEt4tO0QNvSj1sO6plAPUe8D2l/pwI6TiGvHJ
         p8GnOyOfVDWo7GjxJvPtYhpVxsEZREFxKl08hjPnwFrJTkHRQjFJ33GUJSMUah3JBio0
         fkj24u6Z/MYRONYsVL6OlO1GahZv/ohpJuKqWBpyS45XHdbg+RDNtVgn0a+Y0w5I3f2T
         kgOA==
X-Forwarded-Encrypted: i=1; AL+hErFO2aCeHDQeUaoOgD3FXlkIFDLbR4A7c3e/o4UWNBk7e/aWm9uJKMkrzT5/GZtrevcjxgWkWmQ7IkvIrPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy6hAQ0v7SjptYVY3fIN73OSHvXc2IjLfPA+mYad4xQseilXfI
	dBRFSYDyRiMmAjAWiNGvZvXAw8Zpm5XGzvInnlMFxgSmT55INXbc89C1ZRx546aSlB90TgNctvt
	ZElmS2Jng8V/99CB1OUw+Wa1hzx0NJA78pYBa+lmAsX2BPsHqbaWPOspKalRNQvcJ+K8=
X-Gm-Gg: AZFdTZcThtMhgWxUxIE6VcH82/pfeIw03EjXZk4xm1Hh0+ZwBUZqtVePvoyQe/8eqoc
	d7iFuW9W/BZrk+7EDTq5z/GIfSWBfeyW7/I86fLct1rO756QRkFvYNYh+DSiUyTzaCeLNKpdeOb
	FwcO+G9yZfrMIVLwN0qDEqpDDhNsMlnV3Ws5jfeWSxc/ZnIjHL2/MN8UH6ZqMcV6W0tGGW4+fZX
	YKKmV4C3wR5BnDfMs+8dCg03KhkkA60dHwBuy7jBrsetIhxMY67jk4DzHOWI/X0UEdkGMFilgkz
	1+8NUQIsYxILzB5eav5Xmcng2GtRTzRbp4qPuDugoNM7LbuSvEEUqEoqaNpo0CHBBnID5W/naol
	XXpg/ETw6O8DnYf++qqXUe4LW3ZVlRCKD5HDYDuV8Te1aVGhzCqc+92xoRVA7nQyMDczOoj9Mnc
	faxoaJNW/9v06401P/1sy2xa6zHnzQ6/y/PDc0mNder8cN2KNxyLcEb07/nkb6H6BEfGKIUP8=
X-Received: by 2002:a17:90b:41:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b94c9d32c0mr3052119a91.47.1797458838012;
        Wed, 16 Dec 2026 14:07:18 -0800 (PST)
X-Received: by 2002:a17:90b:41:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b94c9d32c0mr3052111a91.47.1797458837579;
        Wed, 16 Dec 2026 14:07:17 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f67cdsm4163619a91.0.2026.12.16.14.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:17 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 2/7] dma-buf: Add some cleanup
Date: Wed, 16 Dec 2026 14:06:52 -0800
Message-ID: <20261216220702.836602-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: jlKiYDb2OMtLFcXzrfirJj8egZ---9Cl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXzKSaNCksO6a8
 KpEEdmTkXw9hbzq712IHYpaaDtmdGq/wwF9zgeOpAj0w3eM0+uF+KDYME2TTZ92aY0RuTDRm4E9
 yNYaeEWB8n5vhmEwO0FL/u8dIaAOSbs=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b230b96 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zd2uoN0lAAAA:8 a=VOolQKjqcHa52rGnd3QA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXzLEHWdCRnA1c
 cMejOn9tyFOyVK4nDzpwm0R5lb4fDm9L4kzJtlyVru0u9e/svbtxtkTqzYE6W/UEZrUoqCCtudL
 LexBdJd5s/RNc88tLZ50Gw/OZuRJk6OQB9GnR61Qvtp7guPgMqUshbN1UbLWO5Q+mE025DmRA1p
 PixyAYdOO0vq1/2H4QJ0SymDzy1ISqspxb36odpNc+TKea0qLjw4deqoE7xWMff2wIETqI0e3d/
 5OVbm8ZBZsaxZDrqqzqzsGefvjZAeQMfy/C8d0xlp9wGuXCxTDr0tgbdP/Jy6mxWz3S5FP7lJUh
 GiKOlAKscQeuy2H25gcQU2nkUBeUGN8VU5EnWm5y8JaMI8VHdrav7d4OxjpbIo0qDU9MbxzZHTm
 i08KQoX+mw6PGl3ObBUtuXqL7EMFxBW5Nq7vm9uvbKt8pTH7jcLqWwyrWoYHw64hEwdDY5MwWIE
 p+J2HxCzspHozFwxCcQ==
X-Proofpoint-ORIG-GUID: jlKiYDb2OMtLFcXzrfirJj8egZ---9Cl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

So we can use __free(dma_buf) for automatically dropping a dmabuf
reference when it goes out of scope.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
Reviewed-by: Christian König <christian.koenig@amd.com>
---
 include/linux/dma-buf.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
index d15b2b31d3c9..16c026524578 100644
--- a/include/linux/dma-buf.h
+++ b/include/linux/dma-buf.h
@@ -571,6 +571,8 @@ void dma_buf_fd_install(struct dma_buf *dmabuf, int fd);
 struct dma_buf *dma_buf_get(int fd);
 void dma_buf_put(struct dma_buf *dmabuf);
 
+DEFINE_FREE(dma_buf, struct dma_buf *, if (!IS_ERR_OR_NULL(_T)) dma_buf_put(_T))
+
 struct sg_table *dma_buf_map_attachment(struct dma_buf_attachment *,
 					enum dma_data_direction);
 void dma_buf_unmap_attachment(struct dma_buf_attachment *, struct sg_table *,
-- 
2.56.1

