Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231047;
	b=3kNkqN6dXH1D7QIIa+5dNajF+zZYltv8FxbxSkFBJDBOxcWipJTgKASF43nlCuNHOYIf
	 kJTKM1HREgVpgh3NvxFcKzugIE7iE/GsPMkDm4mhjeABE/wb9QsXrVXtMdegi2oALZgJ3
	 i5iPTFrk6DE2Lyj+zf0HijCYGnt1jSg+8PXh6wIJRAWSCYmxjpJfPkwLycgAdn0ABC4YV
	 rgKKy/BGmcH35IEVCaj+hkT4BINjRhRa1Xk3S+13+7XpLsjXHnLvlb2Bomyt8fNFMYNt+
	 Ogdib/4MXlpKVTuN4mqtgcg3aFScZNnCBKCnRa575BqYEmQel0TdtPXdqfLxSCs7cwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ISb0KYnXqDPiNtxxWic38TnllHHuCL5e6VQCSeMU460=;
	b=2ULET6wm6WAIFJRnVqROa77n1p3whngcdIgvfT2cpNGD/N4qFVOqZXwFXmUlgN6YqMRk
	 ZABvxvFHgZCydGORNgsaxe2xXgQl4iZUsmCOGz6OYS4+fH5PbVyqj11DnTEYGFHc3x2By
	 YAOBpURPiTzuNf0qtu5UIvZ204Ytgehju726KydwSBoSywzQPELSLAcSG9w/SCM4KZoKh
	 T5+Xy2qakZ3/YXxPQW2QbcsCDDNOEuUgwqokoaQ5+LT7uz4uXwKTCm58ZNkCYIqeRZQYD
	 OMg7Xba+M3DI5lnhAAgYqO1F75W5Jv0SSFSGtoXtc/VkKrDRMkgdjvc35Uitt0aKfUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NJ/D/075";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iN+ATPO6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB09606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB09606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NJ/D/075;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iN+ATPO6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GwMMn3571418
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 17:04:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ISb0KYnXqDPiNtxxWic38TnllHHuCL5e6VQCSeMU460=; b=NJ/D/075ZMCp2SEh
	Ii5eijDIRttf/gQIWJn0agxDHOYGpZ3XyziBVv4YiJdJ8zK31Y9zalIDXumgDBzc
	vMGH4X1qnIulrhEKJ5skBBLu5dPukufeGRzCoRXi2VXgYF1PaLCBuijkQJT8oqAY
	TxaelzxhxjHn8YHrxwMCjGTQyjYOK0Y73hOmGZcJlfiRouzeUJWvxTP6udpF7Km2
	ZOY1D6RVQecMHR9PmrXxkXJwN+4Y8UWfLrMxhjy1XEwzgBIkveOwIW3M9tG7b6U5
	KjFeZ9hoD5o+gp4NqC/Do+KPdTerBpbwQAXDlRtf9/IDYTzYD98x06tR74MEaO3p
	2oNbUA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3kxjp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:04:05 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ecf0967947so659181e0c.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796231044; x=1796835844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISb0KYnXqDPiNtxxWic38TnllHHuCL5e6VQCSeMU460=;
        b=iN+ATPO6g8Iy4/MG6U2Bs2USxlOO2jQi0DkygVUjl7cYi7OZBbfL4deQeX3hVVjgIk
         8iKJVPr9SW+xJEgOcdYp4lBqWf7wmQug1ucQsxK05b3tV19icv6Uyz9djHuLEbJo7ldg
         srkabvsa8TJaduKZsaGDoxrjq7m00QixEJlN9kf6Ls+sdjBGKO71/t5Bkls+i5bQj+C9
         895d1rjZHmNb6ZB/e6cace5B0/6sPQaygHxtJr9CnggjBzY+7gEQ7DpKioCu0oGJOidY
         BMR2bENyXzthefKRDUcdQK/Vz8IYS+ttXs1XTWi/n8nzrlu8PMbX3ZD+3LpAfaFNYW8Z
         fY8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231044; x=1796835844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISb0KYnXqDPiNtxxWic38TnllHHuCL5e6VQCSeMU460=;
        b=t9WyAyD5W5ivwXMpGsQZa9QpyT1KnDl99341X/qeD38govlBoJcUuv2I7YIDp8qrCT
         DyRY6tq5+SacLZYj+l15nb8MBxlicd37Ntp99neVN5LxqQMl4r2+4X+5ZH4M0FcOJAg8
         bF/UenGj4Q+fM1zbCzAayAqGFrb9PPe6IwaA1HGm0SqcQFMap5F7gBKtx1aSlWOuAJ3g
         AlwlZ7sbj3HBH16CrBQulIcTXzBpPh2XXFMmml7sJGA2cFGSzvmsaOjKCxanO5Uf9d+T
         Dfen8rs0/uB5Yzpk/nbxbJrk7e2mU0rPKS7ZKYe+QDWyRneeUGMtyjMHibOajzhEvWXT
         n3zA==
