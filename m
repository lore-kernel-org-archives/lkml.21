Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251774;
	b=XBTuBMslSHad8ko8cl2RxV7EAQJYa/b39rPJv6bB/hGew9cyFGoar3NvYPHSb7chamY/
	 +dlw7WoRNW2VY8+7A3lXB6+VtaO9BX2623uoNdAIiAiQZhT/0Fpqq4reNsQvaHK5bdIGT
	 /+v3nFQVHqP5FrFKkStR0+Dg9951wlvs19rCyHfVfH+9KR6stopmXfJL+o42rl0znZFyi
	 8eD9Z/bm837va/8tf8n/DsM2u+yTmOgIBk1jn64ukLO3KBNFfH6u0MryST3vZ1SMvMTMH
	 rlcgy2Umnr+k++bMO/BrHcdoR0Fpk4ne41jmLtQZtTbsrZaxhkQUodLCMBcXVR/Gbog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BaCx8gYtL/eynF0y/f1eVfxSubj9pVBKQUTsztNnE5g=;
	b=vnbGmOdEN8qW2y1aBFjeqbZMD9PkNuf5ItqKDaC7AaOsBX99mkkfe5OvTtj5VSDsvSzP
	 PhPlaAhE9k427FGh2wLBBtr9YYfWZkYvYcZOVHHAPSF28fKhy0zovOYfmu2sxuyuzcQeO
	 om6Nc5RYulhGJL5zZPJ56QVNxb0T3EDkbqgjkNSFHx+iNqgXvLZwdOvUlwC7Xi8zqIv6x
	 bWgQwxg6/n6YsAsmlQ/QAKMuTsPII4UaYeKiRbMeQVHhvL0JkXnJkZno0UVAmv6XrpFrX
	 QmPxTCwcZNj9jLmQiejyRr/qTgUcGbaNooCKfbx1uq8Kfan+w2jw7NqXsNPQXNfWu4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWxqbO7l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iGfdRZfl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D63606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D63606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWxqbO7l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iGfdRZfl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHpG03345684
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:36:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=BaCx8gYtL/eynF0y/f1eVfxS
	ubj9pVBKQUTsztNnE5g=; b=FWxqbO7lrndOQJFSIbuXhlZlpwvjwTKz+iGoaR1E
	OG3gAWWmXpuGY8X5nZL8pYe7FZRARwKOpcwYyyFs89prCPM7KMMDvi/mbgDdmNaS
	r0C3P7zu0D0U6XYyu957LZ14E29Rl1SHgTpaddDzpXLZ2FzbZn8LchT25X66loZu
	lydTGv+Ex8bXi8gsOV4aCPuxgMdfJP8z3gUOPEIzQuVr/bkEXTXjhRpsDoiPOTUp
	ThLasO/0+zDSN/FZMXjIr/dxvSSl65eYtnHf8xJ4Nu6Zaxgv+SlOew20yBaE5F1i
	yFLpU86ZtNA5b4UXZ7/hjFcj9KKafhZerQVbQ0rmFeZSeQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krb83-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:36:13 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db179783f3so2739007137.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251772; x=1797856572; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BaCx8gYtL/eynF0y/f1eVfxSubj9pVBKQUTsztNnE5g=;
        b=iGfdRZflkI0e2JRDNWTEGYRinf7I/PmHRJ2DeFkIjY1G7dkLOdzU3lg9o53ILEfi4O
         WTXrDH7j+rQIiHKsQD5MfStmVmrDE/0AOBvHWtQ9XHIebNEm5/Jq+hGTUCkYhV1osroO
         j0uEZlGVos5hoUIZEDgt8s5+EpuKtlE1bfIIHA6Ppmhkwneze8dZc4fJ1V5aruzzUc0n
         sVNTAg0sHk1ZvnNuv/dMMVcokjz34A4eECRnrGh0pL/3xN63IRnxK1svjT6/0Pt+ARFI
         kXNe9Ls7IWOZvM+StbDp8hu+xtBMANosOvUFvIhfEDY4ZuwHuqkHsBBIuY0NlMlmkWqn
         VFNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251772; x=1797856572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BaCx8gYtL/eynF0y/f1eVfxSubj9pVBKQUTsztNnE5g=;
        b=y+qN5xHtwuVDWHm4LD2YthgHPimrx0V82sRZfOq8WeQncdMaqnhbMJEDyCPWnLjS/M
         WK62sQuiP5BgwDaT3FR6lS98TpIa2S4wYAaGqxxJRX1BT+pyyvo1kwfZhsaL9mqio5dF
         JvYgxPx9DUme8I8+AtATwacCQf8J9MzsRBcQVnQdxgFnm5HZ5HvQbE7qMnpCFRqaE1NA
         /8JEF8pU8up3F2QVBLPIwu7i12EWfT4rUc0HZJioh2oc5wqFICeRT6lU1EVL8VAosWKV
         nM0eMqi7gp8qEI0CfdF4SNmkEBOFUXYXpUGiSQmdDENTLiXfFdH+WidUKvxVG8HwIN/C
         G+cw==
