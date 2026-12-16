Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435733;
	b=jOcTjP4iONA1Ywr3dmFxM3Bp4l5nx5TPcYZZEj7/9M7RFw4Srp/i42FCoevw5uJRzT23
	 gK4JAJBzOshocCG2jMwpMLFXhavQBcb7qfFWy6gn/RJlRa3JLVyHbAmCy/WUVTblbOO55
	 nxF6Z1d383sp0X2emrd8U95wgtKeIAkRFySA2apdMxTqUHVqrXAfR7bpRDTbo713e7yL3
	 zW4a1woDlQQRcpW/PvjbEb8ckNgIg8s8TeIMtX59fa34Zaej56MRY7/apDlR7MCB9DOTH
	 XMZFGu1Avjm/nCmkdTLUHBMEZsI1HVVw5zMXoZO/bbmC/UB+25/iUmN5kKERbKBALDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R8jrYSv8rzhNTlBBIOa6S31H+cFtImeuPLyHuGYHNG0=;
	b=NcwZNFZsWBAM/naVfOHL+mAD6Il2bYhIuLBJ1sDef5FncfnwyOd0nXbyN7cGJ/D8Fi2P
	 rom9wZ6FrlVG0WuOkqjS5kxyU9mPZXYKMd4a6t4UBRz6EVuVvd7K4mEG337G4wKtbNIKs
	 uMlxG+/uC5NnpKu7kTqAzfjZ8Q3Xt5GujZRJG07IkCcrXpYnCCnh9AovaV6DwzbLcCArM
	 T3aVlD50pHc3aGgpO0VmG4h7/YgldQn6tSATKCIh9J7uZcd4K85cAPDN4u9pTCtS8u6f9
	 eMEesEXe2pYmN2tqQ6NEm8Du2ex3TWYUSK5hdJiMq8WBNZKW8NkdGwlZlNgcPjX6gBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnCzWGnE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LK8H7AKx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF69606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF69606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnCzWGnE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LK8H7AKx
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEZP3909880
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:42:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R8jrYSv8rzhNTlBBIOa6S31H+cFtImeuPLyHuGYHNG0=; b=cnCzWGnEmaNz4J1u
	DlCJAPymW3vaE3Fld+5mY4SbbHeiB6GDV0rWXGCcp1J3rNq0R2kRSZIyLRiIGFaR
	Je86QWlSnkvwV/36ckeD2z3OHtBZE4tGdUrfHkN/85FM2RrX1DFleOhQo/nIob57
	HUiuqOT7pofUeg7rr1DBeSMAVgfKqIhZxLZ2gxXmR4fe/SGpKQpP9w5SslSaYRZB
	YcKZG5w4AfvPs9+0rQp1c7AUR7LangW3lJj2a2zvLlI9i5KN8S/K8IQF2GSdVeQN
	9Sb9R3KOOlejTqdCgJgz590SQzneWNni3eNm+vAL8H9A5CQSz8TYwEwd0my+cIXn
	hwF4HA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh3e5q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:42:12 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a1887059f0so25643241.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435731; x=1798040531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R8jrYSv8rzhNTlBBIOa6S31H+cFtImeuPLyHuGYHNG0=;
        b=LK8H7AKx0fBLDTifmUkfo9o3ALoIAvEZBiYm2tWg2azqJUyOS5ZRhvi7sj31AdTtjP
         NJjPrjUadQZD3oJFB8eggBjiGfgsN1E5ccBxoYMWhfC6aInPP95BT5euvJoMG07iw2EM
         Il1j0pmhLD4XFEZd9ipb4BXCmuZ2fq0TyC24+lPv6RRJVHn+ch8tHXDy3BTP/iUcc2ky
         ExfIZ4k06abuJuMnNN65wGRC/SrAv+4q3c2B2Op1sV24LNdpdNB6Qe2/w3wVJjZ/2gfx
         HNrOUEBL7Yo7P8IJ51qF81gGJKX2tvX59gWnIT/EcKjJNHwg/LlBuB0S6ZxuHqUsXuv9
         G94Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435731; x=1798040531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R8jrYSv8rzhNTlBBIOa6S31H+cFtImeuPLyHuGYHNG0=;
        b=krN6UnVpizZE63hIWFWnbEv779gEp9Pwp7vkQ/JXhMHcTJ+A34iPTBZhcv31ZPiPZ+
         ghUCgsQrNO6qdvFWXYprYi2dEAAOl1mLemqgvv6zjTgTEnqBsx5tGFRy5RX2mY+d4q+2
         XeDEuQKudkvo/q+/quKtit+dNxVvho2X4edqkDT0DAeny/A5Na5NRcajbBOneH3HL8Qc
         cQCVZzbANvLGiUliwyWojOvINfY6stwM/1PPi9s08+UU7vQ1Oww8jeDiaw45KUvECynZ
         7d1Yg6c3Bj2zYQ/7RK9RPvg/DwNZsXIQHARQ3xx+yB93hmr2MJk/dSLfjqoVnMe9ZJYl
         V6VA==
X-Forwarded-Encrypted: i=1; AL+hErF0yyhoAEoz6LrS4/hQ2q17gxDm1/zicYU0T91tV4hOlvSt/olXyoxtuQaC+1uhYhTV1vvJ8tU4KgZzDck=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa6yeLWO2Jx3mzGWGcmu6i5qDXbpRXzf7HhTkz4yhhcClasJuw
	ky3feMP6OQKEawPibUhMyg/mrDMOqgnkT3+ob1AhMTqD9q/tihPsgAk5Kj3H3YyojjKXDZ5c66i
	gF6u3JC6vT5gIUlZpJSy9ukAXOZIsJtZlBKCfl3KKnjWV4nDzrVokN2j4CcenAG7WqkE=
