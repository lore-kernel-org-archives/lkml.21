Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416562;
	b=yyf+Zu83YhB/b/lCs7vQ7nLTY6rK5v2EFuuD7UYWxQGS5aeSuJRYl367eJbFRwKZ3JUM
	 4QeU5oNo+j9NNEG6MV29uID+g1xraOX59yxy+ZF0FietXncZ+rG4UD08GjFTyvEaHlkCl
	 i/SIBVIjNfNy+DFXxWpBwyNNasMhXsRpPWWNHtdBlSgTevyxDRBKYBv/A8brZSflYJyvY
	 iExuXt5v0THz4XaEF+C7gSbU/K34/cKoOr+XHlsLlFpLvLUZaalYjF61MmPTt9cESJOYY
	 R2C8Ltys1JmqI4auDcBWowl0Z7q/h1v2Q3Opo+a1guGmiQq7MbelD4gavkMYvDz/45g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
	b=FM077UwX3TZyLDt/wE+oJ7PRm+2hKpXYLM3ESUaXfOsqESFIvChe/AmyrPaGW7qZ4B/t
	 VHEl9/aPxuoCPeVakGCzLml7m6hCzhAu6s1g1guZ4OwcLxAObpeCtAwGoFWzN4ocAMgBb
	 vJrmvEGEidnmm5fvssNzdtcMxX5ZCjd10G9BX3V3zeyeGnW2UBvYFCCts6TVE7NmIAVHA
	 0xij2z387RcJB+R7PvjyTwNe/yxrfCS9vJrnaTNwx5NqoDhGzTiae3UrWeHVuRszzyPH7
	 FWncXq3aMat7R1FM9xxge465gRhpMolT8zZ8yz/o5oqn02p4x4T5t8lojnRGKzR+sHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRRaVz4S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhpxU74g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660C9606A68B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 660C9606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRRaVz4S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhpxU74g
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BBQ51861097
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:22:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=; b=nRRaVz4SYdQq519n
	obuc32avrjscL5B9Tny3vBA/8s6GaIYCgG12gguZqbx9mlOjAOoydPxYCLrNs9Sm
	EhLw+lHNywv8j6dgRRaWxYLqgT9eR3Dl3ETmsG1/kp2PkKs2eyof7y+a2gxqkAxe
	pzgK/f2fYOuRAy/opmghRzJXqhEjvM52NPASaEPx4g+2zDb/wnB3uFfZu/QNFrM5
	fykbhcfX2+VHbWUMxJJYo/q6LsB8eoaJkoVoCjQx30JURG28Sb+0Tviof6fsBT0i
	0mZhnABO+rpCC2p1v1GS5NoZcWoN6/eTpkB9GxWDr54CciobFp9AHqhARF3yOZ6r
	Vi5fRQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn5367w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:22:41 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923f587d5a2so2939166d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416560; x=1798021360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
        b=hhpxU74gdxpYOr0RNNVFvLnsf8833nPbmfvMX4Y+Xfk+RjAC99nqH41BMViBMj2z3q
         ra+hGkpNDmeiXIaAMvyZVq4ISA3cykVeRBU867M2aUqOrPiMiDUKYqA4FQkF60iLc95u
         95vwuGoKvzcPLDCi/7UdZ48g0TCRhCbE0nq7QiOM69xzlmyF2jNy33oEvO6j3rLMmcMO
         Gq5pqfthcZR4wZpLAtuA7rOwiOkERck8RSbjX5Q0J1FX0xOD6F+eHSrmuERS7dLoUZ4P
         A2cHnBTJLSu1tVuciyTbwvLHAaFK7iFiTL4/kUJFiLydzLFW6iSJLySeUxgICZE+DEho
         01YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416560; x=1798021360;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
        b=O8RIOwJHLfpEvh4eZ6KkiYZfikIr9WDELVUpiePNVtxMVXXT0wSnDvDh2mpWjW15Mk
         l1OcEMrblp08a9buUzAHyqWYmURCbWqrXCSQzk06dxOSdgpLrUzNN7uZjlAoiTUMazsE
         rXLHv5xFWrAlB0C7t8RXfwn02EkFFjLIVGX4TQmpvhzZcP7QPjUHbWGi+yg94b12kmNs
         fAPePxgOBGI5yilX6F5xLqitWiGVOAMiNMRP7TkwEbGcuczKajB8K1vz7rviZafvAdaP
         VkNE+tLVmq8wpXf+aBB4bnQIBVKwNMSsyoYZDOb1bbyP+KE5+kXPEl0eMiUSN2rdCKY2
         /JQQ==
X-Forwarded-Encrypted: i=1; AL+hErEC9Ob5Mao4gBm0ICuuti+ufbkJzKyCXW2u2f0Gq0PTvboOv20J7wwHJv44zaP6YNorlQj/a00qmdeuQwk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGK9rLCCc0CpJT58Ap0gc1yY9OEsNSYlYOYwvvX6gWnOSkmLYrM
	mzp1MwS+fZ+fEzaUtqhTbx9oNBuAnda5I69ghkN1SEm0U+ewQKuuZZi1eNNtCnAuYngaK+l9T2X
	KR9F403JzmKa8X6GXu4q+0Sf9s3rdQXyfAgdgcOUrTL4hHSsdVaa680DgxEZXTwzYzfM=
