Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038485;
	b=EpRMmTSD7tNhQv2SWK1Q4fqONCyP/4GtGWgHWk7wh710eqVH4eH/rnYvidW5h4+IeiJJ
	 JPejaq6DMBGgCkt+mk3JyikpOmCZh1rb4uOlJkFyHwAVgK4U9WS0cZ/t/sVQg8KoVqV8+
	 +rIIpJnCq6JKJnGfGJDWrzaPUgU3r3uChlvOM35klWlNAlaoiteIAsdyrXkvQCVsHtkya
	 u0jY0fT7KK7nOygWTzJpLOGd9d8DZ6nDBsvzksUiMbW5JIR9TbVdEftt12ohwGnckVJJb
	 51gNAwLEG6oIpQ9wAzLXhCNDaoQBm7tV10gqn60zuQxyTyvUdHmhPLd3TqRi7+EOTSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038485;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=;
	b=FC3/QZfX16x4cougKNMSbzezJTEA8xF/pQ3vx0ExdCvXrgcaPCskYxMBkIVRYsYuFlaI
	 TZYzVCMY+G0YEEkGJO+vKHZ/TD3y8XOb2Vlyoq51Tb/Oe1MTJXvqteDie9GF0o+SRyoJY
	 2oy57u9db3qC2S1vQSQ4INkPm/sGZ5IwUQ47qqK9BoZS63EX7rY65f9Mjhx1kJfQ56vP3
	 vfE/X0CSgxgbG257M/mS6jTSABqp6WXyyA0bRDyK3ci1rMjjoOgrkoLjxsZrAmHjFr3sX
	 5HnvzTgGSciO8UeiN4Wh6/Olm1kRLs09JDXZsGhnGu9gU5SIl5uQ5C6yzHx3VcraVzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hFu4Bfyd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vsjdzrtt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8395D606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8395D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hFu4Bfyd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vsjdzrtt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UxYQ2003998
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:34:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=; b=hFu4Bfyd6xOHg/Db
	zxfv7rdhPZeDo0OuJdhGeGg72QwNgsg4LlKNk0G1s4oNxi5pLVMj2Z7gW0CZ8Nbm
	TOEb5YGFp53ItosHgcVgD0fCYi1uJh5rwXNvC2tn14I+V7SAHWhq5pepzeukARWa
	OkJFt+0xwF9eBDyYNn98yMTYAZA0eNwn33N07uGAV9RC6RWTdy5yE12C+tZQCBbf
	yDruSaZ38SD6cbBJV5v3y9jgl2zRDXXb21lyn1H3HYKYyVarv69ePjfSDDYVPBiL
	nb9Fq6I4Jc/H4qZQq0nRkkBKb7YhMe61kHzow5dF/fp37blVNkWkG92R8fggV2uB
	HEX0/A==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477h4es-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:34:43 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5ee4ca14454so426094e0c.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796038483; x=1796643283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=;
        b=VsjdzrttNbYdoDr5oFAhB6+1og/1ox3NMb1cpPmrA9XdlG5mhW75AJG+3pDOA8LGgz
         fBbrMC8z81JZquAtvajD5QTAomnfbUb6URiQDWN/UalShrb96/X8W5o1PoTrrHPJzB7p
         jeqtByuaZxnBpcx1uontXbYKOAfum3JLyGue4PeJs+Dy5AxWKJ/bL/LDJR3muMnbgcjA
         eUjnGt/ZaqfTNUc0+tXeVpiuQjgzLuIBveCGXewaxgjJBhIwL+5svKdwx418YqKU9Ig1
         9Fgfo0MspB5wTw6rIvcV7dWuaua/EBN5tlGaCReyM/uP57NSHjg2v52ic8d6LSAQ6ZB+
         upvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038483; x=1796643283;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=;
        b=AQ1sRxiecF0v8gJI74ayFLV02dDzyzj4yttXr9+rqcSZANS+PcN36TrVKIhzE0L+tP
         +XfC5Axdk3njpGVvgftrOQnN3bWd3SpIl+HhpAKMKHO/ztTXtVasTaa5B2fS1OnGub5A
         eQ4Fq0h+JNwakYgPXNAvqB5KJsdvB5fUxXu2GLqickHuodPmCoFEPvm1ru8dad1MOelR
         FC9zrYemMR2flchIu36QPMuASnZz2tzZ6wN/kDuJrHLOg5+Kb6jN9Plnr/4O+Kr0i2DU
         DRR/GNIumTah1IXxswFjb7n9a8aJFcRfLw9AVxegB2Hbpd0uW733FzlL1WUMk1LvWrPg
         5WVg==
X-Forwarded-Encrypted: i=1; AL+hErGjlPo9K+pB61GHy4rT9Sgph2x866RpOaa7NeacxidK0AbR19bOZjAIEvYmq9fZO9Z59gDXPc4ue8p8CXE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uREurgu+njITK1Pzv1khsfdds9xCIZNCu/O3M8uok+jDOC7er
	LbWgoKaUXWWr/bXdMXxZ/YfjZu4XSZnjlbiOoiHKlETlA0D2QmBrBEkluFoWL8Mw6fCQ4nTvK6Z
	gPOZAoa6zmRUfwSBRDqCiiB80/RiUZm9A9eOfI3npxdPU9GfvsRhkAbWNcbe0s+Av3Xg=
