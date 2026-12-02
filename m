Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208184;
	b=FBmgmLmicerjRCD62LwUnXBsxwXsRK03eUqtYNStfv4Foob8aqkMsVVjZ3FmgrbQGUmb
	 AMq57JHFez6l2zqH1oMpvWrcyU58+G1f0GBdmp1sNqAhiq/zxv8XtyNDMFUNqVhea04O3
	 YTs+vbubKrKcTXccu6yUzxWqWpqzcleJcNOTK/eG+gOrEk4FqzGb+GW3wBb7AEYoUjViq
	 dO7bmBqeVmvHsqXf/bvdW1XoDdV1Glt7AuuPaJ/OdvYbsokaEhAB/lTtoxWjbBGTU3yPv
	 L9so9oKNVX5nec+9wL2D40urJjxJWCvWptpFho47BbTAICVOCfDLwOA1Ph4+WUEOUyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208184;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QLXSrJtksKFsxsSn5RkfvDf+iyVVqLvDlpGnF4z6GVI=;
	b=Y2PY5Vcbnd0cDLfAY2BkOuKfg+MJL7Pb3HXSRbaC+hVffmVvgDRJPtYV5GoZPjrF7TP4
	 4euVOtbHf0KzMjvjoGBKwvzsDhVn/AKwIsdWlrQYHbLzDriuyY75Iog5o31atMIvroZMl
	 OLN0nuEWSR+E4O8UOlcYcNpJ3MOXFj1XUx9LjDNuqrMBL2gZb/hEMJiwrg6KkuIsf20Lv
	 f0tWmY3khtw9Q2MLIWW+nfiMkscm5mKTR3wRJ5E0LTHO/3W7OA5bycUtmmKkUfeRonQIR
	 lPzMZmaZXfUQL7KrzSN8PyU4CZxYKD4RJGW3Y+aIBwSzxXJqpZHQ10/JFse3zKaiE/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4OEEJaY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjnDbE9a;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A4C606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A4C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4OEEJaY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjnDbE9a
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pH473829963
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:43:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QLXSrJtksKFsxsSn5RkfvDf+iyVVqLvDlpGnF4z6GVI=; b=I4OEEJaYW+7NJrJY
	i/Z4LRDsugZuBkgXxvJeEddmsSVJ9Cy/H9Hf4ZQrZCVvm/tHgBrI5oKxRo6yYlho
	BjEAos43IOcWYQtma9GJXg5bxT2SpIpsnQARvWQ6MBm/wn5Lil1Sqz9KIh7ZDD1R
	/xmFj+aZOCE+kN95/lq3lA8NwTjDEAHTUVA/xWsSg/2fve8wNF6DMVNYrK7OpYXk
	u8N/lrCIpBJp1Fd6I9R2ziakA88iV0rlC4JgvTTLboIlPJ9ZhftRkWXvRriTYcFF
	W4xMpR0llT2rq4LszJF6wyZuDcyGpXoxVoHf7tqeGFEBWZLGxwxLcwJKwrwVqG/7
	/cx4jA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9k48f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:43:02 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3960dca5so116098885a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796208182; x=1796812982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLXSrJtksKFsxsSn5RkfvDf+iyVVqLvDlpGnF4z6GVI=;
        b=cjnDbE9aUdt307JgSxu5OxPYzZ9xSYy8OzUB2Kc8+ifGMefVUj4kNHCrni3Td+s/lv
         VzkIooAL36+d8u0skqPB2GsaE/8Qvt9xZWtS1p6qdfKKifuNQ19EuC6mB7B0wVPY4cI8
         /xfj2W6nVBSPggadSVx1IjkTKJAEqc/uQLjR1kj/a+a8QMwYylWc9COV8WjqxP63at4C
         BauLvXP8exBO7PV4BivTn5eq8WjfXRGbiRmUcWtJl/LnwspwcQE8kxbtfi/vFeG8xw7G
         7anMAEfzMSfBi3wpid237hpfctxdMLG3wOIaaGFSeLU/fDi/dp8ROVwt7pnag365HsKS
         ZNCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208182; x=1796812982;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLXSrJtksKFsxsSn5RkfvDf+iyVVqLvDlpGnF4z6GVI=;
        b=oeIX1mfqQQuuGD9Dy85SmObI6IZiKKqxyde2tAQV4VpjCB3omFY1LB09jYdZXcoYHW
         6kYS6KDko1a6hNvIrkHN53OuCs9oH9AJ7fV9C695gP1QoA6KR7R+/4LJQDaEz/8gKcag
         ZxCGvSvEMML7yeYaWski4t1ApGUSPQXugXMGy8qD0QJKoMvw+873eOrZGMnrCvBSyUUn
         SloJmH46rhggOsnT+2/GXUFfUAq2E9VjNcJGjpxSze2Ls/nJstdueLYH6VXRj5pzHJZv
         tuqrYJOgTGEsbv7FY3OI2cUOx5JjjtRszZNPUYYr+hjJocw1x8htTxFzt6/lIJCMvfKr
         tfig==
