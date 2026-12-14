Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244883;
	b=HQVDaNuTQVn5LFd95DSjxjvucnCEmm9dNctsBMyJvvWh/JBMzqyrDtN/HzD/Ylhr7VFJ
	 UwWslnHFJpnjKbC9kqlPJs5BoOAcRsKxSVj9Ei5znX/71S2btzLmXgmqNRM/4abCd387p
	 f91s5bGLMnWiiO1rOXagLXThPo2S9oOuviREStkMlIRbIZP65CD4sQZuWk0iUeP8WxzgP
	 gOU5yr/372SEA4izqSQXiH/hroIXe8Q9Ud5ippR6Zf/sqrwjOHT8rA7+7wfX8+OIcze1P
	 WXZzZD5z2bUcR8y28/st51DEB4Q9ZhDCrJv4scxBoYXkVmynhccJUqMTAIPYqdlk49w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cxyVlb9wZLmjmCUaQ8oGPn5OaI+5nFO6gfCpc7kiOoo=;
	b=g4eKdTd+Gt2hx8nkaS5FU+It3GhVd2vGeZN6Xz39rzc2k7l2yImA1ROZJkxvw9BzvzRj
	 Zg1cB2Dj1Yrc0XuJF7hZRRfvTiYQpg4/LzxMC/2c+JEDFZAHCvQSdy4J9eIbPXKtd+ZLi
	 4S0eSrMw6i53iVWyI1y9YZECU1P+ni9kQtzd9F4I5WEieNC8MYxSiEipGMcnnAyz3jmQU
	 5yRLkCWCOYRrmXFEP3M7DkQDuwOZRuuLfalpnnzy0ac4bnlUR44pXs7iNXDgUWrQMy45v
	 TvA/fpT+emuMMgqEgTzvYS7lVwWuWGeSwuYC9zFGo8KAbKAJVVS7GPxFGzPreeADe8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmQkPDuT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3aPPbW2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A112606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A112606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmQkPDuT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3aPPbW2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAeJR6546271
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:41:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cxyVlb9wZLmjmCUaQ8oGPn5OaI+5nFO6gfCpc7kiOoo=; b=FmQkPDuT8MU5Qm3j
	zye8QsWw1v+YVFKg3aobueXGlyGqoSJUriZwWTR9JMGDbDHkKeNVx5uNe4Jqz3mf
	Ue2UEq4ts2E31FxxP6GejMRC+QpH2P0LZN0RcbaBTCOkK9Voz0CXYIZwQeOf6vv7
	uCq/22GmoxwAKCJ36a+otSYt3ZOla+wsjApjGT6BOrI1PsHYC0XgoJr6fzMVszz/
	oab0VnWzoUcAxJSh03igCwC+U8f+WfrChtokaPCpJ9p1edGXJ7qBic4QM9InO0gR
	IJkZo4mtlHA6lWl78uwUX/+0B0V+FLsKSgXmwi161DZu9ogvrzkEyne4zKjA9uNW
	pI09FQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vshsjp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:41:21 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ea8072fc6so8048261cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797244880; x=1797849680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cxyVlb9wZLmjmCUaQ8oGPn5OaI+5nFO6gfCpc7kiOoo=;
        b=V3aPPbW2I30Hq8Ov1taBSqb7CaxZhLwSwkEgdSY+/b9Y7nJUcOQYPmW7Mwn0COXGT5
         EfsAsovqpdls5OVj2gPxpZlycwqNQ2SsyJotV9WbfXkiFdRfSudRGFoYnCMzGyNqAg8Z
         Hmx7US002AGjoLHC0EmnUSxMoOudX6Dg5PAMmPRZIm2CM6CufFMZrYKqy/UMkiukVU7H
         BsDb/hKbYEJgwQGW1kMYEf0oXpOrXrYduRdiSv0ywGHVV9XmDkRpyFn7Km7DQ+Fw6vMF
         KrGZcHDyR/cJrf3h1rVjkAwWNHAEt1sfKsC5gFNZVf7fFq+yxuOj767cfQp9HhxyGcBr
         00dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244880; x=1797849680;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cxyVlb9wZLmjmCUaQ8oGPn5OaI+5nFO6gfCpc7kiOoo=;
        b=SFRqTdExGQsdRr09jVrfUzDVxt4nusWbm8wPwOOFsShDo7PyA3Rib5rWqT5jsymtaP
         tC/G5L/OKdzVzQtj317eoqbIEe7QGYnWvR+QV89FJ8jtqaJ7LU9TR/nPGc7EwpUSqHD4
         yO2SnN3Npju0PF6U/ZM5xcbRrciCeL9p781bl8Cwhh/5NpdRHeTdnGBSBKQWmxc2RVsD
         poDmKC9xVmwMdd5470khfJUv4VLuoOBiTz1HHNDYLNiAkZSacWPkKPF4oxAaHW2h9Q+a
         sFU06xdIC8HH842MUho4YJkhgY/Dg93qw+PjOsVb95xmkedL+Ts63/JlCHFxNe6VShZm
         eOVQ==
