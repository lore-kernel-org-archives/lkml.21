Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828108;
	b=KGs2Wx6pSjzwP8X8XK/tJJ5/Ti9InbAScv7VN8cY7nAnmSN/PxK6DIKzxzf9dyPyZy5X
	 HNmmu4zln2cdwKI6n+ybe1hfz+peoSpFTlaRpVh/wPhyPRitJvpsKcZBMbZXPQ2Y1algI
	 ExToOxigi6jhjB4DZbNXLS9h/5e6hfEI4+USCpEeas3ryZg5SAXpXxfU3zTh4w4vGmVY4
	 0oSdXjusKOWOIxgnNdH58JDSFyrN+h2XZGeJ+yL4xIAamTjapPO+Km6UgUL/3ziQSRklF
	 o7JXyXi+iPprE4fWm78/fX3w6JF0ulV5umPaJNsL24IZK8fVZMBHcjmt0ktEYiWsKDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828108;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kn9ItMNntkT0Bz8yYyXgUJ7j03cmWf9J7HW2x8IqTsU=;
	b=h50mDqDt3aqN5XBlX2lC2om8rdi+ob12KIJlpJVeHXG6jZ517DlbbdYgfxEmW5m3lDDk
	 UbKYRFnm8uDGlPWSBqTA/4JG7VtmKUCQT160q2SLIen8Y1lHu4It0OPD0sUmzIJ24bob1
	 hsNtPdbHEbOqGeNzCJQArB4p55H9E6NHa0lwlfalMQ+bEW0FOVS3BVDjBmdlWvL2UW5aW
	 tKBFCBbMnS41b1HUAWjiBIayBkHLHE48evcn0VNQc4DEr8xCsnzDnFAmkhsuNOivygmYt
	 gsJfNJDxkepNCYZhGpNRRkKyf2EsQOEGw5qVa+CVEOho5YcKJTFz7Y9UkQ/Xfn/fsLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ERRw7DZr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcmuTaHH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE7A606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE7A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ERRw7DZr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcmuTaHH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASNKD1863949
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:55:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kn9ItMNntkT0Bz8yYyXgUJ7j03cmWf9J7HW2x8IqTsU=; b=ERRw7DZrIWuuSJNR
	UgY0e9Vi36M3a0MvOGryI6JueCNk4ME1Uks8zKN1loXJlD268ZiQuDLIQ4sDegHC
	8xnl1DtDBXmhKqSPNERNx4UnAJYcMwAGlJZfiR9kLhPvHb9a34EXWs6QmpVZkQO3
	f0YAUbksyghkWCwtlUH2EmUElygecuy6sOYR92vEdZTFEtk1SXvgbTfC02fiu+kS
	2Pxytt9dMQjpVMWDGAzSWPFWexITjlzvM6KN0pslNRR7Qp4x7i8SMbZRtNzITsvg
	N4h/JfWPGd9Q4KW5wef8BkVYla4UPf6ASpG4knj1NNM3aZzh4m29aY70YT9lj/qW
	gaKodQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererc3f5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:55:07 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c97957d83bso33518e0c.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828106; x=1797432906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kn9ItMNntkT0Bz8yYyXgUJ7j03cmWf9J7HW2x8IqTsU=;
        b=gcmuTaHHyzvLCuWIqtXk5t/9kojRRKdgvhUXquBkp3TMkGBBaCEubybtTn6HxA2Wan
         jJFqKSb8vCCB50OosPZzofyehUZRnTR4fy/rXS/lwhfywXrvU9MHY9VNnwHlLAhIqgON
         JbHzkEMilWb6xzQb+ljrSCEpVn/Z3a7keJ5/SA8RV2NBf2B1dFJdBrX/YSGemlrkqXsV
         MEqx2NQZXIbT/dAzxBw1EpVKxPJwGX4TDhMYslCzJVRj0O0eH5aPgK0ukZh0NPgkO4aX
         c4W0pHkcSTVqDeo+btVBPAxvGhC6HbcPX5byRI5h1pSJWoT+D59fQrPhflm0FD4wNFDt
         mUNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828106; x=1797432906;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kn9ItMNntkT0Bz8yYyXgUJ7j03cmWf9J7HW2x8IqTsU=;
        b=aScyTElrD2s9VLdXC6C4NZkqeCNXetJO2Y77Cc8rCY53ZEWcatSSfMvC5xjhnTbd8D
         8ABSMrqSib47oZaxXfo0B340MqufGdA+5AemaGHYdx3CsurkyOC26ol+A6a769loDE9s
         YY2SFyPA/V56joXzd91ms7WFKQKmSsi+1Sufu96YzEQurw18+eK5yp58WCq3XB8hgTYt
         I0Mv6B8lLk031mOtsLgZzeY3BYDot7XASNuEHymX5RXHk7WoZ4NqBF1/LoeQ8dIsaKt6
         LyDrwtlXQEWvPLnoHTaN/fDYEww6h/ggroz7Vpb4hPMEduI/uvNZVq7kLFhyLEQl+XIv
         pVlA==
