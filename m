Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251908;
	b=n6HZ5jpsUfpbTH9psP1WqJLBSMGD0r0cE2oC1UKyZlo0g4uLHdQJMhzqKQPcAmMXD7v3
	 sYJMifcten8SfUFvCzkpZe5acf1ZmSDJrCsfYViY0QeGq+uPT57knRL3uNBJdLeO1ZQdz
	 BZjznJEqpLR2u5aRP5u8FiT3IeD1k5WvcY/r22534ORHjoNbh2MjEvxDNsicz80OrSL20
	 +Y1JJCslac+USPGf+XbNhB7eTyEm+Qtb+ThitTEd9toW5rK5Ju+ttP0XXP/FCVpuAFNjb
	 EDHR1KLRbaLEn0zqm2TZBhAiuxIn4ur1obSpVX3Gd9RA4vwwULbNqqofAQQy9waDJaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bJO0SKCtF5qAZcjqtZFgiNdhbUWeW8C9/zLOkdO/mSk=;
	b=3ttChMCCIl05qmTLiK/FD1umK0QrmG6uE00JgL+IYWkVZMidpuXVZRyhy25RbMCCUPMy
	 AuVritpxGyNSTkHtJm+MOzu5OJTAltN7C3Gsn1ZgXpou8gLCcJTa6OGuCtv4IF4i9ifMQ
	 zjQJcYCY4uTmFfsK9amCARbbUDoUXs7gyAGq3RTrGpmuP8XcAbGJ8EkvneL5ZHR+uzSLW
	 /gMdk95VWT8Ee3Eb0G3S+kCMTQBXSIcYnuBecbtlUkuOmP+C5RG2hJjC9nniUBhMfhw2q
	 CqEYO2i51han97S9mOYihwDqNVuRSObewrPKwiMSMDMa+kRtaTwLdmNyu7y+4bJGF3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnlAM1BR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jR5+poqp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD105606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD105606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnlAM1BR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jR5+poqp
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHGS11994961
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bJO0SKCtF5qAZcjqtZFgiNdh
	bUWeW8C9/zLOkdO/mSk=; b=cnlAM1BRISKV5fuJEy9N79+H05aNS7U8SnFmFTmT
	QrLdZ+p2yYm1N1cteX0XKCxSwcrg3RdFjfIdKHDbeT22cZzI7DqDWLabYOD5uN5R
	voWkJeJey/bAJHrYg9mjQTQgx2csVoGOqii/w1vAzdg9VQRGJI4CwTtsD2Lwa+Y/
	/xrBoTonJnaaUWAT+xrnlNW6ppZ5GpMfRLzYrVXHGWDakRpZI5yvDC0M0veBVJzm
	i3MCBjng1UxGl/3rvz+ywZ3NWMMUdVG4pEqOw33nUnpb4CrHWce/vZYAziMr9YnS
	7XiPNOIQw/o9/ELdnXwVK5/18L9BEWCtitQAnuyXemzqlQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw10kp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:26 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e66b88b31so51598531cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251906; x=1797856706; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bJO0SKCtF5qAZcjqtZFgiNdhbUWeW8C9/zLOkdO/mSk=;
        b=jR5+poqp5ipjFSTVzUuvIW8vUpLA6JC9wjXcdHt7Ifroruac6t3REXftiUO5iMQDKl
         Ekdx/FeRr38RVYxGIdCzftABDfyAGZKRkg6JuezIAILEAEja1FT6e2kS7zXtPhw25yRW
         LQLaLEHzn+8d844KGKn5GDzCyWRYppJJdvQIzfpX5Hn3VT986fAEsWt9xgWkrk22ACc+
         8oFsNJ3OIXWz/Zc8K1IMOw6zpyTnuHxUsb/ToPGVi0/VZf5FJyvNktFiVmInt2Cus9th
         VeIbpFY4EnYVhBl8hv+GUO4mpdNxGuquvkhErS7HlCK8Oitwztl3awjrF7nvmhQE/efP
         NehA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251906; x=1797856706;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bJO0SKCtF5qAZcjqtZFgiNdhbUWeW8C9/zLOkdO/mSk=;
        b=Yvg0luYyzE0gwEZ/Zl8eVLDcySZ7Z0oG43Ayqa0proX/ufSu2FsLkLEhiLS/yFYZjy
         GeTLstoXmn/mwsiXHNdptXzdKXwFL+Dhf+0pH/DZkPTGg9X0raIO9DYM/F8/5Gy8Z1UG
         7neBGkvtKJWEECWnR1GRTsk/Kbi9GdF5D0fXdGUeKb+k8vaatJzfPMGHEJYLm+nWEAnm
         GzB2VQUVNgvUOo+iIooeow21Tj+saV6pvN0h4Cd4vjoiV1NUkN4DPME0PbMpk64UG3IO
         n319TFNiy8Yu4n9v+jkD0JVnGAV8TqxF1CAEQ2c/x0k5aJS9DiDOVAAEFbbtFs5UC2ig
         f1zQ==