X-Forwarded-Encrypted: i=1; AL+hErHzhsl1rqC8ONU67fmGQgC6dD8MBmYnQq/xCpcYB5Pm2ASlIuJSgZXgfURGZFcxC+tZA+yMzpq80hiDx90=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ej2oNY7Gs9WxPrDLi7HU/SyqCBo3QE/8opB6/O5K+kYcTDzED
	4BWGyZFUupwjuWNePfdnUw0OY4EXKhDzHSE84cIEGgacCVbA/uRMnRBMlBAIiKtWALqzO4hmGmv
	BeE2EWR4YbiMcr8tChIgoCXXS34uhFYBQ1DpRFRgkwyxw4cL4JVi4QXngt6rsvGLF3f0=
X-Gm-Gg: AZFdTZctQK7rwgr+jKSZuNKiRQQYMmXMlyAjKRkFcjFlUtISjrQK42J0zjicc710LCU
	ITHMBcpKCEEFA1j67mIMQ/GQjXdeo6x9dCzdRqXENYz0M27DmxNcasdx73Vr+Ou5ovSAy6nRtCQ
	5x/4RDsbWg22UBxTOWGtwoq4BJt3aMDxRuEE2JMRAiBhua6Th/8GU/I8OcCYazHIOlVn91IAJxD
	ASRPQ3P75D2rgevV0z3RkLzYIMHkPThScRQTf2mABK+PhI/MJiPjmHlnH4+Y41hAAcVI3jce1tt
	28b6gaD+QK4zmcNMX0K8v7ZtuPGkquPnNEYKB55oiUA2nrp8mbfFIYnyxwqOTUUUszBCnCJ3VQm
	9hlFSPLjGA3+Wdq1vcW6BMtuTdAvQ7YXW3fZe5YESsRtHMyRbhnIw67uoCsuFREv6H/+uX3Q=
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr63395791cf.1.1797244880309;
        Mon, 14 Dec 2026 02:41:20 -0800 (PST)
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr63395571cf.1.1797244879956;
        Mon, 14 Dec 2026 02:41:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b68c3sm160704066b.55.2026.12.14.02.41.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:41:19 -0800 (PST)
Message-ID: <a79bd2cd-3337-4e84-8c94-215bd46ac8ae@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:41:16 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: Add dmic45 support to rb3gen2 vision
 mezzanine overlay
To: Kumar Anurag <kumar.singh@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        quic_mohanull@quicinc.com, quic_hbandi@quicinc.com
References: <20261027115115.1822423-1-kumar.singh@oss.qualcomm.com>
 <20261112090231.134176-1-kumar.singh@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112090231.134176-1-kumar.singh@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX/cW6PUG7J6gM
 fmfxxN4EI8bHUlwJQrRd+9IPc92PN0OiGXJxlssE19M6kK7EriDUAl1Yk7PP6U6Ii4DepPlH54f
 1uq+QRhOilbgF45UMLbvrinzrGRHstY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX3CxahFu4ssP/
 mJ8ut1eMe16S53oxI8O18qAXOkfBgF/hrDYu6YIejLRq4TbIORwcYF3CGr3YvtAu6uXj6ebtFuu
 Xh1K/bmHc0DffMDomllWKpBmSOm8srOfY25vk1y1AMhUw9/s59XEQaHZQYWMm8m6mTqATaJ1itS
 Q828lq+TlhR8FXZj7OsswBs8TbV9iTcQnrNWvsFmTyC/Yo1/Ib2UzM4SGUFACIC4GqKajcNTP3H
 l03BIGrKIgIiPWnMZlZUFwNeYWZULB8kCzfn4V5EvLOOYrmENiwuA5NlLvof5D9GZwkgvPOGM3f
 gcWnOEGKx/FGpcQnukXBQhyyqBwE0/Czl6omFLO1QHkctnkm8cI92Kc1aK7uYkOFS/9tQBhvX3S
 8DJbMwk/m4SVasLLhmhRNPqUr4t6hXcFeOsOCtNYlr8EjofdeN/pqTbdH60hcVJeTwRnkw3abzD
 XpknZZvEln+W5/fgtCQ==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fc7d1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=qobCt1Wc9_zrrJ1eL-0A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: yf0PP_QD4YUVjVSU1U4ipwHTUIrnupIA
X-Proofpoint-GUID: yf0PP_QD4YUVjVSU1U4ipwHTUIrnupIA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042

On 11/12/26 10:02 AM, Kumar Anurag wrote:
> Add pinctrl states and VA macro routing for two additional digital
> microphones (DMIC4/DMIC5) that are present on the vision mezzanine
> add-on board, mirroring the dmic01/dmic23 pattern already used for
> the on-board microphones.
> 
> Signed-off-by: Kumar Anurag <kumar.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
