Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039475;
	b=xjg0O6Ti4U1HKp3V7137K/QnyWaPKVpxdotkXr7ujde5427X/dFeOtQVWLvzw5M9fwlb
	 Xf0sv3u3hV23G7MNXdt7KZi+RB/A9tYjW2gEj9KRuD9vQ+QbQXmIdf4kF1D34qVvhnoqv
	 2sdDBm0T2SqW+k/3EKtkZEXv02u6BvVHAOWHQtTc3EYyRmYdDgqySHSp/xRe2NJWsaqhZ
	 /T9NGol1civA+5eryTvXd6G/4OFyjq1Y7uQbbA5nn2yHwCXkRI6gZpfFe0CakKgPNIfxm
	 YUAV2NvbwPzSwxIQw4zPxk5mj3XPmq3sg1qRtonT7I1D/Jedy+OUnODROFsVDlCQJ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mOvEFP1449mT1W5cf5glpDg7KHxPYXfrf2GzUTCtBIQ=;
	b=hGa7OndY95tC0qOtEVbxDGy7ACpnoFrvYzod5+5YZecpDyCy2r73dJNv4Lmxxp2M/fXo
	 Pe4XREHN0nKkasw7WGmgUv0B3wy8C21qkE5eOa4vgVsnhJNLjj+WjFKtEh8rT3l5b/cL4
	 B/oBX4kcoOIi+NEV5p7BOUlgEusYksbr8xk8sST6ABJvZrqhbJHnPSFizEgcLe7qSvAmU
	 3AT/QxrlkP4Cb2hTRaeh33spyaPLYW5H1fjr5QZqKQ3SKOffE36eMXs05Si5N2rAWl5OX
	 jWGtOBV108s9TObsWAmu98lXtmoacJjcAkFj6ZjpY/UTqYu6mo5qjwb2dH9iqnr9DjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jq7gb1Ue;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NiQdf8aj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F409606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F409606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jq7gb1Ue;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NiQdf8aj
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uqw22375734
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:51:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mOvEFP1449mT1W5cf5glpDg7KHxPYXfrf2GzUTCtBIQ=; b=jq7gb1Uew6zhbwAL
	CyUjCU5gOq1kMRMRDKm8tG/iK/p0hmhYxAgzhmJsCuShv4lkt+Y2S0f7bWtCg98H
	GOP6x+ND8n3njKgNqLYcoIfNLhZ2Pq7bk/+UTwVd1zkOO13kgQ9HnjUv+WzTWBaB
	nMRyj0vKIEnCqypG2XYEAHM4hmxDO+NyVtGnp44t4TDNu9TglowGvdJf4BMI5r+F
	W2jmu94wFpBKgPpcF+45R7Ct9lc0Sn5wE2L40I3XgQ2AWaArTFedXYGwXfGk8gTa
	wOplHpjyIkaEdYJpxTO2z/W1dl03VX6L0ATZZOcYyJJdyoSxOt4qf9XdoE8g7WZB
	ScTZSA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rmbx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:51:13 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9212747f4a4so12081576d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796039473; x=1796644273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mOvEFP1449mT1W5cf5glpDg7KHxPYXfrf2GzUTCtBIQ=;
        b=NiQdf8ajL0f1XidUZwcnUTQyrXMx/SbURwgaIXZB+z7zps4jFth7xQPF2evFXBYn27
         ltWrp2FTy9763FSvLTmsexNg01RB52AZTAEIxAWeNr8kbnw4nyww9wFzH4c4ujzupWIW
         LU3bzsC8efPtYsuVRZL3mIwZygp1l2oPzLrhano3oLeeTzTl9RudjZ7hcaXu/7iLkqii
         YBdnS5RrhjvjeqPMsrRKHyGFki+3iX3aBjcV6RrLFAJ5PvYrJnXxmScZr0hMDYQMpLv1
         jj20acuQvRQrIWnK+GueBRY9fwniJ3G6OEPLy8q39wPaiWhgUeV2B0DNLPgAcUx54XR+
         J/IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039473; x=1796644273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mOvEFP1449mT1W5cf5glpDg7KHxPYXfrf2GzUTCtBIQ=;
        b=f08ndRfCnst5zrdTGKMGc7+Le2l07+KlWmD15gPK6lrk/jOHo+jb5VtsRC7t6c7eYd
         hXRiwGPTYD9SBYRQgIOAL8lXUIdsr1gDvc3xvvD0pIVwIQX8e+aMFc4Oqektigy1No50
         q7pu5FgDB3fHHZlkEQxnMRcl6KdQhmH1XTmlXQRIYOMejSeRdvo6py3tpTnR9LQSg+er
         bVlpGm18fD/PQsnxqe+xiIXZ3m8HPRKMnxuvpZ6MUJ8JiBVm2Fx+/mof6+bE0PtXgBWc
         QovJxH1V4gMRUdtqaPPHiTrlVepxC/ETnTOnPTDCVpEZ9qeW0j5BYW5cRWJPxdSblxyp
         dDgg==
