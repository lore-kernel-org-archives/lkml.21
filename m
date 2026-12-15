Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326874;
	b=tERa1uRIj5CHI79tMx+hJusibn/aJbtKTQd3i6a4E6AG8SPPFVLo8FdI/Sy4p5i0KI6i
	 We+9IQk0kebQ7vvSrMDuE+NXwTfy2dZ7V450k/D47JjHmqcl9wp7uk7NU+6D8bFCWYJc5
	 MK0dNxESH7Y5HDXVT4fMpMDOiR+PRufy0EsUhPo6Z2KHZHwbTFA7zSmzU9VyIEVGGkohO
	 Urex/g4/S6L2dVJosVxdj9kPVVJ3BmOpqnQEg7fuDlZfRd6vCqfubNIAFUyO2uflb0kay
	 qsiKOQEeyM4ZD/ooiH7MJhseZCHwyWx8cnR9B/vphaIyI9XrSHM5dUW2Xl1EYNX9mTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
	b=leSWBMCN79ykU/DzG9zDeFAeAiYhtYhXdbr8Zpdd50CiyH8++9MHDFvDlECnLn2ARhXh
	 QAOXZAjYJ+++938pnbinRufoFOWMTwlrtOhdoBPfepqTUXZx6jdUMr5pSPDykA8L3pAWx
	 zalVlxVGlS2SD5EjzZUq7fk+MuVDDMDtAU4ue6Sa7PNbP9TWk0f143pZN5x8SyAi1A+77
	 NCjF230Mfd6j9tlXrB6nmTx5VjyWYj9Vb+zM1Qc/yDN2xviImw7RgGYaN/FFEow6QIXgb
	 oTwHHMECuAcQdjfY8durFCUWdMWXYKWuccmUBRj6MJk4zBlAq7kb9l/anPWTXJ0zQeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQ4YGdBy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBI4iPpu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EFE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4EFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQ4YGdBy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBI4iPpu
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cuEA3917746
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=; b=dQ4YGdByaIBFrUdD
	Q16SNFdYJke9a4HJc2n/ykwE8FA+HmxHZC8wI9PsB9E9eefNk2BSll7wQ3r6dhBO
	odU0U5D+ducIu+ia2ruYAvAhVJDMvmtIzYl6js5KeZJPBa1xGO03yj46Ywb8uwQp
	0RIRR2kBW1qJ+DW8e6FomQPs39YAaVWGss/cr9560jF37n52U5ha1PVDlJwHGdcW
	BsPWg9OEE0mReG6a2/DX5LUIO+VzOmW2FnDaH2qGYWPcWfixuIcPHawTW5lSxHk4
	4MqQRu5rns+EnFsNG8/bx2uqP8JKX73lQnSVU/fK1tfRmY25OYL74hUuIOLyXIsp
	EpCk3w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrfxe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:52 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1331231cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326872; x=1797931672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
        b=gBI4iPpuvphmHA9CBeG2HR2nY557S+YQWoN7IjWbYtxSySX+ktDS/bMmBWdZiDu57q
         Z3t39Pl0xqRIksEpK+w3hSEKS+6aKGleDEuCed1uk8GAfWnua4HiqgGwKVkAdAKk5bbE
         aaZMp7z4N1D/DL+Z1yCmaUapCRvQHOIaSGUhbteeqWkxlHRGAKBcd1A1piYPMXAkjyOF
         kZD1EhztcXrPbGqAzPn+Has8R9MIQLGF/7gT7PuuUL7QoMP21BgA2uYzNvBwOxdTGsiT
         2DFBTHpiRG6jtFO01BvdAhl8kizbaOAVvunTaRK/K7TYCE9ZZx96T75x9SLFZpBh6vgP
         PVRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326872; x=1797931672;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
        b=0zynb1TYCHgco2bZiTG6HEGlkpV6cf2Ibl4IzJhF1xUtGy0yeFpmz/2oR+uPKKRlgE
         /4PXyXmNQh1XbMIR/uXXbbR9HRrMtjaWiiHIfWxPR96VbdvmCo1wNAaDpFkDCFMbLbew
         I8mleuzSj2TsbZ2ixntM/1CNKs6LLWMLBzWooLwSgqVB47+JV0Bvmouq6U/chmHwvz46
         cYZBlXIVbKzJoyg3hxyEv93q5g6P2ebqnNwxF6xg4bJSLxE63a+NdZu/sAfpfOyZig+k
         ENzDhrziaWnGp7Qxvu3w5FjrEf2wfns1W3AMGz34bGtvVcyHy9cRo+6oboHyU1J5f3R2
         yEww==
