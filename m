Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535374;
	b=y368jqoGzSq8tLXYNk5A+qqqvKrCmPWSCgp939kop7PQcQghY4775C30uHMPCovH43RA
	 pnGta2uWL9i6Y875N28AW/aPlkC+TjcgZiwyLZ3/y8OKyw1IrluKRClsEcTbb+bVy2zdC
	 sWlU9we4TEoBM11pb7u5zslrsttYFQkr+70Kmqr+Y96N/9iRuOePkCJxAIetQndNg52D4
	 MMBpNWki2AuKqA0yEd5ZF6Ffmx048IpZBuFi5s1n9GPecRwg1lehJOLzo8LYDLB5zBuNp
	 ob5ue/FlUvJL3tHO2/0Yzeh+MZHP01aQXMCxiPpGy2vFmUta9y4UEqEM/Ao9tfs5iJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1RBS49PlerkMKYPzh+hjrkvP8uCqMEKHLYs8XwL2w0c=;
	b=0zvFDwwvcZFfvkX9aaWolo+u5cvAci/+XE6IGdkMV0VaIIkCXefLQLC9POqAtttB6XVj
	 Le0OeBXQWNrfEmeAPfG1K6LF7XIYjFFfCDT7I/HcDCgyK/Xs4SNtvLYxicMfmslFidBEw
	 ZY8Mulo9pofd9wXgVwJRzFTYBKKJME8umG3GQeveFtuzz/cwsHMsW8+LISGNo4j+6TgPQ
	 VUEoJMwMUi5emomPacT0HbgPM02Z6p6TNS3ejs3jiYBkqg4pBFAB/gP9nVaSrWOyL1YdM
	 ShhplIvv6oyF1IhsIYeQdVTBklz+Egk84pa6zvyAANt3jg00c3jjkRDMTg7WicaQXmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPT5lWDa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bKI5/zb1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A89A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A89A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPT5lWDa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKI5/zb1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8hkr3156165
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:22:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1RBS49PlerkMKYPzh+hjrkvP
	8uCqMEKHLYs8XwL2w0c=; b=GPT5lWDaseAfzQEjnwuBRHE9hmypMBZse3yRDQQA
	fjNu6w2Ex4XkzRquYPLPGjWWe2XoCkMJWH50zs+sLrp1YjY8+QzWO8a8uumyjbb4
	AHbNFmYPjRxOyCSfK/M3/Ovkamccb8FqDfzVsCZ1tZV8s2iynovHaNm6RqBfqK+P
	UNRry7UKbb8RMNNadi0P4UydBcztStNTfj2WIaMKtfn/qgD58YHOcWgNWBkM9S5x
	YY6idTncjDrWYTfsroqwmp8sKwogsCG0Bi0zgOGE9lJ8k23CDcOfWg0VTyHD2Pgp
	9TODjWQ0hSlqqZEBU8ArXSHoSOwj8Zopi5B9GbzatRp7Dg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cmcyh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:22:52 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e82c0d587so179997885a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797535372; x=1798140172; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1RBS49PlerkMKYPzh+hjrkvP8uCqMEKHLYs8XwL2w0c=;
        b=bKI5/zb1EQW/85aRSfR8UCbidIi72OCUnR0VkA2Nr2gBQacmdZ9xQzNwaFsFRJmNz2
         qwfGxIAidFKSDRPObmR7JGfuIXjPh0ENcIZw1chY5OoGr09+CLmxwI+i7OnmQHbXrdaw
         8yVRCrlDTGf8bEjpo/XKhq79eEkN+nh/nAOUFaxM/bM5h9SH7X7GXc4EI7pXX5RcKJYb
         J1MN2zEvwtbFBqnNyVACGtJgF5COEqojs45x8jCBOdoFcD8HrRivWbDo7tznVsOcj3xq
         vwID0Uxj0KQtqrDG6nah/SaZ6R0Xx1HXgF8Dmix3bxaIb8DEym0YIPZczJrRDVCHtn9+
         Y7mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535372; x=1798140172;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RBS49PlerkMKYPzh+hjrkvP8uCqMEKHLYs8XwL2w0c=;
        b=MqnnhUusP2gpO1JMzeO7lLOOayqmeWjfXTdhsHcDMvPQQieoqKimeasbyTmLh+TtIz
         ybZuZJ282JU1/b+5IN4fPZCf39RlmLk2eLz0nYHkejQjO4hzwTqB/gloFTd9RCNm+qYs
         4dpdgoTq0CdTCivfhJ7Tn+xDXna2I/Vc55kuch+Dh3QH4s8DdFA83bsk8Jq8NSbtwh3q
         zIGQwvy1tz+4TAnn4Saqxj9PC6od8q+osJ0o+S5dOheMQ8uYGHBQiJBLGY3GBNEujKtn
         ammkn5A7HVqTzO1C2HCPS9Q8YucBm/wZTo5gOOa6Mex3K5/z87TldVjsmOUMIJXcwCT2
         bo3Q==
