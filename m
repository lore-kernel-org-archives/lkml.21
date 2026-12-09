Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832888;
	b=E5IO3k053ZINVQDXP9YvJrbg34AZPdoAigpPSoUlXQrI3waG4qrTw+GhooMBQ6Fl2CP8
	 YBQUADa3BTSyCLLqMH+cqtz/tt/vUpQ1n4+6IZe0mo18ZcW6toAegW6teXytV+NskaqlF
	 MbQdZx+0M5Wi4Gzh+2qQbd2JbypNNTkjCVTw7vGZ8D+jYu63ga44SnwzTXh8/mpyrVueX
	 8VQN2ta1bM57E/zt2uUg4h9vQKl369DdrYy/wh27uqAlyD52HPNamchcWSTY/09SdKnq5
	 ZBg3BytXmaR/9Aj5lAv7zHSQLrjpK7QMuwM80iYybUI73Sh8oA27UiH8wAPAeaxvMmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=;
	b=TKQ4pfWfL2LTS+OK8dkDFNF1NjCq/nngKD/NhV6X44UYErLXcj6rLTblLgBX+de1cf/J
	 h35FZVLTkq/6kqrNranNGF0AIVy4ikI7u3T2gATrfyMqUj/eYBI97l4Ne4Zn1pRfZ0HfI
	 1VyLfDOq2VjgeeTVdnnNCdK3kkFOs3laLBZbT934Pcf/Ks5uYbx+6+4TipmbHqYdma/l8
	 loVEd1IBjB1eeWo5BSJwNopS8IPOlKCbbK0PSJ1a7Al2WugkqXg+neXcPRLKL8Eu1vb1v
	 vuy/XCYxB3Wmn6ZTyz9Gu5ddQUQrzmB/vQ0KjrmYEP6Yyf0MkkTNX5UT7Q6pScRpiBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KmVdg3AL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SOL5rUEx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E82606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KmVdg3AL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SOL5rUEx
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fj8IC218950
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 16:14:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=; b=KmVdg3ALAEkG/mMB
	rachLe0KzpUwd3DAUF47xk+XVRwjPwCOSmEm8mQ8BZn9ETBG4oOX+E848eyGSL1d
	swUf9fKEQtRHl5+hYeelWPTkEm0jMVCw3CkGvOBq+yhJoXJf+XzVkqtMEzc/S93B
	omk4p15FqBIiudIoplAWdYgAkxOrEJOQrVkb9DcJZcM++ErQM1CI+TtQqkoPhLtK
	+6gf78uFgSmMdO9t2r34TXMLf0mQ5fT9Z2eGpGUnm5k9VJe0Mk+RZZyA5J6FCObY
	3FsmuofC/2CqWvfiJPeBSJoE9D70F8gMgIkvT72LUUax9qm/V5mYY9ENoWVpey62
	KIFfGg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqgcy5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:14:47 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e1ae1e150so26531241.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832886; x=1797437686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=;
        b=SOL5rUExujlIzaJ9Wkl1h22qpbd5trjbat6T1vKhHcFF4o4jdUgReYkPftnqGThC+C
         dnQwFlXrl74NSS3aX0Sblb7j1RMrVA4VJMo+5fXRAXxsFtG6y9XRZE5E+Baga2NEcn3c
         g0dvsyegKZJGG8d0jGuMsQXajXhUhR4uLgWqvBHgw5oKPXhqCBEbiVPIJR6A6kx72smr
         1Cq+WFrdC+p9ADbVkf42pxxBbeVBhLzp96QMrZb64Sd1bfTjas9mWnDgbNVDgvJo29i3
         3JHaZ08S0qJToHpGImpjz9iwNe0NmUUr7+QhSFxWI/isTq3wQOvuoE+ucF4m+BzlW3An
         FJBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832886; x=1797437686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=;
        b=NPM3xY7Ux6aDA8cKznlvSF2N60Hj4MfLYauK+Ffaqq/LEV/xDgu0faSwu6wPdR1hLg
         e4Xa/a1MoBE/So+YPAfOVO1WSyvEz0keeF+dAlR8710EH0Lz8PsCZ7jSTKcA5aP80fTF
         nOtSk1eDU1aydsTTesjUyUrXYGpsELxr2sArIlFrH+zoNIOvNtxkXag6KHouwxmrC7Ew
         T0E0LIoRiMMCMcmxbiBa1fePHnOatVYRfbDf3RgYhQSuU6Oen1dv3F8rfCLgsKFJEpVT
         ibZF0Esn3bXptxik7t3TxiUm3AcSMZoVXZUm6aeu4SrBjKFzLc4qxChTXzqpD+S6OUFW
         MmhQ==
