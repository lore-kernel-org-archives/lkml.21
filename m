Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349334;
	b=NhDQsSa40Wgi786EqNjpKe30OxsERIvl68zE/TsihrlVufS/wvrWFSZlli43yozjj3uW
	 jOPP5uMp01CodLKoxGqXpUrilIWiBm+02sob/98cWB7n520w5ISv1DolynNuvUPMf90iI
	 8VsA+SdXovmTz8nrugXx4lTtl4xg7C6mHgVfSSezCqwhW1rKtaQibopJc+5d8QFlUfkHH
	 DP/h2UHQCMKoJDfsNMPbE9xLClpbf9XsxyyRd+RJTm5eTea6i/W69HeC8IdZkEsp82VlK
	 ojDRFm/8QuOxoWnVUNfrFBEep5eoTzHpRmM+trutd9et88fXaGPffS3MTZwKrjNcvIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
	b=Il4608czv9vafXocsa5D3nZJKwt7bj7P+SHqP2TljSk1+BfX0fwjpt7IANBnaAWyr++s
	 1ZHvZMvOrm3x2KGJ8NTPzS5Qvy7OnxgHgWznupmzJrEps9QxKvhvSc7oiEJr7qOiTG3Xd
	 WWZ6CZZDFVRrvQduTo9+/goms93p4qk+A6b6WYC2n6O1znkZO/qTcr4SMF5w/8vgkxbVF
	 ASRskJ2qHLKUxelQCsLEkLrAVt1Wv0fzPfd4VoY4Mxp1wcaNY1VPHzM7qiNN6X1BHAKgg
	 LeY8Xgo6Y6T1HS2nV3F5nlIW5Uaxv3HEfuL0nSRk2lc8hvzgWpqwtjUO1fXr77cCPjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OeKeR+Nb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHzCPtLs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0FD606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C0FD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OeKeR+Nb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHzCPtLs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1prC469230
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:42:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=; b=OeKeR+Nb6TVEJI0c
	O4ZIA/4TyKc0I6zc3mn6NwZp2zei6XII7J/pJ522F573oJO3BtTq9KCWKlZ3t7Bc
	Kqh6hzJ9uTlgiwE0jVvTJd9VB11vxsrzAz9hTHFX4RuFVFuNeWvOPRPOxoVJhbGx
	XkQ4EqnhkPOOl+5n6J/Gal7TOU2VvJIRtAnfXmQ8Stitod+X9PNpIfdP0mkKjfrM
	9qcGBGRztzIonyhPbMrTs39PXVXQQ0qzlr1oQbQaomKczKCiy7hGf6bpPXRpgmcv
	p2JAW1VvGxUzWhICyzyGiVmbFQr8KCrB5Yfk+hi6f3TFeeLjnlH95hzNNXDd5hgq
	ARILmg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt67a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:42:12 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e12db7450so9108241.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349332; x=1797954132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
        b=KHzCPtLsDnw5DR8SSoyo1F3s7PvskYqBb2drjJT7VVfOjOOUcVHnQAua19nWvkXnjO
         lF/dGym980oNNXRhP1kYWtAoDaN51xI41r6dfni8hWrNZSZ19gCz2OOoN7fElpHC8azq
         /7E5XDpPlx9M1cj6XN1IhkS+uJo1a1F3LNXoj3BfcIKBIkGt7jgBzuUvFEm3YIAq5qEM
         lXgtLezl0XKgW52rqxNrozh93p9BsHgwWZY3pwEIoHHo5BQlOz3kkHSxK5tgGlMBdgMQ
         225phS0Y/7OUci3zyfsBxucTh6TGo0Os+NJtFbhqn2zXKiXTxESEz8GFghf7ZhPhirmq
         OGfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349332; x=1797954132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
        b=NeTI6Y30fezyPLF23BxOsmb8ehkIjZNfDRD3PIxm66UE0HZawrZcsWO8OMmLfv0Z12
         PRfajFyhrpktCJmWGcGhsElb8CeLdlMFP2ZsuvHXxOODAxVgB3ZGf6YzOr80QF91Lydt
         HWjOo1z42vEBSPmw3GDA5gP8CZNP/lRW+4A+P9jvvtF5vGSCCsfYYBfBdh/FZwZfurja
         vH32TWoceUdiK1hO4CNBR2brxIQ6Slmw9+gl6bc/cpJ0HPcFmZDRzxQ59moNAYwh9Hm0
         NzcdlYjTkmpiYU0WQJmc6ERh/zucCXuTIQKpt2gv1eMuiNJ2tp4h7Q3lGEXsf3qOQPoU
         R2mw==