X-Gm-Gg: AZFdTZeX08Rcd6qgWd2y4PxEAqs7lF36EPtZ57bkqIjRfFdzFXMfE7DOwc5aL6SWUjS
	uVG91Csjy0iGU4O/tGlCg5R20J37rlbDsnPAK4WtBwn5j9VtbkSSrvHPdbwTZ2Sh3h7+oBPLEcB
	XeonYAWqass88dMrmdMC4TotavyJYAdUQiedHLyI/oPlvfmFiK6bXbFPo9SGUZGyKPXhA526K/q
	XgdHCmlkOWJ9N6H1mVNXZ5FpUe+y2GgxyW7T+FN7nCy/UCwtS6jSUQRMyhEYCCOJNh7D8hpQc5L
	b0l5JZ3SvUGuIGrG6zSvb9zZVqJwi5sZbMP5gUGxAio6FnlrnGWlOvkgiXXlRiuwV0Jizt1Vmma
	w7Ejd/2gYwTFeCp3YVZX+452bo9JIQdG8BTBlZObTEojV8PbsvyZVghnsH3gh7Sv+W9cS7Dw=
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24137182e0c.3.1796038482882;
        Mon, 30 Nov 2026 03:34:42 -0800 (PST)
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24137145e0c.3.1796038482077;
        Mon, 30 Nov 2026 03:34:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1149387466b.19.2026.11.30.03.34.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:34:41 -0800 (PST)
Message-ID: <0dae7ebd-26a5-41d9-ad93-4c6c705e244f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:34:39 +0100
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
Subject: Re: [PATCH v4 2/3] arm64: dts: qcom: lemans: Add LeMans Draco EVK SoM
 platform
To: Gopikishan Thawre <gopikishan.thawre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com>
 <20261123-lemans-draco-final-changes-bringup-v4-2-dbfc15cd0883@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-lemans-draco-final-changes-bringup-v4-2-dbfc15cd0883@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: kd3ZiVXjSU2_FGQf1XmTTbqOkx-5K8sN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX9VDFMXBaO4H+
 xwkOrCk9E2QUv2e88syqCO79k0N1DXGYjS2PgeCqHnLz18DPcgT54ItB04/XTEWaWK3mSJjjh57
 EFaHkSPWOjaGKqULTdlS25Ahv+7W57A=
X-Proofpoint-GUID: kd3ZiVXjSU2_FGQf1XmTTbqOkx-5K8sN
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d5f53 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=euxRR8iBoOeD3wgwRVMA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX+ln1aBfSXfSR
 zvR3pzWn4F8kXntX5t5Qw20b/7uvbYWOWkdeR4af/NQNq5B9m5ceV9CtLqXauOGSrr9Zy59W05U
 DLMHuPg/NJyY1Txd4owLQlLx+bey4mF6PRpDi3Tdno/wUEGSKZBg+GLnyrUrxfMow0NYKb4BpO4
 5OU73kHghPsKI5Lj/cuONDsVCPcwipQ1irItWJlcS6n44vdae2O5BBDzRFXTkdLjWHMc5U0VPjg
 vXQBTbfZ2hBkvkM/SfLLuJ7Q2rb+Dat9bVTBMOQYru0FGJfTcJtrhAnQ2NJay/OHHODNybcECem
 HWKdT8pnExOxrodfh1RbYBDaNGnMQ/guw/h8Z+UORWHZd7PFGPNLT7n8kWSrUOZmz50gKqtsaJA
 FUojldk34Nd4zfHMakJHjBmhMiX4gq19KbgDFqrbfux0VVSKCqbMNosFj+gEBdAq1mJj1uKshZU
 Y+gvGhnTPCdIKWS4//Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300045

On 11/23/26 11:53 AM, Gopikishan Thawre wrote:
> Introduce the device tree for the SA8775P/QCS9100-based LeMans Draco
> EVK SoM. The LeMans Draco SoM is a compact compute module integrating
> the SA8775P SoC, three PMM8654AU PMICs, and essential connectivity,
> designed to mount on carrier boards.
> 
> The initial SoM device tree includes basic support for:

[...]

> +&usb_0_qmpphy {
> +	vdda-phy-supply = <&vreg_l1c>;
> +	vdda-pll-supply = <&vreg_l7a>;
> +
> +	status = "okay";
> +};
> +
> +&usb_1 {
> +	dr_mode = "host";
> +
> +	status = "okay";
> +};
> +
> +&usb_1_hsphy {
> +	vdda-pll-supply = <&vreg_l7a>;
> +	vdda18-supply = <&vreg_l6c>;
> +	vdda33-supply = <&vreg_l9a>;
> +
> +	status = "okay";
> +};
> +
> +&usb_1_qmpphy {
> +	vdda-phy-supply = <&vreg_l1c>;
> +	vdda-pll-supply = <&vreg_l7a>;

Sashiko points out the supplies are swapped

Konrad