X-Forwarded-Encrypted: i=1; AL+hErHTzbNDk6dd01OP8oyndpxLo5aYR3T8eNNK+xQGFEqVSlRsip+RqAgwORCr/s1pdQ2vKOlEzHmrzb3DxDc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ce8rEjs8QUrp7haPLvEliXmXpfTHsOdG941k0wPm8xHnUrRFW
	tz83oiqBM9JMACnvZ56pkTmYIe5LOepaWhfZTwlZCweXr1/HIO9fHxP9x5TsxJC92yKVuwlan97
	DlLLxQhG/XCzXXhBSyVZ/ZWCTGvm4ZvjFgVk1LG3ik36fZB3eHULB2PumEKEdgjnVmQY=
X-Gm-Gg: AZFdTZeQ/S8OdtynRGpQPw1hNz9MU0HPlzkr/9E96CGgv6EWWBAW9hctgWFZCzROUtI
	gTsHWDDvmYEuc8enb0e+rDKRkkJDnzWWXVZ+bBILoqbSG5kSIvSJift1Jlc35GAXAp6x2t0jXZT
	Q5FZRtHRxmT0+hZ13KzG9elHPAK1zrwpC7/5BW0dDSjXfPH3MnVk9ZaZcAiNCvgngsQNuxS+Omo
	Fhm7l8fqmneZooAm7bhzMgzuM3kfyfe03Ua7SAAKiVa+P1odd2gkgVvgZ+B0Ai2jgRQ8W6X9b0a
	DzV3XgWvJ4xHKjc7aUcB2uMvG+YkRDF/vQ4mCcQNbuIZwChyCI6f96F1ohUU0jnvSmogdE4kh/5
	fcCm0k3pbfJfpnthR2M5W+eEd56mCJgDnDfZObYxpAyFxTmRxwZdYcQNylXyGQGrrrPltoH3D
X-Received: by 2002:ac8:5e51:0:b0:55e:2f20:a993 with SMTP id d75a77b69052e-55ea9dfbf2emr132025441cf.49.1797251905702;
        Mon, 14 Dec 2026 04:38:25 -0800 (PST)
X-Received: by 2002:ac8:5e51:0:b0:55e:2f20:a993 with SMTP id d75a77b69052e-55ea9dfbf2emr132025101cf.49.1797251905078;
        Mon, 14 Dec 2026 04:38:25 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b684dsm172491466b.50.2026.12.14.04.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:38:24 -0800 (PST)
Date: Mon, 14 Dec 2026 14:38:22 +0200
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
Subject: Re: [PATCH 12/14] arm64: dts: qcom: sm8650: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <ccys442bc6nhn264e2x26ekhdbe2kgfrxrw4tjkuyrpfbf5eje@e5p6pdfjtlrn>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: DCH9sn9bjarqwq_iXH6QWC1XHHAthZTI
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fe343 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=S5PiqWD8mzybs5rDPlMA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: DCH9sn9bjarqwq_iXH6QWC1XHHAthZTI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX5elf3B2rChJ3
 cLSDUcT5dkiR09uIES2DUhpJfI/UlwdiEogUqp/mxeQ4eXMpjajYqhA19v2ULN+haIf1C87hcdx
 U0g5OPdW5PuKlZjdce2fMuq+/KXs1yEaXJyEzkH+N44cvmCAIh8oYwcBeNMZ+R1OrfCdaOpmmSM
 Ullf+Ve+2k+aaEAEw00vMLjxP7nqOBXVDvyNcdmTMv4vlTQhy5/qh4IhZpn/gTOxGuIHk+ABghz
 fNzZukbkeyDfc8RCh7Vcy78SaO4DXkL4hDNAtWHjUgygpqiHOsMFE0A8aDhm/1HLsTFpQDKOhrw
 97AzwOwWVOAWscoPcbFnMD2EI756+CY7jX1bC9U8z3AmyuTPsKYORQACictu1oUMOHAtsi9IhsP
 wckxawrvablvWnFueW+RRxfq8PAdoW3W5AffiwvrsPmQfhzJMczg6/iM9LgUJpI6MgJr1eMR5LL
 rU/YkrffzQWeC3ZBhsg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX/60gGGuAoutm
 kvkEu3w0gHQpVdhWrHvQSZpOAl4MYo+fD3JCERFoB8XcUQyU0/ZqCKiMpGyPx9/oKxmNJfJsmfp
 QbC4YXTup/HJXffWTUB7eZZ688cuB5Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:39, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: ff2b76ae689b ("arm64: dts: qcom: sm8650: Fix CDSP context banks unit addresses")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
