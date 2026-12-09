Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832998;
	b=Jxh42nr7nZorEvb18IjK2qBb3XYmiXw0E0HP5eXO21eGpEViy8ZYduVdxZnKog6BFYOO
	 NhrWotWIAVdzbmQnDrKvG+xPysLuodNtEq6gAnRyaqJStLjI7jx4r7YYBLdsOlj8tb1n5
	 lMux4gzbTPFuWXx5jbnWg4pIKseT6sSOX4lvRkizksz1vurZLT6XZdKJ/5f0kav3vssUm
	 RjDh2NY1zB5A2DyiFLwoIcg6Sr20Wm5YiTHUpTh8Twb/Cd9zxduAR3qpSWVSXRHCrT1UD
	 saqLdplkKvyOxefiz+FG/dCdkAvv0bMQo0Ld4bDCmhWQ6i+nf/aOMi6sUyOnTkR0PGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=;
	b=Dxwjz2sZ7oLoGDS9SZv24jyiOhKcGKQfxL8VsGpjQXhWvAgry0LDuM4j9ey+v8D12/Co
	 q83GMQ23DQGjMvjFc4366iWFKBMaMgwF5pJ4reVsKS8ppAXZ5FQF2U9zoPLc4P7Zsc7T6
	 Y0BKMXCCYo4ForDS0EUCuFNtZLIpFyfn8MucvzJuc46+DC/LgEIFDXQ4yy7hZskXUuQpH
	 nJv5nPeH+Xc16wuvveOy94hLKzsLZzg+N8KnNQySslCYiPICOw/epB18tG/qMvl9o6JGo
	 1tY6rCGDTnpaFKXWCfAyvPUczL7i/YxD+UwG9xBVsRuc+qdywsTXJ8TKZqPvSJtptHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGW2uw24;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=db4NUzzH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5716606A681
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5716606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGW2uw24;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=db4NUzzH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGSl2019487
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 16:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=; b=VGW2uw24qlvwWMWF
	ilsJMmx4oriwcUPZL2zDBEyRh98o/jN7wJ9fljU3zsjxBo5oMRdzoVONOHUpdENG
	JHfZa084D8Jd4+0LNf5OsPuvs1uSF0YuFV47fRyW9qzJVWHvtaluA9BORW2WnDXl
	ipDvEf7K6xMUVknpyre/5ynjbi+JqB+ONj2QOkC/7QtWHWsQeK/Whc4s1HtHZtti
	Kui5G5zIqSCxwieFOK5hnq0LsC7pxYfYwuEaooU6zWG2Kr9YvGtOP5ZjIwNDwarS
	c/z5YZFRZCdd87Nq4OEfT3IjwuxDJVVnYv/eorW8U6xtwyRWVozdupF1tvvbC1gB
	I2fLfQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn8mn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:16:36 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f02539bed9so62719e0c.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832996; x=1797437796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=;
        b=db4NUzzHc3T5Bjq9CGib4Cg5sScbRAsv44+gCKHGxZPmr9OP25Ko9e2hwYk/wFxNsc
         no1zRWZkV8tKZBy03Tj/GsnhnWWatTkA3FTDAwLtha9Gtxn0de72MWO3HB/0zM4TrT/1
         6iVN/cJzRfgAv+eMn3DEZQTPbaWgr3DGR2wsUaDAY22IbENlhwc9VpgXV8xasF82nxqg
         RMJCPUEvqV2vOyUFbXm/8+T5oPpKfN2ZMFpoaGTh+bosEXNZ5HRk3tgu7nQU+tLkmmEe
         9hVGP5OmQ4GqPhE7Mnxcxlyl7vwTFXTdcl8kgQkqRrs8z5ZOoyKoYaoJCSJA6CnBR9fS
         6FVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832996; x=1797437796;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=;
        b=AdpiCFdKso468doR3is6sxHL4MAoougort6h5oY2fjX7GQugi48a6NpSQe3Ugq0vcu
         JyiiC7mUjh3caQ2bS2CHtUrFHHvL3uIFgcKSsDNhtg5S4Lt+oHJUMF8UBrwmjkVgjokz
         MTuqM9b7NnQ2EInpxi/cfK2Jm6rZwNcMH2sEKXBYWnFx8DE60r3e0/lMZjomwCIJyHK7
         zXtHZ2sqUZ0ykAbzzAE6MmPGwgLcimbfjDcXqEvMJi5amFq/i6E33C0PlXtDGEcjHk5y
         jHpJZ9kl767IWtu5YR1mSNOWoYZuMCgs07ZyRoQHq+QAwR4TEuuKPnP26aUo9CXE7aOI
         yIzQ==
