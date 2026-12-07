Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647663;
	b=rggIBXLhs7lkd6f2Wrr1xWxgP7kiO8mUhtWoe3SumwjmAfGwkkDi616nFut6S6GHmrQw
	 gWiSFQ7xD41XgknYj0wSoW1Ib91GUZbHXOMbwSFREO+PS+V+GIwb11uEEHqeA5eKqT6ae
	 0YteEaGEH5wJPa0QmEF5P8zk5GhsK2xOood4m/i7QfAmBUzT25yL2O12EV+XNqVxt/reE
	 D7wS+EAZwUmGG8CB+goO0qeBlTzj3kk7Ry7ptRHjXKn+UpQodJbBzUGJDwww5grJN/tDl
	 DDESlwR3MTs06+nM92XWhY4xxHw0wOor2mszI0Ggpiv2RxKR2UoopM6SRfkzqKxi7ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647663;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=;
	b=OrCm7IuZ+jyMXv61b9HQNWlHdQIUYD/s1KvEkmVCMBSWCkKOGIwX7ebLiydutEZyhaqX
	 3NeN2BiiCxWiiVWfhcpyM5tqFqYRWPktcui60Qvzw2w9wai0IOKu1B1Favv5Y/g2qgJbh
	 J3UkLrfauMFYPQR0xcwkxoarDGz6+P38IDC9AO3zh/7LRmppAWrf7vFowOulT/RAnE8ie
	 V7wFTGKRay9BpYTVH2BOGJQserX4XdPljbFveUlWTtxIRF+/fylnEZ01wuqd2MZhVYHDw
	 HhnGLFJKI34f6E0zULKVvCrXTG8JbgLA3T7/b5wGfSlUXNsrhdZTYuwEpgGeebA8MPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOwklNQQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wgjv2Ti9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8092606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8092606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOwklNQQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wgjv2Ti9
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7ArmGd3839741
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 12:47:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=; b=YOwklNQQiB+n0S2j
	wYGGpaxLASW0WD2yzleQS//QPKaztTFTQ6YERH4YOnL4YCKc6DpS7zeQRDcjsLMC
	+ReMZr+noI1c9Ht989QeS4Efx1r+S/aCJXP7hOt3ZFNFl76LbkRCNfnwZH6xwee9
	XvmNdN/OTsUUjQsFyTE0MQl4CSD/QT/9hUTJoS+NtmLMmYf+2P2QeaNNfkSiP3io
	X58Y/hrhemBL2SJk3FNFytgYckIoEfawDZ+yt+imfaS22G0tTH+WDpA9i7eZsKMu
	broWVC8oGrhDsIXArxH8+eMksOOIxNsCjtWDAPxO43yz0/vdUq9URZaTKED9uVIN
	H934nw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew8d28-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:47:42 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53657d237ddso5661611cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647661; x=1797252461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=;
        b=Wgjv2Ti98AvO3rX03Gdz8Ekmr6rMStbOxskG3vEoqlXf4paw0PXfuIGG0SmJxGUuTR
         LouVJOzv3cPqEdQOKadJZjFU65DYiPclieWHrIMALANnFR+FK8ncpQp7OQdH3en+CCYX
         XdmyVljLE/Cdtiqi5LjprKfvpHrJPtlZ1KxCVgjlA6szGKhjlwe90pf7MIDtT3T6T+Zu
         yF2XZMr8dS0t/9RI2FjJVmf3YyInirktpgQxFSPsDiM4BMMjPyC2bWx6ctsdEnxQqta9
         e1np3wFwD9EGiD2v/RWKC0heqbwBCuayFs3xRimaVFzn7mBdWrNOoAKUxnhSQ0dmO0S3
         1r8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647661; x=1797252461;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=;
        b=PjIgExHzcTcf8PH0RTWFh0h9lClDrCQ/2K/sHr7FaSmNhaiL5NGQkA/ddf34VFaxP+
         zFFSBGUXWCJ4eZY/9+vG9b/Gw4c+U0lfIKff2UimRGlqmSb0yW5F/GNnGzSdeop56qa3
         9K6jt9fQ9G9+y32AEKLl5a29yk6SMKIt0+tFBAsiVfdGsojUtjwOffJzTnHSIfo0qvno
         zLPU2YQ5ptVWirKyG/pmuC1DeNXqgbPpv+I//r3oBQvirvmYbZ6c8wB6Y8BbGgbD6btm
         kGdmYUBGEwbQB+UAV6ySKmnVIv+m2d/5vRlKGhG5Ka7FHjg5JFoIK7hEQHdh1u793YfN
         0uhw==
