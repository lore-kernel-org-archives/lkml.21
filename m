Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679789;
	b=oVIZfAhsfg1c/vGe9fmbgF9h08PWHGE6Gr2Vnchmfn2WM9EYrE3Rumfgupy2j+cL067i
	 yuk8U76hpL+NlqhApuBxOFP2s0TviTGYHCALhZLMPqaf4O2IpTz/pkHE54GZJXiVDa2mu
	 NWjFdmKVc+Rt7OdJgESHSoAJDeszbxvpYyA3z/Flrq5FJ4mRnfcr2AEaouP0/C8bQeET6
	 jeWH1vzkvvyOoAe9D6xp9R7s4d34JtLCjaolPKHXpM8dx785/+ioMHnxUu1ARXzPm/75q
	 mmRt+rWtzRfDn8CRiBx8TkPeWHiSi7z3qsIoqsw7q+v8P9ixDrOmFIZMjYRz+GrWqlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
	b=kCxzeQEWB52z9b1+sq+rWNphWyPO7P6GB3D9I/rIBizP9VwaxTrkBn2ovL8Pz98sjGq0
	 HJpXIlmuaxqe+TB3A/yVxKit8DleHAK1nYgqcM9KFsVxOFVEL7xh2YHIuaW7eeb/HwQ3I
	 dg8tqmlX+RHAV93LYGHOfbN48UNHYO0+YsRlHnXVL7RAoJmwqZf2WmUwMKR0qk89hhzuH
	 M7qxhEJBeZiCID0wawVsRH7npoFwYU43sT77SGR83jLlfzvlQpi8XnTpL0QMeK9946IMS
	 imguIrL7P3nv7Y0MDnVntfbBWTFftOClcELxw4S5UxzEtzTLrf5mA3YVj1ZLHtYbhyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6K7xRwL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XM/jVtYD";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26232606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26232606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6K7xRwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XM/jVtYD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uoXZ1582391
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=; b=d6K7xRwLlAzlfxrM
	G+pYuYDfyN3kCzIbBgQTDvsvRwlpv3OrKLni1NJv4PjcGbCzL9XQIf8g5OlyGTkC
	9FBG0VjVSyudkxTKCySTZDa0x5TYhxoSj0dTfGGaUiH7PRUfTlodtkG7xg02fU+D
	PSdt3/o4+tSysUQEUNsxIR8lKjOKvVdKitkjDPP/FzKWWJXd4Nrh1lnbOCqjqi+c
	hKe1B926bPGdavum4qLb+dtrXGJsWHXM+34aEoyYCcxWrYoovG74lQJGxCMbN2U4
	6T2vtDlf8fS5FjV14NSg/WCW8zyVQEtxqfIBj1ueoVwkL7jcCKjlFEGTlCWEXfhm
	I/QgHQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgygvps-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:29:47 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9247b059404so218936d6.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679787; x=1798284587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
        b=XM/jVtYDqcHVCBtAbduHkyYmmmBXKnSaftlBNF+iavpHh4BTTQeOs7fP78L3dyEEji
         3FomdO0a71KjWHoiOWcvbtWw/HFXyTlXwtADoMbThVlrlmkCbzU+UiD6UsTKxoxOQJSO
         QTmUdapVYomM2CKbiCwCHKPfoKDxgh9ujH9zrIzqDxR1swUOEIGVjjbMqdcLQfKYEhES
         VgJhI7O6/+xtprWuyN2ydohtIbNFX1aEUf/KA+H/moCDck4RR2AE77LslzOE2+YgepWs
         taiUsjThXR8/FPAqv3bhS9w0oeRRDzxNCtuaSmFwsW22UP5km9UHhUPSH5lNF8hML9t6
         UGHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679787; x=1798284587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
        b=020PSKRd6/RZsUQhxXQJKT7Yj41w+ztyyCzWJjwUi2DfsCaMwUHNq+pV4lJW5E81gq
         pMnk9UzuXZt9m8mTULFjWsarWrZuzclTqDXuUuYP85y+s+P9Q96MejVa5l5z/Ybwx9LO
         Cf/I8y44xfl2Br5X84oDSF1uFR7EvqzB6bAkwhCCHtvVvMzljhiaSlM3E8xnBtlLAJx8
         FOro1s+i5bdLUC4Zhdl7d3ckeoKTEACIdShHvdNIbGB+/3zB9T7MA18z56eFxa40aPx/
         k+2o7PfVwCkHerTeEgwTXY51doVnGGKJsw0AMAEeR+AEaZlJ+UOmpaivoMOWZEoyRBYc
         EkFA==
