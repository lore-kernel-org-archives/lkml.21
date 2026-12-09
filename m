Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832993;
	b=QhtAGb5TjoM0YZRmE6LrbbHJkbvCrgiWSZfWBZOU9Hn9PbKY6umg2jaaDvZyd/T8RWSy
	 vZ/Tco+0q3AuEapAOi6m2DaeFLsvSD7b50rJftLMynPb8/HOBoM141Z8HiFXJD4ZHluiz
	 +MKekTLlsFpE1NVLQPBXuYikHVMkgKOC+RdmIbliAMSxev/YcLXG09EC1Qf6vhhEXBlRh
	 ly099HKKVAkUBl/ywA8j8M4KYT/Yx/XmZSnv86sWDbaUonTHln+5jfmdO1vt0be2r716p
	 YMz9QXw0HSlacQw0742L6mu7Q5inQgaT/F+jIHDxq5/2wxQvDxiJtnFVincbivK2ngg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=;
	b=FnmI/lX6WLh5eB+/Mrs5+JvzHvofLpffe15TFXACPkGH/zPAbV0xU9l0fO73ojOkGbtg
	 7/m6dDGC9/du5vXNU3Re7DJ0f4Dp56eeD3/TSkM7uPjYKn3of/MF2wp4ZgZen/tED3Xn9
	 YSiPWkdOCwxFka9Q9guAyyM16kul+yuQlkjF/N9xCSBt7T/dcFf2w+BYySpTrGFxqbScd
	 5UWyNz/C94s5q/iCRyJ7i8DTmuoIMolhTRXZ31smvwbfPzjjhB2KZCQwctYZC+ctdPVrB
	 62Ns7HI+VuxJVDR2zVQXbS8ZQRPJ7H0mCtnEdQt2FiM8qPJxSmukkAWPOHVfTwRWOww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=khOp2BHo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftokImUK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1F6606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C1F6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=khOp2BHo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftokImUK
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GEAGO1063623
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 16:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=; b=khOp2BHoBm5mQrRh
	F2T4rVED3bAkKgzqOCOp5UMr+Jh2r5iMxf91NbAtp1jHrKbEtOrMqNVmUaq8TIlv
	9GERcUU8vBLS+S2EKgHnptT+onpvGGaWbW2zgneqaZ0pJkA+ZGr4aUsYqiRx9BVZ
	xY8urhOIhzHK5oWc31Rr6VlKcgIIdtioWuERTl4qYZPilvdWV8yAr13RwXbO7dCQ
	ylkdyknQMe4iUDGJR2PI6B9YA7G2Zk4c2swY5k/tr9YvwEGYdk4iexNBHZm9gyyQ
	kVmHgq4EVPOjBJy9rMJBkWqHvccT4kCALwdWUtxGS0gnFJhEFIN8QzyROCrzgxwP
	cSzisw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqsf30-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:16:30 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-77f133855b9so55756137.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832990; x=1797437790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=;
        b=ftokImUKJVpRme2TKaZuqSXsj3TQMgfEt9pyVkXq8pjgt7+1kiTwFdA1iRCC2qIxSx
         BHQgja92rraW8cStEtQ+LFUmNPR6zTqLMral2D/pNWFqmwm/AtYWuW7h2hkiwP8hbN9s
         VXScU6UiQOt2102FFOwtnRs8QPNmDOsQHYCpC4mTXSYBZt1K2hED2FBlN+lbIYquSkpq
         65jgBPr8qR/BEmOoSGj8scTomFKH/eagrawfPJZprB19xxUKKDVm5GrEKYSz3WcApNrM
         XuGTYyqGSfO82E+Fx5WGIe+s1RE19Gd9xNw+8oUCWrSWLAjQguPw84NxAX3BgLXYPwaL
         Sm1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832990; x=1797437790;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=;
        b=Dqy20eAw6wx7Ole3iMV0e+HDLwNWhXM6TC7KHGJeXeOLulQHke3HnR6Z9D8Xe3teUT
         oZnA63MCuvzI0G1/0wroaDEWoD5yky8ycChBknf9QMldIzeXZObIpinezxbLh+Wy94lU
         cy9oXZoGDlAh+ZygpyNKU4S8Ow59rprvqHXmvL01yMD9kBh24xnwr4VaH/tJawtRt/7+
         udwx7tLkw4oqI4T5hCtrizHGciJl8dWqBFltygF7hSzEhIi1z1QrgJs5PO8IgaMcPORh
         8i7fHbUB5rNoWNvuqOvKQLMi5g/CxsYZxwrtZ+9vsnAqvgPYJh3wT5OtNMS3FRN/oV86
         RrJg==
