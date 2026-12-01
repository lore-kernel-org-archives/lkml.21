Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141946;
	b=TXgCJ9OD5N9Ft55wSexF53TUt1DKKmsT+PefdQVDiMwygCipjD47VPp5DnggSwrYAqtn
	 Eq6iLjeJTQLvX/RrWS4PNEeMpHPDPonwyP2xuW+wcZVvC1PkKQzUfdI3iDypqU62+87jf
	 2tVwm56Sh28yoN2OmywxullvP/WbKUASOrIlhio/lxC4Bd9WwzPUUcfAdHv3tFcCte6MU
	 eRWpNkOd4ysDl6c3N679jaF2eDQYbppJCacAAhiByZ9jz60H8S+m54B2JaaWED7W1Wm03
	 kUpnFWTQswbVl4FPa4Ocrucp5hMFYDAY45QtjM7hpwDJnh3XYnFdy7RdOW8CKBkQjbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
	b=FPGoCyQRIXkFD6Pm54hYfNRaHlziURSFs49d4Gx3WDQsmXuidPnO1w9SfSW840PySZqB
	 USqMjtlg5h9Esdbo+Kq0Bj/ozyOzPHUkJHwrwMlxuy/Frw5wYwW1VvwFtR7WAZfoPF9sQ
	 65nfqFdIIJSPIPsayEVm2ZcPK9jlkOlea1h5tYcLSaqlhBQ9hrQIQ5o9XOvB+aCHVnXxg
	 w8zgGO3dl2p8LX3LqNXScazvbrPAEFrQDzsXjaXkxotLLVgm6MPfVlGQKo4qpQQ6WYnQu
	 LqeKMVyoO0ZJgr2lJK1CcDcy85240gwEbU4EPBqWL/q6zZc3dvcllXUlJlSKLJmRfdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m55fQqOd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cIh+8mou;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA15C606A687
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA15C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m55fQqOd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cIh+8mou
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6mom1575197
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 16:19:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=; b=m55fQqOdALcyKCmT
	8pAmQzDronwmREfxwFUIC6//Stp7QTQptYElqXD/is/1vR7lsxQ8b+vRx8V//v0C
	m7m2h+5WToobQvNBAy+6YXKNkB961zuJzIOopS0qTtA3iGpBeivgk3eQsrfxPDPY
	nTpn5KXu9FOXqTIso6t9JGLuQPsyigMXbJ2GaO0VSS9R5PHgQRTukd2c+huT+yR6
	ydEBGr0mUxoesKESOvH3R6tAugQA+BJKJzfa117NQN7EFoDNMSH24dczLn2wNW2V
	eC06ONvM0Bzq2EfvJT7ZIHw8aUiajM38vZbKG4S884YiVad71nX3OAwVAgfSbsDj
	3ci5wA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa22c44-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:19:04 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210ec7cb34so144638286d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796141943; x=1796746743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
        b=cIh+8mouiUtOQ33+pmjiT4h6KT0g7LBzEN1esOQc9iaQikuyfs6JRcFAWhI/QrKo1n
         N0cR0KGG+M6XLFowTOOd67F8yniMrQCg3RlOCbfqXj8o7mRFjiT93xXHzwmipG28IA3L
         HbB9y3ycBeX6pRICeRIHoJf0PA9FG5tRvn2jjZwwKFezIPlCe9nQrl7hW7osrhwrMSuQ
         QdbAr5rxjWlHsjLDjyep6OaZfe8mcpdxyvT3ObbuaIMkz9qe+DY0Joy1d+wUVwbpHArJ
         N/d7Uy/VXz/jUiDNJzyC+3qFdDbT/j0b9omavlulhtnNV0qoi7Al84+VYQIjoFYZ7Knx
         DwBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141943; x=1796746743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
        b=FId2fDW0IZVzFVowXTMyIxQv0o61XuQJxY/8FmyqzHlf+VtrF8v2k1IlVOzhN0inKx
         1y1fU2pWfhXO4Gm2pGacdAPvwp8H9iihYvGCw9QuZkPZdkeBqPmh9TnE86gI44kIbo0n
         uR3B+R8GLb1ZuoV138ESdHZCJRULzaqLvd3aNGnCvB9C04L3k2j/1PaEPcKRTBC9wAbU
         Ii1mSWJ3R7CwFc6LUMuLhFMrScyufPCR9BBPXLHvPHyskscF8DTNs0QbfUKfUtB9TVcS
         zdIv7qQ9NczutMmEA/afQ1H0Zs0doDviQxq5Jo+7kwzNDTRgOhfqSzZ1lMgdj3XKx9D+
         feuQ==
X-Forwarded-Encrypted: i=1; AL+hErGw6mFxD6kOnGuAXPyip5cM+yT6tB7LuxQ+DE052eJTcEUmxFlxsi6rjEEDmDoUWnulUmwWNzNrMcjuG64=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OP2+0ZS7FdlqBPUVPICipJr3Tk5UO0dyBpuOLKz3JmDuVjUc4
	+i8wBRan6AMoyKYqo3yA5g7buQBDaOsvycf8qX40UZV8XnExQfYOG/0fNKk0IFqsrKLeOHaruu/
	Uv+K0Mek1FaSdPOI890Fr06UW7DjCRRKk+zFQoXAzgiBwZ5ol3QAvCEH0hC7gtwLBUd0=
