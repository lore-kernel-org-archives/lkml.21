Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845115;
	b=MOFxV1eZqshpVhtPBw5QlqzhBZojGzdhg4eLCtWtOD/YqXCGWvW3SgCeU+mLa/Ws4yVZ
	 1BuyFMLxZYixoRHPfrpbum58CRfX9q+uapvf/gWrtuGHLcaQVYYlBLtAXOaus9BoDLUXE
	 t773cGkkkoqVAUFpAr18ev3qvYkAKvrukhcKfWzjmMcvqtuNipB1IAvvY/48SipLy8VJm
	 2IBSHHv0IBqmw3KaoMXClhCQRWSUv32mNJ1PRwEnSZ+15sp5JGYYhzvZ3Q4IIqkRve16j
	 Q6ADxEq2Z9M/KLg915TR6xJakRmYGx1TdeT37kw3ml+JPPdGMWuPyOxyxc0P1UznRyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
	b=T05lejj1DqAlbIJ6Z2+97Sgh2cEQTQ+e/fxdeYcPwk0tzHom5nm8O9KeH6ENMVIgl5I+
	 LpQz34f14miWLxLsHsntRNU4aKDX0ZwCNUEGU9P/ehaH05qZ1VHbMhD3wmUaeaWp074Fj
	 0RG0V+MY3x6up8vQ20cXXekzLkw9TH9GG0VXonT5tizDT3XNJkHZHSbaJZzW+ebMFt5V4
	 o9Np2H9dBWucqUm5/QxTjIEnSuK4C6WfOCRAipNctkqXchx6o4FjK3M7oW+12Pu0Lqbc8
	 ReiOBT6fKs1/RJi9t8oX8CJvhSMzfa234xc4Odz12MyHga3KtQUdwAM8DpYgcp5GdJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQsLnjc6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8xZOHGA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE55606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE55606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQsLnjc6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8xZOHGA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pbVX2421537
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:25:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=; b=TQsLnjc6AUTW0MNl
	LMAshnuypUGChTAGod7MhMxrTnV2wbOcgnxnlw6T2elj/jBC4bHmP0onD4XcJ1Nh
	DJ3IMnlZWrG+ixZAoJhGd97xcJ1UoIIlL1tyXTAD2cmIZUcNU5AYU3Aja3x+1u0t
	dl5sE09K7khA0xWzgdJ61o0FqVtcypk2XokR7hapdEjYxbHaFH4du9wwpSgrEP1r
	jDNCJnRtsQzeaZUJJtSyXcZFJonLbzgjnpWzfZt0BUjQemyHw0x9vZ3docJc7dDu
	uYQmQTInuY3S261NIYqyKSR0Gd2cC8+3vCdlUzomtM066rwaGpVtNyNGjp00uOs4
	j/xH1w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrjwn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:25:13 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-56075ab7cdbso4136561cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845113; x=1798449913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
        b=c8xZOHGA8F6Zyjw4uqBjf/MlKUOS8eH8DtKkSxHakQM6N0u+D1NZTDXXvY805i6upi
         MfwrGy1tNCjNaEjzX83VFP2QBxP7xBuPVBgrVX9lzy0SAPj6ebmBXiz47c5yefHQdxWq
         gxxOIFP3yw5+9X5m6MH4vigsFbC7WRy4o/ZhLDb1Xpv6MlInLK+JjqPB6Fo200JZxpdy
         5g5vgakNaTf5fMwbQFDB9B5t1JbRlIp9tVMs4n0d/8sO/k/bGsC/H7Ai/XBI+sFLrVSd
         icGwnhsWgRTdEFm2Q5I8SUxUoyULI0/FZZl2+covq21DkSzOsw4k81NZxT2fMXOYQRVS
         2xIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845113; x=1798449913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
        b=GCg8VZGTxbzJepVBFohUUisHLyN85zNCxh8V5/BQHQmLlMkDnc0Wl5cs6z8hY3x+mG
         itSbXCJ70K6QbEipZH9QSwRKyJIs5yCyMmc8kG82nQ12kvZWQIYU2k+O6QWNwiEPPJJs
         P3fdF8FHdOCUy6iG2k386vHocFedqn07zd/HN2coPIs3+klHMHKugaG0mOKMDVko3Ydy
         +9TjVjXwW85xjP8nVtl82kwKNNuXvdZ1zO0+8cjhDtXIIh6Q8s6A0O+ug5jXNp4Br/1n
         ZJRAGHtlWNVHPFgMIH91yDss0jKT3mgpbiJF9hrvei/i3vzAQzegF905ZppuzW50mB5F
         CXKw==
