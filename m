Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845636;
	b=4uYm544FUC59K1HhnRIbkVmE2ZVSBQGlCtRgyqiTVHoU92y2A9mICvjCsk4TTsgRlotw
	 INRi0ue1/NRj6H8VBgBDyckdG7TW97iLz9n01jBkVCyN1+fzA5L8r2yyhhTjk4nc2K4GD
	 UWTELB2TdAqKzGMLqa8esaJ79Dfhu9B301HkVDbDKiu+T4RhgUt9uX5NaaSwck/W+MvUM
	 c5v2EyK/WdjjI0Ae8rDGWZKr9nvwXvnq3O5F28xBpwDdxrJ92io02bZ1CHXcsZUr9GDxh
	 2GV0zAxSDTrMIndYlBJO5iST/SM9ELQA++z/wjh/evI8YA1dtlEBO3mQGdhIVAJlx8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t44xtbgDR3DvwZheyL0FPgpuRuw+fB2cGqp3e/MarBI=;
	b=aTLdSDEImzwtw0bUce+U37/0Ys5BfWUKHR03O705P766OqockK9cBhlUIuJa6qDL86+k
	 rhIhSKHGXi0AzP5EE74hU+pyDcN77ePdFfc7aKpzwTtPFq8VIDGOrxZHhWRxDal6YcIOG
	 WfLKqCGf0gMT2UYSzkFA3SEp5lQchJ/Cqz7tkanK65Ssi3vD2nUuuwBf6AGhJ1AjoM9z5
	 2jRxVKcxjXH7I+G4VR1Lvtp52Z9BMlq5ypQhBbbfthy85bP9tqv9paDznDcg2EARLZWP/
	 W2rAp3UAcprM3FEqihbydtI4LzobWrX3grtJIr3QDrPB/LEiOKt4DEC0tCh9siF9ogg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ws3USWkK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hKTMO6PM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8181606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8181606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ws3USWkK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hKTMO6PM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL8jmiO911371
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:33:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t44xtbgDR3DvwZheyL0FPgpuRuw+fB2cGqp3e/MarBI=; b=Ws3USWkK76tcPsl+
	bbPKzyPr2pZERLykr9APTMVKkp/Gv0Nc6//HzGVIzltHcF5c/P/BaYwD3hySTLeh
	vMene0nanCAX1OTrzp3S8+84qjRHOPSP8YgJbFNK8MhhzbFLsXVTVWacKFthPjKI
	BbOnZ8TfRN7HdHpaNVxPjl6evaHnRCx2MEzLnMKoukoLJPIq5uWRfF1cq1+bbg2I
	0TD2f43xhzykxNAuJ+y+gH/Y4F/r1qPL4CiNbqrO1mjNVchAbcex/sD0WnQBqY7/
	IXXCr6rFOuNlOYYkt9PFSa6BygllIWUvT7WnhKoagf5WJXjlHxPsBC8OIwN/UW0Y
	bpmYWQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx85vh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:33:54 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9247b059404so6376206d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845634; x=1798450434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t44xtbgDR3DvwZheyL0FPgpuRuw+fB2cGqp3e/MarBI=;
        b=hKTMO6PMay9jNtXskQTCJl5z0D4B1cuh2L2etO0muEnsS7Gx7TFtXjzhfLXr6u5l2x
         kSMtu7CHtQj0scwX5XWm8lgl+eAKooNPQER0KA35fDhKCAMz+f9xiqpZ3VXf0FtEecwZ
         qq3ZgM5Kd8swcWnaR/ad2vhRYSrBsFkq2DsxajcP8PFR2k9YDcLnR+2U3oaVZf39hsW0
         1Ft9gmzwKh+gMAmwfRPQW1+bUMWOiAlg6RZl2+wXI722pAN5ypMq+tr/bLRLGgSeyqAB
         vdK9YX9HLvnWAzU55DDXUa+IIj9KoHqRwRHHP1r53LZz1z6uoxu8SB3le77IJfQlYMx8
         BZVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845634; x=1798450434;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t44xtbgDR3DvwZheyL0FPgpuRuw+fB2cGqp3e/MarBI=;
        b=FLvrL/o72kH1cxHDQ21Hx1tFoKrljmUN8NR++7x2N8ddvefjf9qxfMRZ167OJeRczU
         1zf1R8fjx1XpmhByg3D+Z9fFgOZw5HXdCWjwJXHxPTaTOnGx0U7GDq0UMftGt7KWkIZB
         CxCLcPQSUvE2fNXQaXVoWB4xlXeMCCvdtMIWO+PHT4rEE+rY/3Ept6DXXCkb0F5HDsgv
         n0Ik+G/6z+7bKGe0sQWLWNVy6v6U5PYoXGIQhVNeYUlc7EfKBic+0ainK+GAPT4Kfg6o
         faDAgz5g/zdrmdCPC8fmg9rxhrgybGm0C7FjeX7Bcsiojil7hXKCqWk8REYdOX6pSqE1
         Q1aQ==
