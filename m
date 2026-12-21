Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853124;
	b=bOaFjpKKIhoD6H9DA8kXT5UsSsB0Qoe1kF0u3VwEsw82NowrjZl21VUoAFqy9bgwyQMn
	 y+SSsS0nSk8JTqQM35bbQ/s/iO6eK29yXrsiOw01HPdQaZPRlfcUDY35docKa2dq8ExQo
	 rjxB1F8u23GLoMh+XjSBLzJzgozkxa1T2YoXaQBPHU8j1GXFyeWY7h1Na2ekxviduw+Zo
	 nX4p/kXvv06dBFHNEAj7RDdEBU5GwJwQ6gIyoWNK+tmESmKG8LQIg/MCQs/8O+K21Or8f
	 a5sPAp3nRvm7CfrYXfU+D7c7J4apSS0WhjaGOKXT2cjFz4RzvJDlLzcHLt3QZOYBASQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=;
	b=P2Kfkb7dgqCe2awABqfPokMV7KDuzb1s1TxTp1LbKRs3JhoR6Ji449Iv08gWfTnAPc3+
	 go9YhdSbw1yQfkuF1FhSdQgHO0DDJ5mTlvLhwA/X5CRsR4PWZs/H0aaVu5J3pwmxPTlwj
	 ASXsRcP61vCwZZqrFUMqBgo3a+Bsg9HkxIJp4lyrsbGoi38xYXZaJEEOLpW6AT90L92BF
	 zKXPjai/0/i2yzVua7dbYJzd9jYgIGfK09etB8yD3J3b4RtgoSHDWglzSo+qWnvMBZQtX
	 wwzvY31Yp+FPcXFYsDtHAppDWIHjYVRjH+5BOQbbe0YbptI5RgrfNSmtad86wzFMEuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PcKKjfNJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqRrPnt6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2232606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2232606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PcKKjfNJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqRrPnt6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV7cu3294990
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:38:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=; b=PcKKjfNJBATUE4bb
	npJ2HLktIO9R/CE5TdUjFll/M8z6pM0Ion4bYOOeMqs48nOGorMrE+0TSvQdqqQD
	DQ4rAvXjQTsa48PrNs6AAyGCVaRZSnLQKy4yZu60noAG3j1hk9M/LicEem4Bv2HS
	jVs3PRJU+TXFnotoyYJSdjN6vJVcDUZV0pT/a1wkabihd4/480i3ovSNZDuLSrpt
	lWJw/yrU/V9yhOgF3TU6bkPq/1ntZdWhfthP9Xe1rKc18wQm0yboib44B/KBub93
	gbDHCgLsPPpNlYHXimY5gDsRu+HgUW0xZPYXFI90lIFv+818JF2GURw+D893VqsD
	W0K5hw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qs1q3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:38:42 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5608667b2e2so867641cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797853122; x=1798457922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=;
        b=VqRrPnt6Ltxy27fETabb9lANXVdliMwGCHT2E8eJOD7XzgfMpVWTjzliXp+wWk+gBh
         d6eafDC4n43mGY+2cPFnHI2M5BwPRKH/60d8xoGKZn6EFAFUYECAU0c/LC2eVn7jMddv
         iRQcY9WJ+Lo/tOVcoJR2zUWtd3S16APwweN0xkydiE/R5YPKX8Z6yZY0a1d4FULPAagm
         tMfdHnqUkO6gwr0XrcqDodNGnnbDV1aXP1RYWICRclmfxGZIAYKZHMxaLjzinnkfcLaO
         VYLNluiUeupMSe8Is+0wAGDmT/B5y34vcljNhRzn1DL9hcznuPJOA/pot8kP9DqtMJZ1
         yegw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853122; x=1798457922;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=;
        b=nuCRN0GyVrxrKWkDP7yJJgNR9ukI/PJz7wAO2w2LQlJturgNVmn+hPe/60luhzrA21
         F5erJ7b24rGYqMiaL1GE14g9+PrtNxIoEkBPegKJJdUrfadDl9zsCG4pEdSiTqTRGc9z
         0DbZu/6S2UUS08R6bGzs0bY2GPuSSzp/05KAROYzDeuPQoLd65NRWPrJ7RsSZGfHD4Ji
         jTHKIgHyE5P8FN03/Ke3rs/TWzDL2Tg7dkBd0FADP8NbvaHcRXrvlt8+yNQWqanht7eU
         wQJ2KM7jOl4i0P0q4ma5RBU0eQaOG8e7uEzV/GVpZVJholtj6uv5ktjAU0i+sN4U8/lv
         UcoA==
