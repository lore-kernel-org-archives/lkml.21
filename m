Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845440;
	b=sP/ymbKWj8IDx57Vqq2t6KFr2rh3nrSV/RjauCj5GKZllUqudDcIwqMz6OJ1HOcPYrp4
	 45RRtCJECNu10w/ltac+YcOLNKjzLGSPGtkbutjihM64qlUvyvwXnXJRvxy+bJj+hJs8U
	 lk5USuYlEBPncfKE7eS8/SFuDI8SxrHkgL87DeV8iJ7ZOqXE65ENC8yAHYQHdCxbxZ7Ql
	 6hu+jqUMSbRGl3x/nVTQGG4oyE0P+vl9YUeBxlrzXOVCTyd4BlpSTBuuboi3sAVuqTp+7
	 qzKPfAIuXlWppSe4diLWlQBADjSDVdRT70zBImLqHxuS9foqhKEgwHp3eDJVr+TfPUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
	b=P7hI8wMJQI6NE3OW18OMIwDUpgdQaW8YL1zL6bYuMpVeF2nnG9ZXIYKH++vyiDtgoysu
	 ntgMIjW+eu/4OMqPrF3Vc3ikX+agP/MQ83kK7fhv0NKODI6su/72N2k6Qom5dT3VZAn4H
	 xLAlGtK2++VBuEQAtWoGdAJuzamxnK63egow0QOA71hj4M+LxvCETxhI3f0tbDn8pirKk
	 R+ELQC9Zu3bBXvP12VprP71lncyhXjikvmNKTc7OtAa85LXKx0pICdHHpRpcK+SsBbwx2
	 3bixN21YtnYmNzNScpt0w2Vsuj8pI98l6IDeznZGlbBFEB9c+/ovQQ6xnhtoSEInGpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dgu35qfy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=At2bJCWF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69E2606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E69E2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dgu35qfy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=At2bJCWF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pT7X2790986
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:30:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=; b=Dgu35qfy7ttNDoNJ
	i4SwIkC4gLCSdJby3AzNgVrMzYQ+Es82uVRFpGFiO1/i3b7eVRujneCuK6m0I1SM
	+0KBfmJJsI/fxXZ2AcMcqASyZsFvcGk+YBjfsknvsYOw0Ii+bKZUSLU+SMqB1nYl
	oGJzlh3uLU7RGUtY/LN9zlZH7DHqFgq7ghdsXokAtX6G84oXWRmvn2FwiEq+rBkb
	Nsgw4Xkd5eqwZxLZTfDJp9cAjlvdARryaM21frtBAWSfK296xPKWvycsrFzl+qKu
	AIZ72Q6kCf4qcEm39vVCdaU1V10GHTQ7AkmHu8DWuho+Pb+dBNeHVIoh+lSPF5Cb
	DaoTpA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qrm9d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:30:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-945e8a244bfso33422785a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845438; x=1798450238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
        b=At2bJCWFoqytQXW0DYwitCmPkZZUGo933ERtxgnC/jiORjx66GJXIJPfpRbU+nyADe
         RPOYs76GBsHvDwwwXDx8XWiPKxtzTx5zSIalgiypWu3vmwSge10KyC5yIEF7r7pFIMmm
         SexQBeej67+ijF71MivF8JWQLs0Vas/g8SEhGSUixW0KfpSzDb7aAwwzbV5qetjUmYw+
         O9tNG7ioKKpi7waY4hGE/9COpkmkvuY9qaiQtWujKaIVHu1JVld+3M3NlrEPf8WzWnIz
         qDwlQJVZn+kWo3QdN0vsRTLK3Z1m+ziU89AqR8HVXZV6EjHXb5XRnhypBXv0moi35ucq
         9FNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845438; x=1798450238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
        b=tMQx3Q0LT1R3VXLgk8VB0MAHoSasW4JSYkpWCZR78kl6XnWyS0O3zp3YrXIlh5V0Ni
         +KSLvIcbnxcOEiRYPVSy5u33Cx7vJYKFQPX453EnqQq33b3AZ9Uh2Bh0YU05XbSEYUvt
         NuJZG+oUNx2t8O10MxKUt020tx7BhONLPdYSgyC/ed2QdxGo1ZslkaK1W5wgd1MiDfBG
         +6Zveya9VgEs8xQl5yp8eT6cj/yfxUK43sX1LnAN3t+956yL/fCtXlSAyboqQDWXhd0/
         LkJO7b9YwtbIFTqlktFt+q38notiM2ouL4QqvqZMAIQbjy6381qnJVtNXuDWvHl1MyUd
         O33g==
