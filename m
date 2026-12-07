Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646992;
	b=YvGy5+idn2VDAXJNnLADx/vY/X36JB5gdYFJZkhpaZ/AUEnPw5tlCCqcD+deRcNFjdlh
	 t6ZI5WGi3hY+4A5LDNb+lKSvoxppIyEd12KouEeZ/Y+hjXRu2nAq/XzJnFUCW7szc30j8
	 b4pcL020DXctrxaCcC4x8b+eZlCcrA9bXhesA1+II15qMTIkDL9bvisvJBr05oc/PsQgO
	 Z9G7eN2U9yu8qLeAODjPSXEx1vFS1T281MYjFtnmaQ4Z4BtOKHcF9mnPL/03+rbwxLG59
	 tfxp37JmFN213RyHbhzrtJ97B01ZbAGJ43TmIehsWWV0MEWRVQ1hsz3v7bvTeU8WJJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N1eKZPsjKmva+gNGQQfynJFyimSagPipYV+HwuZthzY=;
	b=TmBtxFqDoHuMIRkQ5fxHEulE+LSQ8mMsxBozakuxONH8C5jvCGudqDKvoAQRDR1V7/8f
	 cSJqfVT2oaOQZfqaSVRpqyTKAfkGN9S9sAJaTYsPW7UDNtl12dvKehT5BZOxPMsOLdoc6
	 gVzFA66Sb0U0mjQXov8RyQTI0/QPEnpS0tmbXK5tNykrc0cGloyT7Od6iFgjmxnIchh53
	 qRpqP+bX4soK1NJw8HVPsE8HT5jWJ3ekYc7RON9MMpZTlQzQ65hIvE+9yv9SvmPtJwHBG
	 HoKYxul3dzO8lSk9hqF47HVYbYbxifTo8vyzc2n0LVycs2I+yJlS0J2wHIAmUpjel+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dNcIfPfm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irAA9+GE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E0E606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E0E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dNcIfPfm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irAA9+GE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQGxt2405019
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 12:36:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N1eKZPsjKmva+gNGQQfynJFyimSagPipYV+HwuZthzY=; b=dNcIfPfmPanSGh5c
	If0eY0Y99/8OBGqTD13dZyhRn6P6NHzHrUZHRwxMUY1kjxMzBVr5VDnhLabDef0I
	LaqqE5+P0/zZrB33AjU0ghpQQbqjTVnjDeFwl5a/IJHFz91GhhJTeRrbcg5cDGXg
	ysLKnZxvcruYCeeqJ12wmdpBlKHA/zRbacPp3ecLoVHW/xXArJSBjbHhneBgFyIA
	X/l8QZsf/UoFrqlXIDaM/cW1eawkxhZLXE5c3YoMlEiVy2uwYXvPP91U2BYnvggc
	Ubgr+dOQ0BigX9oOwawN4SIOc0tUsU7mfaA0dPri2Qw2+gi6krmHrPTcrncyOSeR
	6bguwQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0srr2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:36:31 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2d54356fso7308431cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796646990; x=1797251790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N1eKZPsjKmva+gNGQQfynJFyimSagPipYV+HwuZthzY=;
        b=irAA9+GEhGpq3TweHdnrwUp7LihZJ9L8lHX3/qOBM0hLP6i5KHowiPTKnxyASIycbx
         rNFfanimH5CunOfjk/1cEeGCQTZstCXoN58tHsGC5Gi6DB+0OEHGPGMsYckugPY2A9pF
         uF+qxaDZizJg3H94/Rtns9tCkYCKBKq3/Wqp59FMGXFY8ZIZjrxhYKisatRerqKS/lGM
         t5xhLICpBHS7p7f/XLVFLvhI6cuyGdx1WOKNMCSRmEZN38jbPV0TOQN7vy+E4TlL+uge
         fXk1J8uMekTRsK8prReeozKkvKYi5/fXtvrKyTfcDCLHOWnWReDzPxgGhgrbpGp2riRB
         wcOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646990; x=1797251790;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1eKZPsjKmva+gNGQQfynJFyimSagPipYV+HwuZthzY=;
        b=J+n6XSwqTpU7crz3s/o1/01CuhxwSVJOV/btvnmDs4QnmJfKAWkzDB1k5S7xeG0HKA
         ghUDyV+ClmVg8I0S6lVfIkaJb7vdaa1S+rCewRhPRe3yK7qUjYp2E/IHtVqyuFv8GMTZ
         F2Qkh33WC3vtKgUqVpXvXKY1zjtEzA1y6slk5BpQMm2o5kV3KCDjZfTzuyHWTMyyIotg
         a0SIxfjo6ODgb+96icKQMDiJH6k9tyziWE9e+aXGm+tdOV2xIF11s9MQmTYmkbMZBCvm
         myJdwJH8IB6dK4dH8cG9EcdtKlNINH5e4nQbgCLyktJLsUP5GV10QOEttGLQvpXJPGKO
         mJ7w==
