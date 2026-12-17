Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504405;
	b=XZIE/dZ5INFRpfQe/4Av8l6wdAXm0sbkKiHqA+VovOSYxdiXg+6a8yXspkVRawTwCocW
	 J82QQUvfzKMRZYEoMGnag5qXct63PL6avVxtXDlalLPWuquHVRxUVt0OJcV7somwOswsS
	 0I+4juY7sqBaJOaX261AJTqM48P9A/j0uhu8+KSrVXw4OiNGX50+H/CLv7RYWeBiprDPp
	 e7b/fPDzsEIw4h9LMPDLqoGMMqy1wvdaknfyKqRezIV0G9XggGlUdCxsL++SbNcYqFgkm
	 lArPztgn1bLgD5G3KNk3UeStKSibNV35LgdckRhM9FWlT+URGT3K6vAs3Ad0xu1Bn0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GrRJ9Q6YDUNdEDQ5LTM/ho81yJxM4+KiyBqJJNjMTug=;
	b=CHtWj2QbrYHnzWccNTU0igfFo3F83AtE9Sn8aouSA3/64nS2gIxk49WvtyNu1Y3efcvP
	 tfRhYMmORKnoIYVeFvPqhjz7L0cYER5t/rDYSdUvYW1hcKY5Ac7yBsrczcFyW1OuBTkYJ
	 8ATN676DDEPWnHkKWmO+fU9gPim/6oB7ZH9AXF2p9ZWD6AOxoC99vQ2R0SePwsiRUJAbn
	 o8KH0/OLjHK8n4KUQzsxzlo8qG+zxp+NlxK1W/Rt6Lzw1XCmpVZqC14dwLesSSGdQnTiY
	 MWKbbFtPVfl6C7Ga9EWibkcTc9n9ESsye2trcd2daQ1AYjcQdEfsesXEJQgkWh9uAeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="If/9RvMC";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bwZa5rfA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A719606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A719606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=If/9RvMC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bwZa5rfA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bqu71417987
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:46:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GrRJ9Q6YDUNdEDQ5LTM/ho81yJxM4+KiyBqJJNjMTug=; b=If/9RvMCUknUio+T
	ZGbY3g8dysSDryquzpklHOM57XqsnI7KOAKsBau++2pRoodduMix6Q6RSKLQzczh
	N5lccgrlsOLIWzY65P/X989E7OX48s3uQtrdPQrzVyS8Nfx3HCo3LLKcT81cojwf
	rVQP3eFCoDujQ7EmgmcMkD++mMpDsKqLuy8smlFKBbM1J0SlkHwxuEWOe6mCQLOC
	cx6xOzXAK5D14JDcvGVLW/4qLmHIMxQZEePDGGzz9jPOrr/44+bCfR6cnBuWp6z3
	mA3OFZ8aT5lJRefJgxMpkVQkkTgFa01qyf3Rb9LMoSNYySAWpi1FKO6MRLK8C+OQ
	pbw0cw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxs7mh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:46:44 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so1462261cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504404; x=1798109204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GrRJ9Q6YDUNdEDQ5LTM/ho81yJxM4+KiyBqJJNjMTug=;
        b=bwZa5rfAm/q8lHN5epm8+D9PGaAUwR0BoeLyFJJo8zup1WqGbz93GQPrJCuA72PsKq
         Fd7NHFMk5gMA10IB58rZv+hTGMlA5p5zhTwXLTq9gfQBH0UEX6RjyWIw7R4IFeiFLpFI
         4FX5UQyGQAIzN2raPuDcGrLRB8MDn+E6lIss6qKlp39AIdfMKv753I/wvbCm9vv24GcG
         VxdEI6OarYFEyoM6gDJUUh7a1x0WS4+w1zbWei3LGRipiT++bF9LdpWGewKy3jiXCmZe
         vg81WVr7wJhvogJv7Yz+dtu2BrgvN7M8HH6vZIwj8+fzrpvEgmHOsbcuVYSKsXOQbGbz
         5d1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504404; x=1798109204;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GrRJ9Q6YDUNdEDQ5LTM/ho81yJxM4+KiyBqJJNjMTug=;
        b=2z9ZR3hgruoOcOPGWVC2T5vhK3NTYeFQODO4GNs/mRXW86JYcugakvdGkXWDjfV2uv
         uXL3470JaozUZRsY9d3b34nd4EC/grZ5PCH4vNMG3uv0biIspQ7aGgnG6YO2I795wUTK
         F5LrEml66YmFaZTagOFjHeOKoBS8XlI3m92FYa9KH+mwRuWdFUBEdC52wXbXAtARcbqM
         ndOYPQCLhfOVPkcUXYzX+zhTxmAQW/095vbkU8NUogSz7fzdEa2PdqZFESdWdbxpF83g
         tzZVEiaGikXFnRvv274XOJvbsT7AnLpPs/3LNpx5gE82HmsJxAZ7A4H9rgU0WCLWkGhS
         eMEg==