X-Forwarded-Encrypted: i=1; AL+hErGWhR6A5R93CuTmBn2pvW5dyDVA1U+gtQqx1HF9uka8x7knhUmwHV1EJu1rSrSKiKPStFts0Tvy1x6VqOQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uKvvzBG1bq0ovmFB6BET5qPxS0vK91NQKx8R+ivCbep/xiD+K
	e8EMYtDcvzDkjiy+41A9mWMYrnKNvtACTyhO1Zzf8GFdYvqRmZ1kha4hafK2FIb0ZattVc3+9gL
	GwmzjZvHP2jwctG+MVi+yvKGgFiO4r3mlTlZaGBQ5erWfuo7Y5R2mg5dz6Hd3GsuGvjg=
X-Gm-Gg: AZFdTZf12oWz2h04RL0XDY9VwkoMTMpkzA+s9RCWrwCn+P+2KxT4N21060vjwqSwcEj
	axU6B6f9ztRtVHNooEc15HnoB5rKEd4ID06I4uX1LZmuheHzSF3jPu0CDI7z/VfMZY1bhdIlCc3
	KdNvHx68cSc/dhpKHc6++TEHFYR6U6utT+nnRDdQ4PJcLZcprltqj+MdU7eqEtYn9BCGAtJsJ40
	r1VoIWNEnyy6ANDAbAS0I/GZ8bgPg6F+lcwHw8yU4jHMLEJMMhixO9U9vNP5Bwsq4UXgXWjut7T
	rAkRqHcOlNkZ16kGbIlyJbfbgOYlBpBefsH50XgZG7+mxRN6wl//HzCRpreT+9cHXJcRQ/4qhTm
	2/ILtA3IFV4xQIbV6f7YT++tWUIfJ+G91Ir+HdunxvmqLHZF6mWqfUaWaIs3T44M+n3Wp7g==
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr30740170e0c.1.1796231044000;
        Wed, 02 Dec 2026 09:04:04 -0800 (PST)
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr30740107e0c.1.1796231043445;
        Wed, 02 Dec 2026 09:04:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc316bsm1360372966b.56.2026.12.02.09.04.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 09:04:02 -0800 (PST)
Message-ID: <d997ad8a-8376-4e5d-a5f8-63891d74aa85@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 18:04:00 +0100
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
Subject: Re: [PATCH RFC v3 1/3] arm64: dts: qcom: nord: Add display subsystem
 nodes
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261029034728.633495-1-shengchao.guo@oss.qualcomm.com>
 <20261029034728.633495-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029034728.633495-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b104f85 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=wBgLaYitJ5aJLftVSKgA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: o8UedUsGI2esHoYH-LhftFyBr8MjmnW2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NyBTYWx0ZWRfX7Pn3oigsxrnw
 7TwuJQYsNkdaoFk49eWBHWgZNpONC323lAJs3AjLuSMCXjKNuAy2QO5jvh9hZIqNvT6uysHqYda
 kdRXH0/4P26jt/uBgAwoeV7stAqpqlU=
X-Proofpoint-ORIG-GUID: o8UedUsGI2esHoYH-LhftFyBr8MjmnW2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NyBTYWx0ZWRfX7e65Tl3TmNax
 ZHw0IIBb8ZGPgeG4AO0wondUKN4viC+HUjws4Ove7PpaHRZ64z7Pe1+2K5rWvkBhy3HIKPLVSxx
 MbXkvot6lG2XCAIJToQOsifuAqhSqIYO8+HwM6VD+WOGfVcDg5BLN+48M1f2yvHpBPnQd3dzWDE
 8BsQw/ZC13ikH9aWA5PIEbOQ19c4V2/qeL3MUEeU4VC3aQg03KCsN2wJkjMnQhF2gHTq/zj3Zn6
 2LGNw0+2pBgsfSSK/abvDEk1KA2W+uqdBFNQojSHNH6ABe/jEIl0lQVxNq7sCOBp15lHkHqletr
 bKjvclYOJFIgIioSIhAqtEU/MamYOU7WUJQ443Zbffi0QjEd9IBa6yCfgJmOR+o0k8evzgzb3qh
 oQAaGB769ayRShhzK2fVFikb+Q9Zi/kr4Tipxcz/QdFLEN1NTNwQK2hVYDc1Px4H6y03/PzLC0Z
 QOslalOTQxpUsIm1PfQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020067

On 10/29/26 4:47 AM, Shawn Guo wrote:
> From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
> 
> Add the MDSS, DPU, DP controller and eDP PHY nodes for the Qualcomm Nord
> SoC. Nord has two independent display subsystems, MDSS0 at 0xae00000 and
> MDSS1 at 0x8c00000, each with two DP controllers and two eDP PHYs. Nord
> is DP-only, so no DSI nodes are added. Wire the DP PHY outputs into the
> dispcc0 and dispcc1 clock inputs, which were previously stubbed with
> zeroes, and add the eDP0-3 hot-plug-detect pinctrl states.
> 
> Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> Tested-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

