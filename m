Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249511;
	b=zkBIng3exSUIFI+9B5dvDcBbAEiiBg3b541e/7taDITn82JiMPk3lvqZwtg3RSLM+7EG
	 D1vHARpQRiMCGwmsFhTJgOErSpJzZyAwXyGdI2OU9lzglK60B/OSEVnSlvvkbOi1Pue8c
	 fp98EIONxzmcQtP25O9u4UDVUWhK0iKxwWZ4upmbJ5FasiHhGqXzPvGFWl3HTHReE9/gs
	 zfwGe3Zoit0VO4AXxnaMYqlvHDpHMf1iJSUaQhIeIBoQDkJjsHNpp3cIGImjxxgNkPbYh
	 lrUtnm3Hro7MbBe3UUPyrHZSKZ4Zot6sTyt8FHOomVKkN11rdBK3fSyYkaWUWVJI3VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=;
	b=h65bwGg1cX0BDp8cGhJG6wsQizBzDVnyIDiiJETFGVTg2KnvQWyHZ4C/TdQ9LptXxSc4
	 wNkKnpnbt8OUqcy5QKkpuKQSCd3y7BMTMXXISY75ntQYoJYgSkWDuzzCcLFNud5SY6Aa+
	 nXua3te2VCpucxop0FXNcDZ3uTP1QR+n/Xywb5prHuBrPEbw74HIdxxopgaE3Ojy+ZBPe
	 OGAU1fVrYjIu8lIr1GiBXUVaVeAFM+F2Eya5zvNbFTuUXo+QNXjx/yfBcsBA06xkoxJO4
	 2V554rhBOJ13cO/CJs6Vnc1ee9LZdVgTU4OIMgzc/O4eTpW5WJvUvjdbBG0T2zKunuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pR8CLasY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7ETcwe3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB755606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB755606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pR8CLasY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7ETcwe3
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJDU1079071
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=; b=pR8CLasY05eaX7CA
	n7zFhsPcZbpuTkfyTT8NQd3UbswohXBwy6bmyCK2H2NXVSo6jL7XxsoSXYqmXlF9
	IXHGSjD3+tAXXJ9WoanbjcSQdoExfu6LaYJtBoCII9UT2/ztU8PIuezk/+u8+3Rd
	ZGHmZaC1CcCg/3rXXF83eqrnXMs+Cwv6IXFOTwFppbk6wGr8vXl/4LZF1ZvZMcYw
	TjGkGtLvZuV/r43zwOkobvbigUhrx1vva1pUy7ouuVJC2FM6sLU9XPFrNaTEUS2J
	xosmN4WJWab17Bp69mb2qRwXcWJKmTsOiel4dJmVhmKW3H6ncvRcSQJnf44982AK
	pR9V1g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr62b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:58:30 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so12980351cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797249508; x=1797854308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=;
        b=E7ETcwe3T/zGAige/KrrWTzGENQ3jsxsOgUNZ4x+/TjxTRsgns2kfORZewtDDPsgwq
         9TseFQXys3pA5OQYFnGlpqA/Gvqx9RPbcvRoQba6DCjWCKaMOYtDBCvnsTeUyOtvgGZ+
         HPvljT0P0enPh5GrUF1eOPFZUfykeJxdiMDB6RWDzOMYnvo0oa+moTTAd/71Y4qpw8Hk
         X5hAws6vsZEPFj6QX60r3DcQ2xO5rfHZwayuq5V1b/TAC3v2JKdCFUE6bWVL26uF8Ib+
         IqJUROjDGlDMjbO6YF3h0iqX6OLbWxm1Jxkz0pqavLzqAai36rABtwCY2PZpCVAqppsz
         yD3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249508; x=1797854308;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=;
        b=UZJ315q8pG6Geh15tmLvhe5zYPEg+38bLhOPjDW7pf8wgW8BqQk87oEtFksbrcoKTH
         /HD0BbwthnLdpeJPotNSjucenKXdG2kpd1xH6vyi7jny1AqpoBiiGYkSrhpdwGokBV4O
         7Urbnqya2fpvC8du6qrRDYwypWyBPkrN3mKRwPN5HfVkPDDXWaVWu3oypA6YQcHdg0Ln
         3FKbRFeWSZLbE985Snf59gC3p26V89EQ61wv8lCjPAqC6lXuhuZYo6VrF5AqD3mL6L2+
         Vi4RwGrVVL5WAQJvZcOLMyp0PzJlcUwLr71QtXU86/zfh+eso8UCsEHGoIbXC6/Cm+mu
         Iq5Q==
