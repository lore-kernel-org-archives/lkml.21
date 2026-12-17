Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535273;
	b=fZY07hJcsMah1c/U+e0UcajQB3MEMUbUjY2/IGlqcOx6rsd8QO/EWDIk2FRljFO1AZne
	 aRbRLezcVCIFM+kcfHR+u6Ivf1/gCBH02udTv0W73qwf8CWeh/CgdsdRnANJtvyhxJXJ8
	 KwaRM1o0/j67J6OErALIbukQe+esvYQ7yVUlaXVo0fxohA6DwkIneRsK3yEhHzr2hlDZg
	 CYT+IFl9m0OkmiiDf75zHLklRe9gApBPgHdKvIHlw5WMFoC8ZV5V9K6UVm0MhE+TqYggb
	 M+kQ+8MAHLDlrgUSgshCazOoWK+o9KbIQgZ2YkPEqgrp2zqNLlrBHDVNaVrN2hp5hbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qmU0v4F+motVK3EzA+XCKnCyyP5bbzxx2B4R6aPa1MM=;
	b=QAnmUN61hrDDRgzgNnVMhRoLfJGnWWfw9nA+X4pw7K1eLJNKeUk6mk3sLB5UihFsW9CM
	 vJZasNJ44oS6GoFB0HUNWRvyK475oGSWIZG+Dq78Iz6fIPkTH2+O+r/TY8HNNApCGcz/M
	 xq2JAa7HDvWXXeD0NzRB5FJ2N8jRYdK1K/o+uJGFpP8t8NBoYC9aYkToljTuprzgrIvqK
	 hU00EY/0Y5/CHYlIPb0nCCJTQli+MoyENMvRvT/NUNF8I8WfTZwkF1jHcm94+dMDZYEMs
	 8iC2VmW44Sg0IA7qsFYiBX6i3xgRulfbrg6YIWRIaIQ3KMIYuJ6BP8Wy3nCWFbTVIOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itJNFXCS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ACtGl/sp";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E076606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E076606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itJNFXCS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ACtGl/sp
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8YY13696632
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:21:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qmU0v4F+motVK3EzA+XCKnCy
	yP5bbzxx2B4R6aPa1MM=; b=itJNFXCSnMBJ03NRaUNq/3k//b3604y8YnuX5C7P
	p+cLNgZne54fe3vOr22Th1INKP+tMqXdj6aR9FnZRqmBJ8DCsnCFQuVy2jpJRfqU
	HEXwQ977ad0YSgQnskQp1LKpU0oIdsE12B1M+0RgSyZ2FXyFrVloCPgdrUZtFZHy
	fe4ErlgzqYToyN1eaLWwZTGZ8oWIJxAaH2hjVckrtOLGbjuLuXPsjnn2Dq1dEaMJ
	bScJSYUDTIAiMT7ygAUezKaPI9KzW3DteZTz1xu1CTMw00mc0Iqb86B5sFRsAGMc
	Z6Dd6Y/zYqVrJZI0MThkIfQsEr1cUaHk6dlMtgbOe1///Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwsa57-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:21:12 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495dd0f07eso234849885a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797535270; x=1798140070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qmU0v4F+motVK3EzA+XCKnCyyP5bbzxx2B4R6aPa1MM=;
        b=ACtGl/sp3KyLcPlasH1eGTAJ1zj84Q4Gb0nWF8NMaddLB6TMYvR4/VI0qwNwQKuUiC
         BYSvOIHGxRSaEz84a/LhzsQq7O0HUuDbt3sPNimQdWdkrZvHvkLZQWr/FdrtLVU2NYnp
         aLHj1d1XJ8JUpP5oVD3spd3c17n1VVSLFlmHD5KrmZi3Y+2JVYpoFt7BQiZaOIc86DPq
         x2ug7fcL31YjYBlTCpdRZgyqfK8FDI728RROuezdvu51YAik0H168yOgjg55KA88vRRi
         iNl/NUAJrYozfy177ZiuaKu75yHA/ZB/3wmkH0UWVW0RpDeP+XiwabVDboGBwHY/npB0
         STpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535270; x=1798140070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmU0v4F+motVK3EzA+XCKnCyyP5bbzxx2B4R6aPa1MM=;
        b=Vodo4IZ1kXLFI6oBYbuhibOpJIis30W1il4vQXGRRf3PmdrI55jYOG+GtmKg8ysYUA
         /IgY+me5s/86F4drcK8SG86G6f24ISCn9QRHeKjy8jUnDc27ZBPSEVer+u6tHJB2LQuL
         U330n3UwNdn1AHmybnhThMGT9FQ3y7WDsNYQU8XFH5bHh5HXo7dtjaZ5yFcV2P2Oq+IE
         aJS5rLbj3WokCeVBJxtBna280mHyeFj6tGUglhLQuk7g6qIlHApFNEk82LmF3hf5dHck
         IAC4JMahTGaOi4+W+w+mgz3YwQSGWDQvroJ3nMA4DH9jdJ088vwifY+4X8XlQL2V0Pbe
         +4tQ==
X-Forwarded-Encrypted: i=1; AL+hErEnENtUHOvF7nCubC7oupSch5ms4ik/vfjt80M4Mq3LZRhFIxXH7XrHb5H+dGaBC+3ur+bxy5j+kSLfzak=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4xWlWSg9spZf7Vg4JITECm5Dz68/p0xP8CU/LnFfVQtz6UD2u
	g7oYxHdS9cbIHA3IEN3VuzHGmJ+osR35rzsq/Zyedhuhvr4uIBNgVFIg9EoM9kB8C4C7/766rq2
	QEAI99r70A5xFznQ1qfvJUM4J1etW3gGqCI2OcYIhIm57YYAYr/vJz3y9a+XyULcVIs0=