X-Forwarded-Encrypted: i=1; AL+hErGC2zFzLbzTe/HUEkGRD3vRmeuvlA2isnmr44+eiJyPF/JQdst+/uLsdF5mk/TbB/orkJt0UfO7NzwST2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZZWqX7muquEggZurjarWaDbHwdKxO3daFlDhqhbIMOdE5u6O/
	XJqDmYewyHAlwoaS8iW5gmmuOEmmGq40oN+EZfqa8v19ZUYm2w/zuy+DiUok00vsmpD+495IxAJ
	m+7GIYcO17cWUs2jevs7HB5WEwM714E69fsVQX7yZyUiV8ZXoGuYhPraeI5iQyB7Imf8=
X-Gm-Gg: AZFdTZeR5oSMEdHHb9tZDNSRjVL8Rb/8KljLhk5aK4ohvB5dxxGsPX0HgfFIbseOcEo
	1hXWV5AAyNR76q27chQhKM6/8p9fhYafHj/cVJ+cFUQzib/FoaQsRxhXD/BLMkIjU6y2DlHpuD+
	jg4KzEQYjQrK2YiJicsMbrCF8xidwVnSLCzCyyb/hV5FvVoApkhOEWVP8LRbmTu4b2nOOmTtX9Z
	jcymB80RmtwevDTTycKv8HqEfxbV7W+GOi2dxNF0ho/wmD16IW2zyxCJRS3v5jfDBpOyAj+93fK
	fmD2MoNIgyfAIXKyrVSujjBuXmIr2mI1ho+vdAeDnTEbnN4QZDy3yvXsu4ihGq2pfH5ofqjjbRF
	Eg6qSygISshWvxWTW8warSY1Nan/lDCzDjn0Ck+qa3wUhrnNQ2FPGw7hONhrTp690OmPHBg==
X-Received: by 2002:a05:6102:8381:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db50155984mr996969137.3.1796832990223;
        Wed, 09 Dec 2026 08:16:30 -0800 (PST)
X-Received: by 2002:a05:6102:8381:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db50155984mr996918137.3.1796832989716;
        Wed, 09 Dec 2026 08:16:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm803268a12.4.2026.12.09.08.16.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:16:29 -0800 (PST)
Message-ID: <42c6055a-5eac-4927-84f9-e1ca497b9b84@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:16:26 +0100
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
Subject: Re: [PATCH 3/4] remoteproc: qcom: Fix bounds check in
 q6v5_wcss_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-4-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-4-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b197edf cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX3I6+D5PB/N5Y
 jAgIa17JUp/LghRo1/WKNi/3Xd4EbSHC2xtpgwirpvEmbl0VoTfvYjfRtGOnHASJ9d+kKb+gVBY
 jO/O49ZJDZkj38VH5OunfonkkYSSobo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX3Xp41sE/LLjb
 YnxvcTQdNBGeB+FNdHZaHHFvR4IgwAf6uhRwiTs8CkyMvMsswSmZrLNel0f0lLCJvVjrgaOpT2i
 lOKl7CohzdmzYIMEKUkvURgx/3zEILNqgwUTu2cxsi1AFyBQekIEG0mnE2ffMVhL/kH0RFBQsHD
 nvV5J/+lILWtyT6bGZDJ6tjCM42K0My/GcCEEm/XdNvjhLSU2O5qQuSpynXoFOx1kLLIORPDf3/
 V9Y6y+9EwOymtukSzxXhEqk2X/xeYV2TQoy9XfLPJ0Fu2sVeGP/6q94Jg1rXPyqRdxiNTuKq6sw
 NGux2sx/nMx3mvBUbJyrzs9wMzbd3ZcYW6GtuiIDGwKTpRroHGcxkHHj5DPQEg7stUDq+Og9Z9Z
 6ZtlOzSD+sefr33A8wheqFRa32gA9TQEBQCaZ5kdrULqzESDic1bM0trh1MXFSq6DuXVG6utjTx
 volCUd5pOsSWzVJq3Zg==
X-Proofpoint-ORIG-GUID: 7-VZ4hsl06NwIRCsQhEtx43H6FyebYoa
X-Proofpoint-GUID: 7-VZ4hsl06NwIRCsQhEtx43H6FyebYoa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - wcss->mem_reloc and stored in a
> 32 bit signed int, while da and wcss->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> wcss->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < wcss->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > wcss->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: 3a3d4163e0bf ("remoteproc: qcom: Introduce Hexagon V5 based WCSS driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
