Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132307;
	b=pMMYaXlMO96/Fkfg3jgVoB6dt5eaEaB+JAjtJAKbHDnbVdkhWp12FAAOuRKIePhstowV
	 57+LeSasCL4Dm/z5wLw8xI/1Pta/HBPCG2CKcz2F4Oagr6FBllz83cSs/c6FxLH+84pwG
	 6UwtsKFCZgak3WN+vDkqB0m1wjYxIDLECcPqxVGsjPyClwgRsKdON+SSmalODhoJPuBYg
	 2QOmc8WCCp2mtAcObdRy+IB0xl4sGK54mIom6F9zQfRnTFzXf72RqWT6Q6inGMrnILMP8
	 QRaaTvikxEWZWm+3L/AQ0Ksh5K3xEp90NkSyRu6r//CNYPn/lpqcfzKG8ITpxIQQqCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2bvgc4aRQiy7UfnQ2Q0dlWIy0IYKyrFoeE5PeS+Biuw=;
	b=y8atmaK0JoiV/d5tWX5tyD96kSi6d74TM+1sbnH31nVI0slDHF56os/YLAYPpiZ2qS/A
	 74D9OqaxFg6Ko7uKoNiaznGiNzVdj2FazxD2PyG64qKai+TeItOJoQjE6OOQiy0agpcSH
	 XKYwlxX4zouzzJNAtT+dcZKFcdpQx81dy7PfWvnbp/u09c4Y/KIjNtTBl2JuWS1rT2PMX
	 MujngTQhq0j1mdWgqvmUtiMl6rKpl5x+Dd35TSmSx2aiewgCGAjlQ3/6WjakwV/+BvJkK
	 lcUmO8YNSQqgUvMC+j+GcOcjaT9BiM/W9V0G4QgXxXipyvy3FJoWBYWbozYEJWMrlQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NHbjSHhh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6NRY2rJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A367606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A367606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NHbjSHhh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6NRY2rJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1edQ007066
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 13:38:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2bvgc4aRQiy7UfnQ2Q0dlWIy0IYKyrFoeE5PeS+Biuw=; b=NHbjSHhh/P9xD4B6
	ym+c3vggpwO8PBewKOdRJ4UDs2LyCQKnjuGzLDbYtcfMxWM5gcJqDbINXUgJDVqg
	4eZS1r15pgJ+PTBsGhjJxMPmHJE3PRw42eWFblhGYIQPB4UsGbV/RJ8/sCLCD3WU
	nz0rsWLks+9hdi8JlOJqVqNcFbW1D+SuAuQjJeUjePt2KJZvZsz/AQg8FlMqxyD/
	XqKtTPMyKFtbto593FoAQ6LYoHkb2jgp6vv+UJ0iEac85NNvdkFrCgQsKrP3eBxp
	vsFEjqVprFAQ4FtThvDoCO5qE961869qf7RwiIrdb4XWdwEWSQrspn3PEckwejdo
	Vv2fRg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1awv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:38:26 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2cabc2086so401276137.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796132305; x=1796737105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bvgc4aRQiy7UfnQ2Q0dlWIy0IYKyrFoeE5PeS+Biuw=;
        b=Y6NRY2rJJIoYc9vDlVFbzWXK3bDXSwVePB04vChfEcx0MCnfUsP+szYwREyB6ytNa4
         cQB5iG5uUTyIp4HsQWLliYyyPE3BRS/zQopDEBijtHdDxIL7DK7B1TdBLIFmr/UttUKG
         LUXwhzzRILKwIt2VjAwYarJxpRfAcXj+5ysrilWRfOBYW5BhHOT9EPr5gHG/navSjCsU
         ekkZ00HI5v9CrGNTcaGHdeH3UW86PoOgtJHNYpIUz2HfFm3WziVLIlRv8Ba4WeTFe5ap
         3RZZ/b+Pa2HTP10fGU9wA+zTftDVM3scNY00DjigMO7tTSXrPhmRgF5S9iIX+pWxyxOb
         ltjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132305; x=1796737105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2bvgc4aRQiy7UfnQ2Q0dlWIy0IYKyrFoeE5PeS+Biuw=;
        b=HdluJpaDuQsu8EgrGn2Cpio44NFQjpzK6BD9ds+1TA4CysHajIPPLLB4bZcSiZxaxG
         UFrHYPA5H6gV8vCRNUR5WhA24hP5SjgkCCIBMiOhnfnyxAZ45b0j0nYQQ6l3DiDlVk7B
         8Qk3d2qf0/l/6S3EvxrijUUjSiFQx1Rwbz4zsAqDzOrpui/Y8JLTlgFWQfApo2UeoUC+
         MQOJawTA6wjwCmfyAcuoctsB1dhZt0soe18Sk0/+eTVqP2767AWApUyUvlsAM1m5cqg+
         Lq8exdnxSp3t/NUnGt5SN2yi3fFV9vIEa7Lj6pAskR83nyNG4ZFVzxzpDJGzqVGQBHec
         WUaA==