X-Forwarded-Encrypted: i=1; AL+hErGcg9CJv/Knt9TPPPnuW20db2u+0oi+b5rMtgq7ccTQ/4ArSpsHIkuzg5nBK/kYSKC0EY4jaKumtuuZbvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTGi9bsLQyE5Z4q8Rf/hPGbUdpCYnmQibf/Lnqiyun/HP6BEbR
	msjq8Z3e5Le19ifXYDvBoTFvTi4Y45yFadzXpu50kmliuQLA61Dc/MvD9nYPU/brLfXFYGRiTsA
	aaRGMsg6U2kqhM1A6jZhvQXEt5DNl1sqkuz27M76eQ5lgjUlLD8vh0sMAXsG+JBzh8TI=
X-Gm-Gg: AZFdTZfB6UM38rB2QQvoUgzMhbuvQIYkNfTqfE7lUT/mX0WyLe3FaTa2AZKrft8GRjo
	BFdCVTVtWgJk9elqOdMYG3N0Jb1rgoh9P77Nf355L2JrG5pSDxXJWEym3d8Chtg0UUyAaOxrgfe
	vkr+5CRpW7bzKon6lPfVVBcsF512EYs5Tf5I49t1bBORJD5dnxK7yzkzQuakMCVyw1GcwBCVT0q
	f6edjSaPrfWaa4pUN7q5Vv0UaoJnIExDZGV23d37t+moHm4RpLAaeQ5UlcxwnEXunfjX++Bqyia
	FlADy7Iiqu65eNXcimmdy/28pgj1ZFhZU+L/7rvN9ZRivE/oRteJH2ygHeeDFp1Xw3hmlzkJWPx
	R3F8bcLvAkoMBk2ItY8zjI+V92YzyGH8cPbYVnYA5iNaBY/ld9bKlStbPhiw19gg88Xs/kiPFUE
	Sa778Pqg==
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr25096551cf.1.1797679787383;
        Sat, 19 Dec 2026 03:29:47 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr25096311cf.1.1797679786968;
        Sat, 19 Dec 2026 03:29:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm34411966b.17.2026.12.19.03.29.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:29:45 -0800 (PST)
Message-ID: <710a5f9c-caab-452a-96af-f7805d4b47fe@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:29:39 +0100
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
Subject: Re: [PATCH v16 18/70] pmdomain: qcom: cpr: Constify the ACC register
 sequences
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
 <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX/0t7EogY4WrX
 xnuKB4S2c7RXRQKPZV9Kj2WsGZSlgcXXcj4TSFmzWiJ5GPe4UY+hu+Eq8oXpjZIAHm3qkqZxxGA
 /oXS4a+cbVdpFGhq9tCbuYJUHvmRy3U=
X-Proofpoint-GUID: pcOpEkzzYwakAPthh1k6E-SnGMQonqHq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX8SzddYG4aiBx
 1Izjt6njJzJxAgNs7Lg5lKUxUpsaN/LAHLNMjFNXxlelZicYKcUWwvjBfV9MPIWffqAzvuJUdDt
 aLsdLYqE/hsenHagZz/UqSk7UF/WbQm3shyM9UQeMCDE5D8sMUcoYRq9mZtNqRHU53mbTSoAJkj
 30VrxrkRLxdlPHNEt25udbu5z0/diaZCFEO1nDz635Q3qo3P/7EHvNahNWg0zLK1X5u327poo0h
 DFjAhAqCnAtrOEsRQKJXA+BJFClN6uKN5ULk2QzTIMyMfNN+RHjH/0Po8yQ9HyLpxzJM1ZXlQ2f
 xQIuLqVLM0BYCGub1zJMh6O8xG6Ot0iNcVJ4o+PvKjOdaZjB0ksLqjAFyKZAFBFXiJ/PTvTlJW+
 OKT3BxGwMDjdM48DPjpPm2TnXO2cuIcRATres2RykfB7sa5EG+hEeTyQeaXs6+b2FK2JfM9IQOk
 eK7Bnb+pDGgrnjiljYA==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b266aab cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: pcOpEkzzYwakAPthh1k6E-SnGMQonqHq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190045

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The ACC settings are static configuration tables that are only ever
> passed to regmap_multi_reg_write(); make them const.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