X-Forwarded-Encrypted: i=1; AL+hErH4JavEtSjaVniopMFFar14zA4Vi1LTaYcYZNWKOHG7acOctoTCmo2znJGUapwpxvYQpmczoU5XnHsFMtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeHzBDo/YC/+rHSf7/eRfjFCP5EQk8Y/Svz6xjZnz7sFrGG5eM
	MD4kmT2YsWbZ1kqKlI7/7DrlwB2fkvrzCMZj+EkdW7rWU6YFlqVFIIzrHlNUk2kizJZyXHmZbUK
	o4Vvgw+b7EHJWWEnVxRqfzeCqtaAhX8Uhr1Id+2PFEMg6nRiFoGgwvkLcCpNtBLp8ov8=
X-Gm-Gg: AZFdTZcWqM8uQa2iyud92MN4BmHSBz/+0cTXch45928V6dSfFbOR/N/R3Xrsgru+yQ1
	aC7kCMlgcg7kYBzOddPYJjyVwidJjRHpx4ncIicfAc/NyTh01y8sGC/tgzV3VfI62JmXqDO9IlX
	6mYo/Vit8v1XYWzmEjA8JH+bDAJI0KMVsz3nLjVw3UyeIxzUBVHqCh0A86u9aVi9p+UOylWBB3A
	CPrThXK3O5g5lbnygHN6ipFGlzauA6kBNMZKhv6nH9wexMDEnO1LWcK7sI2hR5LfhD6TB/alk3H
	sQo8bhGyntqrZWbsCnDf639OGhWhaPPDD2Wa+DR0dGtNM3N34GFLymYO4zFAz4ee/98yJBXCqVz
	vjdPBRIdB/LPd6yS7d8mkuNazji6O8CppOLzQvuy46OU7mOnjk5mpIDQBn+Hevv3hvflCIg==
X-Received: by 2002:a05:6122:a5cd:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f056694e8fmr691632e0c.5.1796828106081;
        Wed, 09 Dec 2026 06:55:06 -0800 (PST)
X-Received: by 2002:a05:6122:a5cd:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f056694e8fmr691601e0c.5.1796828105592;
        Wed, 09 Dec 2026 06:55:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c52d36sm86163966b.61.2026.12.09.06.55.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:55:04 -0800 (PST)
Message-ID: <89f7eba2-4f4d-4f8c-a83d-c8eea8634282@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:55:02 +0100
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
Subject: Re: [PATCH v1 1/2] arm64: dts: qcom: lemans-evk-qep170: Add PCIe
 switch iommu-map overlay