X-Forwarded-Encrypted: i=1; AL+hErHtzsNiNT4SqpT73lSrNVywXVnX/Jttu3Uu66kdVVcRtXrL+ozVwiawVJVNtaOzgYA3/46lrNBR/0EZb8o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g6O2Y+wIQUgFMvZVt0ayRJbW2bYXltBnGF4CDXoVnJ4ltZPQo
	B1sBd1mRzqF/qhUgcWnStuIIw9vHFutl+fbBl2QuBNE8W84+9/5aAS9mYanwam8bU7pL56OyzgV
	8WQGGE20VadvSsmWrj5v4Il8+4bHugUrbAu9Yqv9o3D+ozWPirs2MJMgkhgFIAV1mQSA=
X-Gm-Gg: AZFdTZfCll9sYKGnWgAQBkTdaVwIE9EfiDAXkUVobPxojbM1vA60VbH5V1WxCQ83K3U
	tt+D7J/R3040SuAdKU0bO+9IvHxng74r7lLazFr8OKbKEPi3Wo98HmfBMTH8L8bq43VHCW5nQtA
	cGEwhWdu64wV197S10xu2yWY+67jDAHScQrOfPD7BxWCRpiNLbHae8a64+fFdKEeZNMduCnb6MO
	WqfvNcoGYkHz57Yb125QpEcUa4l3yjuJrqGZ5B/NhSmN4NWn01uFb+Pj+W2I3flOEf1+pBAsipG
	WZdvGDmFWGIde4Yi/TmB8WRjAWaF9+jDPOuYCBnitYLb8dEvzQnBfMgnQUVmDVP4MaFwz3ngYkr
	7QQ278c3rqQxjd2rcWngAh3OjIB2GkyfK0HoOhSKL/4XvkFmO0WhhCvUpgTh9T0SkLM4oQQ==
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr84259041cf.3.1796646990360;
        Mon, 07 Dec 2026 04:36:30 -0800 (PST)
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr84258681cf.3.1796646989888;
        Mon, 07 Dec 2026 04:36:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm2926043e87.69.2026.12.07.04.36.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:36:27 -0800 (PST)
Message-ID: <caff243a-7d4b-48fa-9d72-9505697ff148@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:36:25 +0100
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
Subject: Re: [PATCH RFC v4 2/2] arm64: dts: qcom: nord: add CoreSight debug
 nodes
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130141919.105669-1-shengchao.guo@oss.qualcomm.com>
 <20261130141919.105669-3-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130141919.105669-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX48OQQ/hg0efM
 6hhbVMool9gs005CbrAx34/VtqRPzYoPJWE5goE8W8pPCvZjmJRKw7kEAQmktm1NT/FJbKi2oK8
 JYWBEKR1RJ4+mL04UgkTlIwaNDY63d5/W7LpBdxZIje4fwg2imEC0CfMqaY6k9W/+v09Lnew6BK
 wL4ZaL0NhY9EXWe0xzuO3R4JSB8gChhHXKiEAMpuKcoS/sEglGTXO9CEZ0UTTd/KIp3Wa6N5xQS
 YOKJtMYHaCNDfhfclJLLflqQA8VyOO9ZT1XhnBquhxiqqTtKAG+5+Hk/ZI2zVegWuAuZure7G57
 DYeWGu7r2sHKucvnUYpBKxnnHub73mG751yjK5Dfxgh/Ck2xFUJO4laGWu+L4f5NGrr9Cmffv0H
 Y/am2DXxV8XcmLcOygFCz/ccnjcKqpUB8ZxR1wIx26RB8ltZ5Nj0Zgw2mqE2xhqKktBeB6wTwE9
 TEoPPI05DeYtplDX2Fw==
X-Proofpoint-ORIG-GUID: mU8gBSYKuCeL3sGlyd_0raEMmM996-A4
X-Proofpoint-GUID: mU8gBSYKuCeL3sGlyd_0raEMmM996-A4
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16a84f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=lVO4ji1Jc26qvnnn42QA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX/JjdOmHIIU8P
 kOssPqo9FPtGLjLoFCc/CjtvdLPKUj3x9Pn2mmWPoxd+H3PYNpHGXk83aRC631sasuoJKF29zCN
 e/CBxp8qe75aBGXFM7joMcBiQ4PrKyg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070040

On 11/30/26 3:19 PM, Shawn Guo wrote:
> From: Jie Gan <jie.gan@oss.qualcomm.com>
> 
> Add the CoreSight trace topology for the Qualcomm Nord SoC: CTCU, STM,
> TPDM/TPDA sources and aggregators, funnels, replicators, TMC ETR/ETF
> sinks, TNoC/ITNoC nodes and per-subsystem CTIs. This wires up trace
> sources for SOCCP, BCV/IMH/DPM, GCC, QM, DL_NOC, the CDSP NSP0-3
> clusters, DLMM, EVA, MDSS0/1, LPASS and the AOSS SWAO priority TPDMs,
> plus the DDR0-3 channel and LLCC TPDMs, all funneled through the
> tn_ag aggregator into the main CoreSight funnel and out to the AOSS
> sink.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
