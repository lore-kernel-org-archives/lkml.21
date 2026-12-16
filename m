Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458836;
	b=U24OFe1CMfebHkOHbTzYP5RnUTnkdaunBj6facKgZjqOoO4kfBTZqj5Re/Uaf1HCfwzV
	 8Jri8rkSSGhGW1/sFWCLtftLZid6lnCkdrSuoEypGMrIcnyNXgFxWCin6JbpPDZ7AFSqj
	 N+kzjxO6qFINcRg/SkZL8gdpH+1qF+VkE8Rf4pmxaP5OjL6RyuAdY/Jk9eStZaoc5mF3C
	 15psWSG1AO9seJHXUHDS4ejZkcqtFU5C+ZSRhZ7gQKOYwV8iDmlpFcctfONlpoDoRtn72
	 PE6kdQ9+hQcA4TFObgMgq3yYIhTSR25uKtAn75kA3itTPKpm7OO8TXpP5CwnF2wLbAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KJpjkai2YDgaRSx+PHnIWYEbrY3OxA47FTmtBltTZzE=;
	b=UcOXXZh4+ymK5PSqZvMDCb5ZNsgH1R6ytug9xdUfEQ0/ipvqU+RAkglxBIIfcNOY7LM5
	 Xrlv38M8NT//ueJf0vePEstkJoGELpnPeZo333Ycff0muSEs/E3q4LPrvqq7UqRvfVCpv
	 Tj1+eq/k+hbKeSAFw5vwwjpFq0ii0ezU4m2cGB10y5FZnmR/LkxkykHGgPiWvTm6vNc7u
	 Ew1A8obJ1IV+O5HXPSxL1QgjzoAT2E2Jzr9iOyOcHIV4slwsw1i6ZGt9Gpxu/eWAB4sbv
	 GwEC+RSdaZ1D2rWlG3T/A5i+EhxYU0NQcFO5Pxh1DYe6ClwOwrUP1Ijwsu0oRuwlvbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9lIdsLG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xg4MfncM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112F6606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 112F6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9lIdsLG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xg4MfncM
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6Z4n1242315
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KJpjkai2YDgaRSx+PHnIWY
	EbrY3OxA47FTmtBltTZzE=; b=Y9lIdsLG4yzh5FPwHxrm+YGMRASPs+4LSwBbNX
	rtE6OkTa4x31t1p67xvMUzhydcQuHdLxJLD2JPh/hs8QZpwDU/96X+X1OooSlutG
	oBJz2ziHWgfvOI22kYLqvmRXAIwfp6yoLdN9KE2GlVA//72QZ3BATegrYZBI44ZP
	nYoKV7hLnNgykA4iQZcxrwuo+xWEIM1BOw1ro2X8kRBX6BVpbGGqdSb69lISQ5tM
	RZ6zHP8A1esMG1NTYU4A0OLTZsQX9D58p3mqY3qXkRwwNLHid4TtTv52C8Fb6D1m
	TiJx9Un+4GEj08aM4LbeQz5ZNfyueivTLN8xaWql8jrmwvwg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstrkb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:15 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so23679a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458835; x=1798063635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KJpjkai2YDgaRSx+PHnIWYEbrY3OxA47FTmtBltTZzE=;
        b=Xg4MfncMsf+CIlhcTaD72YEKfTrWx5gsQZ6gS2hEq784y+rDF90jevhQnqeC/+C50/
         aphyEE1+YJNeHgG+dTBC86yIG/eURwwcE3XhsKkcid6zUjT4YoEwgHxrlirOibOXIXT/
         JFfJdmk70CzKcneq21MgVY/SE8SGrstx4bqdUvVCqJz/GuGbO/a5SHLEodyxh+NFV8mT
         07hJZ8uIFbE7WU1ryOtzbX6yO9JQ0ENnvOSPDs0TmDHlLUPi8xHO5ch5wO+HMEFM8JB2
         B5zzyc/2JxGqj7xCD0LvfctkIKbqq29eQ/qhGIh8VpNfPvvYCNJA/3Jfvxnycj0V5gUU
         21Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458835; x=1798063635;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KJpjkai2YDgaRSx+PHnIWYEbrY3OxA47FTmtBltTZzE=;
        b=oozgp+6WYelizCnbgwmzDvx0TZGM+/bsD8Z9NnPxt4i/8uXBWOqJhdCHkHjPKeW3Nk
         5/8Co9MXXljT92gOuWRi4CHonyPlEfgIaX3YR3DSzmvaBZrLwtvO8nlxk86/Irkwjkdn
         veTL5ByVZN8Uz3OGyejPp3jqwGUqSRYtqG2T5kf7G76r6jzDGdBj/tRTgbC/zBeD5qHG
         V1KsdA1v8+LUDuVjiV9T6xSUrwIatSHoHI7RxXCTWa5JdhYC/G0W9DsHKeVn6PVkqbUO
         BgRE/fJ7GDDacMeJnnRlso3JKE4u8Z4EnwFpqfrXRD/1yxhtEi+qdqy3wcQ4g5YstK6B
         0qEA==