X-Forwarded-Encrypted: i=1; AL+hErEpilFTKw1lolOiFTsICX7E0xjAEepQwC3voxeghdT6KNi9iZYl9F8qK5a0QDAveTnGCYWFhveIxho04N8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6GjJ9Yguw6poJU73Kk+gXK96oO9TminIHXwmYNZPz+Ndia88w
	ljVT8q/lkKylsGP0Ohj7IkeHoKw1jb0Tb10tDJfWnhQVBtWwBopwUl1QlKLcZPZEhZSjWRq1DqD
	dSjnzIO6w4GTv7iTTZbqPjtfXpT9QZJi+7h/nIHJq8ltMzjueLhiNSxPjO7q2wZR7dng=
X-Gm-Gg: AZFdTZeXz5OLj/btYX2Rvj+dV6G4DgPMyZwvOC9AcZgCOAl0N2R2M9YjSrXBFcsB0fh
	KkkQz+k58/Em8pHbxaEEFdpnQb115dDDi1W7v9nGyo1uMou7cbBhobnjSbyA/JRMyPdv3p24osC
	s+XjKJ8t5/9E0HxidKhw9ARryQHmbu53Ef1xRkmd901dEuFFfrGkjCiZOkbuKsW0zE4vRMqtvCh
	pHOHBe7RX6rQPTecdZvtEgOtNhqx+gA1aPi/ob7ZtL4QD886rj5WF/Qxdz+XECsPQ8mAPr1LzcA
	hF88IwV/MNW+uVSrRcfBfVbjxfj/UVdnOROF4MK4BTU3W+FPyBUuHKF4A+55alOWbwFvJjv0jMt
	5dJnCpH6doNcP6hwtqTjp/QKQxXixqmSYDlL8y81kuDZJVPlM/t7rxQiqVAZ8Gt/4t4yPQogi71
	xQc1xhlQ==
X-Received: by 2002:a05:622a:8685:b0:560:370d:1426 with SMTP id d75a77b69052e-560509f83e0mr22400611cf.3.1797504403545;
        Thu, 17 Dec 2026 02:46:43 -0800 (PST)
X-Received: by 2002:a05:622a:8685:b0:560:370d:1426 with SMTP id d75a77b69052e-560509f83e0mr22400431cf.3.1797504403158;
        Thu, 17 Dec 2026 02:46:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e69sm161834766b.75.2026.12.17.02.46.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:46:42 -0800 (PST)
Message-ID: <f92cbd91-1da2-4e6a-8339-3bff01b54ccd@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:46:40 +0100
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
Subject: Re: [PATCH v4 07/10] arm64: dts: qcom: purwa: Add camss node
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23bd94 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=tRKOQ3az7AahWm5HW2gA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: JZJJrubwMHMBTTvXKZXHf63UEVwORtTj
X-Proofpoint-GUID: JZJJrubwMHMBTTvXKZXHf63UEVwORtTj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX88WU1jz5tBml
 EsKYZd49+ttSEAQvPcGQAgMPeBdGjBJlOikxrC5sht0OZ9/Nnfybgqa6yvMzJ8xGaBiN6Zp+aRA
 FjaTeK/S3qj0YfgydrkdbAULiIhSReoBUoSYmsYzlVqYWiiU/jtokqbFEVU47yHUaikEJRJZL+S
 AJIiUGJzxWPqQ5GLOMmnBUI+CLffuhdEjwnRafT9wGivqbdKUgYYz7lUZIeiXzYQK2TtwBDWYbw
 NuBiX/shK35tL/lx3p1mqnDQWLbRT7vTQBFy9FQdbQWfwUZaz86xp3U7LmYZpviyZ2WbO4vi6IA
 34iAWaV1PqU7Ag6JjS8ABltH1KR3o5fUA9rA3iOZHoTX7uf1qrbmqcECDl+STlDuyusQlJ7kevo
 Ii9eOgRk1yJtl14jv26rFA2MkxxrMfagm150rvn2ohu1ZWfeXjkQdb64ozfED5Ubs296/cyI35Y
 +mAJbOzFKYjdOJaq4kQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX3aRjIfpgrVh2
 n2UBi6C00SMsOktZcOIUWSclxR/YagMUoAYIX1N7tgU4qlNE66Xp/usH+4Iib0adKP+1gb1SgmP
 2Qyv+IGduomPIAtt+fF1bBt/8mCyiOo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> Add node for the X1P42100 camera subsystem.
> 
> The X1P42100 CAMSS is a cut-down variant of the X1E80100 (Hamoa)
> CAMSS. Compared to X1E80100 it has:
> - 2 x CSIPHY (CSIPHY0 and CSIPHY4) instead of 4
> - 1 x IFE instead of 2
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/purwa.dtsi | 103 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 103 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/purwa.dtsi b/arch/arm64/boot/dts/qcom/purwa.dtsi
> index 4348dd3d1dc5909ed16fc8963c2ecdf90f9f05a3..1f37512cef5cef0b1dd94350a42a11481e40cc89 100644
> --- a/arch/arm64/boot/dts/qcom/purwa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/purwa.dtsi
> @@ -9,6 +9,9 @@
>  #include <dt-bindings/clock/qcom,x1p42100-videocc.h>
>  
>  /delete-node/ &bwmon_cluster0;
> +/delete-node/ &camss_csiphy1_in_port;
> +/delete-node/ &camss_csiphy2_in_port;
> +/delete-node/ &camss_csiphy4_in_port;

Deletes are recursive, this is unnecessary

[...]

Konrad