X-Gm-Gg: AZFdTZf8uGgUGg3f2m5kJBfGGYCIC6uqaMr46q8LVUxxuX+yaguAuS6WZ2dNvNFhbfU
	XRDbBvQICfim0IICAInT3MBqgV7ZH6jl2Xim15DIfiAT3YQ3a0IvGDCaS3Ah9faKcu1barzXXLV
	vOhuIIw4gaYJVFWS/MCQhSYVStFpxEJ6QiTl1TsBTVRBFkhsktu/s8+MJG23Ops923/VCBshOWd
	ByAv5BjdL0hXvnjzrWy0kUR3MCkoS0//gzQKmuL1djodTNsLBu9YC2PjCBPKtqmoXDvM2C4hx5U
	M6YNMsIREX1ZDdjwWaNCOsRSZfoYCFm4pSbvSNVZ0k2NWjq4xoxKhZBVTeXozpOXh/a9Qg+kGcM
	NCGRtlMAIeA3/KSSWTHP5tT3fYsEfys/EOTAykNP0rurpJ1+IbWMha2cd7nKq812ETSZeP4E77J
	Dn0ofCZrFLhUjXAWOBab3G0xhtqJTWvvNMWFL35BamcPKQYS0T9NxAkQXlKA6j2oYlJQuTUdQb
X-Received: by 2002:a05:620a:2808:b0:94c:9233:ed53 with SMTP id af79cd13be357-94f0f7fbadcmr558697485a.3.1797535270071;
        Thu, 17 Dec 2026 11:21:10 -0800 (PST)
X-Received: by 2002:a05:620a:2808:b0:94c:9233:ed53 with SMTP id af79cd13be357-94f0f7fbadcmr558689885a.3.1797535269465;
        Thu, 17 Dec 2026 11:21:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043e108sm1934599e87.77.2026.12.17.11.21.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:21:08 -0800 (PST)
Date: Thu, 17 Dec 2026 21:21:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sc8180x: add Iris video codec node
Message-ID: <w7sl75ydo6clel76mijfj2dgraru5eldx5cukilpi67p3edc4j@yhp7dshvzuab>
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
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
In-Reply-To: <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfX1qgqNN4+CsLd
 10mqYz2ylS6wzkqz11kdBBPXgA+MyD3myUKzhYgiTlqQqpMvqipJQV7NxJJ79dHsGHNmmKqjSiZ
 7kND3Y9EFa3OCzBXf+S/vZUc+264ATY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfXxnYDFdRHN4Lz
 Vs7EBVnV956FoAnEyeKtLh06C7cT4wHh+jalJAWS7r7PSzbu2KudcL6I9tdPpopXO+gwQKGjqvf
 dYrOeZ/LEZkdAPBtaycSI0ayFauwNQXhnPi/R2nbimFS+lA6tz6CEMTrARo/itTCw5eA7bWyguS
 e0JzeSXiwvAnQxS4LOZ5BaHGEWf8Cp2F9hXYfCIyKVaw8lsdaab7hnqJgUbaWoA5d+sKNdC+GpN
 4UlKjmFdbAcQk4ckwspU5l6N5DFk0lSsS0uaA4w1YheXHp0MpWe6P2pTm9xPGCvkF3KcsK72hOs
 mS/7CwxF3qUa4/VXZR9cqjtlZhNhPcYrma/fuZsijIxkSLqq3CNWj8gVGCT7JiM6Aw7IvqsIArx
 e0QIVfkovVecbkPkPGB08q7t3063q7M84oQspkmZ8ZWllHx0bHZziXuFFES1RuSckpKJAN5D/UV
 91tFkYJCvz1FlpDbvpA==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b243628 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8
 a=5LAVbCyrXFFUw5ozb9MA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: HyeM2bL8WyxQWAVuUfnrvN-ezp_IZ2tv
X-Proofpoint-ORIG-GUID: HyeM2bL8WyxQWAVuUfnrvN-ezp_IZ2tv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170077

On Mon, Dec 07, 2026 at 07:58:49PM +0100, Robert Ijtsma wrote:
> Add the Iris 1 (VPU 1.0) video encode/decode accelerator node at
> 0x0aa00000 on SC8180X, wired to videocc, gcc, rpmhpd (MX and MMCX OPP
> table spanning 200..533 MHz), interconnects, and apps_smmu (SIDs 0x2300
> and 0x2340).
> 
> Leave the node disabled by default so board device trees can supply
> their board-specific PIL memory-region and signed firmware-name.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 86 +++++++++++++++++++++++++++++++++++
>  1 file changed, 86 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> index a85e3211958d..7d18b430fb5f 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2943,6 +2943,92 @@ usb_sec_dwc3_ss: endpoint {
>  			};
>  		};
>  
> +		iris: video-codec@aa00000 {
> +			compatible = "qcom,sc8180x-iris", "qcom,sm8150-iris";
> +			reg = <0 0x0aa00000 0 0x100000>;

0x0 instead of just 0. The rest LGTM (modulo what Konrad wrote).

> +			interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
> +

-- 
With best wishes
Dmitry
