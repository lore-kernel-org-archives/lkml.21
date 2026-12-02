Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228572;
	b=qkjmbRzI5P+7SlJkVs6w/6x0q4huyG3mist/DYWIfIBamuxLxAV61uoYkCFKt2VLxXDC
	 /Jk7PUtLodCOL8WICgA3tDNoRf9d7m/jI/1d/rmlUrRc6HFEsCUjfRdHd4i5UjFMuo/Hv
	 uj2+FUP7p7G8657hRIiuVjDrw+9DQYA+2HZawCBvlMzrFmIprvsOY+2EUNtF2GcuI9g/h
	 05qzaQ0IX3vr8plYnE4hMaEspuYwNBigwaotqOQs1bjrsUIakcdqUUez2W011hEsJEie3
	 ZsWH0glR5WMZWHVnfcQHfGhkv2k1iPCiT2fuVU/oMWTv7+hhelnzr7U+WNK0YRgdDog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=;
	b=EkJLcra5046CJGTVkfCTBnnTHnuGxduxDPMNtTBx4oyE3WNnci1AiDIGnKteUcWuYv42
	 z7eO4bTUBxNSWZ4KHZ+z7ihH04kcWk86EI1wEJuAir3DlrFkbnezmU3Oc53aXqHBQ//jt
	 xo+5dTFzDDwQk4GZj3ZnvVF5VaO7lkBUnk7MlT2hfJvLSpatp3QgB8mnDTtnlp1ZtHQQG
	 eTWqgWeawEJ93AAK5o0LvnbrPECN5IGJNSP/4UJ8kIhSbkrKIbvP77QcSS1XBOG+XjAEw
	 Lfhk1Itk1v+lUDjoSq0KwkskvI1Q/hNabkB6l+iVMK30FcCjmzh1eLMK3J73rz9NXfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTpNpQCN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="P/Dnyoh4";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B94606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B94606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTpNpQCN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P/Dnyoh4
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQHVn3414016
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 16:22:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=; b=XTpNpQCNNpRKShGj
	ZTrOzhE71KWd03i6BbIpD/EWAkwKZAib3ZQTGgitcsjlXwGBy8IKufPPvpIiFzir
	aDf1ync/nZ1pFo6Co4oVmUelelx5FM/tlO7C2RBLKjGpsrK+8BFLsEdQwYTf+Sav
	QsMEvH4Rr9cBRcrr56S/knDlMCeBqHHAFyWQs7qrNEODz+jPcWyAF7zT7HoVgJ/3
	W0A8O0hJ3Ub9MdNbDyvBrhq4DemRAQNiSV2WMOhUgEsSSWFjLepLdjGCwX1Sm/t3
	Fgqd0QU2KvL2bmUGIx5aqp6So/kZjxkd/FKoLT60gZWhRnp0WmgYY3OncZ5ijTjG
	alqizA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9egrpu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:22:51 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2ca26a454so340964137.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228570; x=1796833370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=;
        b=P/Dnyoh4SFqElC9oUL/c3T9lkeuL5lug9/WQ80ftdEgQXcPS7hu2mprtxOhZplUudH
         JphnXBp+GznJT4LLN+YQlAYXHbHzqdmYrfDgEjCfb20tWMe1Tco3DFNd5WyZg42qn8pn
         M+nF4CMRKXOZx2Hs9Cw0hRD1N2zjuN1QGDT8jwLL+dS43WwQ2RsB/bx1CNb0/bY97ihD
         Gyy9xHLcIJPvMaNQrvDLeij0jBdi4N+ff+FgYT3tAGYlMnoaknHBg7jyosBP1U5Z+0xT
         GDxjukZzTqgo2eBxm/wsyl//a3DWejAVzCn9Fh3oUblHxhK3VnK10qpHx2XH6R8cJXp/
         oUCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228570; x=1796833370;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=;
        b=wRNYn1lDwnt3hMWa4pp8wSXJ55O2GPhbOv1e9Zq+Y9Uu1BBEAU2wk6musE4OFFjzO3
         HkoaBJeqSI7GtGUAvoqMPpQBVdhT5lbTlC3ppq8M8s+ons6wlbLFqgzqPKeGJh9lEwWG
         UBJF7JKVGHYFrje2RZ5nyYoHcssHwFztVP/jwJb2WHLqVYc/pIzsxSBXST0iZtl5WDZN
         jV75mjb9oNnyesH1SNwfY77tN/S+ldarMIWi52R6dl+PSILfNXI9M5NdFIZVe5PjXGnF
         dNWTSVez01yViF3w1AxH1N8//zuIoG14R4KBaGAc6Vogu6fXyAiOo7CniKig0/9P0LMC
         gGkg==
