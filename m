Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844163;
	b=en3agt17t9CKnJeS8UycLgmsEQNJtg4QZqX7CGy8wLV8hQM5LkVeVJcxFtFR1yvNPVUW
	 1lf/muxp3bMnGsebMnbmonT4hJ019930B/rMnvGdW5kAqVeVRoqSVfYBwKEQHCBPhT+lp
	 JN/ddQ+OhodNLR4DvRS7xC7hEvXWbPN/tlePLfFOx5rvAl8xTQWYpPDWCnRCuzVtv0ebV
	 73dsyBFCmis49Cw17aCLp4hb7G+AbyQQji39zWk9XoHz/pU76DGnnRKkbwKIkLccx4YGq
	 hFjCf6EUSAJcAnzwxB/8jjzDo0BwFZamEf930KhAsPQILzAWy6e6YbqHo0ebLYoFBHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
	b=QWHT9iAIyQTtSsPjHtmh97YYi+ITe4YzM0xoGL4LW1mSlrArRkH9QT7IQPdac92L5wjQ
	 lBurHiD+1gs8RRUNAHPTMbSFYhyDHapb4/A7K4NsMw/zbcvj9fvypeuOwk2Nht5cxvkiB
	 pp8KJf2CpC+Dgjte4i3TN1tfWgsOhKefIS3jIhlNOOhRG2gfvteOVO96gl0vP1ik5X+Os
	 AjJnEtwFj4QEWIOQ227BcqRCDI7N/ePLY2EAkmfRKmNwAErsHSbGY8ysXwae3PLBumnJ/
	 Gd0hLTvvyvJWGEoGYaY8aQ9m9ofqrM2gVjOmnedp/KT233+Mz6Uf+6IsD6b9dQtgWxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADvooeaI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqtgWMEd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65507606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65507606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADvooeaI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqtgWMEd
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7prLm3564941
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:09:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=; b=ADvooeaIWAIgOsOm
	C5yJppd5HWqlwrxvkVr2ylIHOjW7pa7MjMTUjE++3juP67fR3YbugDJ9Xrgmcrgi
	gOgIJ2vZdOazQ4LcHbb2jX2dUQTNgW3PgAZHX5tyfnkj8/2ke6THJFklB2gYVDMo
	D6mXWRZpnAuUqNtghRjV8MEPagzjhGARyVmsYIy9wxPDfng7X7q2P/rVyZsdvgHL
	TamBnxFqmYmpwvSzN4Q2vnAVX1/sH9+85xZHTDTovrNEs1qbxsLIBIKsYFhLzcnO
	u60dxCChtty8+QhlzA71EZrvaWXaUMO8rzvlT/XnHLHGVIDYZRSVUV36Ih9g1NPb
	NGWoBw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6rmnk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:09:22 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56075ab7cdbso4104701cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844162; x=1798448962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
        b=kqtgWMEds4IsStQT3SMoZUjffmiZGJYFcSsWg42vx/DD4L1Uwh0EPTlA3Ie6x13dl6
         owR306bejx06D5dfWQDw/3+OvanfFrM4/5C5smVCp+QlLa4R5jan14QZiLA82I93y9J+
         S6kC+iJGgFCkCoixvXrlQ7LbfIwy7s7+pUWQRHnsFlgXDc1D+x550ONHGmj31b+J5UZZ
         byu//bGw6mJhTWhu/oYdex/xzY/tiWd0V6jEu9YN9HjyPEkgSI34V/6apfSL7g9HHFPY
         b6k2zhF1YZmDa1bYmWX7ml0M5n4VuDfHoZ4A5ggIKgMAiUfyVJ+YAbj1XVK3ma69rXfk
         4Uag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844162; x=1798448962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
        b=FsUnIxgPytbBLgOefu3XkhzFDECzQC17nDo2CkLS5mSOtKyIBKPQ1GgEuagAjTk0fW
         /EelpGBYsHW8XTminJmHq3/Avoocv6xSl4CBrztv8q4cVPg8aI2H+ysQqMpR1R+RXc7o
         t3lD13oozf/j1Wf2Q5RpBsED48Y5dDiorM/X52OI4WuRvIdpeghUMSn1K1/1iLM/JV78
         lvWlZhBt3/WpFEuKkXAco3HUTf1K8t6pgbhyvxM4kmYMPxEWp7tLQySnd9WTNBIpi+4t
         eLsMGZgt/jtaDhX6mA4aJV6L+CvYgGk/Ztj1KZ3a76pzMCHv5F4wNfKzHEFp8teOqZRJ
         ukIQ==
