Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310592;
	b=uN7Ph94nERLCZeI97oU+V1J27woyd5e7QAGM3omK/tO0I8jPp74RxGSH+PQqV8SCN+p4
	 R5zQXL7h1JOby+hmV09bK218TE8iZPqGkW7r6TGADL7L9nhQq4ZD7zsnWCV2Vc9C34az2
	 wk6YJk9NhhUso1f3yMZaooFkS7fULHamrpVhs4gs+vtdORuO8tzCvAO87IdFK0w3v/kXn
	 oSFyrdrCEc0eIShmOukTV8sfnV5AXeSSQOnw1XQ281hH4DkYoghY8UkkOHdE902TADr5A
	 r5Be37k9bq8p6gYv/pReQKu4/P7yuCuptVoHj55mj3J87xwVhr3nsjmNPPSnPD1Xulw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GGElu0ZV2aeV6LusmJeiAwQuybskI4Yn3iFeIemuobU=;
	b=YoeTo3vzQq5OxOekMK+CCIcYXebyBZ+0rWoAZw9b27q4gxpu1oo6g7QfsqOuzSrK/Hjt
	 7V6YCY/Abk9FXV/4FRlT+DMLU89vslfgCNuiuoQq2cE8S5fnC1zpqFgFDBRSSIxs58lxY
	 qSA85Ci/YzgV65jVp+Fw9og0qRoJFq44wdw6rIpm5CvNy0oXIu/Rnaj4lwCpE0V9fyns4
	 KSBo7WTqZO0pOv8wfj3rTo5OCIboQ3zbeKfNIF6ewteTXwixueHbVISteGQNnYAQs5gPw
	 AtoedBILZfAH3WI7G3O0ERKck8KE3H8gIMirB4AFdTtRFT91cMYKBEw9Fsl4hVYoq5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pCmvQS2j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aPWdAcue;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F8D606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F8D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pCmvQS2j;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aPWdAcue
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Eu0Tx981617
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 15:09:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=GGElu0ZV2aeV6LusmJeiAwQu
	ybskI4Yn3iFeIemuobU=; b=pCmvQS2jONpY78geQ+/5dOXa6FBqqMmaitKMm4Bd
	LeO285aqVp6tW1PZvdL/2zB37TvMR/NOjSrWr4nNBW8kcYWQCNNrKFv9qxxzwGLM
	KfGjmS+OzKrwavCVsnzv9WYpy/xUENFXby8sOwBvwqKcvCbzkHhW+S3c8xFwWP5i
	77qIW6haocSP0RXBG3u2L8xr9YhZ7iaKLJTAcFoQMNqOIctC0EwzQCyAusZKRPhP
	jwc5Ugpksy7yVBckSpsfjVO+mb5CLldWLSqXdwMumYX3NIIQXZ92tmrdMkfqNXJp
	BLkYjQKEqq4+/8WtoSO6Y+mUXlJw4lbDIVy+SGmtHIp4mA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqj9rc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:09:51 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38531c1a566so17619816eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796310591; x=1796915391; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GGElu0ZV2aeV6LusmJeiAwQuybskI4Yn3iFeIemuobU=;
        b=aPWdAcueL6p6VRUzpwjxK0PgK3hz0JsSeqnpmasm3qHIIjGw3ztjq/H7YcOK1ilnWa
         VwGyGvU0686Op2Prdo0p3DnrnvxgtZtkmPb2t5F6Fd5234CmLXcRtgqwRJWKC6j5Ed5B
         2eOC5CNgmorkVRziuuT3V4BWa1NPS1NCTFll7jsCcN3zyg9185V3mRnz0nBuwdJ2TlXL
         FgDxyzv4j/B63f8o2mE5yF+nPP/EUTchOqGAbLM+HiWLrlPY3pZKTYIt1Qv4rCTu21VT
         HlsyG8+iJn3WlM+LuuG7aPvAUyjg/J4Tc595NTnaxkKWg8cyoIqMttKpL7vKqxDDJ/e9
         2k7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310591; x=1796915391;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGElu0ZV2aeV6LusmJeiAwQuybskI4Yn3iFeIemuobU=;
        b=PG/BzJKus1247/w/jFSk2/YsKvSObE67OrG7kztixwRtBp/EGDMznfhmBGerC+yNuy
         s9k9BS3e6KKMXf/DP7816FS+NQSEuaFydOlKT4C9/HLqiEIoxth+z0GFuPpDmT4+Fp66
         5V/71tzPtdj0Ch48gPaAU1MmXtFIffdjYvPiUBpSZSTMzj5ZdspyPNXpZdMX+0e9LGRx
         7lsC21uusAH2Eal9/dXLTA0CLuGyNMtIkU69IbNWSrrWxdENfi446kWUUTmgtVE0Eh/q
         rRhjqSLzPcr6XfrwPdlImajEqKWDKElkiWecjdAYu4UU25srqV5VkAcL67uI9MU4xfr2
         2ZBA==
X-Forwarded-Encrypted: i=1; AL+hErGGN+8Ae7oQzaXVXkVUAS31GM2sICB6teiIiUJGT6CgY+Ib5eONHpqwB3hfIhCMl+SMZvIlux/nbDZxkwU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eUmnDC4tyUTo6zVod6JSXMQzlig644AZng/siurQF3AxSJlau
	JeyGBYwV39TQDdZd9ERLN4M9TqYIxe4h/Ax16wWSPI5OJXBeOvatYuiypWSwWhDdcrEFmG445ww
	qHPAiH7MytkJkBYSAgo371lfjlPRfQSRwsYBzoD66zobSQqQAV6exnq0YY88B7wj/62wqNYeEn8
	RiB3y8
