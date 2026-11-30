Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027077;
	b=PzMSLEKc5ziIhEJ7L1T8hX2NNLcHMwABS6ahTyCwk8T89G45Lqn3focDtGsPHOQwrIWj
	 jqol9vhMd/HI2NlzPUVit/iSQ+DWbcryFmO5D15VYHFD17OmB7LQL4muFlKmYJOwMKgwG
	 itwSxpVEWdcxCwtJ5bm2eKgfzoqvLKBgBfWekn9gsUWB4p5vMwMAJ1mBa3w3Ol3aCn35R
	 j5AZ599iWkdXeHeAChdIi40O8zNz2c2O2WHPmfudScfhAK61ejVE1xwnMCib+5+LUA8//
	 RksKvu9kTO2iZJ27Ro5NiM6GnvyohuqvAjEyfMkltCd/tRUQys/Zbe1CNtjIxhhmpWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027077;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4Kpflamj2ZrXz/V8M9hVLWAZR2cXIEj39g6CUutUwws=;
	b=nfrPX86HJlkCE8tIhgcdpIAmO10DI4SVKqCOqH8J8gDk46xP+uYDjlX2/ORQVtJaEkjr
	 p1EsJxKk8UURUAPz4nJJaVbeAQ6y9KjVpDAGnv/KNiLI5WpxiBe0R1Ro7hlMPF7RBtav+
	 bp/4jzI82Ze7Gn79hHcKZ4OJEYkQo/0Lb2GNS2qaGesjdtt0goNHdeC097f03JnWQ06bQ
	 2LACQlHwCPT9kFbU7SfhtY3OrI+C12VjCYDWzvkvziGi8U70bKjX9KIeoa+HwEkDa/OXD
	 yTznWA3WrS7DjCgTyQXr4qMnGjvtRjb5TiK9aSx0BaaG1BwDJ6ep7N+oeAQeWGSfi5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TKq/kLh5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+PEHMVe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC5A606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC5A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKq/kLh5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+PEHMVe
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GJHi1808433
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:24:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4Kpflamj2ZrXz/V8M9hVLWAZR2cXIEj39g6CUutUwws=; b=TKq/kLh5eVfJMz91
	watY8bnq4zTm1DBFU3gvD5jkYvPK9kXtxgB62fWQOkzFvo99kQCTK2LGHK7cZD6B
	HUOFlGWz1jh/G5fSpGt0YDhbCLdC3FU6t2TXPp1xAA4Xhf/NS1Ja6sNo0RgsAbRh
	xk+k3T54vYbkEWJLgczYiG5sdvGuF0sRYuh/cPDxv8t1nmYJbXcWVEWsPHT7t678
	6ymn9um3VLAV8kaUAW9kZKeSQUf9yBdDLmsR7zAHaP+ZrfuGkKvCbGZnmlR+Wcmg
	pYoSct0rp7xCLpJQasYmx1ttyedJrDP6fDc5U0p8jfWZxmgiD1Ng8kGqq1PHL7iq
	MEp4hA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u5cdw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:24:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94993a54a73so91740285a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027074; x=1796631874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Kpflamj2ZrXz/V8M9hVLWAZR2cXIEj39g6CUutUwws=;
        b=L+PEHMVeolntFhvhuPPqMiwbH3HXvlZcIYTMdNhFuNEO89e4+Wbhqo4gxW1m1mELAA
         +RYgKldisM2Hax1o9OcVh0/KuzGzkq8DTVSaMlA514tbvkuw58Z/LDjtoPZLJuxwsJ2x
         k6vA+GCEBHSOBQY6mlAgX08Agb+iAiTfvazhjxQDd7FYgpEq3W54B3EilDnTqTDYVjiG
         9lRhT7b5KMqN0RzmodTvvcJXl4AIrg352GJ5hluIGqX8i8vfEfTzf+j1D13f2vJmfwlc
         8rwjdk86GTX7uwjh5xhwZrvilexu69s4VmWBnIZQlv+L9PGuqYvC7B8LBMZ9H6Z88b+r
         /C+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027074; x=1796631874;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Kpflamj2ZrXz/V8M9hVLWAZR2cXIEj39g6CUutUwws=;
        b=JVERR5ff6TWebMVei/cxAwoqaLOhb9ThAwVhhyPyP3v4RTyMufN1KIF74La0/0gl4g
         NxQIoorGqKrE8ePA1z27b++r4HAlA9FrdMh0e1swK7LiRDJO/HCTtwf4uEdMcmJT5QR5
         cib4fesVkrSr36UE+06UwL91raZIq6oQRhZMTKV1Jqw7RTZB7KzrDxpATTY7Ynocrd0p
         gSIlNdexI9zP+o6jmR7BoeIaEnjWCxA7UXKrL1DygX4Z/PIDtYQiTkWn/lGVXkIkdM8B
         DYAjnN5keTAuHj8tRRVekvd8jpRgLKXRP6hWfUy3kjLq+y/CXRk8EVJ7somQk4zIbH7Q
         4ifg==