X-Forwarded-Encrypted: i=1; AL+hErFMiXf8hDz71XzZJHjQQxi+Ppoj0alRwG0KTIFRkBwDpcjO5Dgddp0TptiOe3UqOxkEbh9cmRNo4yu29/8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dnTxJlhJaZ2f1L54DCD/fm7NZ7RMi1sRW8TRHYpT7QpU3HVXp
	9KAr+BVrEIXpNhwJYtdE9vCzwdFMb96WrNkorUi52SAIUxiXsYDhpaWmp05CK7pfRzZGUrxYd76
	nOcis8uEtLXAkJz8Y+dip6CguxEbba9p8accXCvm3vtULjYaOn/Z8diWrQiAidilYRZY=
X-Gm-Gg: AZFdTZcyu/i8gbJrWzByQncojf2a6d7Es6qWKQoPu5s+SqMse3GDzGWuHzuU87N+r+R
	fgFs+hjZXWLrQrOcJ+J7AAqLrFow36AXDOgK2+OP6Nnrc4CBfGQ7VK6LbedOVWbNfedJ7T4cf8d
	LAiqswJbleynE0UvhcPQcs2uw5nt7NyhDnQEkBqDSzt/GRMzSVCJU3VMRlWcBpIQfJ24Dnu6Nnb
	rfFlfi1gonKcYYk0Z8LlelnxFda2HhF0W9LQfGR7ixY4SswFUv9j9vnJ14NGjG5gKF1g8rpcAWp
	XuBabcqBAVNtkvwJRcGb2EZhYcz5KDh4uFsDuhrASFojmqGBsy+L2WImavXKjYjc/0WqW19KsVa
	EJ7vaYjSrH4rMWY3nJGsoJ+0k3vT5b4Q3+5bptrqYSTtYXq1Zinvp3lQWL2Gj1KcDlpxdqA==
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28359022e0c.5.1796132305295;
        Tue, 01 Dec 2026 05:38:25 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28358977e0c.5.1796132304851;
        Tue, 01 Dec 2026 05:38:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeb9bfsm1247826166b.74.2026.12.01.05.38.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:38:24 -0800 (PST)
Message-ID: <75d1ccd2-76b3-43ce-af01-92ab0f7de459@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:38:22 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add HP OmniBook X Laptop
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261201-omnibook-v1-0-48e94b2e4414@kernel.org>
 <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 1Dr5OdWoSSl0P4PmvBaVch49Pk4Dvb0O
X-Proofpoint-GUID: 1Dr5OdWoSSl0P4PmvBaVch49Pk4Dvb0O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX+/aTdD235w2C
 +6FbGBBXyztXCDZ9c7ntKJS/4xFgmhnjYioJ82tkxRRJrRPrxc8fZDsT4tywgTceiQDeQdSvyED
 rOXhN5ipCfWdS8SSW7zVx0Sh7JzOJcjz0iQeNhI/9dCGhpcpgNQTg9bR5PrNpFulJT9zg+wQ8an
 j7PPDWLmVZVOuiAt1OnpR6QXebT+wphzQLqcQKhZs7vaWI7LgksAIXFA76vrow2iA2W3VaNWpiA
 Ntq6U9Z/P1PhSZuyWFWSxOwhb+t52syCCoPVHUVpfVAcb46oL/Y/eiJzN2g+Sc+/dkgawl7TIDm
 wyu0eZlrtW6tdwUyDdVvt0v2xgrb5v4hydbHLd0CcZmeHUTMUbkaBb+WpwQCvWk9sXIhAiBZhDR
 pOVWmhs41DDtUefeFduU+TBve9ORHl0fKscenjspJSlQncDIlSQkqwjecWrdKtqKUsERtxcgQKv
 CiDapVRg8ZpyvNN26Gg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfXz5vzx220ruq/
 duc1wJ45UFoNmd000piyQFKDqZwf8QBsq4a1WMzsMR/zVRZwz5sUVbrVQT2IJbsVKgT8v3uDOED
 5rf+umtnvAWBvBxBLAQiRFm/sHLpw+w=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ecdd2 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=2rQfe4_4NLDhh4xkEIgA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010054

On 12/1/26 7:33 AM, Manivannan Sadhasivam wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Add a device tree for the HP OmniBook X Laptop 14-kr1xxx, a laptop based on
> the Snapdragon X2 Plus SoC (X2P-42-100) codenamed Kalambo, which is the
> 6-core variant of the Mahua SoC.

[...]

> +	vreg_l8b0: ldo8 {
> +		regulator-name = "vreg_l8b0";
> +		regulator-min-microvolt = <1504000>;

This is designated as `vdd3v3-supply` for the repeaters

[...]


> +&tlmm {
> +	gpio-reserved-ranges = <4 4>,   /* EC TZ Secure I3C */
> +			       <10 2>,  /* OOB UART */
> +			       <27 1>,  /* TZ trigger  */
> +			       <44 4>,  /* TPM */
> +			       <139 1>; /* TZ trigger */
> +
> +	edp_bl_en: edp-bl-en-state {
> +		pins = "gpio18";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +	};

Please re-sort the tlmm children by gpio idx

[...]

> +&usb_2 {
> +	dr_mode = "host";
> +
> +	phys = <&usb_2_hsphy>;
> +	phy-names = "usb2-phy";
> +
> +	status = "okay";

I think you should be able to skip this dance altogether, both
mode autodetection and HS fallback should work nicely without this

Konrad