X-Forwarded-Encrypted: i=1; AL+hErEw5M7xyNevm2C7HhxmwxQXNZxw7SUkFdbvGXv4yUPJTmr3GxmN9+MoqWakg9QjG6FEp/wsu7xrSHCLhe4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4UgcAo+FJsdwg5ektW441sUoWIv8Dyb+4Q9iQciDARjpSLAvt
	RKR/8H+T0WUnpMRVFeEaDXMg01ymci3Ouyz9K29pUeFCdPcbBOs4qMj2x5ik4N1sBuvnAizVjtQ
	IEh2breyX8irErV+2+k6wYMl0MSv7oap+4ltbBmmnUvo21Wv59hOyyXnpxqkYA00l2+kyJfw9OT
	E=
X-Gm-Gg: AZFdTZfZr60A80/AzB/p3BHsj4dQy85SzLcbgrNiOyocq4sUl9l3WyMX0k4OW3fZ/k5
	vRF4OpgU8Af5r3V/M2sQ+IdtDdOjKnDCS/LAkUNgP3LXh6Wcv9Ib05WBd74PsXXBQe9d5zWnbJ8
	fsliX5S8I912kGXSN/+k5nNLJfg7jj8WCXkFYaXnZoT+8gpNeX+OaL1IB7aoKyjIhdEGZ6ikR7X
	TL6qLi3IgXGs4rXnPnkZ95zY9oH7Kj39enF2lTSHevP3LmohfsXjWnC8UJyR3bxIV5ddUfdNKpg
	a9UQNek9ota0fTnIpFFkpQWwSnukBVDZebe+fdHgNFYv9AkbnZl0QfFTTdRpLNujg+3UI/IhiXK
	pHKx35OT46LMuZUHUcChmh4f9afABm/Ho7sOv+BbwnLesqg4oXPepX/6CKoeOCdGuxP8pw0OhwE
	gHB1eBC0IhjeB3y7QZgjeYjfLlpWSq+QqjMkDwXghanwv3fTtkuAwMc3t4BEGqdtRlUrBcDHsF
X-Received: by 2002:a05:620a:398c:b0:94c:9cc1:df3f with SMTP id af79cd13be357-94f11622943mr386979585a.25.1797535371851;
        Thu, 17 Dec 2026 11:22:51 -0800 (PST)
X-Received: by 2002:a05:620a:398c:b0:94c:9cc1:df3f with SMTP id af79cd13be357-94f11622943mr386974385a.25.1797535371397;
        Thu, 17 Dec 2026 11:22:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040ca62sm1914927e87.53.2026.12.17.11.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:22:49 -0800 (PST)
Date: Thu, 17 Dec 2026 21:22:46 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
Cc: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        vikash.garodia@oss.qualcomm.com, abelvesa@kernel.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 35/36] arm64: dts: qcom: glymur-crd: Enable AV1E video
 encoder
Message-ID: <usszm5ljs2ueccstsk3d3r4ojs3gtpwplolvsjbqmajmz6qfff@d3nuefj4azk3>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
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
In-Reply-To: <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfX7Nf+juzbJeJ2
 ndMAMUj1+mTe4R+NMA4NCDrMhhiZYf1gLiwrv6LRMHCQI+LGNFMLlltkwBNAGDLXfXB2YstY3s9
 aFd/kM+sbSFrSZnVVq0DRx6Ud6J7S3Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfX9nvGr31eVkh8
 LFiqdFHTybPp7W9KKQmdDhQqIY22Lqgq5wNERCxAAOicP2rH2b3TltlgMBsr9pLMvjvITtnj9Ai
 4Grn4fP3/mLfZ09lx1BOb9yTssJSW25+tAt8v0aJislRI2IuNHMJLVNsDtPrRyE0/IzaavVOsLI
 6OitghJiPBYTZED+41dbjj+Ufo+/aRz0hwjhXGdpC+Gk7g6XcmivMW5JhkQ7lnocbo4myFuCSLs
 hACN3QBx75giJQ0ZAXMpwcY3xMV5ZKbcjRjajIcekgQeNFM84vilzr8BC3JPILbiPfBwuD0H6P/
 Co5JBAlQVMfFki+/uJW9SHijAOHCc8lwU4jrJN7jOUhv8SUHetum88ZJzENnCbhFoZXvoBsiS+4
 pkxkSGrCoUVuCfxWEUZXskOct13SH+t36OpkPxD7lBJ2HshQjdzrT0acw5PV3F8NtiR4mOkmysu
 WcSUvCU0IhxJyQJq7lw==
X-Proofpoint-ORIG-GUID: 47-hcgfYRaUQTE1qduSJxsF3BVnLSeDt
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b24368c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=COfFiGo_tbYmUevP0K8A:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 47-hcgfYRaUQTE1qduSJxsF3BVnLSeDt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170077

On Fri, Dec 18, 2026 at 12:16:23AM +0530, Dipayaan Roy wrote:
> Enable the AV1E video encoder on the Glymur CRD with the CRD firmware.
> 
> Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> index 58158b51fe29..7f15774f05c8 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -589,6 +589,12 @@ vreg_l4h_e0_1p2: ldo4 {
>  	};
>  };
>  
> +&av1e {
> +	firmware-name = "qcom/vpu/qcav1e8480.mbn";

Looking forward to getting it in linux-firmware.

> +
> +	status = "okay";
> +};
> +
>  &i2c9 {
>  	clock-frequency = <400000>;
>  
> -- 
> 2.43.0
> 

-- 
With best wishes
Dmitry