X-Gm-Gg: AZFdTZdTkchULKhk6l6YVtM58NplfrMXJTnxf/gNqqB0778vxDqU/dFFjaXwxUVkt9X
	lyRqWkHQOm9oQFJn5RnAjEpy8PZs29PfJjOvPIoDUxPSMPtRpZ+txQ3ow+Gfn34KXJPaM5tcUL/
	aaA//c0sNqqxqTbDHLnWT5PXESH2ZTOQgeP5PK3CWSYK7ievJruk7B4NcDIjRE2XDTkko5DNSbd
	XY0wBzcbUv+X1pupk4raAa8x9nuHeIT+CgxKAoctFOaPYj4tWh5UWz1A+w2FAa8H9zbazEqnA8C
	1AkKqiTsM1meREOVnM7ZECfNViEAjSEhzPem4taP1z2SSJBgZFStfCvVPJ8eIEwqCCwviK65XH7
	8/xPVu8TX9DrcT70GOq6I0jPo140kpGkwe35QhSLabWdeNnbEf/KADwyDA8dyXkMZhKuLh+kmAD
	77Smx+zQ==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr52675001cf.2.1797416560565;
        Wed, 16 Dec 2026 02:22:40 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr52674691cf.2.1797416560117;
        Wed, 16 Dec 2026 02:22:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf3ccsm65043966b.56.2026.12.16.02.22.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:22:39 -0800 (PST)
Message-ID: <645751ed-7104-439f-8e01-5d7fc382a829@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:22:35 +0100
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
Subject: Re: [PATCH v3 16/16] arm64: dts: qcom: sdm630: add IPA node
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 3i7tAS3KBqf7b3HqZAAOUxtzfNNtJJGq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX6d+lSSbml8Ch
 /Mipm/Xg7cYjoOi5hycgTuJwfzSpAT0F+/mcUpLBSlsBd/5o2IthAXJbcZglnCZyCrWYwICY3f5
 6VRomUM8a9GWEG0TQjXttFS7/eRbfHQ=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b226671 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=hZJ-lWvpJyOj25JA5RoA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX4gmPrPG5oiaK
 UDiuFVO8Ed+gZORZS00hjEWsYOgTAt0DjssfaJunf6dasslzmJS3+ef2ZCFUtaiAHoniblP0hsj
 wbjUfFnkzRD6hjEiBN1Re/MRcqjVNLqVZB0SRDDd+D4rrfKzSNEhFqMCD2pPr3njjdNUwCM6K83
 2ZWgpx+rJbQQTgaXlp1EedTzVq5cmwtJATU/8UJSgOizaYmx0OrDMJ0CPBjJmsXrG0/c2bCHH6m
 5DxkDrkxd6MD+FMV93004I+O09BiV2X79BGUu/J6FWMSdj+uLL8wlMVyALrM6Uu3rvNfex5v9K4
 tS/Je0D/Vds0zn9Lc7YkXqSLyQBtYyhBE1pPqrwodkokCDC9lTlZ3KNxiIKDRR1V9B7NVvI6HPK
 qqneBnY4vZoEmezJSDjvYJ4N/WtxS/xny7tKJA3xXf5Rifk8a3fZP+aZpfKcgEwJk+aoMyHGbP+
 pY7JjYsYBiKn185ca5A==
X-Proofpoint-ORIG-GUID: 3i7tAS3KBqf7b3HqZAAOUxtzfNNtJJGq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On 12/13/26 8:14 PM, Nickolay Goppen wrote:
> Describe the IPA v2.6L node on SDM630, including its register and
> shared-memory regions, IPA interrupt, clocks, interconnects, and the
> four AP BAM pipes, plus the IPA BAM DMA controller node.
> 
> The ipa_bam node shares the IPA core clock (RPM_SMD_IPA_CLK), as the
> vendor DT does for the BAM within the IPA block.  Because bam_dma
> holds the clock prepare across runtime suspend (clk_disable is a
> no-op for SMD RPM clocks), the IPA clock stays voted while the BAM
> driver is probed; this is a power tradeoff of the two-driver split
> and does not affect IPA runtime-suspend correctness.
> 
> Both nodes default to status = "disabled", as other Qualcomm SoC dtsi
> files do; boards that use IPA enable them.
> 
> The IPA node declares a memory-region pointing at a reserved-memory
> node with an iommu-addresses property.  This reserves the IOVA range
> of the IPA v2.x system table window (0xfd900000, 1 MiB) in the IOMMU
> DMA allocator: the driver maps the window directly at that IOVA, and
> without the reservation the allocator could hand out an overlapping
> IOVA and the mapping would fail.

What's the reason for this?

Overall, the patch still has the general 'midway through LLM
development' smell, please keep all of the notes and comments in
your fork


[...]

> +			interconnects = <&a2noc MASTER_IPA &bimc SLAVE_EBI>,
> +					<&a2noc MASTER_IPA &snoc SLAVE_IMEM>,
> +					<&gnoc MASTER_APSS_PROC &snoc SLAVE_IPA>;
> +			interconnect-names = "memory", "imem", "config";

In general, one item a line please

Konrad