X-Forwarded-Encrypted: i=1; AL+hErEgp/srxI+anu6rO8AJWxzRtNtYvtF2RtPkV0pJ44MZk7bE/xg6io8KY9xxLVXJEPHjgKJhxgb2nVAbWHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iPtLWl5ysCHQmrHx7RmvAH+E9sLbJqPdQwxZjwv19LbkTr67Z
	j92s1KX0ibbOWRHcXupeeNijxi5CjfgVEZ/qGuCp2Oph+UFywOm8dTBqn/oC05aalJs0wfaO7YG
	FIUPAdGTY+DxIDeZBYW89Fj8PoNv6fOLSD0nmxPSTscyZLeVexiCbltrmSGjC8rrOLPs=
X-Gm-Gg: AZFdTZdngffIpbI8HJrYLuGY/xLFqxcZl72va06k6P5ZWetJ5+2ixfNQcSAi6HTDFzA
	3jQstaXg6QQqqUQOUGQXQMDgchPqC/c90f7XGf0TYZatXJyweitZtESAlMFufIL3taHledam+Q/
	eZiwiN3SSts6pWzjBxzUg94FZzwGJwdcR6dol2+eZqBRd7lyMmKL0RHZMiySSmlvojpoGjTKKmR
	B3O7gjmLZz0CXf56ecjAiJV+S2P72h9H+8i5b5VPk9Njvx/IJ5y/lVRzwkAvxrySIgOSUPlXx5f
	8ZOo6ejQKCGghdS2INu+bhm74/8rU2Iirjm2xlBc8gPSTHesEk8aHp6GqXN2oWxmduHdIXaDC25
	bcGPK9nQ1ly4SM57Bffab+Ste2ShTmzNi6Kt2+DgvPpyE719lYCRn1BwfwtPbK3jxngWg7w==
X-Received: by 2002:ac8:45d4:0:b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e464b4e3cmr124350241cf.5.1796647661084;
        Mon, 07 Dec 2026 04:47:41 -0800 (PST)
X-Received: by 2002:ac8:45d4:0:b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e464b4e3cmr124349831cf.5.1796647660617;
        Mon, 07 Dec 2026 04:47:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb4461sm3349013a12.3.2026.12.07.04.47.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:47:39 -0800 (PST)
Message-ID: <ee0cf0f4-0bb8-4b8b-8098-2ef909b85e01@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:47:37 +0100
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
Subject: Re: [PATCH v5 04/11] soc: qcom: ubwc: Add config for Molokai
To: venkat.yadlapati@yahoo.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-4-144801dfad7f@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128-molokai-soc-v5-4-144801dfad7f@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX+sUTy0Su3TJe
 EBPPW0JRyyDjWYilEj0MhQ2qx9c5k4cvlYZHI2mQiDMu4pqO3gpVUwZJHGRQkMZ3raUR6PkTZ15
 Tym29X3VGmGl0RkdsijH1gq37YaayEy3rxF1TvvvVtE3sh/6eM8MChPbzjBFuSuWY8o92DHlDpc
 vKnfSyJxHocy1uqqeqaVvIdTOKvJufnYTToNnCs9QAYlR/mxYT2vVaGu9dbEx1dIUQ1iOSx4MSs
 6fxDnrUcZEacQ8B+52l769j/V85lk6HvGdtSibZJZzQh84HrkKCWBG4pFfU86oHv85VCtSc/q29
 jbrVSgU/bcP7RPNHaPqtW2XZ3o3/ZoPYrK5BvJCfB/HiLNwPk1Jg0hIXDiFT62djsKcvutHw3Mx
 r2kxq9UXbWb2ps9YQqWvkNaXpodjlketZ5TtYES460w6WNyVql6brurnCAVnvdGKqiuRtIvSI2M
 7nRDmGlLESHj/49/1Iw==
X-Proofpoint-ORIG-GUID: y6hHBXjDWPAJQgvj0cws_zDvDn5YEWE-
X-Proofpoint-GUID: y6hHBXjDWPAJQgvj0cws_zDvDn5YEWE-
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16aaee cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=LMVXKorAoj-YyckZlecA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXz7r32uYS/Agm
 fVcPZTMcPaowB0VSoR+x6/pokkIUDXnxPU9yXRD3tNb8LQQ/FgaPRM+a/IqBld+YOUzLCbIqIey
 ZoonmQXQuTZGXCwjdAQWBWkAC9vHHyQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 7:39 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Molokai (SM8845) uses UBWC 6.0 with a highest bank bit of 16, like
> Kaanapali. Without an entry, the display subsystem fails to probe on
> Molokai based devices.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