X-Forwarded-Encrypted: i=1; AL+hErG84C1nhGBy+QVHYrfJbUce7k/fmmRWY93W2ydJhMWz7bzxciKTlClEkd1cXmDSTyr1BRLzxUexNSeLD0M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qw7xAAXL7TZRDDFaAhDVeXhnLiZbUaVVL25Yrf3WS1bo7uw0I
	hhqCMK8ejvjUjp9RAv/XtQHik+07tRZYfEopMbj6NwyE/0NTZDpB9QeqXfFQnTOV5wsgDaxRADW
	A+zza7ovAl0O4PmucZQBfhnNppA4F4p531QE5q7LasqjoNLNxP9WBJ6xn+UJklq6WWj0=
X-Gm-Gg: AZFdTZeKHnPPRWx9jp/52bI/U2JmLcQ/6uUaWVAN37W0oM3hA35yDzvqtmEE/DtzuwU
	oqIk71m3aqaApOqpilj2lwvWyPXjgb6iuN04UxFXuFmkQlBm5KBicKDQ20+2xJqDjAysVKpPI4w
	3Uhcz6pFtx7WoLvuv4miQjns5Bs18NmLV86gAnF9N/GWluy7jxHBZ49rtyY7STekU25orSG3PR6
	g1PMdrs5gG5UkyCez/S34ZU8Nx80f0mEQwGpPnRMBMQPQ0p908IP9WivgqZRAlr5dif4scXGdMi
	Ip70mzwRQLSZF8OBj+t+RQS5qOovpXgNPJVxewurumO2ofAHlncYbGN9ttEAPnZlaGyc/bxKtVz
	pJSTZlanToekd+iu7YQSilsGQ3M5Kao5Owt0w+kpMKUFZ1WEh+5lx+suiJFsE9gKvaJShWmU=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr201165541cf.0.1797249508069;
        Mon, 14 Dec 2026 03:58:28 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr201165301cf.0.1797249507622;
        Mon, 14 Dec 2026 03:58:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fcf37sm168898466b.69.2026.12.14.03.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:58:26 -0800 (PST)
Message-ID: <b70d4ff8-e36f-4d3f-b046-4f0ab5ddb727@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:58:24 +0100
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
Subject: Re: [PATCH 5/5] arm64: dts: qcom: sm8350: Add the GPU speed bins
To: me@fromdisposition.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
References: <20261105-b4-sm8350-gpu-v1-0-a7175cdd6512@fromdisposition.org>
 <20261105-b4-sm8350-gpu-v1-5-a7175cdd6512@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-b4-sm8350-gpu-v1-5-a7175cdd6512@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXwdgS0FDN0/Gm
 SnQvCJCXjziKbCrUsoK71ZesjzGGjWxsp54DFVps4u33oWEZ0f4kDnWAhDWsbA9BOABHL0yL6Cw
 /yOU4x/x8uS5X/Mzy08RrdFaZqpL98tzRNJtuf8ImVJWXrPuT5kG8b4D9vg5CvjWPuAoVuqJ390
 jn4um4gSc6b8+WmmtJx08dtYANAwv8e2PGKgMX/l0FOi5ZFeNNDLaUIRB0fn8smcdBnBsrtmvyU
 FYmj2H45B9ywaoYpyd27oqFlEl3teKTB1/F0wPrVIV4C7shOLPTOUVSojPgSwzAh695yyEBImND
 jdCmGBHWVk2ZPu1VmZSpcUfDOe3vpmCpofSPRkcwzr+OCGfd+9vYrlbqu7PQ6jhcbgiX/qkrMSD
 fqGMwur+P1G2PVzcz9Yw7Q2MtdM5jlz0JTeVcKsADVY0/nratfT/aypml0pHMBfvMY+M3Zq4yp8
 DJoIzgCgwaK3GpCA8Tg==
X-Proofpoint-GUID: dCJbE5FfBiFBMuouZ2xa63ZJCIjtBc9i
X-Proofpoint-ORIG-GUID: dCJbE5FfBiFBMuouZ2xa63ZJCIjtBc9i
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fd9e6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Tt5JBQAfAAAA:8 a=EUspDBNiAAAA:8 a=pS0r9Tm17MFKybt1PrgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX6qFQ6XuWwgJL
 g75b7tn/IePg0Lo41T5Sy+N8zgFrNtWUml6PidKr0eyqNsneKYkZquwOb1OrhZAez+aHHOPui8B
 eZTK2FkyhzlklyPGlzQY5K4v+cObtuM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140047

On 11/5/26 2:30 PM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> Today every SM8350 runs its GPU up to 840 MHz, including the parts that
> are validated only up to 738 MHz, and no part gets the 900 MHz level the
> best bin supports.
> 
> Describe the QFPROM with the GPU speed bin cell, as sm8250.dtsi does,
> let the GPU read it and mark each OPP with the bins that support it:
> 
>   900 MHz            bin 1 (new OPP, same bandwidth as 840 MHz)
>   840, 778 MHz       bins 0 and 1
>   738 MHz and below  all bins
> 
> Drop the note about downstream binning above the OPP table, which this
> replaces.
> 
> Reading the whole nvmem file needs the SM8350 keepout regions in the
> qfprom driver; without them it resets the SoC.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
