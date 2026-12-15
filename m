Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323975;
	b=I0enS0YU/OAquHnZuiT4KrQ3pa+NZcFF7iwF0EHySpQKwmJhIwLBziL7YSP05Bg2NJjW
	 m5dNLovxVn8VnbjF2ebszKarM3s4PT8CsZ1zkFBPlQSW0QFQrNFpZekHLyTJYBLtxPU3x
	 S7nLRAbqgzj4pu0gtBX2Y+y38YEsLpyAn3Jt2ZsNt2jagx2y0zVOFzKBu3ZKvxXA/XcL1
	 kIR7mvJMUNjGzoetLdpdm3TFKSQJwVsV0aH9xl1zeR8AMqjQ1Kx9hG2A+DiAm7hbHGYCe
	 7HF6m4gpZE/HmdF07ga79aqhMLZ33OkaHO9d2OrlUGn8joWBtBYShbK/+HLveYW7sLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323975;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=;
	b=iu7uAz2nlIB2u/A5GayUZmXu07GNoABM7ivXw8D19nm9zuvgI7GWUeJs8fOYlqRNUUoF
	 Je5vd2oxoa07oW4iryFBTW81fr6QAQM+MUhIynpcooC8nBrUnzm/RpIgfUcKUDOBn+Z5P
	 MKj/NFAh5G+a559yJlxWYXiMsgiGTHxp5kXAuRlalqc58q8BrC6xiz56j+sID08xRARqd
	 +0S5rStqh2kjRCkCiej8bfEPIwRDwyNum63NRiabkP3xs8L/+YTjd08pMvuvCsd17nCaY
	 DwaB1+uqcSdW5bdUCz+c8tVQ0Ds6ScCrVvh2Q1apdlLx62w6sIUxqZCNi5JhV8y+TPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XCG9Mi1k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b1dCwwIv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DB2606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3DB2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XCG9Mi1k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b1dCwwIv
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tvow1465469
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:39:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=; b=XCG9Mi1kqwpMkN/j
	Ts34B19jI9O0kyjOOM/tbnLLaj6VBumt3YSHRstuWvJg1bTaQhq6sN99qPDmsFXC
	ejk6+bwJCIrF0jYLSzuwy/eS1CQHlOPFp9ExVmZiiCSluVN36w/eaJ63GzoEplny
	W7m2qME8xxU6Da6kp3Kr4AKts434asRYn4dCaZz34ARG5BsWLKVbwomH9lBenNOA
	FN2Ivs1Hz7YfiVSiRJiNxnLtj6ERE5DbYAPTWnYeXE6do560HPwhBXOsCn7QOkwc
	JOpywiTf/2rdb+KJhnR5/whrvzwpVyDfZlQrhAQamqTFQv4dUu3E8pQ8Zjw1+JCL
	tmq0CQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40tgk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:39:34 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-945e8a244bfso9188085a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323973; x=1797928773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=;
        b=b1dCwwIvrdYOrTjIkXw0+xhkIQi6NKzpnhz3YBF1M+8ZlJ+uzAFOGZcGGPCKYnqaRe
         EOqVthII8t4QYBiPH21niMSzk/G0S+wh5tCXKdIRFsOTpB22k8EK51QFkcnDBqHjPOB7
         Hyg9DGNCNTu0+iL2tZVRfkoTef74R7/ADDhWCb/+RcxZs6EuXk8SE5fi74IT2M5HPzuK
         Awy0+d1B0wSIyOedQpGbUqPZSXrBbm9Vtoma2K3CiBG3fSe7nfbLUXLxe78Y65YZrbcK
         JBL+ntKgW5TJWv3S00mbh+VIyz5WIm/Al+ZF911GbqMT1hGofg8D0T+snk0LhsQzjFsz
         OEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323973; x=1797928773;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=;
        b=g+EoLXvc4pLG0PUFkxKjoe7kWWcM3/+EihT7nl+nKJdnXPYrdnvWQqWelEK4zbAbOc
         syRyAXEn/kWcqQVb7925zRZiUkqfKoNpGgN5LDYsBxgtkeTupKLNyRC2Zeppb3pLuDXf
         xMJuN6UluY7YAm+c+dfpvxsZnJ8IkT0hByvUQ2Uc9FXkjb6uucwqC5NOyPRTK42CVC8c
         ML5xL2PDRpoHSflWpYyMLq5ChZNQdWa5gxd6RAYuYCdxXTqbmz1ybK/qonWcdGI6ooCj
         FaY5wukiJKUvu4l8muJ0OqcZUdRp11xJQxbwMK36j+xvkEdR2O8U2hzghk0ET6SMzEwb
         Cvvw==
X-Forwarded-Encrypted: i=1; AL+hErG3YIRrtqf8VxhXmqMWYcwRrxbtuWb5UFehykuUhrt7oHNgdxC02AvxvWotlS1CftUBRkNTOI17+fS+T28=@vger.kernel.org
X-Gm-Message-State: APuU4Z9I3Tanc23PyxXJnrR7ggXo7A/hLOxQlWRAaaQep26SMQkrFFRb
	kkW+T+bvrjn+8HVPFaZITkSwKXLASbUF88OMFOeYvx92sDbT0OHKTsJyxUaNhqdZn2Nvwqk3QT3
	/1/uOx8hhdNiVTMwKcSDpdE2OoWZK2Y+LyyjfErVPEPWkj9keLST8rjbS1gJ2/UE1Pr0=