X-Forwarded-Encrypted: i=1; AL+hErG/EL6nYTbRS5bRP/yBqDeqkPCYDbymOxVjmfoVtwcOI3iDvWBbsAUEn7Vw76PHxjEUFRTZALn9lz1dEVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSc8RwbCWzJevtZaRoNaMNCHXjN0hMPTcg+btafQK5kOhoh07Z
	nbf1mniOcTbgZCacMWVSLtPGPe7uSlawqv85ySO1muV3ODeRP8WTBMUgmOJHmfFOIlqf33Wvei/
	F5sMgRfDgY3naKP4s3jr4ku/Tz5Bnmlagb3S76+HSjCrTlHSgYzsN6KW7aFM3GZQngU4=
X-Gm-Gg: AZFdTZdjUBGqofVKstD7nkZO82+rf9RpW/1DCH48FLe2caq6t9EHXgU+7M9nJaN0Bl3
	hr6xg2Fe/dPG35fPgo8HTM6PwxkHACPidfsl14+/VBl6AVz/C5Yo+CGvsRNeoaswL3FmGimHXTR
	9rdsI9F3eM/UgqlWN7JWTJQtJ30cx2dtgacGg2x3+GM1MZDFRWBqmNeSxyfIF1QVbd+8uiZJ4V2
	WckIWrY5DOEqJz4bBfx+LkrBgeWW/HAKv5bPcSheljJUMSPcqshv3t4bU09J7IlaIi8+kAXXA++
	YokPTyrE0vmfGSy8FLz5x81e1oux8Tm1iAHIKMrLn1WjYdVCFRqbZhQhL4rdB5fl2PtKKITXg7M
	jqX4LmiSy4cDKSou3AtuXNIe8XWvBtOSxEq6vJi/x82hYXD5ut+1LqQl6kQIGS/YyI5KS2Tu5O8
	33aremVw==
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148717341cf.0.1797845633906;
        Mon, 21 Dec 2026 01:33:53 -0800 (PST)
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148716991cf.0.1797845633346;
        Mon, 21 Dec 2026 01:33:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f292csm164280266b.31.2026.12.21.01.33.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:33:52 -0800 (PST)
Message-ID: <add3f537-0bd8-43a5-965b-5db8f9f7e1d5@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:33:49 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: sdm845-oneplus-fajita: Add the
 battery's design energy
To: emcp@enser.io, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Rinat Muhamedgaliev <rinat.muhamedgaliev@gmail.com>,
        Hex Lindqvist <hex@freenixos.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221-b4-fajita-battery-energy-v2-1-1bc32074e754@enser.io>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-b4-fajita-battery-energy-v2-1-1bc32074e754@enser.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX0yJwh0ZpPxMP
 2jS0HfjqQQLbnd3H6riMd9++ccrrVIdE5YTOMo2WFMtMXJPXmXlo294Sy+NGh6lVRmjmwt1FDtm
 FTZk2AFdNuaGr0KRcZANloRKS7ph+8I=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28f282 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=-g6TWQbGfQ0PwCr2dYoA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: nXrHWfTGkJxjwuNx2TR8GBxA-h1jgXzn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1vcQbqBiLta0
 jrBxl4imPWVCErhsbmt7n4zC1T0RgZN6otRiQgDP2Y6xzLc/w72ErS43z0oed8/eSnURPdoCdiy
 E02eIr4CnadQIYKYyPPujeaWUnptPudFTsPHHBN2Q/FbxrXn6TG0mTRrjb5DuhtfDFLgMipQOCw
 Cbrnloatf3uTPo4aX6VixMkM8ksrSKpqzMmIufa4xeAAOkwmUjpUM2MbaHJEJPjLuFMN93aAEKb
 qpfGWGPkv+Ni1+ppEOw6c+XnBIeLHjkbsmKizdBAOC+3xLyCcS6O9RLCk/AhK0cP+In610qpjxC
 dJ5d/cfp4NxhM3vx0tmSmWQSDcrYCbsGfeqQPxlZcXIEgStdRP1PQ/+GUCIVg0wv8YnBZx/HVMh
 uW1aLpkrgoKYLx4/MwP5MUBSmyaIhv69HfQS40Vne3QIstt5LuSW976rcWgnISqr59rxTwBv+oa
 rvhfLI/0ypIMe4l8jQQ==
X-Proofpoint-ORIG-GUID: nXrHWfTGkJxjwuNx2TR8GBxA-h1jgXzn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/21/26 8:49 AM, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The fajita battery node has charge-full-design-microamp-hours but no
> energy-full-design-microwatt-hours. bq27xxx programs the design
> capacity and design energy into the bq27411 data memory only when both
> are given, so it programs neither and warns at every probe:
> 
>   bq27xxx-battery 10-0055: missing battery:energy-full-design-microwatt-hours
> 
> Add the design energy: the node's 3700 mAh at the BLP685 pack's rated
> 3.85 V is 14245 mWh (the pack label gives 14.24 Wh typical).
> 
> Tested on a OnePlus 6T with a bq27411 gauge (DeviceType 0x0421): the
> first boot with this change, on a 6.18-based kernel, logs "update
> design-energy to 14245" and no warning; later boots, including
> v7.4-rc3, log "design-energy has 14245", and energy_full_design reads
> 14245000.
> 
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.

The last two paragraphs very much belong under the --- line, so that
they aren't kept in the git log

Konrad
