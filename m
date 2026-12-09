Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833419;
	b=WmLYkxgi1wGGp3m4a+wrg7laAaKIt3+8zq6TEb7vQUz6/hYNktKdD1i2NfuF32bolKUH
	 TMq9PemxqOeYV6BoRkBSZWqOWV6GgM9ws50cFkLID+9bchnQ7wW18/ryiosuiaz9rCLI1
	 S8Y0imVgV7FDrzWCgulFgMoO2N+Rvj8BB1neGZZvUk520hRF2d5tHjv1lrmYuxUpwq+nL
	 Lr6Rr1n3LVQB8ZsXurPuZRbm8bC8SjILXu87UKrUoj7/P1p7IY44Uf1XSvgW2TfKLV6fn
	 P/JBUSsTM3JNGPM5OGb8BBydpc2m1j0kQZ4MjuOHVJIzZh0dhokxBLUY1O2q5gmkCqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
	b=jTZyKYr+j/McU4dBWSj28Mgm6b3MR1NVl9PQ70Wv+RCkIsEEpSmvWb4rM4dD3q4aYGuc
	 npeKFMnYZtXd0gM+A1Dw9usZkqhyCI8OgS95EJQL1AdXUtp3UyraubSyW75YWFhWKk46E
	 vkO08retlm2EsX3pnyWaCi3oVWU3HDheCptX3RoevJNFBaLsalPcl43s7Wb7t3hWof5ax
	 tUs6CNHnPNsdc5KOhGJ6hKvb4+30pm39ZDX20htKCbVTD/M1C22kG6i52UDuANeCD1uDm
	 1ev0Y/M9ikkiUc9+lB+If8x1R4CaPgpH1BeLPkMPdGlXBE767bOsRJhMmfhcl/esO+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIYwcKvO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMmqMzA+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B01C606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B01C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIYwcKvO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMmqMzA+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FsvBx725434
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 16:23:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=; b=PIYwcKvOTRKA8/II
	uS8UKGxyGwOwX2hA+ZVjMkCeqTB3bHn+PGZzVA9cG3dfWt56RN5T0katzsiAR743
	5JqIM49E9NQ+Lh38Z6DJJOtdvP8PeyL9asOdMA+hkK0NX6S0uWkEXFrqRhwB5LbP
	+cqzKIg3W6Z7yUQNv6C/d//rUo9MAoXhy6A4b++ExrVZ+X8jWQgWhw0r1y7jLv6F
	Jyby7y2nlUgf0CrL87HVBL1jVaMUD2wtMKz6+j0Vgwf6cQ7QFpE8QKY/WuVP8S/g
	X+6BEvqlE8s9mbNtcV61tGNVlLKnKnZfjdrvXyc93ovv0o1QFYYQj9sB78XK5uVQ
	5lDaMQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5919by2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:23:38 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so2203481cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833417; x=1797438217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
        b=aMmqMzA+5vs+qFprajQMkKsjMSuLz/p2OKiXjE3gmOJbgURBqZ1F6LbgMAhEN+BUlE
         DI5xDmEAEzXBjFzvngF3mNOYKuGiNQqo8KOG8HGAlZM6WdDrd6NWtAmxWZuysf5rXJsH
         M+NNZwMDdgf0xuAeajZA7XnqGpw+VXqddKl7ukxnpg7ERg+SIb97gZbCOfj6KCLqss15
         MO++JV6EYPiOnkQWPI3Tae9CT4XzH8rQzHfjZp3ZT3q7zRj3Gm+UHZNhEaIoYQtALCpA
         jOppzBNLf65L6IhWsPThS7qzNmFxQt71Puca4XfzOJO5dI9sRFjW2Kvm07/Ef/fVQEe+
         3VJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833417; x=1797438217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
        b=om6KDbaOSzYS8uujWG3gSwxKWRrpy4LygpJ8CeFEG81cR2uKq3EdvbZHGnlWExoFtC
         /u4Om5w6+IaAlT/Mta0UgpdOIduxSzNhOQlPX8B0JMJnqtRz88jJ98nMB1Sfs9BLqGnZ
         xXnDTueQrUnwBf4NGb1fVcWeIwmffxIENumd/c2WnApTqiI6W3nhFPvJCmMRWFWz6oLR
         QzaN3ammy0fgeBni5w81p3OPceXVPx017TdMixSas5Pvw/xQUv2+kJblSvRdEaAnP68K
         362yk5xPX+gTr4W9+Y65Wa9Pbb4HZbPzh/gxqRGf5Y9+kT6qa9AZ+qixVtUR9vACy3O1
         5R7A==