X-Forwarded-Encrypted: i=1; AL+hErHKwBxaVlGeSV6p/U62SdCcKrnk3gscW0t02ghTzc3DR/G9RVVw3SsHk6Slmd89aul/Xvk8sT8tjeP7MBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTdjh3P7vRXxaHL1hfTtkHKR8b8iEdiLthnhT6RhExKAR9jssJ
	1XH5/8POLbkGuminE1JSv37+B6rP5G9c+hn90dtilVUAUKGlasHjic8a/Al5bmhWKNnBBGxdWhe
	IlPACu1GDKG8qua9wqjwO1ofQTvhDk8TvVnmXt241ncbWUhUYycQBDES8qnQlm5vYg80=
X-Gm-Gg: AZFdTZesvyUSZovHpV/eiWRsLiiQBpC8V1U3kQ96Yhjc5Gci2ftzwWV9+i78KKv71bW
	fxn/h1Oky4nM70P7Qh9fFkUAhDmSYtTU7IfpHCuB410rC2yNktP00M/Vb1y1tyRyqfgE+FVTr5C
	XL2SmJHpMjc4pdChyt35tkHuALmRrDI9TxHUlNGrjThMVSagwCa6s0Quq6Lr8Tr0j1zVwz62IUH
	qnns3TUgvDCniWmi8Iq91+TYehZmLisE1XxP7PO8A6LPGBhiYvLrWCZVtZVXO42ms6Hh2qGFdIl
	pWoSSfYhOeM1rV6LpUyydizT3l3iyv7jX8f1I5G/UQO7PI6m72KppNwsYZ2VVzUC+kj+iTMe5wo
	5gksCjVUknk5vWsjMlKKo32RImw8LMsfs1dN0TiDr0dlwLbD5IrEuyhNw6t6Q6m2MoGfHDQ==
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr1057060137.0.1796832996121;
        Wed, 09 Dec 2026 08:16:36 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr1056991137.0.1796832995482;
        Wed, 09 Dec 2026 08:16:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm803268a12.4.2026.12.09.08.16.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:16:34 -0800 (PST)
Message-ID: <2cf67d82-7823-43b7-bcf5-57351b6a4b95@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:16:31 +0100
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
Subject: Re: [PATCH 4/4] remoteproc: qcom: Fix bounds check in
 wcnss_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-5-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-5-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: S8sbYUTOKsY9WYMZTujLr3IMHLQ-gYp_
X-Proofpoint-ORIG-GUID: S8sbYUTOKsY9WYMZTujLr3IMHLQ-gYp_
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b197ee4 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX++O7X5iVyHzo
 vERaKVTCDOTQ/aqIiQcZP+Gxh3YudyDJTsYJHbJfXFL0yERIqIzkpxdKQAOY++KIs1vamJt2M7U
 xhZyyn2KLkodMSo8LsEG1hLT88BPlBw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfXxRerfm+Yo6UH
 fxC0TLMrhIxc0JPvCzYwAYtaVG9S7ibyaQOZeS5spo8iEDxQyFVThSYyvG7OSKmePJDxcp+z4gc
 eJx8za6fW9uwEi3pxeLJ0cQNzUu2SHd6jnozXtGgNMntYO46iGEGXsNo3S80lIInvTxeNs5c6Cp
 rLk4C2a476rk871Yt48ESbBijnftlGBTt1b14i5JPMkCJy52IGAIjNpNQEIZrvhYsrXSVn1/i2G
 EGpxV0t1Anp+grtJLem7L1kuApttmeF+XtM02ZnFQMaqP1quZs4OlsrU+E5WEJVDvruTHe0dWx3
 WKxjVKf6okFcgtEBXSVNZC1Z7MaiCifDT/DOjUzeXR8oRzKa8rIMyYMqQxD8ecMnOPycOm37Hwm
 KcOoyGcMvZhqKMrDLzk5WLj5UosU7GthFp8c4RZFxnXYB3G9sWX9DwYbQljGXy8Fwu3Lk8hCX9M
 Sjv/d4UclQdWtLu1VMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - wcnss->mem_reloc and stored in a
> 32 bit signed int, while da and wcnss->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> wcnss->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < wcnss->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > wcnss->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: aed361adca9f ("remoteproc: qcom: Introduce WCNSS peripheral image loader")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
