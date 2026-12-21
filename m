Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844925;
	b=qToN+iEWLrNtn8qhcOHdibKlFhaeM0VXRyHvodpAtGmLevNGiZyuFpPvNNOgbBcBY6Kr
	 KLxtJf8TWe0hLRHiqHTD9MyEyaw6VZdQNOoKehkXWF1/XCXoxk+x9d1mIQxHXdMVqOnAw
	 I7WS5dHk1inBPhKj48rvuoPC9QPP4kYrPhFKQKwSUFTDdKcIb5nxoUtuouKOKClLQN/Ey
	 qpygKLMWDQKCAlht/pllV1P2Qfbo4A7o7ATuqe2S/RAM6+neucQ59Je4QN9U6aeMvvwmT
	 o23BHsBYXF0gpCCzLJKJNZc2VxRupBG7uZCtq2dR3aa5gIplvg5Fa1l1ntgCBfjA2FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
	b=SrqglA2fmU3YJUKSwJTrz0ekfTL5LWvLS+qeFW3f5pdADy8MpZkuTejYsEtrdsAVXF/u
	 OEoTvG2fvD5sLIJ2d8EA+QpVnG3Z7dOdq5jEPzsej0F0zB0FKxDkrznCkGCqZIhe4P25m
	 6I8qbBjvRhVOYvluwwcjM08ciNVq7hrIiqsoFISjkZYVQw68MrrRNAMdzIG51O8DLzCI0
	 k3OmcZ4R+baVDE6ke3uj3v2fq6Kc289LmoHpPmcXCD7opmfe4ZQ1tJtqjv1FfysHRw7gI
	 yDEFXiMcBJjZsjmi7TjL8DOFInaTicxPfQaEKpSpzAC7AmPd7PjTqglhSU3FV4ScLfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asDHlzJm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bApnp6cZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EB4606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EB4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asDHlzJm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bApnp6cZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p6IG2742446
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:22:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=; b=asDHlzJmjCJU7HCF
	SgQaJ49ulb0zeeWaRtu4I3SMtUoHNB3qarlquvvLFwXHUH7MpTsmbDIWMmjfOv++
	HJ6bWEkW8TuxKq25JCch4z1vlhxm8FK2ESmdsW/asP+D+NxiLNzeNSNWWjre72Af
	pbwyfQA3LeckfjHBpdrMpn2X8hG9UZWp4Cz81ptWV5DtzS1C2beYj71hFyNLfadb
	Rqqux6hsd6ysoRiu8meLi0EBN1EAUiYFSsvYLisK9Ot+16Q5fWO+ZlO0Apu2VXYK
	UPn1D0FZwgym1HRxdwdCVxRI19qeFfTVdBjxVMwIV78efsKsZiXtMJHxERSWXlj4
	yE7xdA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188k25-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:22:03 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94fd8fa45aeso98377885a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844923; x=1798449723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
        b=bApnp6cZpb2u32YjNw6irzNYiJkB8SB5I/27JXrYNqwQ2t1osP/EyGoQhVLeX8glBC
         W3E1DFxJeOCA0E3uqbXYB4Evs51pidtiLsNITD0UkMK8aufwDrRuVIsDBliaS86jiQpE
         h5JZkpXznT0ZmqMbslym6HX/Qw0LeN9GgGqxnDREsgTDrthnQmyQxffzHEKdHX76EisO
         A7I7xtSFRRFRoGApdHKJohiFzQYylg2/ZWGtel96fhKvqxVeC/U2aSeXkGYi7Q50arMK
         PiParnSZbBOGkC6cqgeViGhNfEz3KEblGUNG4IFu7lX6KsQHs/QS5b9kNQldE/ldZOKC
         ou2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844923; x=1798449723;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
        b=xwiptMvGlvBMURA8fv88fQPNYFT/QMT+/h2OrM9H3Oe7MvPSISrRFNQfSrN21q7k4b
         xk5W/+RvmCLVY/U3dznTZkmEIxjZi7OWCgXAA7YNuTqiGFlhzFrAry0IRzCD7WHXd/ci
         R7KqFtPSOOcSwkpYwe5VBY/oF5ldW22VYYy/GYVojuCB8vZhWHC/JJTg7NjvTNOeUHij
         3nldqVwAgO0k5/vgcB1YIPcY9qCA4Hx2EBiuxvgoE68J9HE2hyJEJKGtHLD6DSUZXL6d
         PJerI6uD05I8PjfeV/LPFX0u/KoOmUcQKfsbUr7yiBZTf5w9D719SNyVcfys837G2lHG
         w69g==