X-Forwarded-Encrypted: i=1; AL+hErH5gMpFM87SqHhi6zxb7K5z9veZzM5ezZKZ6+6XQrnhVJ7BMS06bewLyEYgiJU339q7R5kmvM2NaDl3Y38=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tLy8mP9mkwwEGrk9zaQrxbcRlF4tNzZgF+Lt6QylgPEXz312L
	E3L8GUq1Vx1Whh7z2oIS9g77jL0lbkBtuWZNt/ANli8G6dzRv0sOrRRBXyYnc3EbsT1MS9djb/4
	3texFG/NBQqxwcRerSmKejlh3FMSUnI0fEwZxwJ93v5HFSb6YL6vN/TDFH5NCaPsEsfg=
X-Gm-Gg: AZFdTZcEx/pQSnKcwvKJUcq/MeOr8bWoe2Qwvq/ZVIVUyIOfo1Y75r4TS9iFJERONkn
	OtwxKFMDf4G9csf2g0qYFpxGGA/KXBF7hQTv0S6ta0mKlnfbntLyLlfRk4XLiBqCAB/hm3DLCEx
	kH6OnR8/6BdeDpipP5SatYTvTs10nIE5o8+O+KB/YUL1bwFOF9kNHJ8K0sD+Qpimp4NCGRY04aI
	UIVPUmf7xp66jdrcKfRQKhwUgWDAunU5hHqdQkYR2pU3vgOhtXXhYERfevZuEMOthpuZs8RBqoA
	VEsLUtoUXFmAs+UG5gxrvhC1GkekkPHvjTj1+5Z9PxvJYB5EhJ+GbV8mF7X6UiaxK+U2PVfdXuQ
	Ieec315KA6kVwM9rJwBNwLByaWJAB7bT87Zz4uUxQ8v+lMdycfHCHHXbKDyDbfwq/JMsRwQ==
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr27407301cf.1.1796833417183;
        Wed, 09 Dec 2026 08:23:37 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr27406711cf.1.1796833416443;
        Wed, 09 Dec 2026 08:23:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c52d36sm92145066b.61.2026.12.09.08.23.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:23:35 -0800 (PST)
Message-ID: <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:23:33 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: power: supply: Add
 qcom,pm4125-charger
To: Raj Aryan <raj.aryan@oss.qualcomm.com>,
        Sebastian Reichel
 <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: l3LnbTSCzTKX7iMq57hfzcPa68iHSdSt
X-Proofpoint-ORIG-GUID: l3LnbTSCzTKX7iMq57hfzcPa68iHSdSt
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19808a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=-Vrl9hGkI0eceBTUBAoA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX8+gfK485X3b4
 5N3KJWEE2SQbVA81FGTJzfqlUxCijCzuDAzsM3wyffuNCvBbM9iNwg/lir8FQJB9W/q1Mrog76B
 ygzCWJp5FmSMwgvgM++dHnFfZIYPflg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX9lJ4AstLEOI4
 3Sl1nw8oqAscBuDkRFq1kxyAIyWBEsNmMz2C94JisAox5s4Lw1f16GRkyxdIzYjJD+DiloMfJA2
 LOy8E8gAsCvDu2/MR2hNrZk+8KB0CzjznIMHVOJYW9kuSHJ2PWPioQqxl4C4bt5/ZIPilJIKg79
 /lKOfwNWlUcLfFvPGFPXvgQ2QXYvfNuweoLquH808541CeHbwrcWufzWgzicWkEwtDRtajAvaoh
 J78qVS/nrOsfOTvT8Lvawo9cWDtVDA9XuyFyvfmXSGcUqyxxArcSCg0Cxa0T05z191VNvr1zvPY
 TZ/E6EsuYQcGV6bkEpyp1ttghaoYxieF1ZGYtPkVmdCtwUUn9HeTQSTGVFk8qTEOPAd9wPKqP4F
 FbQjKEmcxr12RDn3y7toStuBElL+vtknNxb1cDxm7gjcV9TCLDPJGFjdnRqge5QHBciuJp5uVS4
 4gwvp+AATxrgdNxkwhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090061

On 11/26/26 12:00 PM, Raj Aryan wrote:
> PM4125 integrates the SMBLite switch-mode battery charger IP, which
> differs enough from the SMB2 IP already supported on PMI8998/PM660
> (separate SPMI peripheral bases per block, a different interrupt
> set, raw ADC-based JEITA thresholds) that it has no existing binding
> to reuse. Add one to describe it.
> 
> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---

[...]

> +  interrupt-names:
> +    items:
> +      - const: usb-plugin
> +      - const: bat-ov
> +      - const: wdog-bark
> +      - const: usbin-icl-change

Downstream lists a whole bunch more interrupts, plus the USB ones
belong to a subdevice @1300, please describe the hardware
completely

[...]

> +            interrupts = <0x0 0x13 0x0 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x0 0x12 0x3 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x0 0x16 0x1 IRQ_TYPE_EDGE_RISING>,
> +                         <0x0 0x13 0x6 IRQ_TYPE_EDGE_RISING>;

The second cell spanning multiple IDs is a red flag

Konrad
