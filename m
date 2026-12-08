Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706920;
	b=UvXYnid1eKUwT+9HNe0Lc1PB8zwQxz6JkIHLFOAHvS5rlbCfvYj0UDb7p5VtfKmR8uby
	 olPt8WtwRDOSxGStne9CxeN586jjtq8GmAJ4Ih38dUt9NmP1GHrJIJl7DCtzogGGYDPwN
	 8UO3KvMs9Qi9SAIyYHIVP73k3Vzdy9PYg8F+Sr6C6XcnT6i3fNzmu1d6hJ7cRFhFv3SFm
	 LNifgkVfrsq8IggamFOmdraYpVoV3s1cP16dg/f5Eb7o/e+36+G0RrtXnr85YY4UxP9HR
	 QZkAbLpFysk+cWu6XcYpl0L8mwhRVe2NQGbJLQBlLVtked9zTiKDRgJV4Fj4o8R1a1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gqhgCD7gxuBHqCo9YXVOLj5g6KKFLiBFW2ljVWO8ptE=;
	b=VrUxXf1AQN7MXtQVoQXtc9UjyKwKxYZFj3W6eR/XiomVfuEr04WDDjV9AcVLef+37TvH
	 dZSPenUiGDIrvmI7m6wG8a+8MENkZxeH3dmvc+/y51bUxm9E1ccKluMoGku7r/eY7m20M
	 HpCOIEIMJ0zgbTQdvKO0RLghcutv0B0eUiKxLfX0FIUEs8U8mxhx6g5DUaqvBVBF1tZSm
	 5KXviIFtZA7V/2km4w8oNlLwGL0XzyReQDSDRR3oDa07F7fHMElRoew0wVgYslh00TY6N
	 u0oD2GFmGksqyRfNwvkE3lf/OqP1TQs/IYNKRgtscBljw4QUHJdkCNKbh0iyOgGrrig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pO8d7jSR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnfOGBDn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C40606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C40606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pO8d7jSR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnfOGBDn
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDNfK1299562
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 05:15:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gqhgCD7gxuBHqCo9YXVOLj5g6KKFLiBFW2ljVWO8ptE=; b=pO8d7jSRHAqaQ6ij
	uKtavI+IEC1CbsOD3ccvqDFUaWgOPt8JKm9nt6J5ivxrWp//KlrNVGZj2UST5mvp
	HVQfNM+tPIkMXJz+cHL7h77ctNL+An8dphoDvO2iAV1Dn1VvpCdA2jVgtzXTRl5j
	wwqWweIGASjIv40vjh+/k5TdeKjlPxefMiD9snTDbcw9y9bYtPo5rZRPfOZZCWAV
	aXFCr1CXXHJYQJpY0OZyA5Zj3lSSerYjYaTjjgZm9dM+zGuiY6PDld0rikFsbtCJ
	vVI6rHKiZvrQcaMkWLBwmkGZfKLL9Q3Aep7yb5vxs1L0nPXgPc69eA/gtbwdMQUW
	MXoy+g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewc5yp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:15:18 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so6019010a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 21:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796706918; x=1797311718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gqhgCD7gxuBHqCo9YXVOLj5g6KKFLiBFW2ljVWO8ptE=;
        b=gnfOGBDnu6VGIJZN+qPMsCA+OTfkd245gYxv7+p2QXxQdvhph8av7OxHtn/VBOoRVc
         H1XgBGn7ydyBMz0RTBp3ql3TsAUiVSC75yJCPS01BIyVtWUGaaqhHRduLLkxG1/qqQTm
         xiZvd1L6JZfn18Cyq5qVsnB0HkRvEn5JgpYa/A79aSV+DcXlpCTAtLhIkrbzAvpXv//B
         5E+L/t+W7nX8S5am0kyMRyKFjFnasJ38/x1EzBWVqb4GmRQBjFw4jMHizvtsSem1KxfO
         +kQG3wAUaDAbkBH0WdzDpprWNmkRgmEMKOzJTiIh0fCMd2aAYy5hRJmX8b0CGWUG8MCf
         +hZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706918; x=1797311718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqhgCD7gxuBHqCo9YXVOLj5g6KKFLiBFW2ljVWO8ptE=;
        b=Vi0GPkH7oxMM8Yp7iXNb6p9zW/WiA4pbfOTYr0t1XK5xkFiuXdJ7hbZDWinxuFj/3Y
         SPLUkZ3x2MGpIc2TEiVz/ox4U/TiwzJM1xzsMrhTT4Okb2V6AtcJYFir4ZkyjemD3FMY
         UdR2i2hZHbMBezxbthUrMXNb+DWrczEtMzLIAx33Y0YBvYc9xh6jbQW5jI5E6sh2Xe3O
         W4zKrSwol/1udpw56JEg5MB+ZPGiJ8bnKIe/oKfgryq0bFOxpgnQoTIUDD4Qg3aNbrF5
         ZHTxAdXCVPVt2brGAf6K8cdtrJrOlXp/GbNc+IyD+IvkBgDIKafeUchRFTPvxLSXaheZ
         JPmQ==
