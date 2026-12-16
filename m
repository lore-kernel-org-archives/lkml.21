Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436456;
	b=XlAS0dS5Q8Vut2M4c4x8su1SopEw+RPnH1ONLJLrI2g/FQlnQdwN3plWAil/ygUYiYxo
	 LEbbOhEuRahr+JriujH2yb+xguT0uJ9fLSBlxBl41DG3jcwNXLLTRX5rMP1rFxHEn8jeU
	 JzX6bQI/bWCV3s7anyzRqoq1W4z6NFCLkcbOysq92enHeujzMsM9d2moE6vu/BRdWXOf1
	 f3oaPuN4pJP4rdgqrXUEjX3eJDn5GA4uNUk/VUxmIIbG3E3lmfpkId6szSqxYknTcI++p
	 OUeHi8g2RWc1kKYqF1hyC3qrpTVtBsuOmCWTVhU+LVewyEF+io9SAPLYfS8sU7Xeisg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436456;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=;
	b=NHHorxN8LPZfb7jYAN17Or1IE1qxSRpRUsqCnONNg7A6+j/tPj9ND6ntcMyq7//DIF0z
	 IacDDY5+nqYyAxntlPdc7g24ZWsILPZLXHSF/XofGYxf8VxyFaxmqxbKEIrnccFDGPo2h
	 aHIdRPfHjZOFHl1fZvvVYZ038Cj677w5vMcuaKbLs6uksFG/OOrcUD3Ccx3dbyPt1b0eK
	 PX794wYY/eP6AI3qU/bBbhISmZIbAXU3T+iKe2LzN6hB7woFp0zgFBHTplH5P59HlcowT
	 Mc+ydfyK/FaYjq1rr/p6vuvq6iQkv7Uv1/cEPL+1kgpeu15Iiyn2puJ4NhwfmoUWZZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QolMJ8t1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvYznmJx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF29606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF29606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QolMJ8t1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvYznmJx
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpMna3501478
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:54:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=; b=QolMJ8t1nCDJ3Dm9
	HPrmL0E68jxsf2cH3DruZev8eU4bBhprIYP7K92ihpiV/m1cAlMhXv920IqXQlVo
	M9zgtl8S7RWAAOR9JvJnWjvjcKiH4EAGjwXsIbeiJxLEsjGfCeKK1xJDlj1Y8wPD
	AxzCBOjMFkS12Scrm4MXKUa0cuhyqnYUm9SRDrJ1wxkACRChwqFqwefaJBj9DYUD
	6D9atsd+y2h9eLEUO/euQu/ktykCisfX/PmRBTF4ONVyggO1wwH+u3ozZEwXP1Wr
	KfIScXJvshld8a9QucwiGTSNixixQHbiniQq37E9w/lWL/AgLokhxaukrOndm8Pq
	NGaf8g==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46hncf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:54:14 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d3747ef323so73460137.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797436454; x=1798041254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=;
        b=KvYznmJxs051OfqF0Lwq1eT1n/NWny3Af7rcsBfNlFtfoQjtx9lQypdI5XN2nanuv2
         vfgMgkzG0xdVJYmPiWfY0dEPakvYk/K/O9H1bhFOvooSxy4UBOVX+FD5wDyj9rzgUrQE
         T086oJ7gbMMuHpSdyVRkOFUtdGMB30SjTKFQ4Cz9KRMzPgW4gwPUXI3NQA06H0LSDSib
         WyHqdsxJuPwjheiHpf80a2S2STGv/n+L/NWq6Wzf5rXFj0lXYUjheYW9XQ4Lusshixu1
         PceHeqtYv7F63M7p1GRYWmz5kyyYT+1hbvv2iuo4LfmykGo1ymN+hWGQFhqE2PHAE7/a
         xN9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436454; x=1798041254;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=;
        b=nNXQcB8//e0G2bIhtnUwXXQAPntx4PEzo/eKUuC6C0Xqin4VK2SE77Q6UUpXTufJwq
         lGD0LGdS1vLkTZ8K+uvpsarr53dJbnQmzwqShn/51ikRYNC9swOvAP0MKB8vV0J9izbh
         v/98C9L/+qwvaitb/P6mbpkigh1CITcF9HbL9Tt+CKLDt5cprWezPuV96c8LsrMVsWUq
         4gaDdTOQilEGzWdenG4QdviS/8kIhsrNlQ0nOzwlzWwCVf2UOebqxZVpTR7ee0YtjcZp
         Xp55q15FIBhAgupH2f8FpM/VaCLn9fzOmB7+6cIH4cMntvIR0uV1pJTFrNdvkdUt3p0H
         7YjQ==