X-Forwarded-Encrypted: i=1; AL+hErEaOOtByO625IuJi3u+fst0wSZMks4HcGw5WflCjh5ajS8LjsDLl2lguuBKgTWP8uLWLCHzGVyTfMwzzOk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sltalh3nevBJQDELCjp/Zgb2+onDDNc5BBgpn/yQ0OTpSQyii
	7tNuHAFQe877Ryj7qsBRn4owIt9kwIGFvSJcv9N5JCfwovCmUsQB8d/O6McIrRFoxoPdfhYtq2a
	Wno6G6rflzoJ/NqTDMAvv4vqbZajPa9LsSthEX+qOXujpsxFLw0FDO+QlUp4avVBzR5c=
X-Gm-Gg: AZFdTZc2xW0D+NZjSOtELuaEv9JRJ02haHvB1mX5Vhs5lZ8YGPtB2StMQCXDveIgykX
	t4GvFglHJqWRa9/sNxNdZD6xSXPbvR15Mmju1OohI6QVXk/eYR/7XT5rMP6XBZgk7F1TkCO1G1w
	NyABp2ZC9mkJ0HNoL0zUfCY+KwjDsGeUBOmrK+6j4i9F3/042hTFWOVZgwb9tdNQCx3CiG/vK5W
	33hTgEk8kHokMbQEyv35J33I/1dkrYRKgvDIh3N1AdzXudwy6AIaVBSh6+k4iazKdpBk6b7ECtt
	UYzll0NZr4Y4TjhFYua73ascGJJKWtS3LMSkuPnccb7Yu1r5z9bhVmNayCKkHjahWsaSQkrZGz3
	WX2doF6Hzqcqbud6Clf5UMIOhRu+ehOnY9mY3ndmx4gWlPWg+6IWVGwYwM9QW5fYqQ6bjFw==
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr7052863585a.6.1796208181948;
        Wed, 02 Dec 2026 02:43:01 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr7052859685a.6.1796208181386;
        Wed, 02 Dec 2026 02:43:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1334874666b.19.2026.12.02.02.42.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:43:00 -0800 (PST)