X-Forwarded-Encrypted: i=1; AL+hErEcxOd4BZ46SJOzLVGTcBHY+vPZlNoWr4qgLyVXAxpdQQeB+cwPOL+LdBkHEk5lg+hTRRNtTXynjTnK2EE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFPcjONzTBBZc6NausqRxmRZAAsfsC2zgdMgag/Q2YKtdSe495
	o5RUUP5ofDK3H8wfIWH2WZxfIpGa4CqIb+nY6Os7x/3m2v5Xm4d9Q/OBMBwclHTCOn5JAhgYnmW
	YfF+QdZ1Lp8uK1Zkswlrqpm2LH0hH6zxsgpX1s40R0Hq5qk32gjxIy7dej7GQo52CT60=
X-Gm-Gg: AZFdTZe1d0upG2noi64btzoNqBiWBTKrUIPT04hKs3j9mrwjMnQmTkUZl5eQf9fWTv7
	MhnayP63gk/ENBZTh07pY+81jsgbfmJDZJGWTyRLrCP7BZw7GtB0HnaAEJws9QEAjw2tVSKi8Go
	b2WQXukKMCu072zOF/Wda9J0z363ac3bZdAl8sqOcEWWiO11v3qX3jfjJiu2kFG714yf9t3b763
	IvDJkWb/bDI2RG6bviB6E4ZmHcW7X1/zHYpwee4ICa3PgSawIi2x+Gnb8RVtng+Mgrr3qBRuyHr
	g81f2fuwds4J47rhLSK+bvPwx+VhtUGql5MBHHiWPp1OvUjjpkYyVEmngJaBT1v2nM4GUWQRCjq
	0dGvqenUQkw2arO4DJPYMln6u4UJNhBqDMfsTlDU21hzsnW49olh39yhTX8AQYewRaKuc0VulVu
	WcD3V5EQ==
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr56884711cf.5.1797853121847;
        Mon, 21 Dec 2026 03:38:41 -0800 (PST)
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr56884281cf.5.1797853121293;
        Mon, 21 Dec 2026 03:38:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3168sm166228866b.35.2026.12.21.03.38.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:38:40 -0800 (PST)
Message-ID: <7d0776b0-a40d-480a-8df7-d233b7b9e399@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:38:37 +0100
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
Subject: Re: [PATCH v2 2/5] clk: qcom: Add Global Clock controller (GCC)
 driver for Camano
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: esz64UExI_zoCwU6kLD4PhaZ2L-LYCpg
X-Proofpoint-ORIG-GUID: esz64UExI_zoCwU6kLD4PhaZ2L-LYCpg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX+aEqDSTDZnOK
 kklO8mHEd3biKuv1WF6pqJuIPZjU7qH5imCinJoH0F6ViCiY4VoBBxMKdjz9kbQiZ1e9uCi9pnZ
 bI04of6YzEZ7Z+WQw4RxPg1UHRkfZdM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX7BktAeslFfYn
 XjP0teXLikcUtws2bh0AdlAXjQqygiqXZvJih2JdRhtmYGjeil5N2NFsCbnVANNDEUKTHFY1unf
 lBKr0KVW+YYXMOK415Mza3S0JeegCpoiwVTj+YcNhdlntZ1otkIKMhyxks7EwbTBoFxoG+S2cPW
 DcAYrNzkMb9dmgV+E5UlJfWrOiJgof2G8OeBHaZv5id3c8TW16t3tgbqiUKihBRFXdEw6MOv4bt
 9qN7++XUcnuSf/Vnl/gbtU4+cpeeucH58wk3DIVGBZKD1jdca8vCImJP1LgOr++r4SlXUjXqOJ6
 TYADszmCBEQeZyj5wCe5oMAWOo+OJk0nUZaLA55uJ4eBf+Q8DbgFOP4jOy/KMHUntvX7QDHowyq
 jKYV7HqgVrY7+nR/keTExoGXGLgo3/OoNQeXfOe81AhQexokeEt3FNTnV1rymGz6vHH9N+Q4MX2
 arN7cd7J40AAJiWBHzA==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b290fc2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/18/26 9:43 AM, Aditya Choudhury wrote:
> Add support for the global clock controller found on Camano (e.g. SM7550)
> based devices.
> 
> The PCIe GDSCs are not verified, as the only Camano device available for
> testing has no PCIe.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
