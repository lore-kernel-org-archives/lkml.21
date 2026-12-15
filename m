Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320654;
	b=rwAvFKVQ7J74jTtwWVrGdGZAmut6njWQcRjJjWB9z+bommP6bjvdHEMOThRhtucpvTf2
	 0KPd+HqenaiisRKhm57oabReWw8fWXhcRYUwa4XeSnFLqEO/Ib7NOAtnpQV5I9ktzFBkE
	 7Ys/uKEqXTI45X7AzBEk24UEL3g03G6rQTxL1obj/MgUgDkbsTtnp91vzQ1luGuaPGfA6
	 vC8GTDxr2WbJ6cI322dA/hwvvcSi9ES6Tv88wQxYrmhJB4PNvI9G1hbg4dQ9X0hhRbGF3
	 yVdBJoEvUCHg6ledAq7aDcjs7H7FLi6p7OfZqQGrri247/CPFT1ZwBtpYx2aMWBV+tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5dWBMprUJjvE/E9egm7LtPkgYh7auiNGDfFgL7c5lnw=;
	b=STcNZYm0Y7shwrOekiwB5wFqZK1HpU1/xCowaQtm/vlVWKurN6hBp2BgAJSs0h0EgP4O
	 UkDlGT0MaJOV6ToeHnd+h8MrpI/p/1h1xJA5J4kZogBeZC8WcEay3Vo2YU4E7f4JaFbx/
	 kJ0IGMKZVo0Ji0EXXMzhKe0jfU+afJV71sd4nHbhU5YzXUnFIqW5wSM1XOOzO/R/U8AO7
	 IX4Tf+ND2We+eegwfFQpd0klKna5Pf9LX/3lJ/nNYumNApmwW3Jif5yQYzazEZBhNqiSy
	 xihssFhxxU+7yhvkVLFCyu0pi2fzvFKI/zrupKsiIZoc0gStR9GeLfYqQMl10cpUR3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kvdGMrhv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfmKR8hw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E20606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E20606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kvdGMrhv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfmKR8hw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GmRO726508
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5dWBMprUJjvE/E9egm7LtPkgYh7auiNGDfFgL7c5lnw=; b=kvdGMrhvKWWoqd8O
	Ui2Wd1y9kTeDrSVMysbKBhoJUia8j0T0TixY71Zv2UsYTKEPybS8TuMQP7M+jlfs
	ASW/C9Pa1zAsbMJKErqSvq30ZytcFRfO0Yf2BfkLIRMtc4dwC5gHPZabsrfLcEEe
	TYlohu3o+BLxiIqU8AObZiSAe2OjCmFD+X0gM3GSjTBFw46FPARMYhNhLOFlTi+V
	aOrnaOBJZzK4HYcYSqSp36XbR8MpRyNhQXi503sjRtO5cqs+g9lvxmP18JVEmcGc
	hvkHfy17j+UiOnY/9BvzHe4uBB1RfdbWaMw6hyTCwXgd4jUAG6UoBnSP5i4NGS/R
	Z+vORw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhscu6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:12 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040c6e0ceso6095155ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320652; x=1797925452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dWBMprUJjvE/E9egm7LtPkgYh7auiNGDfFgL7c5lnw=;
        b=EfmKR8hwWEEyKHRxUizOHj/NXbhtniCLACda2xsiA36k9tI1zRRKP8Fu+Nn04UI0CY
         M6ceoSdQ/a2dp1oxQC5yNTuJW7qhLvZvF/lUyFyI21HP4Q5fns7wjlCcruMhkN5J090k
         2yaP0hq25Xw3F0UV/H1KOsT3GxbfSU8PhlEv9mrZlHr9ponOwcKjrY9d0f9ZC4+SmhKR
         jNC7x7tfUEvdaVZ7Bqv9KSwlJNVChf+kyRXRLddM5eTO3wElw0YrRcbXQgAYL737wYZe
         hQ9PowGwUZmz7j/9m7HcpiQGE+RUoyBiVIh//xqMmhyiEx4ElZPM8YE5lgU6fLvYDsKA
         YEMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320652; x=1797925452;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dWBMprUJjvE/E9egm7LtPkgYh7auiNGDfFgL7c5lnw=;
        b=mwCpHf8X/1ji0Aq/AARCnBdzYBGoV5Seq0/aUJ5paZnCY2NSiSq3Ct08h/Pv4ZK7Sn
         6iwrpfBKQZkSMQM1ntqGqkTfmifzuL5nDhn8ZaDKqzyXA0+HgWOAO07zWTBMR+XNKkmo
         Cnl69RwvSPKhayB7lb4bMYREoWuqcxe6WsfnxV4OomGeD/CXMe2jodwNXNpGjSBIrJGr
         A+N+sftNicK+J6x3M32LC7xNpzSYv4ThXwER28U6Z0hfff2AxxuJHEko8kbvzRAi+snB
         YLUjCtvmdPKZZqUnm9Q0DU5C5VpDufBp2gfJfhNoe9reCgE9WGmwFDBsIsn2khO9gs9k
         KFFA==