X-Gm-Gg: AZFdTZewKiY2BbHjrp0WlhydBN7+Bun72NjGW0jyRKv/4r/BGwmojklfamuMX8qeJk/
	k+H/iYZVntbJ/WuJwwjAEhwx8rd2a/CZMywplUjd6OVtz7/OVu5J7KN/WcoUNhAL5iJfH6DTu9r
	xmZDtBNeDyoHqTQM1Nvn1obP2uXDYJkkkADtvMyG0mvfh/GMjvSMRGqgGk+Gl7/eJbM6XnYfvhP
	0RUEDatH8bmhH1C7DTkNAEx25bIz2UtQl084RmJwak4nDEgt7eNiRlCw2oaVLtSpv2oxTapfkFO
	0l0aJ3NGxpcOlUZG6yhuOyQCa4GJN6SZF17cTNaSKx1w+tqUwgc0aUms9O/glxUsFskdEMs/byr
	LixRLgXfvJDei3JTn4aoTOctdm7B/A3Gn4P21RxD8G8MzYD8bwbN9C3Z9mdcgqsKnZH01vEtpjD
	T9cjXbZw==
X-Received: by 2002:a05:6122:3408:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1ab2f7016mr2587233e0c.0.1797435731510;
        Wed, 16 Dec 2026 07:42:11 -0800 (PST)
X-Received: by 2002:a05:6122:3408:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1ab2f7016mr2587199e0c.0.1797435730996;
        Wed, 16 Dec 2026 07:42:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e9350dsm91363766b.27.2026.12.16.07.42.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:42:10 -0800 (PST)
Message-ID: <dd5347a0-8bfb-4a64-9cff-aaee32dfcb32@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:42:08 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add the ten-core Surface Laptop 7
To: Jizhou Tong <fqwqf@fqwqf.xyz>, andersson@kernel.org,
        konradybcio@kernel.org
Cc: daleyo@gmail.com, abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <010601a24f88001b-f0eb73dd-860d-4126-9f20-42ef26134a1f-000000@ap-northeast-1.amazonses.com>
 <010601a24f8e3e28-f3a76c20-7626-424a-a6c5-0cd96b017ae0-000000@ap-northeast-1.amazonses.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <010601a24f8e3e28-f3a76c20-7626-424a-a6c5-0cd96b017ae0-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ZLUqW_Ho0OWnjEt5epPQMyohOuF4hpmW
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b22b154 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=zfNuECduAAAA:8 a=wmJ3zZdCWMddB5jeRtkA:9
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=EUuLU4E-60pLtsqvbPQD:22
X-Proofpoint-ORIG-GUID: ZLUqW_Ho0OWnjEt5epPQMyohOuF4hpmW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX2CAXql5P94UX
 Ns01OOV08s4lMyCe4Nje6mdGaxt3A8hzsfdarQYBO+q3kr34vPWpAKQWAivT9b2hZ7ZRKP27oyd
 5UMe0AhNy3js61JVrUYEnrvrb+oE8Ds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXySU3xbjyp5VB
 0RO2fT9LSfA0Phx3VLS4yqhVIz978ewFZxRrfBxCy71JzIjrLIh1o3oz6QfwbE6ADDn0nflmekb
 ijEJlhzwU0ADCPxPfEMPKyppEzMczAmw+UvJaTddH5ML9kjB4nYbbJG+9IsF3FnR1VNP33E8/gU
 4o3uv2UPXx+z+eGTXBSonDIjvicf1/o/EIhOfo+RPC0HWXQS1q7X7QHwvlvpwmfccpqmSG5IZNb
 iQ6gQhQpLaMgWHyz8MGXt3ekjBKp35OxtojdwjLCLOkn7OwV21Q92CbrLRFasGsKPMoWRWlKmRa
 sT0VPxSJKae78PQGMbVl5xbjqAEJyFoJH6jd/g7QKSfsmQ4uI9QwjtaUykZziQPZauvfQ1o90nL
 MvxgQt2T+KLZlV4EWKPadGk5Eb752J54k+iwK2B2bNGm74/hhC4yLzvzQ8D2E+ONf/k/z5iYN0c
 FtHwYM7W+dXE2kxrCnQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160062

On 12/7/26 9:10 AM, Jizhou Tong wrote:
> The 13.8-inch Surface Laptop 7 ships with either an X Elite or an
> X Plus processor. On the X Plus unit the twelve-core tree causes
> PSCI CPU_ON to fail for MPIDRs 0x10300 and 0x20300. Linux leaves
> both CPUs present but offline.
> 
> Select the SoC description in the individual board files and share
> the Romulus wiring. Build a regular and an EL2 DTB for the Plus
> using the ten-core X1P64100 topology.
> 
> Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
> ---
> Tested on the 13.8-inch X Plus with the downstream Surface drivers
> and EL2 boot setup. All ten expected MPIDRs are online, and a Linux
> KVM guest ran userspace on both vCPUs. The regular and EL2 upstream
> DTBs build and pass the board schema check. Both Elite models produce
> byte-identical DTBs before and after these two patches.
> 
>  arch/arm64/boot/dts/qcom/Makefile                 |  2 ++
>  ...oft-romulus.dtsi => x1-microsoft-romulus.dtsi} |  1 -
>  .../dts/qcom/x1e80100-microsoft-romulus13.dts     |  3 ++-
>  .../dts/qcom/x1e80100-microsoft-romulus15.dts     |  3 ++-
>  .../dts/qcom/x1p64100-microsoft-romulus13.dts     | 15 +++++++++++++++

Please resubmit on top of the follow-up to

https://lore.kernel.org/linux-arm-msm/fa72530a-b0af-4a4a-8019-0b574910e312@oss.qualcomm.com/

once that gets submitted and merged

Konrad
