Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027605;
	b=eZfhhuM4AZScsLq53GZQqozjC3noRd5vSozbnH4t4rLMHb8YB3ZzBl+sQFrWamHIOnfc
	 CiNrt977XeEA4zkmCRHycpQK5PaYNP683BDKb37yG6NQa0WQAeDy7tfYqE3eKSsaiLxSC
	 0Vq8dReby8q5NGLcox+FxYOqvpS8zFcqOiqu9lbNOxPu1/MJsq3+ip3rNo1UO+c+JGCqV
	 oXPRsloSRDxbuEjL2G2qiuA9d94gfnfPLaZf9gW++xTy2JxRAWPKKG42KvjW671RYqquI
	 o9l8F7WxmbnSKmnRsoC3ZmIBv1NWgtA/vSIux0lpnOUrJD3SHQ65siuPy4pKbTtay/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027605;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UQRmY+bqHYx5k8wj/XJgE6PbRRor6UQT8vTzHmPNNTY=;
	b=AvS3m57z9HNsLOvl/sfsHS5NNDqNXhhWV0Cgs6u4PqvEpAurm30OzU6VCooU9JuhdxLa
	 Wl74ciLBi2l/W9Fj7Ie5FGrcqa9RPSHIjwmKZe/K71/smprfmSQgETptY1pNu1EJd9hB9
	 gd70dkZ0YLTVgMmSRELA2r78+OAtu2h/4onkUAuQArqbv2cPHXUk/mRJ+SZQwpJ2Ukibf
	 6k6Ppc/9S8fzNVRTKC7Tiba2LZT2Z++2yALtErPOv2RSuVz30wnYfWjoxHeL0ovylwFGG
	 GPSIlyUFo6NtMEr2hJmhqoqh1DTFH6v3NQu8C5jHzLfFRtHw2bCpekVv2JgeHPtQKXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FqLAgdbn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X/CNnpEg";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CA2606A69E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72CA2606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FqLAgdbn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X/CNnpEg
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7E7ib265733
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:33:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UQRmY+bqHYx5k8wj/XJgE6PbRRor6UQT8vTzHmPNNTY=; b=FqLAgdbna0QOnsbk
	ZJpw2L3K53AsMQCH9OttZvTF4kKL2fG+vKRQf6txqWbmfzdTnYaWlQYnpocdHj9L
	/b1TQAujwQcEkysBm8TrkMeBEz1/cKXDDKJJvlP6GfgnfpgtNrvMhrvjPfU6NCxt
	gDc9vwTKd5RArtM2RjsPHatfdmidMELVQ3gdC13A6I2HBTkok75obpNU5mxNkyzp
	bHJKVi1q/PGKiaVWzHO7SAw3G93NwGUv+C47CMAiKd6MttJEX4+xKrMPUYiY928t
	fQ29zzX78vR08zDpVia+KHo9tcUpo98IEpWHEIwEgC26od6RVaGpAySU3Uy0bNIM
	sZqvoQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrg974-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:33:15 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92110774491so9890226d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027595; x=1796632395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQRmY+bqHYx5k8wj/XJgE6PbRRor6UQT8vTzHmPNNTY=;
        b=X/CNnpEghhbEOziBRebSTnuzI70YBz1Pp2t8bVhvQdtyKs1SHOFL47MTaqLrXzyTeO
         Hkh1ogfeUiPI2JBKTrPLMW6TwLMeJk295n4BKekCqEaqrLckjMY1cSjeoAb0zxV4pylh
         HnZ4W0kzzKENG8E7bQ/uvnpG8sqXn+qUo1v5YL4vU9r4vzm2fSD0yf6dH61m95H5voil
         xmhoZQLuEfEAvxGr0Rah7EgBdwI5pGBfFqaGeh9FXWr3m+JG9ZLytIZS5zDotvP0qNZ4
         2YOTyVDSuL/IYEHVZi6LOAD3k40C/GpsB1xILe/uaidyzWfPh+WpKTTPZV6nW2/4orUT
         xOdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027595; x=1796632395;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQRmY+bqHYx5k8wj/XJgE6PbRRor6UQT8vTzHmPNNTY=;
        b=w7AVMX7Hq0v6T2bnvLM0y8WAjbYyAVZIT4SkfqwLQHUBCUCUMSpZ+R7bF6h/WeKFxW
         Y53oRzN6n8ZMFpWZlymH0jtNVW7PYYDnbV+9I/iv+q5i0vue3zMVIczTyhNswjlUuP4U
         BEL7qx9HLU/u1HJAHyndP3pDPxPiGXLSIUFC9lNnRbqJJGUzD8qHz4xeL9UjtY6TZBnc
         4uzEVMBt4BonT/5Ikyw5F2GoAEyEJjYytjI7dOBxrAFpAV/xV2XJIrkrpWmCkcxTNA9N
         m0jXLUiZ1oluAYOswAKKxhsbwL8Z6lzC3Xa4cASwWq7r7T3bfrM3fHJYTZFnsTILeqEf
         RR9w==