X-Forwarded-Encrypted: i=1; AL+hErGKF7y7BZQP4tq+BLNvjqQm1sC7t8dQMWn9u9CXz+QYwipsZl/UFDb5IiZlPR1F+TKSwIE8JTH6rtkqSqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAt/b7iErOjOKUtO2x+5lm6/mghr41hdsiCtxQXoIbfyhQPelj
	QGuM4Gd0Yr1Tqco5fU3gfvjgwafQceRroiYfYPEWZSqptPwlBBJdHh/le5Awz2vJ/FuVhn7PGzx
	1/NbtzdreSdhzWEZcRNLugOaTs+qouOKWyqBG732QxGKNe7e6jQ+kgmePZm0GaUmWz1g=
X-Gm-Gg: AZFdTZfpIgh2md5ahPzsN1B9FbaGS3hkOVc4Olspal1QrJBdb6uvmYzPMolGq4tjDvs
	gi9e4jCrh4rLpdrbhRK045FsNC6T152r+C5SV65g+waPkzdvGHhyR53yGZzgYY1qhWNNw1mFu0F
	b2DjDPyKDVEPXymtyRYD8an0VKG7eFg58NvVe8RYwMaDqffLHqqkR4aRrH8Kgrsvy8YYALENMi5
	ur5tu0z7mSJ7ktI2FRN3MjzqrI4jdedyygS+Wg/NIMqWCmP1OkF+WOzN6+ervCcf9vwR/Pq1Q7Y
	6mqKJebKHx1wc4eDc/tag6oad9lV/FiwQxl5l+Y0wMbB3m9WWo4/ZEv3COuhwd3aHp6lD/PHzxI
	CFwLBdhxs+027ezNXapEepsxe1H6F8WIvFNfWWEjQljbaH0CkePNOGeN0IkD2kxm3sn9bWgI=
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db7c0ce964mr6837822137.0.1797349331701;
        Tue, 15 Dec 2026 07:42:11 -0800 (PST)
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db7c0ce964mr6837797137.0.1797349331216;
        Tue, 15 Dec 2026 07:42:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm838625a12.28.2026.12.15.07.42.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:42:10 -0800 (PST)
Message-ID: <78d5ee66-9747-4138-8f7f-28091310d19d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:42:06 +0100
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
Subject: Re: [PATCH v2 15/17] arm64: dts: qcom: maili: Add GPU support
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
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
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 3volkaBxgVUWefxO4nkkbY2sI74rk0qW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX8FtLyGxGn4NV
 /h0mMEUmUrzEWqXptW565dlOZZlx2980MaXYhRarscijTIW93zWaos6L789f8aa6+5EWLXKodXU
 X2SFCVlTc/+RREubA977BLvYycI3+cI=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215fd4 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=vvAB8UJDfwUDwcetaRYA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX2FOuzzipAZvW
 F6qMBVhtlRuHkN0ungVn6oKPwEpnpjUv/mV0oQjwUtXAb+ch57/LK+yH/1YcVIpHChyFhZLQFob
 8hdlyJ/+PewQ/ivRYevjymTFgFnxdhiVcQmF7OmR8vcU+ZeeezL4br9s3ZwJd9GEpgaat/wYgER
 cPlihpO90uo0eRDnkpRFMtPkSm1Wf+i8AaMSgVmwQoLhkkZzjHUSSFwf1mFEJ2T7U+KssisGb8P
 Iwwf+rUThNFJSATx1Txsm+XjDLbuq+GimefEY23TaEBN+xazkQRWjDVd2rNFExaAALap0zTPTfW
 BkWX6z1SLyySL6uFDRtcvRjGXWG05/yRTOopxkAG+etFitPuMt3hKMO4y8PHGkghA0FcX0vloPA
 RWAv4/bUDIR/SHvDGu9mu6nQ/ymI6tnpqBbB5uWeZYwMjlTSjynVz07XsU9THTDImG4tqi1PbKh
 dGINriNtxTLBAkCutvw==
X-Proofpoint-ORIG-GUID: 3volkaBxgVUWefxO4nkkbY2sI74rk0qW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150062

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> 
> Add the GPU and GMU nodes describing the register maps, interrupts,
> clocks, power domains, IOMMU, interconnect paths and the OPP tables.
> The GPU node is left disabled here and is enabled by the board
> devicetrees.

[...]

> +				opp-1450000000 {
> +					opp-hz = /bits/ 64 <1450000000>;
> +					opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L3_1>;
> +					opp-peak-kBps = <20832031>;
> +					opp-supported-hw = <0x0f>;
> +					qcom,opp-acd-level = <0x88295ffd>;
> +				};

Sashiko is concerned about all bins having all frequencies
available on all speedbins

Konrad
