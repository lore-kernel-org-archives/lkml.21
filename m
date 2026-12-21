Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811589;
	b=fMBlxl7c7XDJ/6hkeFEL8OkmdLspU5akJMB2oZBIY7iV6AhnjCumbhELZI56OxU0YsrN
	 v8Mb8LZllQyAux9RCwZWHDW+t+Utb2sVMnqL9Gn9qkrhNnviOf3MbTZBOw+3PN6xn+QIa
	 RUfmrYVByT3PwmiLQHs/DAImU1R/NZf77xqBDnvmsu2gVQ/AGtGG0E/RJnXJf6XK+sRhU
	 yi8YMvpLph+Rj0qNPi/J7DKa01R7KZfEd2kguJn5WUl6YRk8Jx1WwlS51WkAaB7GGY0pv
	 lHX8Fp3ls/8kyfzVlqmw61zvbLxKyDG2hTWZp57lWkMb0na2iLSqAsR11SkzKBjzyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
	b=PtpmlLpGqnEnrd3olD/bmNsfmFIUm+RaoSyW9GP6tKYbLeRHt+UazgbPEhRNK34CcklR
	 Hu0rC6GIEx8dSoytvgBDDcBPD0s2iKHt+mvSbXE798Mn2YSifTiemEJhfYpHPdbqqcFWT
	 mzJn8hqZP3row8HgMOLHnv+Tg++zybMAKB2479qf+XhaSm4+tsMKa983yfCTWTzB7sSfK
	 iP4cFaU09BNx4+7ySICYtlmVKRKe/9ogFVi5ilGePxpq1rCXqoO+v9CqEYBA4q7t/usct
	 bKefOnz/9Y8QcOUoHtXZswFxLYq0yqDuM+vZ8pYbtJxlGhivuXzcBuNtPCLXtnfsXow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKyYxW4N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsB2aogI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D67C606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D67C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKyYxW4N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsB2aogI
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKLCRqc2661266
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:06:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=a2BJaPYRT2s9TEr7hMywJXm1
	kr+W/Y4VjCKpa/guzQg=; b=UKyYxW4N5btyL/nlOso23LC450djxjvPnLNWFrTm
	wUB9bhsimEhrCLN6/Hm6zrzkAZhlmk3VW/rGp9eL6l4WAIgOPFk0bxfLELY12bgo
	cBZQjsCWzY+Ssq9fAbIEqU9tbo3Nrc9dfATnMO8hIihSQwwg85rYYjDY2Hyn114a
	4X9ckJQRyyk/HApqIEEgAq6FSMI+nkMypWAQIKiImvXPLoHNZzGkU5inx26dTmSR
	PflYuJ1u2nzmboY67kHmiFPUFQoNTlQuCdXM7zZEFCopDAKF9Ngw0fRI9ImHYkNU
	jUNuXERLrfVX9Vpj1peG93VoGMUPq3LyRvPrYpWkt/DJFw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k3wup-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:06:23 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95370f75f10so135062385a.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797811582; x=1798416382; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
        b=dsB2aogIl26TQWuZ4Pwj9ckhrAys0+oSnaKFNQPgGZoLgQF+DCgtzHESE4NRncOB42
         CRsIdSqE7CwnS3x3tRupYtGUdxJtsRTGXdO80y4+F/+Ej8rlpGGLqDCOqmK8l8nub1PX
         5MHRbVOiW6POqCzKdJDtkvFmT1FoZfSiGbIeR9/B+EFxQGssOYZternDfez+M83At2Ul
         NwVSXfqbJT2hQyBJrvZJ39UugH0zCQB1wsy2ySbtPQQLDPWOx9imcLV7BwXNzLHU0N4X
         1dC9nzQKx2+ge9n0urM0qeyg7GeLwuDy+M4swA+cI6lWEkSvS9dtwNT/iyCnkUbwrdnT
         bFmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811582; x=1798416382;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
        b=ThcQWLPH4z6fKLddlqAmZNsBNwvujZVKyVdSAV/KTdNzsb1WnXupnzMKwYFgBnRxkb
         Pvh2UnIk5gTs9doO8PN1GVXu9pDI/QfYnp+vZsTzlXEk3N9ZW+JCEBAjtQbzg2UeU6Qg
         eoTwAhW60XVS5jj/kzwqlBANoSlpKhC+OKtYz0Dwt2BvpVL1gYvV98KpxtB4jK3V47WV
         zTGEMQKQDD0ArNebHKrS07p7EGhx9B3vz0JvLI/BJi1nLxJPfH6QW7qcBghzVdGzgISE
         hhEikXXOKDbScGchXOs0dK2poOXp65yZg8IW/XCWwN8WpCE/7aZ/2BWkxA6QcjeWvXT5
         jUHQ==
