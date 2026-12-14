Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249984;
	b=n/G9eoyv1ejoFWgzsdoQnNDztYpw89dPEY8d6fHiwEsC4ZnR63xvjiU9RmNyYXsfd4s4
	 yBFrvrhPzwJEWXt3L3X0spm/Ts+pCVquVTVHmlDT9EiUIEGQDYsoeIpKvnEm5Nxs6unbQ
	 yoO1ko6p4pMCjTuPU6Ol6j11WrrHP8wIz5aTpHMtDtQQ29SCljWf8U68gDPK11ibY/BjP
	 Sikt1gGgNLvlD2UF3UbcV3NCxl6jzjLz050ui9/WvTmlsp4ix7wV189WP5IrSPiyrmV6Q
	 5WpbVFR/xFWJ9muxCPVuuK16eNjG4RIhh648VxXM4NtYinCCpnS1nvQP3ZiibRtvF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nHQdmf2WiKIqfz5zrsCUsk4tZymSawmBfYDmwTBnj3M=;
	b=Tj4zQs7fxePCjwxED9AC9DllvUAt+R5guBYj7oX7SfhqKUMR+axab9Ue769WlJgh1DK/
	 axTjnjgXMhuXkfEtIQz7UbXmtNycTp9+4ZkJpJKcMcpxU2dt3WLVhRku9B3LjqYeVP65+
	 6TLJx8So1reU6EmtaM46F75pkoXaa3WqbjzvgelHmwoqrUF03kOW+nOLJ6ZD+h8uoTu9I
	 5ygvjeyIoUOJmfD3hQbZC/hKyZ77FcW5BeIJky3F5wdeUsiRPqAZXkNRxeWhR9bTOrjp7
	 wscoGSFiE6YIt3JaFd+8KxaWQijABZQVOud436KCWoeIhx+9kX35JwhnCjeIY8n3P7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koMIGBfn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3P8taTP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916E4606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 916E4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koMIGBfn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3P8taTP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHlkx2785407
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:06:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nHQdmf2WiKIqfz5zrsCUsk4tZymSawmBfYDmwTBnj3M=; b=koMIGBfnKzg/M/Hg
	uz5odkMeik1d6KVlqmjhzHIXZhvn+FLx5vmj7jp7r1+gb6/7xnmXzz0ZjEn/iKer
	rd7qIzeb0qJ9FXFfmSlRHy/A2JQwzVJ/6Ez7KxfmWa0fLW7ZvusRMtXCfhfepX+f
	DiKaXoNFMcjISq/2lKOu3omfzGqpvy1LD7EyLSNn0tHGnznYaYu3FcMwTbFpz7fD
	FLKEak2qSfnig4dSoKJaePqSSAtDUKJ9xCVbT5KrUMCj2ox45HTJoy/h17TfagMj
	qIOK6oxxsqPBKr/u29/+j/lzcuEZJYIgX+4evrwdr3X0e2IOciO0hX7089Kilktf
	gsRgNg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gsddj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:06:22 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so6978801cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797249982; x=1797854782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nHQdmf2WiKIqfz5zrsCUsk4tZymSawmBfYDmwTBnj3M=;
        b=b3P8taTPCpBFV5IRPO1SRNB/3G/+38c5dZJW5r5uZyko87+wmKkF1v+CR72Ec9gLBw
         1ks/d4+dY/wxcL6mcB5ZimZIEKwM00w8Mq0+aSHJskfeGy1rQfi0J6xtBMUEaoVfopXg
         NXrK7EeMJOSIA0oimaw3P5SIfulmF+MD9yrTOvzNeYa3F2U5Rqcvte1jIDbKgewnw1T+
         /UTEyxrH0R9oxOpnnMwrmKu4Kf8IyGPs1AS0R1GOWDx5LoDlXNTJxfskbwGiLrGfyG8s
         bCCYfmmybUr4q3ts0Ef9V6RTV7RK6h2SPxVsleGMNFCRMXJ8Em2Tm7LMWbak2xmQ7Hdo
         jQew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249982; x=1797854782;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nHQdmf2WiKIqfz5zrsCUsk4tZymSawmBfYDmwTBnj3M=;
        b=1Uip16Lk5je0PH3cusDHd7KBbPO6IhVDjCb/FKfdyHNwtLrVHeOxNaq8+KBDkZ/WyX
         YJEfO5Kum0jJ5/4MdLjjFRq5HuXqpgXdOpp1rkoC/8b3HaXyC5r9+CFeMhS/flB4/fML
         eM4Ky5j7GyRj24b8iMz3LzbXtbgutiI6JwWdF/+MCr3RxUSpm7EenVTcqxL737fKoa4W
         6Q66GjHnWZvX+qMTr5e7NX+KGWJYSqBZvqL8rz1fTyqPBf9/0GDWcvWkxF6pFeHi/Qmg
         bjxLAB23/MTtbpzfo6KuspixJMHhCXlYlY4Tae3ZKFuMJTSbxHEmGJl3L7D+6i5d+PMg
         HBZg==
