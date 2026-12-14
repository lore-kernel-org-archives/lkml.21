Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251788;
	b=dxzqqJ+ZPBeUpoHjoXRZZdW1mctHj3sF77gR3Nk9HfBerndMZ34X30UJqt6kVNhBebyS
	 QRWpjXVotopiQCpHEMAKWrtxNOfyDaQeVYWSKTbWwixxQ0wSZEgKCaTJwHEiiqaUppC51
	 iG1lmZcDQvT14x3BmEbxD5F6vEaHkYEpCz0+FDqbBvfblHfpO+xhwq1KInURsew+to8qB
	 rTVg55h2AR0eTml0INuryzK2ElDTMTfr6kjewIiZV2/bSwghDQNlgPVW+8PsmQReGpUX7
	 2dwP/Kw5T9O4AySjnbMyJqLAXzYmh583qwmu2ntrqvaVy1ggowHspAU9LOdpxucitdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+w3fy/yidEHj2+GHYDzkCanJMdxW+RonauTM/8hZMBk=;
	b=SvjmZ2ihH4jwXkjelwNc/eafTcp382ZasCBtQvPKQ3AbCsTawR2D1MJ0nZh7jda2ot+o
	 BSiEdzUy573f3Ne7CTtb4LUgpG/iBYAmyyxToX5Ude24CLJ46HHAL9MPGXAKNP1xRqdE6
	 9RHQQToUopZ4OL7P2oT54B9GH8lmY9azKPrh9MRxJqauBakDKOpBeiFq146ZDzdaJjp7c
	 8QdR38GxhxFkoCNDywU0GqWR5af+IMPOX+jaw3UiXHXlivLFhADa6lbyvTNCgsgXuhCcn
	 vUc660agvTjeI62tYmRdHAZ/JBeEy7HQfP9Hj2OqXMd+YkVy/EDdQal8CF+EYzNBfJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmkoyjDf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHmviqGZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF99606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF99606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmkoyjDf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHmviqGZ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKOp1197372
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:36:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+w3fy/yidEHj2+GHYDzkCanJ
	MdxW+RonauTM/8hZMBk=; b=SmkoyjDfJ9xUE1TUcSaNoNZXJB/wYd5t9FwtQhgS
	RV9A1DEQPRqAlgkA3y39JhR6Jr0S+9Jd5VN19BGKaKZ/OCAtfb3wgjnCy5sFxrSy
	pYZ9gIuN4nxWWkWwke/TkL9JI3meVMWNzgRnOA6c/uV2ivmCgv1euGrEfRbg+Tp0
	KKA/9Zw4vFbWfeJFl//h8wiOKZluzzflvn/6vJ4vZc9AL4bagLzQJCez2E7uHrJ1
	mx/lJ7gk/YYWjtxIG5TZ66SWdSzfukVRY+z18HC3qcOSL0Ikhp9fmOyAb4i0utb9
	VboBGcztZf8g0+aS5sYlNRY/bqyXeVL6TnO4PYGFxawD/w==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8a6f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:36:26 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a1067598eeso1685770241.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251786; x=1797856586; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+w3fy/yidEHj2+GHYDzkCanJMdxW+RonauTM/8hZMBk=;
        b=KHmviqGZardvaq/PLX31C+8tTwDFO1/bq/LnHvPmVpF6897NlhyYUUM+qZ1eviaf57
         Bcx+yyz6ML6q4/bauYBozw5olLhTdTnbWG9N3WIyKso3BzGUBYJupDvWyGRZmXnN3f8f
         FJIqy8Yx1IpCJx8PHAQYT9e7pfXiIjeM0qBF5h7pCKqR+r/MnT+5F1nD6d6OyQ/yt1UO
         HEBzXro0EG3M7r9l8fsyW+kogG/GNvGW+XsrBMNj1Bt+JaC5Xgt8pnlpREUQDr2b+8GQ
         V/RBU07qVPXaJ+7z8svX37iL2ANX+1XvFbLz1GBS+MZHGWnXz2c6fjmWN/oNYMuUqQDb
         tXsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251786; x=1797856586;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+w3fy/yidEHj2+GHYDzkCanJMdxW+RonauTM/8hZMBk=;
        b=CnUV1EFH+AApiwrOABrJ0ZIdplDILj9NJD5sxTH916NLQRmBpS2FosFzbn5tj/I0mL
         eXEZClwC+WSW+XwZDxY6OAid0BgIiiDhRfBSNgac61kRY2omo5tbPlvd+HgQHfTaIi9I
         c3JDJ21rYCpq9egvacL8hTO/R+4KSwo/JF3oNkd66B05AafNR98c+guN8MgecMnj+KlN
         zTB1m/istlhrAdLsRzxtzhWvkvgZp9+S285o9XjZX7au7GLMvL4TWfQsJ2b5AadTer8G
         gMh/hCrjByICSUpEQOW87xMlgYYLrN9ZVpdvTHcJKcTFB7laZDtUjftCss+ZnZAGxMka
         K+KA==