Message-ID: <42a4b218-f55b-4e36-8ca5-efe534f4eba4@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:42:57 +0100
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
Subject: Re: [PATCH v4] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Rajendra Nayak <rajendra.nayak@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129-mahua-surface-laptop-v4-1-b6ceb31303fd@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129-mahua-surface-laptop-v4-1-b6ceb31303fd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xKhbMKJAP4pqjo3aSRZ8T-0NxQMC8dZb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX5iig3Wro0Jdi
 QKgbhOEUIPizv5Q8XXeMUhrzbDpl4dGW5uBOBFTzJ5x7J0tYz3NtuRwtttoNOX5k3YfKC+h0TM/
 4FAqFjtSEzuX4tMONzGxcDwTz32GM5c=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0ff636 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Q_VWtdgGr52IKfSHvuwA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: xKhbMKJAP4pqjo3aSRZ8T-0NxQMC8dZb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfXx3PzqtD4CStX
 L5cI5WIeH4QueWKDawq3Ws5lx8LduyIPeoZqqzwCnlEhEbcRIL0UEZxRm/vmlUwgJvCloptF2l+
 54cIW3iF/8CJoWUzR2yNFTJ+EVsaaKn/WZYHeCJnVZvXbBpCQ96ZLAKX3Sl9FaPxYXPm+BqzZ1N
 AlDoOVBa4Jlw/G4r0DklDGzRPiPhItRE2s6vyxAynQ7C6xq0qa23tRxJE68Jiveph66dsgFAhqo
 H9ljKHFSwhqj+scMw+cPS/v60l5OWgcZhaVzrsXPfISBtLk7ybJRAg6CbyA0bYB3w49+NvyXQK2
 R0Ir+XO876jFwLiI60TORRXXbFEaAgQqWQuhErVMS2mX11rx/suF3RbTi4kuyzleTKgWFUJBuAX
 EPwvjmrzUbp5SCTiC1+xCtfx1GEUx5ZRadoXG8XB0JG9KKTf1hZrxpBVtjjN8suASi1+758Krl7
 jJNH84ClXIXV/cQ+z+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020042

On 11/30/26 7:58 AM, Gopikrishna Garmidi wrote:
> Add support for the Microsoft Surface Laptop 13.8" 8th Edition, which is
> built on the Mahua SoC. Most of the board follows the Qualcomm reference
> design. The keyboard, fan and platform profile sit behind the Surface
> Aggregator Module on uart22, same as on the Surface Laptop 7.
> 
> What works:
> - internal eDP panel (link capped at HBR, see below)
> - both USB-C ports, data and charging
> - USB multiport controller behind the two PTN3222 eUSB2 redrivers
> - Wi-Fi and Bluetooth (WCN7850)
> - speakers (2x WSA8845) and the two DMICs
> - NVMe
> - keyboard, fan and platform profile via SAM
> - touchpad and touchscreen (HID over I2C)
> - lid switch
> - GPU and GMU

[...]


> +	model = "Microsoft Surface Laptop 8th Edition (13.8 inch)";
> +	compatible = "microsoft,surface-laptop-8-13p8", "qcom,mahua";

An LLM flagged this discrepancy in the SSAM driver:

drivers/platform/surface/surface_aggregator_registry.c
521:    { .compatible = "microsoft,surface-laptop-8-13in", (void *)ssam_node_group_sl7 },

[...]

> +	sound {
> +		compatible = "qcom,glymur-sndcard";
> +		model = "Microsoft-Surface-Laptop-8-13p8";
> +		audio-routing = "SpkrLeft IN", "WSA WSA_SPK1 OUT",
> +				"SpkrRight IN", "WSA WSA_SPK2 OUT",
> +				"VA DMIC0", "vdd-micb",
> +				"VA DMIC1", "vdd-micb";
> +
> +		wsa-dai-link {
> +			link-name = "WSA Playback";
> +
> +			cpu {
> +				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
> +			};
> +
> +			codec {

'co'dec < 'cp'u

and the link nodes should be sorted too

[...]

> +&rpmh_vregs_b_e0 {
> +	vreg_bob1_e0: bob1 {

Some of these regulators are needlessly redefined vs glymur-cob
+ the label diverges from there

[...]

> +&vreg_l7b0 {
> +	regulator-min-microvolt = <2790000>;
> +	regulator-max-microvolt = <2792000>;
> +};
> +
> +&vreg_l1c1 {
> +	regulator-min-microvolt = <832000>;
> +	regulator-max-microvolt = <832000>;
> +};

And most of these overrides are probably invalid (or neutered by
something else in the chain, as PHY voltages are preset for a SoC)
- see the consolidation commit

[...]


> +&tlmm {
> +	gpio-reserved-ranges = <4 4>,  /* EC TZ Secure I3C */
> +			       <10 2>, /* OOB UART */
> +			       <44 4>; /* Security SPI (TPM) */
> +
> +	edp_bl_en: edp-bl-en-state {
> +		pins = "gpio18";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
> +	edp_reg_en: edp-reg-en-state {
> +		pins = "gpio70";

Please keep the TLMM subnodes sorted by pin idx

Konrad