X-Forwarded-Encrypted: i=1; AL+hErHGfjLAdrMkH9WhH1yvXg4qBIQxY02nSUWlVbyJciKcB3V7sUQcKQSluAq2ParaGdh+XZCYm43dAi92kyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1Z3npNIEfqj7+751EbmqoelZM66y585YtuS6aEE8XO19S2Fka
	rxydPeiPCyvKk4+avqwYuZfZ7TI4/JYe0DYkq6y6YbQs239BIwajITzcHPHKQz3omBQrsc8TUKH
	Q0Bg69ive4X29GbX24TfEyHOoDEXzeC3tZ+QXtIkrfN+XN63i1IIbISfHOaK0oWVxzYU=
X-Gm-Gg: AZFdTZe5g+jvebbqRVxO9ysZSOaR4YX8Ac3WdoLHxIDEpSf/rgJS4ls9dteLC7zMAbt
	+0dnHw8arBD0EHTdGvez6NfHnWOan+tpjP9iar7f5e5cC59fgLSRg5OFbryn7gXrj3gvA6I9mcE
	zGvlRe0CiMYn9SVcEbb49ByLbE5STYqQFkCsjn1KB0PD0nLCUu+V8oRW581ZgOMILV825OxawJI
	9ToZ/57heV6oUgtGNLQSTKhxSPnFufvP1STIO8EETWBTOUmi75NrYlroSEsQXp5rbtElAFVfFRj
	5mR8ZFj4l8vZcD6GzVCn9tq9oZSNOiOtP22bn3nWqamIB/twovKDD25l7eytz8QMCzm/OcTgmzr
	XQs7ubyUxCaZoI0gC4/k8wcYVdcMMKEsv4TPQQ+jTlPEFSoaLREPO90h5Gfn1t6Qvmr02XjS1T+
	WkAgZngQ==
X-Received: by 2002:ac8:74d7:0:b0:560:7938:dd65 with SMTP id d75a77b69052e-5607938de3amr67165421cf.1.1797845112768;
        Mon, 21 Dec 2026 01:25:12 -0800 (PST)
X-Received: by 2002:ac8:74d7:0:b0:560:7938:dd65 with SMTP id d75a77b69052e-5607938de3amr67164691cf.1.1797845112130;
        Mon, 21 Dec 2026 01:25:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca754sm159966166b.20.2026.12.21.01.25.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:25:11 -0800 (PST)
Message-ID: <1c9c0474-806d-4d08-ac75-a54fc7f4f836@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:25:05 +0100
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
Subject: Re: [PATCH v16 61/70] arm64: dts: qcom: msm8996: add CPU cooling maps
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
 <20261219-cpr3-gfx-v16-61-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-61-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ur7xSa06DfWTzAWSjMuRxAEMwmOCG3J-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX5yGLXU4COasZ
 oiAQQXc522Wgvi2lLc007eGDtXpaWdd96FqcD+rwcVHqpKeA7JdUZs9ffpouPz7E07pVcF4yXrd
 2+v7+43mdN/K98AZHPcb7Lpv5H/T6nk=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28f079 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=6OmU5rNc_FhLBafAFuYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: ur7xSa06DfWTzAWSjMuRxAEMwmOCG3J-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX5gaoBXAOaOCJ
 aU5hJdT1zhHi88rxtUDqf0c8JHmdqv8kXsgLoPAm3Qwdme/GagAeXpU6vTEt/3N8Ici5eSVQxZ3
 lE2SYEg2u4XwDwyPGqK54dNCLTg4lr4NET5dnSPWt4aTbn+JJM3AZSizs2biS1JB7lWp+M2yTz2
 Cr6/tAu/YjfOTujIKZNQT6JQR2tUeDql9b6ZU70ThMIEIhnQL0lL70DEdM0iro0UG9zS/+1vhxw
 mnigiJHO7+kWZokVPev95WVI0mYpIDpGQDG41vTGf0RK+b40Bpd/iTM3S4aSpCFLtcOBu63VlEn
 zK9GXuOag3m2jvjuxIPya+nak8TwEQ4Kh4TK2HG4M54EIXcNXawSB7NB5PPphiwoaB30QZtTUqe
 8GauQSRDuVMS16ZQjOepn5SJUV5goFnLXl/6vAyYs5x/1Qmsks7igMDPxZqHq+zqgaQW0l4HTrX
 4Ta9ggWmm3zss3jDbSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The CPU thermal zones have passive trips but no cooling devices, so
> nothing slows the CPUs down and a sustained load on all cores runs the
> SoC into the critical trip and a thermal shutdown.
> 
> Add cooling maps throttling the cluster of each zone at its passive trip.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