X-Forwarded-Encrypted: i=1; AL+hErE4PpupBYU6oxUickrPqk1KZVr0i2yYacrEZ4MgYn5b0chKAanRu07hVnBd0tl2hTOvdBFqC3h/pW6r++I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpeDgOk0SmGYOxISQmGA4OJgRne6TDYEp+mgSdMrvvrzySIrK1
	Ks/xLRrU4ej5555NEFtek2QtTr/fgK6f3WgxqWi6oz/wUUMW11+s96EBGBiWP6IS9By95bl4XPF
	dhqt2lGI1Oe3JPBtHSzcR68klDoR68BZcT63Bp/w5F5/E5DszFFCLQ3O3r9mBadC5HGM=
X-Gm-Gg: AZFdTZehwpA/kwsXsbnaHW2LxsVObNw69E3b2y59LXB014s/3CRoTW04BZPSTiU7i+9
	WFZZhFm0z4Xv1Yzh/nylegAoGTf/Fqpgg8UBkfyWfMhF+Mcpyk5/vITSqcHioSrPetwVu/tCpQF
	znAvAJoztEb67RtZNkJqlibzaBnaSyF7mw0e1uWtPvWjAtKlIRkkgxOrSUt9USu/7ZO8s4uTIw1
	CxR5wNDUhqGmwYWMKa96O9XWsRgMGPSaVc6otC8PVdAC+631+7RXNQon3WZbwPGv9bE3EnldNKe
	MCv96PiYTTSvtoAvJFYxgk5mJcv2Fl5NvVOjtUSmwMRK+yEL9VeKMX9wd1g1qgOnSo+WDCibY4Y
	Ck+YJJagGZxj6yTOtCsM04+/KJMKBg7WVVyzC7w2QJJTNScSStjOYikGQQW128xYEZhgj9sbF
X-Received: by 2002:a05:6102:2914:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7db8e1e0298mr2986388137.31.1797251772281;
        Mon, 14 Dec 2026 04:36:12 -0800 (PST)
X-Received: by 2002:a05:6102:2914:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7db8e1e0298mr2986370137.31.1797251771607;
        Mon, 14 Dec 2026 04:36:11 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518d3sm10763457f8f.8.2026.12.14.04.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:36:10 -0800 (PST)
Date: Mon, 14 Dec 2026 14:36:09 +0200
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
Subject: Re: [PATCH 04/14] arm64: dts: qcom: hawi: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <y4uaeaqmkue6omhhayqnfesdfuo6csvj77g2y6kdwhgwd4v3rk@ytctvctesxbj>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX3aVAXcd3IAaV
 yllMbvycTBMcXGpIXZeOKxxECr7hwFER6DdJERuHVd9h9SCdPjHPOTMiLwsvK0RZsYyU/yxJynV
 Rgc+rJp6MSTxxitCswKYehUzNfwNPy79cEWX4B0ac9O7k5Rop4sxbWODSAcqJk07A3XSu4zfjBc
 7WRMtmgQR/ibqWJonLJdsEtr9Gzm/skzbs390e7voh2ZwsEnla5dH2sfWHPAWV5z9hTQJijY/BC
 YOmL0dD0rGGN/P5w35FEayAStxKFwdz5DZE2VSlBWFuWezOeXndwolYicqDyzAfK91b2W5u15Fq
 122gAsFca6VnPv+JEFTGmK41hJ+C+0jE9JvI+ELjB9a3ih4c/UXJ2iak4tc4dUOuH+MwmIPw2MT
 h6ZhNqCRFw/GlkMT4nMqpTYu2W8qO25U6CyupOQpscaMoTuj4s3FSlJROtKazM97++OgCImwJki
 LDU+fcZ+IalbGCQEY+g==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fe2bd cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: 9kLHSYGmDGgjpAvTSBeLhvFZT6EigHG0
X-Proofpoint-ORIG-GUID: 9kLHSYGmDGgjpAvTSBeLhvFZT6EigHG0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXyhiLYdw9i27C
 olcY5zOykpZBqNnGbcZLmfbBXtcJW3JYeFiiPHLfbDQ9xkc9ZfYxXGfPcLrFUv9tK6vOq8Cippg
 oB8RrQhjrVpWf9J+zg0X2IYIVyHQJOs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:31, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