X-Forwarded-Encrypted: i=1; AL+hErGoD9GYRa4ZNqw0uGOnkzvXv1u7Nt+/NK7Zmqzqz1aO7O1N1COBbFrOaCgHqq/5m2F06ab+HNhwuUreeJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc7ovujTbj2lCngEQsaIAKsMrcBnmmQeljiZzA9wC32oxhDPlX
	vofexqCjpN8nydNfj5Wb7Pq+YSLT1s2BIKEua6yliE7AWeHGLgSDCaBsvbga50PTnLOmnwAe2iD
	lImOm47T6tfAdBmeauEBsc7bujOr0U8Vr7+24hsFgH/p1PSgp1WJAWGbuJy36PU60mjs=
X-Gm-Gg: AZFdTZf/I4AmIHWV1/8xiKX580ox5bN5sDGLDoKLYyJurydZiflyYQAy2RoBh0qLA6o
	sZlKJdUDOIpjCIwS5mP5D9hcj70rVg3w67xtJvi4OO8F0l6laKr/aAZMl8D3FdQ12GVAS+PEFoI
	LoXPg9envR1h1vy2b19HMOmuMmd19g7LMPE6/CwSTUlnXUPpWQu0cRPKqO9V5AnkuiGZYahLiVG
	vzXZslwmexrFPIdKEhjlgeQ2uANCj1fixlkUH17rEUJoSE3dnODYibgAShgWvL/E7z2E4zG83uG
	ZGHyA7BIFT+/+8Aey+Cj23IZox1uGXoH3v5yGJKlB1ebcHtrEY4iB1B0U9Ci8QBB8uLj9oepF3k
	JVxXoiz1fTbhuXnjqkCXS0f6gnRmFUNYrTiyQBI9H2u1otRHtkum0L4IAla2sLMZdDAbhUbeBZm
	nr8rCbRs7gY+osYOBYbhDuj2m3OJvpYkkKr+m/AZ4Qw6XAPlgrMVW1BDTmSbiZ745xQda7+Gwk
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id af79cd13be357-951de57ebd9mr917168985a.78.1797811582319;
        Sun, 20 Dec 2026 16:06:22 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id af79cd13be357-951de57ebd9mr917162385a.78.1797811581692;
        Sun, 20 Dec 2026 16:06:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e941sm15398261fa.23.2026.12.20.16.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:06:20 -0800 (PST)
Date: Mon, 21 Dec 2026 02:06:18 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v16 00/70] Qualcomm CPR3/CPR4/CPRh support for MSM8996,
 MSM8998 and SDM630/660
Message-ID: <4nopnh44tqeb4s54vmlfsghm5omzldxc24snswqdywqvq6bnop@66rvxpm6u7ho>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfX9a0FMI+hJP6r
 27yx1ABa0br98rHymXmIuhpyoDOuWdEmDUx4MbBSvA+EGhucEIXBA5+BVidMD9a5alHiOQonpaT
 s/j9Qw37y+NJ7oTTPbFsxE8AIMhsL9A=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b286d7f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=_9tNHBskTWTUD-rCyrkA:9
 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 3qFjdeTX4b7X9G4xJCUlNRbJXF8RLC3o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfX17W9DRw3f/o1
 ZNLd2pFSBUEj+VHGcJBbL47RI0sO+D8ls7kFybGeASPKuLHEYNGV4zyH8HkmYv/ySWVCiQQq9zT
 RTyxKUYk7kSYlsFxs5JgMqK4DfBWeTAa7QzWJPsdAaWxHa8wuxLWfkUqXgcOZ+SqK8AISkaBgzM
 jDJoWYyUKDwWRtIZW4Z+aOC58umemN518IB7Ahsly/QE5ORFqeDqbSaEc4vN6Vsf52S6VlMBApM
 sez8uKa5LuLAvEjRwMbm/CAB/4ApX3XcCOAzBRONypqFhm6Dx7x33P4X3hUBT4owWjPF5gLPABx
 mafghlxLVoK+13MwIKIkR81E9reHiMZOKkT8IXqfQkBwKDRLc/ntcUXvg3Y0Ntb/6/0u7+Werw4
 so9Kwjw6KjnTlCcZ7+Ic+wVCkk1qZFWZc7w/BU1NTNTV70hmbm2ckKarz66fAGfg2YNnOZlZMkB
 7Oa8rLbwaKm86CcQvBw==
X-Proofpoint-GUID: 3qFjdeTX4b7X9G4xJCUlNRbJXF8RLC3o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210000

On Sun, Dec 20, 2026 at 12:42:56PM +0000, Mark Brown wrote:
> On Sat, Dec 19, 2026 at 01:11:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
> > The CPU and GPU rails of MSM8996, MSM8998 and SDM630/660 are factory
> > characterised, but upstream ignores those fuses. The rails run at
> > board-fixed voltages chosen to be safe for the worst part, or, on
> > MSM8998 and SDM630/660, the CPUs never leave the frequency the
> > bootloader left, because nothing programs the OSM and the CPRh it
> 
> You sent another v16 about 10 minutes before this one?

My machine crashed while sending and I didn't notice that the first part
went to the list. SOrry for the double-spamming.

-- 
With best wishes
Dmitry