X-Forwarded-Encrypted: i=1; AL+hErFPQ38dTKWQse0PXVNea7czdw4SWsP50z8LeJjV2kM3KGaEcyfFzz5lUj5jnLkRfCJj+k24fSnN4LAMU9w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZtyJv3pnj1JJ1WIp22a3/uxZeU3x/8ERY36zB4syqw2rOq5nK
	2sG7mfwCzPvqNnYlPDaJXEN7xsDozCL+lox1NPaDRTGBEvrhYJc/WBOdIhJa2G4u36uKxvGGbJ8
	TbmJYNVfAeyNHLRoUXXi2hJPEImvu2VKeX1KNVr2RNYUjF3RNIvY3Orx3LidkzFFUtTU=
X-Gm-Gg: AZFdTZdEc4C9qjFJWy9b/1W/Wq8N5YEn4D8C/IZ0mlMmW1D8m/Rf0yvm3YkFO6uEHWn
	nVAEto1PgOeQcrvPy2SqlkRrAi+11t6sIUpMXKsCl91N+DwitcrOcuq7EgGfPG+eGU1R62JWPvn
	aZZ/Dj+KWSmJCPVBOwE39E7cLKz6TGiIP0u5U+xCc2TR1Is/T2ef/8dQS6DO4YU1ZYymOixsm1m
	yToVcKJw7x7mBX4jgQjFP57n+crQxvp/vRXd2bShc58DCKa23rBnNGfCJ8wnralIVn+6MBj1LXZ
	bohWRqRUymV8U5LrDjI8di+zbMds7sxqBJY3Q0Mok/lrZswZkdzHd6cKSvx2tV6piWCM+MuwnaX
	AaKHsTROtwlGJtr/wVJaVdNVh0715a9YKwVqimC6Es3z6qrrL3e1EGA6NEjasICHzT7cOe2M=
X-Received: by 2002:a05:6214:21ec:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921349be90emr817625126d6.2.1796039473378;
        Mon, 30 Nov 2026 03:51:13 -0800 (PST)
X-Received: by 2002:a05:6214:21ec:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921349be90emr817624526d6.2.1796039472859;
        Mon, 30 Nov 2026 03:51:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm14405285a12.28.2026.11.30.03.51.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:51:12 -0800 (PST)
Message-ID: <26d867c5-c3be-4b40-a958-7e43e2f4c3c3@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:51:10 +0100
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
Subject: Re: [PATCH v5 0/7] i2c: qcom-cci: Runtime capability detection and
 improved read/write
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: uX1Lfh7tbOpTs9CPSuUPD6waoUY07N5Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NyBTYWx0ZWRfXxCX2C+2xpyac
 SEbxpKBfpAOuq0zskNs88Y2/XM9dY2X4b7X0+J8DjoSnc9pJQwFJjjM+Bf+627HmvqBOybn6I7i
 qhLV7I6NuKPborPcwEarekrVpS0p/hM=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d6331 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=eBevWOtCXoc6O04Qp4IA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NyBTYWx0ZWRfX8v9OCLxgpHcA
 xoF84Nz7fDLNbUZ7P0wm+M6RU2hruY9nfHtRJw1nkaYKINZxSbB3SG/zZZ2V3vKKer7jyP7M+/W
 ya6XWanj0AEXxPjgWTEt1j0D7vubqaYB8qxY72gyQLajZAihtBrL2nSDsWnDmJ8opsacaoHKlLH
 4yjtoYAOOYRgBJdYzTCh8QsmBjJpk3Lg2FDNm/xbrPRaFiHIV0pvA2QnN3Z3yWiR+3Z2UAoeuPb
 LdQYxsLt/sqShNpJ948E9c/JrnHhjbXEx/BrZAKAmgX3OcC6ulRuUO8PLdurhsFg0NpKamyEiFN
 kndjGHXFqDtzWgoxKlBkGrqECk4+J6mLww/cXuf6lajNf/xYbSXpK6u++OQZgPmFcyr9D56TV9m
 N3fifGuwlmBPmDz5ryYWSAEnHG5LvB1AaqdXV1+Erugt95DpEEmroDvUdHCqFUFqeTxLErikSrP
 yDgLZzkpxpCzpAYUMZQ==
X-Proofpoint-ORIG-GUID: uX1Lfh7tbOpTs9CPSuUPD6waoUY07N5Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300047

On 11/30/26 11:36 AM, Loic Poulain wrote:
> Improves the Qualcomm CCI I2C driver read/write in different ways:
> 
> - Capabilities (queue sizes, max transfer lengths, supported I2C mode)
>   are currently hardcoded per DT compatible string in a handful of
>   cci_data instances. Replace the static per-compatible structs with a
>   single version-sorted capability catalog resolved at runtime from
>   CCI_HW_VERSION.

Sashiko complains this patchset fails to apply (couldn't find base-commit
and didn't apply on Andi's tree nor on next/master).

Konrad
