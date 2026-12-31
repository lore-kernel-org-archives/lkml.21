Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716448;
	b=lyQDSmMkEY7YpbgNHKod7xqfNhBm94qZzlPm7tkyE8lJWxA7bNQsCkgCeUbI3iPZ+tuC
	 57HAAwRq9BJbiFXwfIMmBri672/rvLAjDbTN7ruBmQ09GuCz/a+UupkjR0bXmyJKNApW+
	 JV8KBnUC14C5AkIKKM1vtWu1sFN5eQRHfM785JRTY7FUbi7Hb4l9VHhmMVrI1PgxcFrWV
	 2gTKN+3skXFy06NrT7XIeAbd75T/Reu1QzzX6UZIwKU6g8sxqx/uoWECBagT5iPirS50e
	 LLPiniuFg+idIgeXetpvMN0tSBZyTX1wSptfNMVZLhUibXBUfuU5xbXMscmjmbGln5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zNhqj9n1wmwbAvfb+ziN4jMsK3Fwi9pILNpOxJTin8s=;
	b=jQCcD0YAUT3fR/LanOXs21qv5KNaKU8DF3HvVOWjVSrKiJEUpLiL6gfPvun8ctAAR0Pw
	 aba7X32QkmbDmDmPiiC0wchIFSynWKdW0yI6LOHqh7c8reMCj21rGkSIwl+KC6bs3UiNb
	 ysLqG5LEekQrd3zHRuUpMQIlPbn8p67imLcgFV5o8YALWm5U5LHfREBAPCDdnY9khzdRJ
	 w2X0C3ZV5hTMGnSM8hkcYajAn5ptUChg+xmtjK8FKM8t6woriGbe42mpImCLGXBoeu4wg
	 B3CnvUz5X9pqsBAol/+0S7ErKn2ja1ByjaioqhlyP1qWlTWNlGKnQcM7Lf5mO2VVxeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pj5kGGCc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XyJ2YsZe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4CF606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4CF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pj5kGGCc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XyJ2YsZe
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtUHi2015040
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:27:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zNhqj9n1wmwbAvfb+ziN4jMsK3Fwi9pILNpOxJTin8s=; b=Pj5kGGCcfclLo8ar
	Ft9MTTRp26gTY64L1KY/u1mdyKUGTyUPagXu6U/wdQPo5+e1hGsEGJlCIFNB2yDf
	jmAqdC9nbEzb8YEx7/B52U+6uuZg9bbbIFRJJ1cPHHG/2PbOtBKkgI8wrZLx6Z7C
	u5QnD+b9Nu9Gqmk3sUklWjyCU45Ap+aX3/npoZ5TVJ3mOdurcCyd6/FQhTA9sH7o
	H+v5KVW6P5ZibRNRHeEGWQnW1Aks178jNdQQM/u1lOwVRTfblkV2eU4F7xCtpsxw
	iMGKK36WxWd4ZyXSL5DrQYvsckpg552/r98874hZo7RPILDplX/MPmLBzdaabRMM
	WTVHfg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1tqgd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:27:26 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f77b3446ebso105231035ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798716445; x=1799321245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zNhqj9n1wmwbAvfb+ziN4jMsK3Fwi9pILNpOxJTin8s=;
        b=XyJ2YsZebKR5LFUZ92RhNfnB4RavcsWr72jY1zETVaAGifQSIUjBKh0rUmJg+T5MXd
         zlEnRVCNcCL3390dNdUbKxRps3r45zBACM61vdO/UUoq3Co5cTSl6mMUDfASoqWmi+RE
         Dc9W1PcxDKncleDdRdoh/tv2n2AXmMS6SOfoIrDZxaV8zunA1wspNggJ0zA3AgKs2FSg
         fAs5R+ClUnBWJ6a/iAhYzKEWCgRldS4eo4wPv3kJJG+eca6UoGXZ7oBYB5KDkX0WYdSt
         rZA9TFbWy5OsEAN/R4iKNRxTQ1/ptHoQrObNV1JM0SwWwqFTK/Nn54SuNlTIyN8Y5vFK
         ekrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716445; x=1799321245;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zNhqj9n1wmwbAvfb+ziN4jMsK3Fwi9pILNpOxJTin8s=;
        b=fQTWNNX43HvK71w7OA3b3vmnh1W2ogFcnLuze5RQI/0tXgMPrOa3kT72SxE4aXydtW
         sPnZahh/DhjSWfuxKmFvF7hh9FkV+wnwghTI/GX7BsLwcbbzuOqDAVJwM9iSyR8tvHuO
         6qIZIk6jvsKJy4XNmg712h4b+v11CnqsdKhnGXa9h3hOcGXQAcbK00mmjbK/DuthqccL
         9Nxb6F3XDlEISIR3bMY1s3At4qJW+AR+tRKvLrRTr0VjesRBPnnxofn3c4lBj5Wrv7oH
         WtR1Ln9xmvP0AalW5bdAMejTZ/qtPuvSNIb/LOBk+QQvp7TeOxtbwLl7b5E/gb09LG2W
         tPtQ==
X-Forwarded-Encrypted: i=1; AL+hErFxO4gsIkDid5cg0W3I/dRCKN/hhOZqgNbV4ju5fNg54zIBnE7rz9BVTqxUMkPQfdaDAUqujCHWGrdYZ7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHY1b+87LrCNAZutDK91vfpux/Ox2I36lFrpqe2gz7jP4jCkdlT
	JhRvFnugRkeQRlVy9H33Owyt/drJj3GizakfqizMqkyPQeb9PqAwXTLYA+C9PEnR6z6TZNwYg6b
	gpaG+qGqysTQlyV27nPXXl8d1W2Ma3eyMe5biLPbOPaOmwxWKgzMPXWpP2tTuyPGlD+4=