X-Forwarded-Encrypted: i=1; AL+hErFaBhk+qUCruXyxUDn0fdD/40+l4vDPCl/8fUbEzzAox7minrljjy4kThNkoAjBlbs2BQ+qONxVa1fxfoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBRfRrDUVBJpyYJO8jYPrizmNLjVx6xTmZw2HalPvzqWvj8X/E
	SzEjC2xSA0Uooj8E/a4JPJ7rIAb+bc04IyJBa6jfWkjFLOw19JEpmsz2tOg2DBg9PVLxQuOrMp+
	TmV+AQqt6LjcFFaB/5IlUmeEJsbGhO7laRRJhpq2N5iXMtib00rQVCTR0ezhoMUz2p+Q=
X-Gm-Gg: AZFdTZe57HKtbwwF1zCLNyhb5Q2Ogclll9bty0kO3FpNDUbWGxqGnJGf2X40XSZMSKo
	wF2G3/VzEQIp/xnKrqvsxhLnsIxzVfNO+tW1dv0rwe4EC4892HasRu+N1gUeM2Lgw4UVFuN4zDv
	RQGItOb+M1NRXtTBFWuYMuhd9O8RYZDYxNxhqQD482/Z+AIYMpQ9WgM1dIHXQisFsJTTXZJBdrP
	gqmYlx07dKykRhC2Ne6jN/F+E/z1aRyaR4j+vf3KP0jhpBh9DpoFVhp0E/28lIXK3W+lvKqRkDq
	9NLU2BwzB+37XaKp9mEtL1TWoRcF/W8/9eS+FiNBxFlTFybQhZgm8xqqrv1KJKfVcr0MPi/IZCe
	RgLu5ATQ+gXDVWHOLqcwBJRB6CWZXXn7HAguELYPLglDE7KQXLUCGN/OCnvK615sRac5keE/DWB
	CfoWEu5gX+GsMrdyOokp/3liQjmz0sS2E5TsN9Fhw37XZxeKlBQkHhw1rjkFxsnhp9zuxucx+0
X-Received: by 2002:a17:90b:3d8a:b0:3b4:1336:4f6c with SMTP id 98e67ed59e1d1-3b9691fc89cmr169821a91.2.1797458834615;
        Wed, 16 Dec 2026 14:07:14 -0800 (PST)
X-Received: by 2002:a17:90b:3d8a:b0:3b4:1336:4f6c with SMTP id 98e67ed59e1d1-3b9691fc89cmr169796a91.2.1797458834074;
        Wed, 16 Dec 2026 14:07:14 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703cd4sm6194212b3a.14.2026.12.16.14.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:13 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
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
Subject: [PATCH v5 0/7] drm/gem: Add some cleanup
Date: Wed, 16 Dec 2026 14:06:50 -0800
Message-ID: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b230b93 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pmFJFYhysnllom5_MlAA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: qgVSZ4iy80efNmWqp5jYFXFpTMiA_A5s
X-Proofpoint-ORIG-GUID: qgVSZ4iy80efNmWqp5jYFXFpTMiA_A5s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX8XgIROgOuTpy
 31YUUc0EanemGpEAozPOU5ifNiVI2MxNcrUk48A1DAQ8fOBSZwpPyHVyTUWrz622AZKUepD6hfI
 elDG3NMdFutzHmijftLQZiYg+fl/XnMhtVSrShkEmQ2jaSjwNZsgHL3FS5qQ4I1LQdJM3SuZEGd
 ndY7Pri1JwIaAoKAGgEpvKGGzAcGAG6YuB9/Gh7IGaf5Ao64/xVcq2sE4n9I1FnV+Nb+Z6z8iZc
 DTZOs1sw/epZt5gGgFVp6oXqDbZ07sWgLfrmwNFoJFUBU2FtvKt7pzjt+gOSuuMXN7I8QIwZjHH
 aNuqOoOFwjW8l7GN7LmQiV8V5QS7GCLV4OjoS6UZwayNED4vi2QMuV1G20rjpMgRZu+fvhOJq7s
 0Q7MatK9Y23lbsVeZZdFpw6TTIDjuu5I39YO6x7hAFPXo57gzRYstb9+gyZ4hYnyrY3b0nlonGR
 30B6OTW2EASlzpM2yNg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX1TmPHwnwia95
 EODwrW5nZzd+5In44H+00g6ZCYqvmM1gf+UYb2LkhgjDPPWKKLBSSbtNlauAZvmWjyr1oq+mc4t
 1jEQHmyqHFyrOMh8nbrA7zhwEJOHA7k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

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
 drivers/gpu/drm/drm_gem.c    | 122 +++++++++-----------------
 drivers/gpu/drm/drm_prime.c  | 160 +++++++++++++----------------------
 include/drm/drm_gem.h        |   3 +
 include/linux/dma-buf.h      |   2 +
 5 files changed, 116 insertions(+), 202 deletions(-)

-- 
2.56.1