X-Forwarded-Encrypted: i=1; AL+hErHRSnhritBZXZ2vSpuaw6dVz06TP2VBYjchCsqUmFgwR0pmLvVPduMPOOu91MY60gWVB9/KGmWbCQTdTe8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IRLkDJNQtSDZ92MYa59MnVUFVKfVcdCYSggbBihnaYcho2Jan
	sEJLxRFyXOLPnzl6Xcbez62UfzBTtsUEE2dppNXza2zdQHSGvBzAI4emosGaonR65rZT6ON8yMJ
	zwZ3GNl58UDcvowFUyT+SojudqbQPT1NK5HRrvI7FplELJlC+OazyJBjPIbgliMwLY34=
X-Gm-Gg: AZFdTZdJBULXhK2oANdEeGx2W/zG6IppjrOkMoppYsr5+GIJ4feqiHKdUv59vjGbhrG
	DSxwUHU8TXlCf+kJSMAqXgvjSJNmeSId+rzurm4rnRpVwd77vvJQzXT3duLHxbqSe33oV/dJ69B
	Cc0F9xUjHGii6k4RhK4qJfzeYENZDmfXDMhuwWycEDQiUKOJZjqXxlO6cMVVJ3q6hVGjaGyhlz9
	f954xMgS+art5UV3dO8P31OIblzp349KDemmyFMHA8XOrDAd7kaw9QC8gOcL3Fx8fb134kDG8XM
	JVLsszOOQdNfJvftZ8gMr9+13p9X+fZqsWI0czfIaVGG8Jhe+OKZCqP63I8gP0XaVk+y7AKUs1v
	zQPRJfZgKYg1rkWBh0XKvDgCmsJJ605cWWUcZOBqTqxUU749Q+Eq3O+7BrTa4YLOgf85yaA==
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15992671e0c.0.1796228570596;
        Wed, 02 Dec 2026 08:22:50 -0800 (PST)
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15992628e0c.0.1796228570047;
        Wed, 02 Dec 2026 08:22:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109c58sm16106660a12.33.2026.12.02.08.22.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:22:48 -0800 (PST)
Message-ID: <0e5d12e2-2c96-4684-b876-2b12ef33f292@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:22:46 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: msm8937: Fix CPU4 thermal trip
 point type
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Dang Huynh <danct12@riseup.net>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261106173719.276668-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106173719.276668-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX1boDDl79y6Tt
 B8eK4831rE4jIiDp9g8Juk2JZgyi51lAvHUy7SsAQNlF9imQ40/x9R680Cjx6NQZ72q5J/mBr5C
 ulK9iZq79CcFx5ebeZJ1TqBJudczEC8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX/CNRmpLxmTFt
 ATppASiakOLmG+/3Q/A8YKyk59+RLetpxHLaMa72pmfNM9H9zKmstBh8lV3KQqSKfqMgF5BOWhP
 D9mw+Jzy0szd1IIWfitF9T/Jy6+Znho9X+kVut4m6yZetk3bLa+K7ldZcu+YpzG5PXAOO7/R75E
 p/l9sn+wYR9k0Sw7od54Z9ChNt3OG/vTRIDJym2aikzrIMJuqlR+bQF73wBBjyNPmXfl34z29uA
 9HYGT6T6m+Z7zIwzWmLFzOHjN7f7hm0o86t8RYIifcNNqakD8tKxOpxX8pzDCzHyla2gI3eYVCq
 vqUiqjQ2BZRQprY9zWv4DvgsXgd3XrHt140SiyNlfc4CdJD8uYpcfsD4ILo8WsW3JdxagqB6fv7
 ts+V4CPsq6MhGISd0M4ak0xWWAbhSWyFg6FtPNedWOuK1saqaFcpBMG1vjsp1ssxOQnJAx5DkbM
 yuBZ6C9o5WQIrcyx4bA==
X-Proofpoint-GUID: EyxJ1bsum6qfrrqZTf513LSqYkH9K5BC
X-Proofpoint-ORIG-GUID: EyxJ1bsum6qfrrqZTf513LSqYkH9K5BC
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b1045db cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=a6sXKgqrZAVWfV7ot34A:9
 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020065

On 11/6/26 6:37 PM, Krzysztof Kozlowski wrote:
> CPU4 thermal zone, unlike the rest CPU5-7, has reversed types for
> 75 and 85 *C trips: the "passive", not "hot" should be used for alert
> triggering cooling device.  Wrong types could cause missing thermal
> throttling of CPU4.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-3ae74c01-648b-445f-9a65-114b2d3b2ac6
> Fixes: a829f6f2e8a7 ("arm64: dts: qcom: Add initial support for MSM8937")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