X-Forwarded-Encrypted: i=1; AL+hErFzYUlN8/p8Zy0TqQ/62LNds1wJoRkfyTRuobAkzoO3sO4N1RG9i7Z86fvFbyOIYC6yp3rU0ZTAmbt/RA0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WkMFZA1gUa5ZD7uAX1ECqEfrVN8rC8FlvqcpnYlM3VTTU5e90
	kFPTTtTEPUl0/6Db+rWbeYT52aycyv+JD26QNFluusd3as4mMoySuFX9HElMnh+l1JAWTo0CXJR
	MUgPAJTJeV62UT+pTvm5VkKNRHURFvCVWj2K2heio388F/jyuMHyyB199XdBz2Py0PCA=
X-Gm-Gg: AZFdTZfuOst8x4oBIZFUJXT/TU8mX6pUiDbY/9zfOg5eii3Auee+boxrpO/GGFNyNvG
	wh3JVot5/tnWXdrXCbg5HJVzlYDCM43rjve5K/rTzXfz2wZSfZ3Y51DkQqk0Rg9u4wHUsA3MC2v
	x5Ij6V0CrYwbERk20dkLDd9qme0rqe8Woacr4PcuBt7VSChnkVOY3u3o56K0Z0PugOR7qwe6ofv
	RqYygvgsWfJHqhCE5EsTcRF1lIAVv9Ds4vlVPfPJ6JEe8O2FVjwJgsHMHLBGFB5zwdfN0d1vPMX
	pXJsoP40YCmO+U235HSnoTp0JV+Ako9IyINT/9dviWH7KaJZMF4XjK1snfD7AlmVyY8h463LRKq
	WpeMkIaIh0bSp+WI3nA08PnKKayY2P1aN7ys0dbF1ZVxSG8+QdV8e037gnRCCcpZBIZU9KhA=
X-Received: by 2002:a05:622b:d7:20b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55ea6b4b258mr128096251cf.3.1797249981802;
        Mon, 14 Dec 2026 04:06:21 -0800 (PST)
X-Received: by 2002:a05:622b:d7:20b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55ea6b4b258mr128095681cf.3.1797249981135;
        Mon, 14 Dec 2026 04:06:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a44f3sm168132166b.45.2026.12.14.04.06.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:06:19 -0800 (PST)
Message-ID: <2d5294f3-dbfc-4f0c-9219-92731f13b098@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:06:17 +0100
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
Subject: Re: [PATCH 2/2] soc: qcom: mdt_loader: Validate metadata sizes
 against the firmware
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andy Gross <agross@kernel.org>,
        Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206-mdt-loader-overflow-v1-0-9bf8e7781247@oss.qualcomm.com>
 <20261206-mdt-loader-overflow-v1-2-9bf8e7781247@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-mdt-loader-overflow-v1-2-9bf8e7781247@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfXw+VwHVj9uHsl
 0wjZbdUH/y7PLRpfQVoUWkaEG8LqPcm1lJsHTJdXZ/qBSdZZQSZgOeWYCalR+Ptlrg0tguo8mj6
 7Xkx1fz6qOD4RSbtqQmS6H7G/eEb6jqDyHO4mfzP/3jiZol6pq4Kdw/BA4OgWOAjeRdTxmViZ/M
 tFXA8Z/ybwkuBaNAzLHWSS+A0ip6YIjX76D3EXGGLXLr3orrHBKzhNHgMWS5aSJqNGBIZiCFCoQ
 xM3pmTWT3JlBUEiBFlUurZgoRd72GNRwCpg1vRpohbRAI4pkWApXZKdjZWpIue7U0nJstYSjDeg
 i6MCVmPyCkv4kERW5YDBcQhpPQtDyEXr4Qqd0OZEhbgfhbljdEVRnjPtVVmQOhphfAXA5wlkzrV
 THIW0S84/+pMSWRqwP+VhezBagm/Yhd1zA/Rh0+xEeCh4woyehbnJ73/UCnFXMhYxabgw3IQu2l
 BDIXRNoJZLM+ZTik9/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfX+blHDJ1bxMds
 t8mYuz5290nCcHZmEv6d52SPHPc/lmujpCrgmJmW7KLlh5s7FoTuRMNhEWlDWYAql3K+siQSRv/
 xHffJQBKz+iGRdQ08IkSfkxxdEpEsPk=
X-Proofpoint-ORIG-GUID: lTn_ML_kHROJORTAxsSjA0mdsRlIAkfo
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fdbbe cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=wJl3UhqZcG__NhVC61EA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: lTn_ML_kHROJORTAxsSjA0mdsRlIAkfo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140048

On 12/5/26 11:26 PM, Abel Vesa wrote:
> qcom_mdt_read_metadata() copies the ELF header out of the loaded
> firmware, using the p_filesz of the first program header as its size,
> without checking that the firmware is actually that large. A bogus
> p_filesz thus makes the memcpy() read beyond the end of the firmware
> buffer.
> 
> On 32-bit platforms the size of the metadata buffer, ehdr_size +
> hash_size, can also wrap around, resulting in a buffer too small for
> the data copied into it. The same goes for the p_offset + hash_size
> check deciding whether the hash segment is part of the loaded file,
> which can let the memcpy() of the hash segment read out of bounds.
> 
> Reject ELF headers that are larger than the firmware, use size_add()
> when sizing the metadata buffer and check the hash segment bounds in
> 64 bits.
> 
> Fixes: 498b98e93900 ("soc: qcom: mdt_loader: Support loading non-split images")
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