X-Forwarded-Encrypted: i=1; AL+hErFEfCpnTHJG0GizEWDPMrESGZUhkorXu9+BPgLpj8g4mWLY24lhYAZav8qsFsdGgAlgMVzbQyOu5vsoi7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzwF1/f9t9JxXZhrru1pEwYUyzU+xbmVviLrFSdNFNe2RW7yTc
	CrCwt4MNOxQX6fs7gLgVBuheBXUqypRWUi+kUMJmboB0Qqt+pHU7v9u6dNmIFtoaPPrJ3CIvNPz
	FTTBa5Exvyf6gDxga2MuYU0qePS2+WSVYe6Bjaq7m16wSExCaiPsYfhrrkzNoCrKf9ro=
X-Gm-Gg: AZFdTZf6/s8Gm6v4+wo7O/sY/qjfTVtwsU9DdCYswLS2xyz+L8lhiFkWoc0Pophyv73
	Qi+/UFvlhhBc4HBUu3VnBdKuJyU+LzhlxX3XxcO2108IhnvStwUhugJUuStHq3osvOJvU/Hp0K3
	TQSIm8YDrJmDSe7E434hiDwd2HJn3nDWH3RGh16kU4HaUlW2NdHhngawkRA1XWuKsZ+GYPl/MNq
	A1Pmw5A5hTF8qGZx9ID8uSvPsvDeSSoxmWRYewdgxs1hFJ4NndmPsApYNi8hVYqqZOLCvzQxBe8
	fpP7GM3yoXV8DKlMfMKcEb35SRCQta+E38INAaZh/fHGoFo2FLXQwReU4imkwBEcXyh3ZjenOET
	xkiZp8nD/YofA74KpGOmyrRVTF4e7vEyl+XHpoxTjOh6S6qUSMlrLqrDE5Hlsf9I+b6MPsx2R8m
	9jIVDjVg==
X-Received: by 2002:a17:90b:4990:b0:3b0:b03b:699f with SMTP id 98e67ed59e1d1-3b5e053af5cmr12061687a91.1.1796706917649;
        Mon, 07 Dec 2026 21:15:17 -0800 (PST)
X-Received: by 2002:a17:90b:4990:b0:3b0:b03b:699f with SMTP id 98e67ed59e1d1-3b5e053af5cmr12061665a91.1.1796706917168;
        Mon, 07 Dec 2026 21:15:17 -0800 (PST)
Received: from [172.20.12.82] ([12.228.221.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7e66sm2163655a91.11.2026.12.07.21.15.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:15:16 -0800 (PST)
Message-ID: <442a3e1f-b651-469c-b6b0-a57fc71249cf@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 21:15:08 -0800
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
Subject: Re: [PATCH v1 0/2] Add initial Maili SoC support
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yijie Yang <yijie.yang@oss.qualcomm.com>
References: <20260819054203.61385-1-prasad.kumpatla@oss.qualcomm.com>
Content-Language: en-US
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
In-Reply-To: <20260819054203.61385-1-prasad.kumpatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX+anZP3ym14zH
 LKAwAizvlHpGKNvP+dOJVbWxmOZwUCIIHoprfBCUMB+D6OjoXBox2ybM7j54KQOK1eup0fPtt8N
 8j10iZENusecfWQTr2M/jj31811aUZLOItEs1GVlLH1oEVwKkwQaaqTcp+CUerftox1exJbKYEH
 6jSoK/b8M8wzpKhylauGt29lAsfosBSTtqO1x6c+JuQde08QxcVwz0lQL+8Nl1gNNuZYTosftig
 XbQlRSLuueqMGhUOBiYygx/4k3F7FwZLFSEiY3iy8vkGuSgWGsjAd/G14xJHuapwWzNWAHWjlAo
 gI0C6fubWytioCJCwVglP/5nkRNhNl/aAAYDpnufoDzl85mmwd95bVh3q10pOggRK6XsNkEuWxj
 CTRaVMYyT1sGBvE9ZWA7u+2HpxcybAplm5jd6ZGm9IAhIdA1uXnZa64LT0+ZG0cDi18/lunAQnk
 JY/jbX/M9qrCnjDn31g==
X-Proofpoint-ORIG-GUID: PfIpgSZAaN0n4EZc7kSJAoeFWYOg3Vqd
X-Proofpoint-GUID: PfIpgSZAaN0n4EZc7kSJAoeFWYOg3Vqd
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b179266 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=5lcXmBE+XRzl3x2Tzj9zCA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=N1ZEImUcKIJEgNbPYRYA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX8A9tRFkdhNzo
 tro5GEtuR71RsDGBJqp0WbLPG+Clt3p5PpRBEjmUkgkmPfTvuKwC/lmYmv5dTmy4dmK644PIQiY
 PzGNukef0TJYFHF8qWtE19iNjiDeR7c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080020


On 8/19/2026 11:12 AM, Prasad Kumpatla wrote:
> This series introduces the Maili SoC compatible string in the DT
> bindings and adds the corresponding pd-mapper support required for the
> platform.
>
> Prasad Kumpatla (1):
>    soc: qcom: pd-mapper: Add support for Maili SoC
>
> Yijie Yang (1):
>    dt-bindings: arm: qcom: Add Maili SoC compatible


Hi,

The dependent Maili DT bindings have now been merged, and this series applies cleanly on top of linux-next.
Could you please consider picking up this series, or let me know if a resend is needed?

Thanks,
Prasad

>
>   Documentation/devicetree/bindings/arm/qcom.yaml | 3 +++
>   drivers/soc/qcom/qcom_pd_mapper.c               | 1 +
>   2 files changed, 4 insertions(+)
>