X-Forwarded-Encrypted: i=1; AL+hErHqlenYs7zfxgnJ4ZnB167nEJ91u6va32ERTveM5xWDj1ihN1Tmf9aSgaw3n+uE0YR1TgGs1JsXDOsiy8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SgRBMpzAdnHxJtfNOo+SiTQPlxrcz4PwvA5GJ8orZRP27LuMj
	d24GqU84D7MLI8YB0GzxdYwdudnJG9KbiTyZzrLT8CkPbqpS7vZMWnWio3vTkMA/IfwGkin4mBD
	ol8/cCvybnlnyo1uHStyAl5qSSSGho1GTPzcUrBUd5AEzcYSZNm8AFEEQoRbGP/Yvla8=
X-Gm-Gg: AZFdTZeFKshrLFNlj3upT1l0JAjLLzjanZmxnIk9fWLGnCDHuSmfdqdMr5DQbBMR9qF
	iKmjjvRyxHJVAJH+cG3sXnufmbhUJgB4RdCLNtpWzAy8ecPuKil9YRDouyaNDaXAVr0DotASDeD
	aORcbqoaxh85Cl6p7TTMM1YtoLOWx4K4LLxXxBDZ4edkZqXU7kGTTcxLt8mkQKRi8muSbXbTOAS
	edEhRvxQ7qNZF4Qwou9odWJ8IZpFOYxEqg9qgWtI5RusMBTXmt045+snAVspa/fdbtQ87ibvPMB
	9tMqaLDY+8zb2pwzci7JvetqAPQ7wlNjlY6YkW5F+/dT1Mg++55kX2i4bFqFD3YDNvTgKUcg4Jn
	WmfrvNESleMUnEXihP0LkGVuN4RBgU+3pAUM6mh3PIIxQf9YF5iP9MEe/gNIWWbbIOuZ9VD8=
X-Received: by 2002:a05:6214:459d:b0:921:342f:a951 with SMTP id 6a1803df08f44-921347740d7mr716116106d6.0.1796027594722;
        Mon, 30 Nov 2026 00:33:14 -0800 (PST)
X-Received: by 2002:a05:6214:459d:b0:921:342f:a951 with SMTP id 6a1803df08f44-921347740d7mr716115596d6.0.1796027594258;
        Mon, 30 Nov 2026 00:33:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm12120015a12.30.2026.11.30.00.33.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:33:12 -0800 (PST)
Message-ID: <d9f1e9e5-b486-4649-95ac-0da198668690@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:33:10 +0100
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
Subject: Re: [PATCH v2 1/2] soundwire: qcom: use the current PM macros
To: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
 <20261130-qcom-swr-system-sleep-v2-1-4f65a868813d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-qcom-swr-system-sleep-v2-1-4f65a868813d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX90Yrj/lifgvd
 eEnCygctar7jtgbfCMkNLoVuY5R7U95GMJ/3rsD1KoYCcvzfOxLOYGdzAKN6aK3+OqXUDUDlxve
 xMq3FjP8osoUfzuNntDTJkYufgFEHCYqh83LTMewSvOBkxkscJkeWvle2U0UPLNfHj49CZBX2eI
 ah5lUyLPFxszERIIIhoUbKO8rS44Mk0IearKePVl06DO1tQ5qjuAjPnfSALFoz0R0LkT0DRyuoo
 ZiKMMusTMtc4o+zjw/VXryTMYjRO9m7ul4bqpS0FrzSQLFY6KOLOfftiA6ldDIeObZl4Ln5s/lE
 QdI3ekoWJxn0QA8FPDS7eMgK1i16UD7XVuUuqmnwDSmiwsJqV8dzy0ATqVWxB+eDn4y9pEmxYg9
 lcKq3r/DizhKtIceqgIrXRfgKKyxtCZjAwLZE1csaSfY9LIClS2+AHhFqPopeNPSmJekTO5elDf
 Avz0gf5RfAZAIHzCbDA==
X-Proofpoint-ORIG-GUID: 5BR5ebdlkXUHdfB_oj7KjJbbPYCs6jXM
X-Proofpoint-GUID: 5BR5ebdlkXUHdfB_oj7KjJbbPYCs6jXM
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d34cb cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=FggZkaV7ZeVa9cP3ey0A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX/SsLawBrq8KV
 Tbdx9NuA8VvjV0N1wDdttPYpmozR3TwMWfBhIJV5YZFv91h6Hoes9Oq8Yhc7HZxVUjkcSZVwcZH
 UY8Rm7DUURwJhgKRllD3TpdD7hyBuaI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300033

On 11/30/26 8:10 AM, Gopi Chandra Sekhar Reddy Kanala wrote:
> Switch from SET_RUNTIME_PM_OPS() to RUNTIME_PM_OPS() and pm_ptr(). The
> runtime PM callbacks are then always referenced, so they no longer need
> __maybe_unused, and the compiler still drops them when CONFIG_PM is
> disabled.
> 
> No functional change.
> 
> Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