X-Gm-Gg: AZFdTZc/vDpKyGpcbyssw8wa3TOiu25WJetSKcFTjcvd+HwV2AaviBio8WM+icCrhMV
	6SIHdj7AzWT8jrWhf2ITaX+eRhdPSUBM1SqCm1EDkpVTCm/MwsbC9MfiVW25PZViTGfYZ+W6gjQ
	zs2zvUHxAV901ylViE++YpsT1pngPWZ/hX2c4HEb7MVjdk8kK82tRHjM09xfGxpSPV3+Ed95n/p
	xPIOPyZT6KXjn+ZDu1PfCyKvyGfk8LgxDjDpvRsc6fbrQgm04OGVD/FEUnE4mpjWsD9SoWVCQoE
	jJw9RsApxRmXHxFDn8WpwZY+HBF5jZ2XuAi45rq/2MxC8BiXUr37TlEaeRoW0/jD69M4EgVVXva
	ctQcRh2AM0IZI7iJatd4hu2f2r3kTwavkL2lBOk9Z+MZy+p5k7qzdyySdjJAojyNH88b/BfoN1T
	TtC/kys02ld6tYFSf3sUb/pA0dsRpu13SpsikcU0ec8vcu5+ZLnepSkB2c/z8YjhR0r5D46wkeW
	0Oc
X-Received: by 2002:a17:902:d58b:b0:2f7:6742:1c98 with SMTP id d9443c01a7336-2f77235fb80mr249306845ad.42.1798716445027;
        Thu, 31 Dec 2026 03:27:25 -0800 (PST)
X-Received: by 2002:a17:902:d58b:b0:2f7:6742:1c98 with SMTP id d9443c01a7336-2f77235fb80mr249306745ad.42.1798716444559;
        Thu, 31 Dec 2026 03:27:24 -0800 (PST)
Received: from [10.79.117.97] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm170330915ad.47.2026.12.31.03.27.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:27:24 -0800 (PST)
Message-ID: <c38bc02d-c694-4c83-ae94-a5a0496c0834@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:57:18 +0530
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
Subject: Re: [PATCH 4/7] arm64: dts: qcom: glymur: Add ADC support for Glymur
 boards
To: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
 <20261231-gen4_adc_dt-v1-4-0e0a9903e8cd@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261231-gen4_adc_dt-v1-4-0e0a9903e8cd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: oXEML1Q4n4YEmpvcH88dZ3u4Dz6gUTmD
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b363c1e cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Eqvt2jLpX7t1LZFotqkA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0NSBTYWx0ZWRfX7VhCpqEaoTzB
 N40gFCeAUGoMjtI+9F4TLCE+zK5XA5Ebxzql+CRhiCVliF44chYNs0E2kMGWH5/QjUrQsh6Ibk+
 lKGlHrc/eveLpDYuYneU0ljWCDdWlUTFNmsTjtTvakkiwkSRgITnNCs1rcI3XMC+5kfXNFNXOF3
 0nfjE3Mgj36hNldfcPhIWKLzJFT2LLi/bfrn3P9quVCeHxmt5RxhQ+cytlXQ8cVzrWLlK9lZqZr
 S4abzZZeKxpVGxYBb4xQc/entf/SC+fjX9Pp0w+czYWZ8jbwknJ7MyZBn46gKnRjELjcqHgivRE
 OiO/i/Ab6TkNl9zZH4JhRP7abRgvEG49QUOF4kcTcLPK4UinlIdJFUDPeo3EF7zlVaLS1lm1Uph
 lmKXDGh/B9qc7ueylBudwqUoEFNlgrBFHr0mOVSp0vdoGQS5JEn7GK7iur4OcRgnpSPAH6dDEah
 Bp4ZLLednLVqdlPtDCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0NSBTYWx0ZWRfX+G+FUVjS7Ash
 Wxyv+afSe2wYJoNiw8YFl25Tbg0APH3j/HptAYKWLyRSh7EQjMTMJ9GMRBZb8Ht+v4iha06qCSG
 B+6Q0/npglScAJiiIDFRW7tWQv7TNHw=
X-Proofpoint-ORIG-GUID: oXEML1Q4n4YEmpvcH88dZ3u4Dz6gUTmD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310045

On 12/31/2026 3:21 PM, Jishnu Prakash wrote:
> Add the ADC channels under the PMK8850 ADC node for the
> other PMICs on the board with ADC peripherals. This includes
> voltage reference, die temperature and VPH power channels
> per PMIC.
> 
> Add a thermal zone corresponding to the PMK8850 xo_therm
> ADC thermistor channel to enable temperature monitoring.
> 
> Also add io-channels and io-channel-names properties to the
> temp_alarm nodes so that they can get temperature reading
> from the newly added ADC die_temp channels.
> 
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dts     |  32 +++++
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi    | 192 ++++++++++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/glymur-sip-crd.dts |  27 ++++
>  arch/arm64/boot/dts/qcom/kalambo-crd.dts    |   5 +
>  arch/arm64/boot/dts/qcom/mahua-crd.dts      |   5 +
>  5 files changed, 261 insertions(+)
> 

Tested on Glymur-CRD
Tested-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>

[...]