X-Forwarded-Encrypted: i=1; AL+hErHHvwdQNPVH537H7ETqbUdf6g2j/VZqvIkiB9J61LhZapKqQqyRK60/oNyWP0vrPPtA0Hf+DrOsvFfYUkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnBJPqdzdkJU21k1cXwDcL6RJ2628YGL+RxB67Y5ez+u9+0di3
	MyCDz9DTSpQFRrN08+XfbPVDwTrvjDe6UjiPS0TnA41HhVdQmokr/wuWZWi+c9w34DPsXqrSRCd
	JpTsFVrb5rXKkmMXWNwdMlzCheiUSbGuFSQwCO0uU+ekmjIBPHlZs0Y8o7n79hux4huo=
X-Gm-Gg: AZFdTZdIO30E5i0iginN7o56bExgZ7/MW2z7OJfhSvvMafCUR1nZ4tGMv2aVsCS9+xk
	5IrxAxbgpLC1zlTY7zUgSy3A0XOiA7i3OWWVCA5+MGsXj+J0RPIGXjBg4PHwVUmblqHL98QobE/
	6vlkYBqUDlapB+30wtyvn7OcHFbrkW+jO9++M+QQVeooDH+GYDC6aRZPIixtO/6qivN0Sg1PRXM
	1g43EfREXwURUIsSm0oADzCJZewWfBwCKPVCqwENleH9ek41vFhAD/FbceiqqHdJ+6dPub3X30G
	k24rmO79+FB69LVSdWflECENH5/Jmt3aedAefqhZnDGyNJyDtyQ6FNbwoGOokr8tjQ3CrXtyDbT
	eeQm2db1TJtcyhFBe6hQ2BjAWDX7Bku30/6bi3301eP14nY8xGE20rVduoKaX6t99YhI1LE7PEU
	H8zSgJug==
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148599921cf.0.1797845438051;
        Mon, 21 Dec 2026 01:30:38 -0800 (PST)
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148599411cf.0.1797845437401;
        Mon, 21 Dec 2026 01:30:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca64dsm157774266b.15.2026.12.21.01.30.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:30:36 -0800 (PST)
Message-ID: <c0919ae2-934f-4463-b11e-19135b4b2a0f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:30:32 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 67/70] arm64: dts: qcom: sdm630: add the L2 SAWs
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: UFBVT8vp3Sjp6pYp6aArUue3UnhXnXVd
X-Proofpoint-ORIG-GUID: UFBVT8vp3Sjp6pYp6aArUue3UnhXnXVd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXyXIBebiSryUf
 HaXmFD1Au436oKdlw2nAEh8k+OrEVgsu7dIpFr4J/lUUBEI04NZRTzg/6XcPJ7RTl2+3BLPJSRF
 XQtrJY8/AYjdO+NAdXAu7YdX88i+Z/E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX6Nqr5AGBlrKF
 d8UDJt5sJANSCW7J/dPaVLcxu/NFJEoQ8zxKrFP+eLebS6j2v5wAdhHYxB7foqrlsVKFac9GviH
 7ycLPO4ZonsqMtzb8VGSK6XfQQ3dsxBiBpROl+pRFltbgTTWQi5B0QLULaWmhBKUrg0GNPXBssF
 DVY3l1EltlJRX0EAnsjbt+nOq+95/o9ajL3subgWrjHKvgSO1e+WJD88lJ6d292nNb28594Eejf
 rhlGg8AENOzQjt+GaWut3TT5NouE8+GGnaENzRjVm3EWdxmjOrXApvlBqbBATFATqDOq7fcABDp
 N8uzngZdq+4kjdo39HeO4h3q4hNt9pJvHAeoX1I8/a78C/Rh8wRbrpsSuU8Ywd0ArI2sZAgYPKL
 vPyHrfBL+fTaFuTbvJKhKBpdsyvjzr24wlzrNWRpBX4LfbOfJCDMs0w8o5d7dR7sHGJReDmtupr
 IEMMIniNBNoMRy0RH8w==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b28f1be cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=ve0KNXPnF9S20QlUtVcA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The OSM drives the cluster voltage through the L2 SAWs, which have to be
> configured for AVS. Without them programmed, the clusters never leave
> 300 MHz once the OSM is enabled.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