X-Forwarded-Encrypted: i=1; AL+hErE9MAkLUxSaskfJrbOJMMEoOD3o9TtAKkKDPjDOiHVzzB8MOSkCU31sqyIuvFEoSs4X7Zv1UZY2RmxjDtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSbZhcs3wNFNqreXPD1WCye/ct4qx1cFeoSPaarf6WDElDWTyr
	k6j7QuYen4+69vF3OT3S2kF5Hps/57WTt00ZeTeydaAnKdS/RL0jgpTCL5nZnYpeTLixApwlSnG
	hZnS8FZdII2Rpe+mebb0Tagf8LJehKI4c/WF5dqKH7ReM4yVzNgMCLG2BCOaGB5Rm27I=
X-Gm-Gg: AZFdTZe8EV3a04LBQB9wv2BYTvdJmCx+HsubylbCqiByZZXy8P729gmOxqw06OscfMc
	TwlJsPnhgJd+oBM8dVRsZao4V6JLfXVoEAUOWzY9rMf7oTgZ0YYuJFlj9jU/nyElc5JAaFJc93a
	uILf6Ty+sqRSYRQtvx7j4BvWETBEKq+qnL6R5R1Q2L7Kso0NdzkQxK8eVHTuLY7UDUX5t1ZUMqn
	Xoy0w7z+Cx+goyG4VtbFICR/D/5ybaOLe4s4YpSSgY5LpoZP/6eBOC+a/zh7PAHccDUe1LyehOQ
	Flxo6FtNJ+aYECF28UWQ7UQNOFGzdHVOuXOQqNTUR3+c12UfVwOG3gRET3U3QdI+ijPeI9VYRLj
	OqfQLYrM2Zta2Hr/++wzl8XjplcKG/H2CXUPCw3+4LmSud3KL8izUDDgwn2HZ3RHAUf9lyxjOya
	+Sg2yrBg==
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr4347341cf.5.1797844922799;
        Mon, 21 Dec 2026 01:22:02 -0800 (PST)
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr4347111cf.5.1797844922312;
        Mon, 21 Dec 2026 01:22:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637574sm152049366b.60.2026.12.21.01.21.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:22:01 -0800 (PST)
Message-ID: <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:21:54 +0100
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
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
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
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: NP3cmgqfVM6bEv1tcu0JP7fpL9Ig4BpR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1AKFmKUTY0BX
 qcuqSpE3N7HUceiOvDGUT/qYf9cftPX55sHXvlhJbMeRoXQCEXSOsB/fvxU5QRmNDv6ZY3cQGGv
 8NF5I/MCuWsoLwrDjPni/37ctePC+t8=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28efbb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=fZODfC4NkjE_dla0KLIA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: NP3cmgqfVM6bEv1tcu0JP7fpL9Ig4BpR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX8x3A2sjsbfX5
 lyEhEG5mml8PjEzYTs54gz8A2dWQlJrrhY+AlKBJNACSQ1dePSsdCTWhVF/zYr9D9mCRTJE3sdJ
 FvSGf/aGTKWlRGyEYEoiyfUBiWJUka8LVo8AUJt+BO810XzMq1byIYbTncSbjk0gG6+SWOy2mrf
 HJY/EBgWEUj2LOk+eWP0DvzYgZZ0WTWs7gu5W1uvyXAuh21KgesWcRNN0M3DEOlwssdmSPLXpBh
 jfHn3w4YQQvNkGUSqFnZTuXwoMc6s82S3WwE30MRpSfblAiFIBLueKhvVPYq+N4NbEbf+aOTC1w
 RtjlEyDSEPBg4UyeLRQDoeZI/5cBRWN9ulAOpzfmmG/Gdsm88+O6878+hXa0Tq5T9dqbbrDHs2L
 w3B1Epjfw4lTVHiB2zoF5NVva6SWf1bVDO8shFX9w6BS3a4bX4HguiZSbPf/zbBiwlqtWlbmsxk
 IUCDVCjh0N+F96obxdQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

On 12/21/26 10:21 AM, Konrad Dybcio wrote:
> On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
>> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>
>> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
>> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
>> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
>> scales the rail, the top corner can ask for more than the regulator
>> allows.
>>
>> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
>>
>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> ---
> 
> This belongs in pro.dtsi instead

Oh hmm this is a spmi regulator.. perhaps we should just create
msm8996-pm8996.dtsi like with glymur..

Konrad