X-Gm-Gg: AZFdTZdvJ/TYX2Brkk38Sd2u3eaaXh7IG9ZRM5faaD3z27qYGnn7RRi5xD8U5XkAOaJ
	Y6yi6qbdrvw8l7y26tELeG8kl7s3/RPfkOkb1qrNhgIwsw0D7mzDi6AaJG2DlZFQYlZB84hRgoY
	C7M8orn1XeHlk2+eUa7kD9rJUa9Qv2926GTSwbAAvUEdAxru/1cGdLcmnd+ZiOMLRD2a6D15GPE
	At3irs6LnX3wsahUWilxO40hgDQ9swxKLeu/r7ojqfxz6hyeTqX87MQ++B0fBVXIS8OpsKSi1bw
	djxL+Iy8GP50Gs92zQ0L7UHBO4nGFZMe3YzNtJxn4BSc/ITf7OIadM1Ph1vu68qTCUG1zLOD0zr
	9kBZDHzD5plxaljrq+9tHJE6ljalPTeXw+XTJRr7ITOOIrqQIduuI5U/nWdIVuHbWEVVa8wAwez
	c0ImfHqKnx9wYv2RuJ1LfJ+j4M0uyIX3klMQ==
X-Received: by 2002:a05:620a:6013:b0:93c:c96c:a5a8 with SMTP id af79cd13be357-949bab3f274mr6755467985a.53.1796141943104;
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
X-Received: by 2002:a05:620a:6013:b0:93c:c96c:a5a8 with SMTP id af79cd13be357-949bab3f274mr6755459885a.53.1796141942421;
        Tue, 01 Dec 2026 08:19:02 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38319asm2867169085a.16.2026.12.01.08.18.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:19:02 -0800 (PST)
Message-ID: <001f1f92-df18-4cd8-a08a-00ecb91482e8@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:18:57 +0100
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
Subject: Re: [PATCH 1/4] thermal/of: Add thermal_zone_get_zone_by_node() API
To: manivannan.sadhasivam@oss.qualcomm.com,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-1-b93a9feae156@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261125-glymur-thermal-fix-v1-1-b93a9feae156@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ef378 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=D1S0m3lUjtf2td8vFFAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: R9N1NYMj3Al9NUqKStkp7yw2ac9MzM-T
X-Proofpoint-ORIG-GUID: R9N1NYMj3Al9NUqKStkp7yw2ac9MzM-T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfXyUMN9p4Ta4ZQ
 DGs4+6ek5dnl7kV9BoqCn1Uaa5jjYZiOC3PbjS6+MD1os4VLHxPnArIhoQ6vt/pSN4hjbBnde7s
 5vFy8BMExD+xfbeEjt9BjapydoaIZds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX+tUvfAzRrKzA
 Nyo0gDvZam0WgfHTSQSv2dqjd77nuHT/5PGAS+JAhGw3cantpQJS70H1qlwUFndh3yLsThnN+bh
 lVa3ku8NyNvJuz2ajBXgBC7hnnrnroG8XQdYqNaX3Fh3Zbgju3fU/r5prVfk2Cte/1bkLMa91HD
 /x+LF0OOq5PzwP/n5BsNSEH0Y8dn7De8BbG4EEsz49q2C1ryryw9rnzDvrWy/SSbst4n264EHEy
 D6p6ut4hbjq+HZBQaCvPXWI63cIaUuN7AfJ7I2InlOWI0e1DoXIKVwDwNiTkdj7XeJUdwf6+Fr4
 3wXI+8fg0roWVbwI+c62bptWrUH/NvL2/UevxUwe6yNi53Fr1S74IJrZ09KHozyB5TinA5F27bG
 mtPwghK8RCHyNRNEnn7k7HcxCuxVxPlYWBCbOhU1EsltsdOYWtzqZxaNda8LOiPNL8rC8U98YNm
 s4vOI3PiVegZbtjERFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010064



Le 25/11/2026 à 11:17, Manivannan Sadhasivam via B4 Relay a écrit :
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Add an API to allow the drivers to get a registered thermal zone from OF
> node.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>   drivers/thermal/thermal_of.c | 21 +++++++++++++++++++++
>   include/linux/thermal.h      |  8 ++++++++
>   2 files changed, 29 insertions(+)
> 
> diff --git a/drivers/thermal/thermal_of.c b/drivers/thermal/thermal_of.c
> index 9e96fb1b033e..e38f67c19c8e 100644
> --- a/drivers/thermal/thermal_of.c
> +++ b/drivers/thermal/thermal_of.c
> @@ -530,6 +530,27 @@ void devm_thermal_of_zone_unregister(struct device *dev, struct thermal_zone_dev
>   }
>   EXPORT_SYMBOL_GPL(devm_thermal_of_zone_unregister);
>   
> +/**
> + * thermal_zone_get_zone_by_node() - get a registered zone from its OF node
> + * @np: device tree node of the thermal zone
> + *
> + * Thermal zones described in the device tree are registered using the name
> + * of their device tree node, so resolve @np to its registered thermal zone
> + * by that name.
> + *
> + * Return: a valid thermal zone on success, an ERR_PTR otherwise (-EINVAL for
> + * an invalid argument, -ENODEV if no zone matches @np and -EEXIST if the name
> + * is not unique).
> + */
> +struct thermal_zone_device *thermal_zone_get_zone_by_node(struct device_node *np)
> +{
> +	if (!np)
> +		return ERR_PTR(-EINVAL);
> +
> +	return thermal_zone_get_zone_by_name(np->name);
> +}
> +EXPORT_SYMBOL_GPL(thermal_zone_get_zone_by_node);

I don't think it is worth to add a new function for that as you can 
directly call thermal_zone_get_zone_by_name()