X-Forwarded-Encrypted: i=1; AL+hErFq3YfSYDFCmiYlRTA0Vvo1382R6xcjThD9c5+i66qCYo6bcGOEJ6TUmRvEzYfv7w11f4We8MwZVvZ0o+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyT8xiVvnu+eJcXSr1YY6R1CMrcmf0qonVQfV5MlX81LO/i3OK
	hnVETkTfcTXDDcP86m4SA1E0y5n/aaNPtLWe485EL/E5wkoL9Jda91gmlbvoPHJKDZXMmol1zJ8
	KXy0weTAvjyYA05qy6hKTOWKfLhOnKR5re6J1JsQYSEJfYnV9sq85ksP3w3lpteae5FY=
X-Gm-Gg: AZFdTZf6yg4+5lFy+OgC0IraaRumVVuN6ilMCe6MYQRgBM3nLjhrkOTJrfZ4//8Dnm/
	kknkOtv/ikkJFpts2GtIAZXDzTnk6y2qGxgjBTXLBM4tB3Bii0+qdKR9/T74oXAyqWl3hBqTV5T
	6MP6Yy5BT1LfoOAvy1X+rkEZhiRlsOZ/MB/r+OxRIdv+5+LPNYgGWTFKmVXVVF42+ljMPG5Atyo
	/K5T/UkbMQzaW3gfzhq3/i9hu1N9f6dQ2DGsXdcxTXZUvboqmM3NawDiShFJ6C2rHYNW0ipw8gM
	4ynnfaoUMLn2dDrOS/d1w/vSic93B7qSktN0M33ragec7DdQYcU4PFMK1Gnaho8HjzbF27UWUDn
	BCp6+KxcWhta5o/fMBQYsFyVoUr36YHNdaTP5XUAMHTB9vGb74we6YFVHbkHgFlTyuLEBcF2/76
	yQu2q7D86qP8OM
X-Received: by 2002:a17:903:388d:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f5047b693emr11455775ad.44.1797320651920;
        Mon, 14 Dec 2026 23:44:11 -0800 (PST)
X-Received: by 2002:a17:903:388d:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f5047b693emr11455555ad.44.1797320651277;
        Mon, 14 Dec 2026 23:44:11 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm11533885ad.28.2026.12.14.23.44.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:44:10 -0800 (PST)
Message-ID: <079a65e5-8c1e-40bc-89e5-fd104ffbb871@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:14:06 +0530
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
Subject: Re: [PATCH 03/14] arm64: dts: qcom: eliza: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX/+9nbzU2+Km0
 YsWhw4QqpMBQeWCqzJCKYZALZf2Z6YbXcoMuhuJrz38sm5W1ASgsWfd9eZzIlhPe1R7nCrvWnaw
 E0i+eDmInVbitSUghjFhGWCQsE1d7PH9PHUEhrT96o6MAuuTwy2UwhikHyvOYbed1yrysG1SyjX
 7q1OqLnL0QUcMofaMv0boP7frsI5UiRu4kwWwkY0uklM7DKM+GhvWhP7jCxmM80kkS6N1ry1Aq/
 Lo8E4GSo27TNn9lG0ceg/hPxVz1oqQ03As4elHQfYJdB8/UD1BN8VEaGofiriMDo6sG6JnRg/Vc
 pm9FIXnfgoUXigGMYiJ3xaD9HRCg8kZa/zLBvnGP+NxOzpy+T0E8xZcNoKDj4OtaoNdVQymzBuk
 KWh1JfJxdqX/PyynbBhoqIVZFLcCgKjRhxDMRoOo94kAxHwUC1y8e9iS7Fu4jNmxE9vILj0c5ll
 DJFASujTE7FF4bRvdIA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b20efcc cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: 0NadmrrAJ43eOpj8apCDHvBRCNcPGrMq
X-Proofpoint-GUID: 0NadmrrAJ43eOpj8apCDHvBRCNcPGrMq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXzt58oYlFaQr/
 giE8lO8SkqX4kNX2E8GJvU0EkzHFDfLZupEp7kAn/U3XDsiZUY1wx8rMKvhkwPim6NdKAGO7GH+
 8OOSGweK77yTrKNmzT7TWmjaZPDgkMI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 12d7f2067e9b ("arm64: dts: qcom: eliza: Add FastRPC support")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