X-Forwarded-Encrypted: i=1; AL+hErGqRwwwg/0bEZgXI+gVI8tdIgEGeacPZ8+powXKofYzIONDZjR/OMWFApmYeTixnT6wt34KEL9DbyuGwCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKKy0S+jvUO4vPhrgre0BITicKDUcG10GQyQzyRsP7Uhra6Owe
	f6YMiu+cBkvhE/RjbJwowbjO0C08nA0krlKxh2NBOFq838ns/eGUq/w6DetspvG0kjRfOkYETyp
	hVIYL4Zc0mhFHW7DqFQjzggclSPO7Licfu26dtiaC33wihYoMkT2NvWMLmhlOFwpq2h0=
X-Gm-Gg: AZFdTZea+Gsx5fIyoSPo+2ZMNU7zQFIg/fh7pH3JEFo5RFtuPTUIG4EWfgGsndTPCLL
	BUMKv9CabB28uoDWBtxf/YQALuD96qYdJocpaWSTvrRsl0LbDtWUBixrI49h0aI5vuxJA3fp2uB
	K234mowLbyxvUvHge+1e/kAx+gaDvZzycXbiMHqQDexX1WUVThL3moPluX9ErXoULeQPYpP1TVl
	F6KOpVV4DVYcMfAD/LxNLk6uM8d1XE6+nVJRQALJrsaefyJjUaG6QiThZVTWi2Q6+hUAYKqWbxz
	RY4tJOJ6peZkcEG9K5EoO2IIRB7y4j8Iqg+vTYIYVikyHvb/I4HWkaElIqTdjG7B+ykLd/bccwO
	98gHPRmRQnsK/r+bKtnG2V3F46cicMRyc5+vc3DetFU2rx4a7d8GOenPccqvXwX2QhnfQJ6qFWh
	i7hSSTNg==
X-Received: by 2002:a05:6102:8544:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dbd01f2046mr1432736137.3.1797436454288;
        Wed, 16 Dec 2026 07:54:14 -0800 (PST)
X-Received: by 2002:a05:6102:8544:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dbd01f2046mr1432716137.3.1797436453696;
        Wed, 16 Dec 2026 07:54:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805651f22sm2038310a12.8.2026.12.16.07.54.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:54:12 -0800 (PST)
Message-ID: <8457878d-c714-467d-9dc8-5874f2161fcf@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:54:10 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sc8180x: add Iris video codec node
To: robertijtsma@gmail.com, Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22b426 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=3D_ubbPd19lvo0P7JR4A:9
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: UHWZdPV3wdR6aVDckqii_Yz66d2jRVDJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX/dtpW3quG+GW
 opXS+DKD/mf2l1ZFLthNchUbGIiicLA6g81UJsdZm+An/q94YAFX+v6p/SWsAloflSANlUcK/fF
 1BXdj8dz0w3ikgGN4yJ4x3O/OIrJ6Xg=
X-Proofpoint-ORIG-GUID: UHWZdPV3wdR6aVDckqii_Yz66d2jRVDJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX3Nti3sTPxOcw
 obdrAoEZVs3azQRunf4uTqE6ALjWQ977flLtgVZQFwoLFkx/Qua0NaLKBOK0SPvJP5T1bbn99Ga
 mqZfl89pWGTjXWRkyWC8+IptBlzU0bpZ7IveWCe9ISnFojhmv8XLabYcNEczwdJGYW8rNX4894g
 BK9vkDw08iCkRus1FjHrre7aMUPtM1USWcklhInZTUzO3dpQdqnhGc04tW7hMCbbTbcN9wgxajb
 mMtGBlNbthup0olwvhSjEuvcUaxnoE3SMmJLo4asOWSbX9gV1EQ1K2a6sQ4lh3XwWvBMmtEFZEC
 KTtJiOv45QqDOpNViTW7nMieR1xP8G4T+PliWz3LnNH86fVTZRtSWF9S/p9az+zKL1dB003QJCI
 o++K4mXuLWgc4kDUklKj/fsiE74w+qsp/ZOU/a2kcUDBO9St+jEdWNfzE2L4g2KZskSr9PhJab5
 KmYr+F4b9IousfofnmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160063

On 12/7/26 7:58 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the Iris 1 (VPU 1.0) video encode/decode accelerator node at
> 0x0aa00000 on SC8180X, wired to videocc, gcc, rpmhpd (MX and MMCX OPP
> table spanning 200..533 MHz), interconnects, and apps_smmu (SIDs 0x2300
> and 0x2340).
> 
> Leave the node disabled by default so board device trees can supply
> their board-specific PIL memory-region and signed firmware-name.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Because of some hardware.. specifics.. you'll need to incorporate
the following:

https://lore.kernel.org/linux-arm-msm/20261120-vpu_iommu_iova_handling-v7-0-25a771235a7f@oss.qualcomm.com/

but unfortunately this also means we can't take this patch before
and its dependencies land

Konrad
