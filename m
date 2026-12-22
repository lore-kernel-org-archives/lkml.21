Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941977;
	b=CgHLDrhHnMR01PM9vj5Y+V8snJCuVmflDOe636wCkW/+y2rVqcp48HRDBs8amqNjgLi2
	 SqbG4Hy5FiEn/wq0z2Cib1R5Ek0cW+a3KUnMAZGorPupk4Iqq32eYgEPbCPyB5On03oiV
	 1iAieRHHTWhQecGcgIxlxL/uZf2waIirsY5zIoh7IzbZfDHpwvNAFQaS0esOrftG0FVuh
	 QWvR39huxfUqyHZR6kei0CcgLP48WsIJAa3GB5iPP7K2YqAaYerDuDdeWMQPUYZkS3oKx
	 OUIbJO6FAa2yJvrIzkRiKkA0oPHdHLLbc9eqaPi82b0O4IBbg2v/ZEFB74f7xKChHZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941977;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info;
	bh=v31rZ7q9VvXKS1IT2TaQnJnA9szf8IfMpRi9/85gToc=;
	b=S5qzlysB8413gTDJ7LYFgmRcm34UpfSNEBnPhTdvcxYvHN2n4V4Wdr22P9rpN8+j4XT+
	 OFzxmPzYWtgjgmUiCdumD1UXQut3WQvU2SoUgQ0fc5fhVAg5CjQedvmZikWvQwOj3yuGy
	 S4xHOiSwOsr8O5xQ9ILD/aJIeY0MNRVegiXzAc/eCIyBt+2kRt3+GOkRkA23Gm6ytxipC
	 FhyR+PX1WpwehASJLc5cemjKII2ltf9m8s2kh5mX2iUdl5/PbLEC+Bj5Ul/GPRV6I7p2L
	 gjIl2ZJ7RxeqR6Y3KW0QlcxPvYWCgYazcsT99py6WjvNG0P0SD9OaLa6UzlKQKBykjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=lwdjdBga;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE55E606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE55E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=lwdjdBga
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BM7tjLo1858952;
	Tue, 22 Dec 2026 12:19:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=v
	31rZ7q9VvXKS1IT2TaQnJnA9szf8IfMpRi9/85gToc=; b=lwdjdBga6nOu4idhS
	yLVwBVNk2MNiYusStZjFK6chIEgGDmq7I/i646erONAf0Fw0IjWwOjrGJ1lbKR3l
	of3YJISPNu6l0fQE47tEzBiRtwQanFjBV1y0Xtr7j+LHX/AQo6L694e0NT2UyFjJ
	BcoWN05+W9gqnm5p87zmRXgnPElWfpdIBy4izRFcsvc8gJF+ZQErOXJuICN4Km3R
	2FgKF9gU+WYc7I8JhqmgLePOwWCfC5W3mLkUoOl4xAZ62Ne37owdj+bvGCeBz5km
	OQAiIYEiQ6orxIUMDPVnWo9J+Dkt+GAHITHDBlFxnygRKqgcrl6crafC1H0LyeeS
	HTNug==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2wj0sm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 22 Dec 2026 12:19:06 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 12:19:01 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>,
        Luigi Santivetti
	<luigi.santivetti@imgtec.com>,
        Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Iker Pedrosa <ipedrosa@redhat.com>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261218-b4-powervr-rogue-experimental-v1-1-9139831c19e9@redhat.com>
References: <20261218-b4-powervr-rogue-experimental-v1-1-9139831c19e9@redhat.com>
Subject: Re: [PATCH] drm/imagination: Add IMG BXE-2-32 as EXPERIMENTAL
Message-ID: <179794194178.749137.842498556937904934.b4-ty@b4>
Date: Tue, 22 Dec 2026 17:49:01 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: 6e3gC-hXcmLrQ8qhE7femwdQwNGP7Uc0
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2a6aba cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=ZwJba-mg9yPPh6IBKvgA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX/DofpcvpOWHH
 x0OrwY2UB2+aFiTzLSppgQSEZk++bVi5SMPo/kKw9jMNOFd4eQwINFNmfVsEvXezZc4st009GSJ
 2FGIfTOgS/U7LIxwS9Ho3DIohrpRuVbxenARzpERcDppvELCfitTpPtvxfdEynj14XoW4nP0L7r
 n0A0Mpuz79bFo0XRD6wFaKZkqbbY+Q47GtBSykYknyCS97Kop+/T8z0mNMOJIPdzUfuO8Kjuxa5
 SY2h36tw7Jx7iWVJiO871LyYFY5miTWApw7ycucD/ddbcE7c4KsacN5bY3/pExgOEaxyLsmwRGh
 yN1Q/bSIUDzUIYDRjYrTjFwuYqm22VbQxLRhcbwR2TsLw0W5jrDslOsWlkG6lybqwhlWq+kgAH+
 TjFaxgH1hqB5W1EUe0gKlq7YM8d0rgtPDvDAlP2IAODZ1/hTQz5sDUB1MTAJlXHLEgd9DvKaSyv
 J5WyGU/fPy9n4K+vDJA==
X-Proofpoint-GUID: 6e3gC-hXcmLrQ8qhE7femwdQwNGP7Uc0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfXyViahohqn6V3
 f4YHMI102G5u4j3q5pOLJR+wXwOw5poaxVpjJqyFP2DZ4DcLoK5cBrseZRdxsUvttkLbLbCHxiM
 QyjxnNzatScxwrRohigbszzBhSXN8iw=

On Fri, 18 Dec 2026 11:23:50 +0100, Iker Pedrosa wrote:
> Add support for the IMG BXE-2-32 (BVNC 36.29.52.182) found in
> SpacemiT K1 SoCs as PVR_GPU_EXPERIMENTAL.
> 
> This allows the GPU to be recognized and used when users set the
> exp_hw_support module parameter.
> 
> 
> [...]

Applied to drm-misc-next, thanks!

[1/1] drm/imagination: Add IMG BXE-2-32 as EXPERIMENTAL
      commit: a31dfa66100fa485047d7e0794b98224f6a88640

Best regards,
-- 
Brajesh Gupta <brajesh.gupta@imgtec.com>


