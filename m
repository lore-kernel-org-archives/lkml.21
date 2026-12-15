Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320722;
	b=fCyIM3hYiXDmx49zRWYV2c7o9H9ZgGKgbPK0j15gH1Izv+VgB+6E1da4xa2DI2Lr00TU
	 xC1NO6sbiLkqFRMtQiurUIbXx5RwjqGCyje5deZumgofz4eL51BtN9D/4a/5TrdqEXxrG
	 ynojkM1vNSXrPiN6vGtegaJpsznMu9/NQP/Sp6aqEQWXbjZZcDHVgVga00DHiigDLVgJA
	 Hh2zXcyxdedDCzgJ0HL3qS5hCFfdj/sx79AybsfAXYbNk1AYrHUeslQFuCtFRi1CS8MLb
	 9DD+MHtkFNcx9b45xDLS46YrCt7olFJFq7t6iLyyq6AlEanw3FJns2XVJLgs8g4TMBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320722;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PooSCbw3z76MXRKks3ckiCw62+LQXm8oXijqkkiFl0I=;
	b=Ue8okRZB1nRwXRH0EMFwhDBhSuV6DAu8QtGx7BthIjdUhCBYx2nfA7TOSPXk2d/UJkLq
	 +d821cAl6zIQNAzS2d/SEneXPz11TF40puFBJUC83r6n8K5m/SVq2ppmJl3Cv4n389QrK
	 3mrAVqiMX3v7mOwqtjUaVN0cwJ38nNO0xWZFvZY+tna0OpPVag+QWR0XTRZQ5G/7kDQMn
	 W2L3TEPWVez7KNMi3+z/332uWl6qa+p0LWIS35eNI60dhmzZtCRpHmPmd8456YB8qkpMa
	 OUJ64yzrwr0fQu7Px3uLrf7rcpYW2fPZZQiwYv2aC6bu0a3WcP984zQibFEGJ1nb1jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kyq3c9Bd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VOa+9SiO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799FD606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799FD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kyq3c9Bd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VOa+9SiO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GJ3H3215594
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:45:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PooSCbw3z76MXRKks3ckiCw62+LQXm8oXijqkkiFl0I=; b=Kyq3c9BdMdXBKA2P
	0yu1FzY3beQD2cPBaUczNoIILRZmQ21nkE4ALGB1H2DD01D/8ZU+I3ABxSr6wF1U
	9lBC0LcmCA7BoEAyGggsM+PkHO9/0N+aNV6EE8xDAAHntR0bj6il0uiun31pXt9s
	hw0gLEmYFOCeRMggk4KaBbdnnTTp3e6apTf9R4A6yy3ntgKKbgj3hATRHm/XfR9u
	YfrI6pwc75jF1JulpO5ih4cvnPKHcOAr2GnTmsEWClM9NAAPCHmnGGbWYE6dMwsA
	e7wUJfearTXt6HKTlc9G5IKOd/6xa4xxjDEtvcNWkFupjx/GMJ+WYKhdjhZwgbqX
	6Zi4OA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gsyqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:45:20 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e4825e0729so605610b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320720; x=1797925520; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PooSCbw3z76MXRKks3ckiCw62+LQXm8oXijqkkiFl0I=;
        b=VOa+9SiOMpjhpnC68nki6xpyC/lUDytCOKcJbBS2YMZr1NYOyNJzxBX963GTFEG68v
         2ADKhjmiHPwKJr7Mx6XRFjdCnKA1tcbd3fY92KnEy7bAnSVO87LJ9ZYTuNb/WcLKmBI+
         3HU4TTTnC9SHe+8y/ghuLCAR2znTe8yb0KJVA1Ywnse0dN2ghk3krT7G8QHy7TeeGV01
         M00cjBjyAYojDC6NGqDEaWyzsg1FwdqHI4F75BpFDP0xAIqibnR3q0Ls/f4/5VPfMKSk
         /tA3pANpJ1eTEklLG0KvA1yYbfoL04hltJ3Ojd9ldtcUYyuE9PoHfGsZfgALMOYJNwaF
         1BFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320720; x=1797925520;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PooSCbw3z76MXRKks3ckiCw62+LQXm8oXijqkkiFl0I=;
        b=apANtF4zmhn8SuVLdsLeb8Qs8XGPuCxzaoiCpajv26rzsBC9qAVsI88XOXLMWbQRIC
         um3iRDIAf5g5RvWUu8mlsP8X8burSIMymY3D7Bxyb9v0ysMjHsyDKzVnX2xJGzzgjEpH
         RfX9QatMvAjVHvxVB9KZ3xICl/87C9kf6cMlIRwEYYf9GvJYasbgtLMvOzNP5N0qJ2Ir
         5wgc7cCWKtJpe9H/eFWwDGaid0qXwrGhwBCl0+UdW4fn9oBKmsyGHp4fRxGhpGjbyg+I
         XQUtbRwYYd4kfrIyukUw/VDYz4p4xus16zfIw8pOHPQ9QuxoswJhmwgQmbd01rHr2+FE
         +zFQ==