To: Abhishek Reddy Sudugu <abhishek.sudugu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261205072807.4076019-1-abhishek.sudugu@oss.qualcomm.com>
 <20261205072807.4076019-2-abhishek.sudugu@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205072807.4076019-2-abhishek.sudugu@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXzVhmM6klxXxw
 UG2rVavLQc8gJTKMf5XtA7OxOxLplQAK8/Blug/uW+hojEzgVgbZHF0wrmgjgo7o/k+uosf8jrV
 /l+tAg6Yfi4cvKRHUlVa+MtFDKpFwuwi5wYGEVUkbkE5uRxfeHmO5cKGjt6OcfGQggIgiV0LE/3
 t3V9zaJpvAnEJci733RObeDXhZq9NPlVgqM+TLsNZhAuX9mDoDOZmBrJWc01UxFavjmxSi7MTKc
 UA6Q4UY6DSJSaXNfW9JWBnuRDFS0RtsmTFQK5oL4zPanP+XuIhM+79LQyGoIpKthRNqBHkE0MOR
 Frj3KJIXyXsPGFPoCjLRFEfRdDwSnzcD2yWvs17SbwvsBMhSuVhwddaFwjQ/JP59OfSPQaOlTgW
 TADY4OUhNURxTRJRAa+pV0m5gXl2rT+gdZc/PCu6YyWFaETQjzRzOv9fX0i6uKkotMk5h11pS+x
 8hK6CZsFt/tfsz8ns1A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXxPfawtw7LZoL
 A+BO+MD0+OmVIwvLqV2/N6hILDo252uJZnUd7nlHI95nUWjnRA5+atcJprrPOOEUX3DfW2dwEwG
 h8hzN5H4c3+beM3iy2nez+w7Z5tmOzI=
X-Proofpoint-ORIG-GUID: BXqaZwoAB_Q4kst6fm2wpYKvz-RS90M3
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b196bcb cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=v1EiV17kevOyZdCgNZsA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: BXqaZwoAB_Q4kst6fm2wpYKvz-RS90M3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

On 12/5/26 8:28 AM, Abhishek Reddy Sudugu wrote:
> The QPE170 is an IO expander add-on board that connects to the
> Lemans EVK via the PCIe1 interface. It integrates a PCIe switch
> with the following downstream ports:
> 
>   - 1st DSP is routed to a PCIe Gen4 x4 expansion slot.
>   - 2nd DSP is routed to PCIe Gen3 x4/SATA 3.3 x4 lanes.
>   - 3rd DSP is routed to an NVMe M.2 slot.
>   - 4th DSP is connected to the on-chip xHCI USB controller,
>     which drives USB 3.2 Gen2 Type-A and Type-C ports.
>   - 5th DSP is connected to the on-chip AHCI SATA controller,
>     which drives the SATA 3.3 ports.
> 
> Add an overlay to configure the iommu-map for all devices visible
> through the switch, assigning each a unique SMMU stream ID
> (0x0080-0x008b) to enforce DMA isolation per device.
> 
> Signed-off-by: Abhishek Reddy Sudugu <abhishek.sudugu@oss.qualcomm.com>
> ---

[...]

> +&pcie1 {
> +	iommu-map = <0x0 &pcie_smmu 0x0080 0x0 0x1>,
> +		    <0x100 &pcie_smmu 0x0081 0x0 0x1>,
> +		    <0x200 &pcie_smmu 0x0082 0x0 0x1>,
> +		    <0x220 &pcie_smmu 0x0083 0x0 0x1>,
> +		    <0x240 &pcie_smmu 0x0084 0x0 0x1>,
> +		    <0x260 &pcie_smmu 0x0085 0x0 0x1>,
> +		    <0x268 &pcie_smmu 0x0086 0x0 0x1>,
> +		    <0x300 &pcie_smmu 0x0087 0x0 0x1>,
> +		    <0x400 &pcie_smmu 0x0088 0x0 0x1>,
> +		    <0x500 &pcie_smmu 0x0089 0x0 0x1>,
> +		    <0x600 &pcie_smmu 0x008a 0x0 0x1>,
> +		    <0x700 &pcie_smmu 0x008b 0x0 0x1>;

I don't think it'd hurt to just keep these in lemans-evk with
a comment like

/* Optional QEP170 PCIe switch */

above it

worst case scenario these go unused and best case we get less
software mess..

Konrad