X-Forwarded-Encrypted: i=1; AL+hErFP8DIi3nWltFyapL5DWbzJxEvdtt5hyndb7xSFQzttayyZIZ7fz8jMQpprTtJ6uMy2oRVsV/3wOcPFpTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkPslkU8S8LerpVWA/kCsGNDmA+O4x1QFpA7Ibes9cJAyMywwo
	deLsChvtCaNgruHBT3WOTGncbPXhQrH1QD/JklafelSEd8QlB0KIM4YccrNHJ4hobrvoHD76Ehr
	HzvgeqpeVCt5NBsnyAG4+ZtzAE1pkM5ja7f/CeSwGs1SZrzdL31G+lxWiMnJZECwfURq4yv+Z4R
	w=
X-Gm-Gg: AZFdTZdKDfrJVdyfovJnPnGf+5QY+y5uXE2r7lVFzL5nYTCsKQ7oWJQXagyV4a0KI12
	lSAYAjhyFguXpEcgWpESK6Xt+Maq9p6cCJ++Bqm+eA1EnB3roS/gekSW0KWqMcmL3KMX6nISc7D
	eL/Bs9utfhAoOwPED42km0PMS7HlO0B8jwaCb6hJBzcvXf0mDh0jnFId3xom6VUqQraoXSApSdE
	FcQX590nSHBRtPm04Rlk/V5vxKGgh1oAcSvj+VaVhP1UbXlaJ51eU9Eh0c9+I5Wq/EvDmpff+Np
	nbgMViE6wkF3JBYCEy19Y/++AaPuzTIkfcV42IrbmUzimwt/Omyuipb/SeGPv/Mqn17NHUc+/5K
	b/E4YqMQOpWHpaJqbYGMtz8TGdn3R6KF6ZCR3zBxUl7/nb1YZ/OCv/4YkrsJ3bUApTt5pxg==
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1108614e0c.2.1796832886206;
        Wed, 09 Dec 2026 08:14:46 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1108579e0c.2.1796832885817;
        Wed, 09 Dec 2026 08:14:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm91426266b.39.2026.12.09.08.14.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:14:45 -0800 (PST)
Message-ID: <4e5a3fbf-0056-4645-af2c-da32afb54aec@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:14:43 +0100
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
Subject: Re: [PATCH 2/4] remoteproc: qcom: Fix bounds check in
 qcom_pas_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-3-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-3-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b197e77 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: qU9UVIdZwmVIvoczGMLJ_AYYcVDSOtc5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX1hO0NYkYbzlk
 7FD/D94ke02JeSnYFj4Zey6P+vueZDGXNPI5f1jHq7f+PnCK3A0DU+bIduABScB5lecVOgLEvhO
 BhUap4LP+0aDH6te278xcLeeO5zaKjk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX+sD72BFDJuYV
 7F/CkrRNUHvF9yUeS+18E6yvlCz9VyJqHZnSlyYVEtcI8A1GrnVLjRW752pMcsrdrv5In4glVKz
 EnPBLvS1xN6LXWuZIJqG8GfcF09vvN4uBwBGujOpcbvS03r73hkGfrAjv5b/iKgtF1PsW/Gx8zf
 peJgfr3SHwfPntIRw0KB9JpBIb9rJwWmr2ZKZXPchNhdbC8GrPQkgb5QoRrIfqW8/RDIa9+mE3C
 D6mAD13fYMTJ+ycQO5utwOF3yBAkCfM8yf90tR5uOSjNvQmGK6obBQz/LNT4tmoyBhZAwI9rVGH
 +aiLmKbO5Qt0E51uJYFJvsGi6Vx5wZjHxPgBQT3+PCJU+/LfJIgDUkKR3f4BVAXlPeqSq/KcTMb
 s2ZuUVyWdfO+Oukb5xL4MPPkf2sQKvh4PPQs6uq3IPpwTgUJve57oJ4rj0KRNBAQ5P0JjtxizOq
 nSrMX/3Yg5c4+QFE8Mw==
X-Proofpoint-ORIG-GUID: qU9UVIdZwmVIvoczGMLJ_AYYcVDSOtc5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - pas->mem_reloc and stored in a
> 32 bit signed int, while da and pas->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> pas->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < pas->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > pas->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: b9e718e950c3 ("remoteproc: Introduce Qualcomm ADSP PIL")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-1-f19b4b947bba@oss.qualcomm.com/

Konrad