X-Forwarded-Encrypted: i=1; AL+hErH1knh3XpzEMGjwULj60a7g1j2clULOplVK3h4plBJNcV9a3lS7N8iHBusmnVdE16uWuv0GsPd3pRp0BJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhe/kdkznMmtK/woNVYwqdy0a8fjoeIy4FgBus4+qq/ShJx1lY
	GOaNQ2508WW8i+eI2L2XiJkjLXROq1CHWz1nbHvCqwqfOelsIQ0JQONbmnyxtLexwvZ0gRqoRqM
	Tf+gZyJJjkX6yVZjDJqMhfRPgih1lgAkjdS0Pdbt5rEUnt9aWCTCbL+izRo8WCmARW00=
X-Gm-Gg: AZFdTZd4THv+Lqx0CstuaKSmubtc3OxRDvvQPcVssd2WxbcRtP1CUf0NA4yx5MQeYpo
	4QKv3zmW8Bv0bWPFISyLfJ7lBFzWhvIhQvuA++DjFBkFr9Z/Zx3To8PSvjELbC3jKjJJkB6LeE7
	FmHgDJrH0bkmcGk7DpjI90ushtAJUGyHVr5FX+4jqNnSwPtr554q7tw5Utw95dvcFmx60totru7
	WGQ6QYCVauv7u8rEUUEt36nLHTksRE1ZZYHNnEtEUH2uX7ogEPMw5DG2RQxbcrYUOT7iVPrKejU
	LSK8FGwejpoz7y2Lz0Ai/gpJJdf/+nK0j2qSMAOUALdjsLmufWSzFPk/pcKWc6Mjpl4/ndti9h6
	PDzfqpQKvMxN3kc9Hw8AVqd/IoPYo8YbTWUCKceQVxRyRNmeSTuQm9K3PLJHshY7iwPp4Jefb
X-Received: by 2002:a05:6102:3594:b0:7c1:7ca9:94bf with SMTP id ada2fe7eead31-7db88cd71famr3655872137.19.1797251785948;
        Mon, 14 Dec 2026 04:36:25 -0800 (PST)
X-Received: by 2002:a05:6102:3594:b0:7c1:7ca9:94bf with SMTP id ada2fe7eead31-7db88cd71famr3655858137.19.1797251785301;
        Mon, 14 Dec 2026 04:36:25 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm9837669f8f.37.2026.12.14.04.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:36:24 -0800 (PST)
Date: Mon, 14 Dec 2026 14:36:23 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 05/14] arm64: dts: qcom: kaanapali: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <44ojijai22qdc4ezhspzpaqf2i6zf6cqgzoww4ry4jptf2exbk@7ekkbw5ipvmi>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-6-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-6-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX8XUegGAuvqVV
 XjjcL8R3XZ/3kkMsqKfaxoAysVP1LMSaTK3eLoWhlNJpnPAOnxgMWZfM/AG7xEpzNj6nzwWqiBn
 77u7aJQeEgsV7Thp1gfHXHS0vq33zUblI/p8hH2PCDbL3CmaWyR5uhfeNFjcKL/NRs78pl32phq
 dGitSOKT7KC8/3ffBGMnQY+/cIxerzVTru4Q8ok2HfKKK9jXUSptZIyvgzEtowiQD5xDC8kA/jN
 qBdX4jckXmyFvNU8Z/QdBom5NGAGpMcYEGMLAfe57AuzHZF9GOh/XgaYHo5HzpoDvzb6RVvNze2
 GY1JA6d022R5ydqXab9yjeNrQ24lZ9qurYHiRBEC/wDm5AQCCYoaDY9ztrtE5BTZYbeUCAVYxBB
 2JGziV1SdFU+w8kaqU5VgM/djQUVGO+6wSxNr5WocYGW3rTqOWDrrS1eqfehUFTYP2AhE0+AxXz
 RE1doqXg/0G2pIdZJ4g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX4IWAwYAtJYOc
 nIyHU08RqeYftnSy1QOVd+eyjZ1uQIAR2ahOl0w1NGzt6C/gDASh38S7Bt+C1nEIeOT9TDSW43y
 1b9kgbQdCZBYQjzG6OExfIdyA2LWHrA=
X-Proofpoint-ORIG-GUID: VJbVidVdeX_AFt0O-I2pt32lChVRQQ_z
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fe2ca cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: VJbVidVdeX_AFt0O-I2pt32lChVRQQ_z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:32, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: bc7b4b4ab2f0 ("arm64: dts: qcom: kaanapali: Add ADSP and CDSP for Kaanapali SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