X-Gm-Gg: AZFdTZf4Bm1RyOYKA/TySJC/0KacsWTIj7FRNeIqdPC5+gSX54u09vMiFrUWveHulDs
	1aHIz4+/hoNVYV0Kc5VIDisvFvjZW6ANF6pFDjoRoMfXNXgBysoCZUDW+URpaGy4hxKBmEyOwVF
	o06JzAQqisxSgC8XJKKhbh4fcJbotfbj6NTyEj3V51xSoJAS2xTQcUsRXLX/GOTmYLAR7v5Q9l0
	0fhaEcIAZ6HILISyAtdIPxkUTkt+Q6aXO7Mb2f5dRTarWMvsFsVzdZ5qWWiZkuWiupNNz9Tff0V
	3UiBaGPuaK+gvlJJDXMfG+028G3Z2tVumo4mUnGq2WvQbw7uj6vslTa4p6Na22WJIN6HStCnoKc
	RqbAYZ3MOZf1JeAJLFzQSPqtXEI1GsOwWtVCugv7Xuhoyzj+eN9lPYYhf7TCVIgD5Y3ySUKno2M
	I6TgbyFcZVf6ksVw==
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-386bc42b660mr30984779eec.25.1796310590887;
        Thu, 03 Dec 2026 07:09:50 -0800 (PST)
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-386bc42b660mr30984766eec.25.1796310590387;
        Thu, 03 Dec 2026 07:09:50 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3874af8e2b5sm2808618eec.7.2026.12.03.07.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:09:50 -0800 (PST)
Date: Thu, 3 Dec 2026 23:09:42 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: Fix GPI DMA wiring of QUP SPI
 engines
Message-ID: <axGGNnLGwPEIruEy@QCOM-aGQu4IUr3Y>
References: <20261118112407.103412-1-shengchao.guo@oss.qualcomm.com>
 <axDifvgQfaRaZ2Qk@zenbook>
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
In-Reply-To: <axDifvgQfaRaZ2Qk@zenbook>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfX8vZH/BUWQIkP
 7cIcJ97Krohef0qyaBG6lbOwRCZrN4Gr45m5H/KwMV3jehDB29kaBx1jJFxuCKQYJMVD9582Igf
 ki3jH13oAzwzlQpEPK6ocvCL62R7iQOfA7zyR+abSsvnzkvOElia+MsYIPe54trRtJneq+4H4QM
 jviLVC7s+RX+eDoXJTYd+GJeqgPSjhT+aMq1VHfLM9zauAmyFktx5rczvpw8tPBDemDWu7nc0al
 W4qYP0fDJDfeW3950W+NoqxErho8fMTyvUzR470K+pWpug2Sy/1iKFvUyzQ6z0lE4mm3g/4VHjb
 Ev/AnOdh9u2F2oFWYoTRoPaPqsfxZeDJiEkt+XsmfDryLGXsu/MbdttYMAni7RTrT5SkQzbyBHZ
 Fsq1ABYGr7tyQELaVabxzw2DEpCyyeaoUDv9qMUBW7VN1LCsCLXJ1RPBYuoOCGoCnu0iFquOzE7
 tJjUbHiGBe2YXFUvb4g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfXw4ErvktSEaE5
 pgZD1SIyYoHJykpjUS5LwpluhdLp/p4pDMA5FnDl7ZB5p4quQI+HNHQgvSdeYr2X0ej5ahvlRkQ
 OGkj4Qob5hJ1e6g/xyHu4zt1QYu0wLI=
X-Proofpoint-GUID: K7Yd3apOw4c_hV7TdWRU5VmQlF47h2Th
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11863f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=8tT0v00q7022L14De_MA:9 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: K7Yd3apOw4c_hV7TdWRU5VmQlF47h2Th
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030060

On Wed, Dec 02, 2026 at 09:31:57PM -0600, Bjorn Andersson wrote:
> On Wed, Nov 18, 2026 at 12:24:07PM +0100, Shawn Guo wrote:
> [..]
> > @@ -1229,6 +1241,10 @@ spi17: spi@88c000 {
> >  				reg = <0x0 0x0088c000 0x0 0x4000>;
> >  				interrupts = <GIC_SPI 585 IRQ_TYPE_LEVEL_HIGH>;
> >  
> > +				dmas = <&gpi_dma2 0 3 QCOM_GPI_SPI>,
> > +				       <&gpi_dma2 1 3 QCOM_GPI_SPI>;
> > +				dma-names = "tx", "rx";
> 
> arch/arm64/boot/dts/qcom/nord-ride-embedded.dtb: geniqup@8c0000 (qcom,geni-se-qup): serial@88c000: Unevaluated properties are not allowed ('dma-names', 'dmas' were unexpected)

Hi Bjorn,

I just reproduced the problem by applying the patch to your branch
arm64-for-7.5. I think we are running into an interesting problem
with the patch applying, due to that the patch was generated against
a different base.

As you can see, the diff above adds dmas/dma-names for node spi@88c000.
But if you look at the tree where you applied the patch, the hunk gets
applied to serial@88c000. I think this happens because the patch has
hunks whose context lines are identical for two sibling nodes.

I will rebase it on arm64-for-7.5 and resend.

Shawn