X-Forwarded-Encrypted: i=1; AL+hErH1OSiIQxrWUt3ZEuTnq9IuzbCbvqjiyAgEqNjjPdI2dUwQ4DDrn4Fa3/kvLi2nob7tP//iIRV8tom+C54=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hfvQmAqIMv5y4gg//peOdv8h0hZ2XpRXtoDDQ/rfLa/zrF149
	AUXgCvURyO0vHDVLzLeTPw3OubNy9jMROZnxPSTuJGliPLyZcksEz7Kn1HIXMaJ4Wai5auKRvZk
	iEWIoJhS7QiCFQLIQuE8Jsi9UnXMKAid7oPmujFrV9fpqsJSEfTGWyviuMM5wqc2Y8xE=
X-Gm-Gg: AZFdTZdVaHKlRxjwpav0+kVbLsj04Mvv4jbrvNSuT1AQpCo+yPAAMM4EwsFApkk09U4
	CSvKZWTuwXleBkz8LKNirUmU0zCthlUi2PWYsvkjrXKUBbqpBoY+j1LRJ5gy0CAbIL18NwDNa3o
	g961z5gH3ja+dAtyIYTgSmFQlvlLAOAZen4zBE8N4yOkCLnzurplmkICqdWBUDiAg1y8CUFMD0n
	aYwH2z+nvz9l+AiCXo4tSwEkbJWv02uvHldPdq0L8uQ+522P2HivsO4rUfkh+MLxxCy5GxPszud
	FikmrnivcNDtVdLN4e/xDVSSt5joiuwEUfuRiv9kql/0BtdFcZndXXCxyosjL7JW454r+RzVXuK
	lTAodSK2VvKOXrznT+y2dB77HM+2+BqJnNunmTXaA6Mt9wQRagTIBQCbBAU/AT/cWFkJV/Vg=
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6346998685a.2.1796027074029;
        Mon, 30 Nov 2026 00:24:34 -0800 (PST)
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6346995885a.2.1796027073569;
        Mon, 30 Nov 2026 00:24:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdf022sm1120823766b.67.2026.11.30.00.24.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:24:32 -0800 (PST)
Message-ID: <a003aa69-e8a1-4587-9858-648c1e232b6a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:24:31 +0100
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
Subject: Re: [PATCH] regulator: qcom-labibb: print the real error when
 registration fails
To: Cong Nguyen <congnt264@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128164047.1831945-1-congnt264@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128164047.1831945-1-congnt264@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX9f2cgAWfwJmr
 HyDcBmcjRtVBlg44Yt7UHo8LkFctvVs7P1Yip6V5CKtRufN5L4YbVOJbKTqYuq5G+2Ei/daBNxU
 f+lO3x2fGAhNBY9xeBPQE9cJa8kTEx5GqzLuCEWUppHu+sRoe66u4rUOMTvSCcQ23lKmYuFcoQ8
 mN7Pwm+hQHYXxf3+UW4fkZ3UbQdd3tahVzuAG4IHWwxArlmxdgz/O9i2JJBkCQmJZ3+CigwyAfo
 34w6IOiL3nod0m0o8aEs+LGt++oDeWldw33bNfcZnN5g3Coh9U53IkFA+AlDSX1WyMYIgalq0hF
 577Y1tWFEm1Rj0mZ8HF/iC92MwdZ+OPK7Pal8h46TavOGwEk8hWx73gdOz2c5BXzzGrDH2HXUEY
 xUtbYAw8JeOgecZnRBeI/qEdQrRpE5VGfLTdXQALcHvN8oL2K+IIP+VjgSJsQwbBLSThXf4CqUw
 f0/45HqEKwJpbShzBSQ==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d32c2 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=7CvmDvwtegL9in1D358A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfXyCJ96EyFa4rp
 hz218mwUg/6mm2g68A+4Kk5PrszSFZvCAivYgyQ38NNuIoWug0x2xZnUraGsthVxx/bdHcJ8yg4
 3a/wXIJKPiaxSofFFnkYsypsic/lhXk=
X-Proofpoint-GUID: sm3gr-uXJIX9G7hVUFYEUgd0HVV5H73W
X-Proofpoint-ORIG-GUID: sm3gr-uXJIX9G7hVUFYEUgd0HVV5H73W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033

On 11/28/26 5:40 PM, Cong Nguyen wrote:
> When devm_regulator_register() fails, the error message prints ret, but
> ret is not set from the registration result. It still holds 0 from the
> earlier regmap_read() or devm_request_threaded_irq() call, so the log
> says "error registering lab : 0" while probe returns the real error.
> 
> Set ret from PTR_ERR() before the message and return it.
> 
> Fixes: 498ab2fdf855 ("regulator: qcom: Add labibb driver")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