X-Forwarded-Encrypted: i=1; AL+hErGAw2AbfYq1QgfkL0rRjEw+drr6tzqRiFX4iHG0e0KcZS67VscROQBpQtUO4lNkOdTIm7pv5wDWlPobPcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKp58MbXp03PAfx/b9GKvfxor1i9w5nu0C+FBVg1Z4hQdh11Rc
	LCy+/KfLF0FpNtAy4DRI25k/KzHFl73PMgKYL0JCwWnCbIXUrOrzWMQMRkUTt0gpkbLjKSUKAYo
	WWvRuz4s67F53yrjXinwS6jYF8JdkoY+KO9gfky7dub4VMRf5nlcWiVkldL3EGmq1e4dZqgEsXu
	M=
X-Gm-Gg: AZFdTZcHT5J1W0vNBtezMngR5No7RymTTWR0VmHh2BF++LjaXLEXojov9R94DxD6h1G
	eopewWoxiHjImDK5uX0yjb+sQHrrRxR4QYzE8viUrujmTIlJMF2BTzDRgyYyKycHIvUz/h/nCHu
	AlwEu3dEZGq23Hidd2W/4YD8cgzwdBvocsJEcUbmV0mDeo50i1xHseaLPpf4QGuJCLUFy0W+gKr
	Kx5usM08Z+cVqLk81O7wMvk7KZgIYMqZmiMKyI0sQeFXmUPd3miN70W5d3g8tRABUV3iPvGVmcN
	6Y+Vz8jPuUsKgfsw37f+f76U0ueJFsPlcjUjz4GwjIBcv/+YfYtboGCS4/ToWFrWiBRLVA9wr9Q
	iwuoGSgA+QKwYhgLY8N1dWRDTdHogdfr/uR+1GZ6AAlygTv4V+TBCzOtlPF9V/ACqjjTo8LVzue
	Jf6+JLAmA9YrbD
X-Received: by 2002:a05:6a00:4198:b0:8e0:6731:e683 with SMTP id d2e1a72fcca58-8ef4f7e467amr1220947b3a.45.1797320720089;
        Mon, 14 Dec 2026 23:45:20 -0800 (PST)
X-Received: by 2002:a05:6a00:4198:b0:8e0:6731:e683 with SMTP id d2e1a72fcca58-8ef4f7e467amr1220921b3a.45.1797320719453;
        Mon, 14 Dec 2026 23:45:19 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1aede0sm1102775b3a.35.2026.12.14.23.45.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:45:19 -0800 (PST)
Message-ID: <4685a501-ff54-412a-b37a-a2c75ae3a5a4@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:15:15 +0530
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
Subject: Re: [PATCH 06/14] arm64: dts: qcom: kodiak: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXyko75tJbMImb
 4TVbCKlH5udXiPtSBmH3x/UuUPMRhOgWS7sNw0+jlXy8vbkVA9lLVzJ3IzJiYOKhbESEajYanth
 ENkX9FT3SnGCSRL4yvU/J1+NIfAxXPw=
X-Proofpoint-ORIG-GUID: cDYqmF5by56imOxvfHBL8Y9chQl9exEK
X-Proofpoint-GUID: cDYqmF5by56imOxvfHBL8Y9chQl9exEK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX0xvr6GdGlVuV
 /2Lgl+rEOie6yL3JtybPFBpPOyYQp/Bh+Wi0xnjOoC0u+B3+lYVcaizrLQ1LfPHU+mYWWMzun8q
 +rsfrse9f/APl3aMw8+KN0UuuyNOL5M6BVECw2TW367xyEonhZ98crKr0AzG4BtSpdqufg2BeRg
 la398NLy5uoV1JGlWtrE/gNqtYO2f0FpJs80GAd2yRHCGxnNPuudSdaRWg1bd1Ql4Bea14LDHL6
 RxGqsYUlV/TmIrNIfi2QssM2TeB2Ou74WkJBb1kse/z6PQzj3ut6Wan5O1d2ZBJqiJE6PssvHd0
 o4hlqNopvVKhaADTJEvFruSQsJy9YJ+ZpqYrR9VDPZfR+M6c+pmEV3o5iKMPEbSGMFgE7M46rpB
 CNsEmzWp3splm6y/kD5wfP27xlCJdkBH3T5/oztesiEdUdiH/kEkJavEheEWZTP8iVyPyFxQ7m/
 NJ4vVBw6diLtLuQ1lFg==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20f010 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: df62402e5ff9 ("arm64: dts: qcom: sc7280: Add CDSP node")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