X-Gm-Gg: AZFdTZcaZAiCmMMnzdwDLIneIl2IeV5ONlZdYiBb8OCXHmiWjN3kRCCudBpMuT+8hyA
	6tBVa/iNyajaM6VzJJ+7XzphBK7OWYtg0CkgCGYOUYbwY5ApLnQRLGArO4EXXN5A4XDdAZP66Al
	HAl1bMpdM51ZAZqWpfYfaUJNekpPnHBlFMlCUsVAcMfUxeirBPDrldXwWVkh54cdmKSNG91Eebl
	NVokHWNYhbrscBAOb8h2PujojOmIyJR2fBaIFzUaVCzVTAeS3vtFwyD+Te0FwlaCobIVl54l+oX
	dzShtIGZ9RZSNp0wT/U1AI/38WqEiZNuLmkAem9blVLPhZ9fnsNaaVgvHmCuQCpCXUSaSdReaXK
	C8WKU3rBD1mQb9TDmkPJ8w9O8v5PUG5vZLbdBHj4aG31TR87WUMMQdQPW/IL1p2whjq1Czgs=
X-Received: by 2002:a05:620a:a198:10b0:94b:3ad:634c with SMTP id af79cd13be357-94b03ad6bfemr1439515285a.6.1797323972865;
        Tue, 15 Dec 2026 00:39:32 -0800 (PST)
X-Received: by 2002:a05:620a:a198:10b0:94b:3ad:634c with SMTP id af79cd13be357-94b03ad6bfemr1439510985a.6.1797323972322;
        Tue, 15 Dec 2026 00:39:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d77c4sm432117a12.30.2026.12.15.00.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:39:31 -0800 (PST)
Message-ID: <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:39:29 +0100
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
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm7325: Add Samsung Galaxy M52
 5G
To: korryasdlerto@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        David Heidelberg <david@ixit.cz>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, oe-linux-nfc@lists.linux.dev,
        netdev@vger.kernel.org
References: <20261111-m52xq-dts-v2-0-063289405882@gmail.com>
 <20261111-m52xq-dts-v2-4-063289405882@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111-m52xq-dts-v2-4-063289405882@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20fcc6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=ZpIz5-jtHXeZxJRh10YA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: onRSa9VGvfAYurDqfdCCkg0TXV6X3CP5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfXyvVxOBTI3+p3
 9MWPe+U/NAdJV+htJkw2PrddvrQZj5nnt+khCfUMaFDaA9kUwdevCY/12Arq4qrVX1v+lGlW2gn
 lLg6o1VXNVPDbt0qY6iAi4dmCj3NKwSe3Bc3LltfY4mIsTGlCYl63jfLesUk3MpBh5o5gkUPB5f
 RhQqAMrBt5o0w4rJzIB/NtelczVUnXLqYpqjUOeX8NzZecpR0t+1XRlw9N44zDyNHnBAmqjSS1B
 Djjv3TpzaNh6SQ5jzzd3+ID8DoXgI1NXVmwoKyh2vqhPnkdVXyYP5TixxkrUyPVak6GHTG9Guut
 QasnAaW8j7uXDN+Mm6XHgq2DqJcSpL/xq3p3DmhtXFwsklXdiLAnpO07226/XOKbNxGpCLyFv8r
 ktl0msoPg5cnv9tOrfC07R5Wuy3cdtxCSjYY1vImoArfrTYaRTZEQHyH2fxElVee52cnn5x1/X/
 FJhY0BeBJjW9nMTd21g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX7BUSjVp1NhZX
 jhXyWnJi4wU/3+7rt8WjAWXSIVOSHjmQE0VCh4v9yC/uD2ezVDdOZ0IgvLig9EjoSfZpE6nK34C
 Pr4GuVhRCx0zMyRrCWBUMm5O2QGPIm0=
X-Proofpoint-GUID: onRSa9VGvfAYurDqfdCCkg0TXV6X3CP5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150034

On 11/11/26 4:07 PM, Asdlerto Korry via B4 Relay wrote:
> From: Asdlerto Korry <korryasdlerto@gmail.com>
> 
> Add the device tree for the Samsung Galaxy M52 5G (samsung,m52xq)
> smartphone, which is based on the SM7325 SoC.

[...]


> +	/* NFC chip power, switched by TLMM 42 */

Some of these comments are too verbose, e.g. this one we can clearly
deducde vreg_nfc is the NFC chip power and `gpio = ` tells us the
other part of it

[...]

> +		/*
> +		 * S1b, S7b and S8b feed LDOs: below the stock levels the LDOs
> +		 * have no headroom left and the touchscreen loses touches.
> +		 */

I'm not sure I can parse this

[...]

> +&ipa {
> +	/* the IPA firmware goes to the Samsung IPA GSI PIL region */
> +	memory-region = <&ipa_gsi_mem>;

Please rename the label to ipa_fw_mem and drop this override

[...]

> +&usb_1 {
> +	dr_mode = "peripheral";
> +	maximum-speed = "high-speed";

Is that a hw limitation? (i.e. no ss/dp altmode even in
flash mode?)

Konrad