X-Forwarded-Encrypted: i=1; AL+hErEG/axiaaHAmBoHucJcJeKtWg8OMJ4r6GcXI4ercQPelv57qNX7Lo2LSV+ypPyc6l56ngbeSXomtZs6vVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8knbEcqUIhzCFURVB145mEtauzP6GvQp/EuyEUp9RKPrNYDTI5
	n5pG1sPqTvF5LmeViHxXD+ZNMwu1kIE+iRtT0WzoUtni+6f2z9K8BjfsYpcqi+pfwMm8cKlmxLO
	+cSxc32JGfLbtdztf1YNH9NeyPzgqdZY+sYP+E/Zj3ivseJLf6ZffChhCxz0tfUDJP1c=
X-Gm-Gg: AZFdTZeN7rr0B9fFM/WcijsemzVxUHcFQBA4YRIlr8TUCOjEnTt2U7i6Yqe+/Qye9Ot
	dDC72EN7qqvcwNSM71utVPXugsuYsuLN9kqT56J5xm0JZBzki43zVfeJOuiNf8aVDvS4QAzSPiO
	0KdNfyGFxm7DBiPX+orNirg4lKo9OxJz7xdsZPWbCxrOMW75nZBDP+4GBFXnNomIEk4IWaVTa8Y
	p0YXXpeH7R4KBDd0O+GMqrUBWZGFT8lZeXTI+kp+9tINq73VSwRbY9mld54N43W8jDMCmuu8tQ9
	RtLnxfLO8ZsFs7WYYx/AJ/5BIN3bUgwQQRhQOkV37cYjXC8FCXo3+iHTcwlKNwC5ClfqQAsEWB+
	WpH3nbdNg6ruMAVHdDyfmZduVUIsvCuAxcXCMsDoDw5PhgB4nDATdu1tSSpG4sM9iM1MYnoM=
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr38340561cf.3.1797326871931;
        Tue, 15 Dec 2026 01:27:51 -0800 (PST)
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr38340121cf.3.1797326871354;
        Tue, 15 Dec 2026 01:27:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f88a7sm36747966b.30.2026.12.15.01.27.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:50 -0800 (PST)
Message-ID: <6c141bb8-a202-4336-ae33-1e54e79c994a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:27:47 +0100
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
Subject: Re: [PATCH 01/10] dt-bindings: power: supply: Add Qualcomm Gen3 fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QKxUjkxmZN6KRGana_7E-5SJmq_Le21X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX5DUIwcvPV3DD
 tg4OBpsRfg3cgnD4WM5QDF+4vTiu5EXqs6Ngt0pX7pAeCeCfzpYq75lZIentyAzeKiJ/FCrBJa8
 D4m/0ZyFiWoTl1NqpCPkR/gRzKtXC+g=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b210818 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=aV2UUagJRzWls5HVjzYA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXzg5mw34sO/vy
 QkV7a1/ImB7DuJ30bW1Kauo/fZg5mLuR+XA9Ttyo0FiP/DfvW8gH9PorKbmQXYc6KyXQZD0B5gw
 eMRSBl8AJrPmwDwwowNwg8ERrAJiyo6UQ9k7BNFlVTtRTnOnmEolKbqJ5D1TCHLyoWr6BC/57H5
 AUtT/bn6tD7R+1hpBpvRwY+QlqHk3vXIlCxiKosn9S2A68NO4hcO3cDjdNhp6HXmiyX/DUIpHDr
 6eZupHr1K5pnc/yOyz4HkJZ1OVMV9RqLrwahhEhbnRDGq4Rq0l4dA6Z/kUTJRRq/GMoXtEElTNR
 OkftdNKfBI6lYfn/BSdYOGL1dMWG7uurneknjewIObegqn0Gn8RApVooUCgtPEDSPpkxn3jcukj
 /PZNLoRxM+w5EfF67r1TuB8sIxljyUXYHwVOl6HYZ5+wuzEFHqPvNMtfa+PeWLH2PI28iLR99/a
 aO901Zb5EfjXgrmak9w==
X-Proofpoint-ORIG-GUID: QKxUjkxmZN6KRGana_7E-5SJmq_Le21X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Add device-tree binding schema for the Qualcomm 3rd generation fuel gauge
> hardware found in PMI8998 and PM660 SPMI PMICs.
> 
> Describe all three core SPMI peripherals (BATT_SOC, BATT_INFO, MEM_IF),
> the three direct-mapped SRAM DMA partitions on PMI8998 (DMA0-DMA2), all
> 16 hardware interrupts, the RRADC IIO channels (batt-id, plus die-temp on
> PM660 for TSMC oscillator calibration), and optional board-specific
> thermistor coefficient and current-sensing source properties.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

[...]


> +  qcom,battery-thermal-coefficients:
> +    $ref: /schemas/types.yaml#/definitions/uint8-array
> +    minItems: 3
> +    maxItems: 3
> +    description:
> +      Three hardware coefficients (C1, C2, C3) characterizing the battery
> +      pack NTC thermistor curve, programmed into BATT_INFO_THERM_C1..C3.
> +      When omitted, the bootloader-configured values are preserved.

This is *very* "eeeh" but I don't have any better explanation..

Unless maybe +Kamal knows or knows someone who would know..

Konrad