X-Forwarded-Encrypted: i=1; AL+hErEzx+GwDmISLoZ+ABXy8s+VYlXoJ7HbKhJ7AoOsoXO1k8+YZUjYXW21+0ojkUDbY36Y/HtYDw4K4BZvUSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYEmBTMNirSZlHnPaQliwtojws1t017Wrgq/sdum9aorQbWNHJ
	sv+k/GNhMiYfsGtFuVpRHTLYI9pQRoQs8INfNb8n1xs6rjmRwRfLAmjMU2BkVAEVTUV0V4LkWbc
	TJa5deWfTsVk2Uu+c2BqQ9kS0LR9J9zuGYysSz6RWq/x9VyJlMi73lZGOgEbNcqc7+fk=
X-Gm-Gg: AZFdTZfnP7GLYnD4VWHbk4iaD/6ZxZBt8qq5rBvM82BHUU+ZTT+apzuT3lkx7n3FhhM
	yDVNl2iil9szvRV5QUJWNZ5GKsIpRwGDH+UoZu9AJxTUWSJoF0nKLz23VC0iyVUzo6wXi2av0xX
	OeJCh2kVeaJieHOnO/MgBnwgS0iJ0vH8Bi1OxeXf/wXZraSLYklJJ96M674+8N9sY9fTa/Hy6x/
	wW8ZOtu7UpZPSF16M1hpEXnOD8zssrFg1rIajOJoXwEznlKyg3cvHf2Sbzg4G5nxq/6dPxE/hZ8
	3LwdcsZ6dwgDptL7U6HRqldyG08CR5HXb42oQzpWHQPDt08o6bWpFfw5r8M3NhN0hhH3/6MkZ47
	4a7rvcgNNpfulE3oi1OJyUU5q2QIN4bgs1WtefnJ3RjOeZwvMekhOJjPDwnLZEw8wGv7qzXWZdJ
	unLtPv5Q==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123433231cf.0.1797844161698;
        Mon, 21 Dec 2026 01:09:21 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123432831cf.0.1797844161120;
        Mon, 21 Dec 2026 01:09:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm159221366b.1.2026.12.21.01.09.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:09:20 -0800 (PST)
Message-ID: <6ee4d8fe-b45e-44c1-83d3-98859ba63ead@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:09:14 +0100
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
Subject: Re: [PATCH v16 55/70] arm64: dts: qcom: msm8996pro: read the GPU
 speed bin from its own fuse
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
 <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX/W0JziIEPX5/
 GoX1pGOJHoCoUsKQQR4ATi16hi3nIjWq2qJoE04qJK5WC+Kr5T+cH/DeTpbnL/LJahr76BkyglL
 T5VVYRbiH4B5mip1ubfzfrWYztKXsrk=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28ecc2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=ZBW92e6TXgLlkU1uR4kA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: CO07_dj44I7iG4g2g3kEYHzRy2AWNrQo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX4ZyecDnOE6eS
 W5aT7JADlrsut2H0/m7SgaZ6WWVvtOkecCoa92eLGJhiTVdInxkoYEUzQwoIbK0ZQ9iEatmA1+P
 ubgQKiufpy4oU9uXxge0izVcAr5m8PQippnyivgJr0US+/yReBi/gRJhnYRUgquCffk5aq4V8aY
 r4fYaxuL34pSerpGO5RHrU82pvVLSWbkmIhlFIXXVmsQydju1DLsy8a18mamyblDrl9KGbo3Grh
 5+uoPpCHab5Uef1azaLTd5Xc4IW2wMP8Ypn1H1DPQC+713BQJLosqf/Z9LQbAbicPgP/O11tQsN
 XD01BlW130ZvQxouYEShLsWfrs0kiQoXcI+jCLdmBMkUmtlSmxXKMjRvJovmZqyfED9FJSfA04o
 4DoVx8wDn8WvAD6K3xZPHawNkwvfzaKN7/QV8JAxy6zdNJ+qIO8JmRA49909ZfoTrJLKncz4fIr
 c8Wjz9GPm9ZgAkfjh4Q==
X-Proofpoint-GUID: CO07_dj44I7iG4g2g3kEYHzRy2AWNrQo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The MSM8996 Pro GPU OPP table is filtered by the speed bin read from
> the MSM8996 GPU fuse at 0x133, but MSM8996 Pro fuses the GPU speed bin
> separately, in bits 4 and 5 of 0x13f, which is where the vendor kernel
> reads it from. The value at 0x133 is the CPU speed bin, so a part whose
> CPU and GPU bins differ gets the wrong set of GPU frequencies.
> 
> Describe the MSM8996 Pro GPU speed bin fuse and use it for the GPU.
> 
> Fixes: 1ae55caf9e93 ("arm64: dts: qcom: msm8996pro: expand Adreno OPP table")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
