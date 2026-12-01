Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131412;
	b=GI088sJa2kbkQXnjslQ95xcUYVPcwubtGkQ6bogoOsoWgy67LlxEHMmD1TSqObwmxJp0
	 x1QCd8MdYQcUCf4f+adLenK6H8SZ2QOa+fjkrjqD5x3jGR948qtgFdMJngLlOK6+ojvcC
	 JGy3kEbXWV0qrWR9DEiyOx2x05rYBN9j6jzrMCzXydZSdmckopBjsIawUi+rIoaIJJIQ+
	 sWHDBdAtoN3ltgo3Q5RzTn53csozkRsVqs0wHYX390JBGtv/ZUNHRIWmhng+2J29TPt/n
	 aDoBvfRmfUT6wpCqti2q7txDUJwn8fQzQxFYItzSlR8UzQI7hs/NdzbKQMXqi4zq6GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tD8jejiJDnvgNLUr/zWSibHyiXjyw2iO8goFFSheRwU=;
	b=4f9vGheB0PX8y+bGxkwvsG6vjfgOnWPgsKqMfYzbUnEV+lwIt8U4vt+10sUWLK8tx4EI
	 zhjwtOI3W7cPs/R5A/t5kXQEHNM4lbQWtP/xL9wBRa6kgkxVx18ThjA/4D3Z9bZGHeh6W
	 6mW/yixD8/tYo6jH0DkoYYNNLCglfwr10xcoHdq6YMVan4Jw9Bo4LKAX02wUB9EN7YyRD
	 UqdiWupGsD/5/0gLThmt/i27kNoMlUkoYMfDhLhM0ivQt75dTnWYuQRstyIpnAtrFsWJf
	 amFVd9HxfjL0DHKP28pmAORbbBXU/GKcLmgfR3evwDtAvp807/m9yqaPHcNFkpH4fBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZaQFU4o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WxtcExTS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882D3606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZaQFU4o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WxtcExTS
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1XHQ2471034
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 13:23:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tD8jejiJDnvgNLUr/zWSibHyiXjyw2iO8goFFSheRwU=; b=RZaQFU4o0UVvLUsu
	mVP/dPHMOeEAvizVJepjrhrxGztl4SXS7bIp7MsMkNQJQX+yv4+0loMQFefKCVPy
	OA5xNe5QO/VMLSktujeAgU8v1JZDjcN7P1N0v5HafPjqDczF5NxgQiDcMrYzA4vl
	NVdYXSJkaj84uguhHYLeLJjYBF56MuQ6lOgcSv3d7dPM9dqAjALjTL8TtyHpde9S
	Ej1aIsz8kktEdFOGgYP0zUGUpTMqrs2tsu4IichOy0QgqYWNxCvVRE7J4Qnvka9m
	IZx8wNviozWHqLVSqnKhKOm7mOgPl6MTmwAWb9ggQmVWmQYtJjo5lmKweHZ7OUzd
	9rzx9Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke32x2x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:23:30 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536540909e5so26847071cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131410; x=1796736210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tD8jejiJDnvgNLUr/zWSibHyiXjyw2iO8goFFSheRwU=;
        b=WxtcExTSxyfD0DCjtPAOrycaZ4alHzhiFL9+Iq5DDr8ZoVETV7mtMo8hNf90NIFqsr
         5+HSBbC3WIV0vyW17ZoTth+WoljwC4wDKA2t+8cz7LAT1kbZy3ExLfNkpIGSKYJV8v2x
         i5QE9U6gyklOZWt/VIZerbvP1D3eq5JxNLVIhhvfasBIRB2UiUdNFiB5Uf8O3fn/D0Gz
         rHAwNtv8HVwA0WCuxRDW1K6fhaNMrNFELQN1WpAA64CwODj/0n7VS+KOLuNkjZj9liKM
         5UaGgCL8ZbVvhYYLf76oiqEfV7C/9KZfPeT4mwzyrFokko/Qx0rO85uh1V931wlX2fzm
         SW7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131410; x=1796736210;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tD8jejiJDnvgNLUr/zWSibHyiXjyw2iO8goFFSheRwU=;
        b=jyGgkAgqnfbN19msnjpk5UU9j2Hb7a/26Aw8mnhJxhms4fI3cugMvXOOLHWbr4HVGv
         nudN6MMFJMToTriSFw/G/s1puePOHK+Yz5BNoszKubxwL+vcveXiUoclMt/nMiOgp03Z
         wXN69vZ0wzCN+Amm2bmWLkkQdeuCfg9+YAN6/2kg3wM1PQny8vbugXHKAmgekYulaGo+
         m9LZ5n8BpDpCimxfDgvg1SzvfgsdyDuLXazQVamxw7R3nOk0lIBrM2UVwZjx01iHBkAx
         CcHV5K24FnC4hG/6ju2UMYbg27vTL6ZlSlqbnXKNLVJyHth7deZLC7wIp8JqJ/pTWIdj
         Xp4Q==
X-Forwarded-Encrypted: i=1; AL+hErE4IyHZGmeiyeCNJ6tvEVJOfG8l3Ttm4JDYIRZ0Ltbjjmkar4zExRvaxX9yLRGsOXqcseY1GLC8qd4I7/o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+piWVz7dr1nGh6P1wMT/EpJrXpbzbq1djmFfuya/WTb60L248/
	KBIEp+AXydSXq7xDqtEf2pudbXDabUnJll7EIcsb1UUaAWHuAIH05157n1kt1GRnaYlW1IAbmJn
	YccjkZ/nvucxwHhHtsrUTeT2IM5M8zD3TLE5gEV3mlCi/0ike8Wjs8VyWVt/+GBCWFqU=
X-Gm-Gg: AZFdTZdGMa4BP7tIIhCpLDKNaY0Mdl/oXxPkBgjv3wFAJ6FjOiCdgmaFTqUYx4L1zXI
	YC1HbH83xw/mtpkvqgxuOm+EzVwBzp21jcJkKzXRWLgV7exPVN43MXWBNZ/Awe20E58nAwnFrxI
	2Of/sXU4qtYGQFU4oSjqfKS/ghcI2Tb3AK3zCYWiBZS5d8bIfiQ6iGVdpQdS7nlKvz2NsjsODc1
	/p0taB4QSI7MWqNFBgExdylJdrLlF9+IKWP8WGRnrqJ2W9XKhS4ZJ7koeJfv0t+RKoMXO3Fq9jY
	J4vjKdGrJPpG5OMoAUGXzXErbHfjpFKCms5Dz1NoAvlH4S06bvfnAQh/02U2B9OoEAq7M9KUeg7
	hh1KaUSDY1hzR88nro4zwrxDIJ2Ha8W8VcwvV6i4YEA+2Dgql675sUUfCTkNiq8h9meVPbQ==
X-Received: by 2002:a05:622a:955:10b0:55c:395c:610 with SMTP id d75a77b69052e-55d76a7a5c2mr646489041cf.4.1796131409894;
        Tue, 01 Dec 2026 05:23:29 -0800 (PST)
X-Received: by 2002:a05:622a:955:10b0:55c:395c:610 with SMTP id d75a77b69052e-55d76a7a5c2mr646488661cf.4.1796131409419;
        Tue, 01 Dec 2026 05:23:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd081f29sm9002038e87.84.2026.12.01.05.23.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:23:28 -0800 (PST)
Message-ID: <687e27bb-f432-43d8-abd0-c5870a1c0a80@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:23:26 +0100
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
Subject: Re: [PATCH] irqchip/qcom-mpm: Fix potential stale power domain on
 probe failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, tglx@kernel.org
Cc: radu@rendec.net, shawn.guo@linaro.org, maz@kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261201-52610d65e6-irqchip-qcom-mpm@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-52610d65e6-irqchip-qcom-mpm@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: l_efN4Oj1C27IcGeDiSksgoB7FtGH9Ed
X-Proofpoint-GUID: l_efN4Oj1C27IcGeDiSksgoB7FtGH9Ed
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX+CTz5mehU4hk
 1ODOkzG/FaDON/OoIVkFfiWrsaG10OUCsZ23qllRDLCVygZiVTMXCFYZrWY87sb0J6/ZbwaPuiX
 pCUgDAPjnpcMcNqCAoRWntZTlSqc5QYanhvNoC036oHmCeEk0BZXZCBm48y3rSg5AIBX+yoJGsM
 tMrkx8iNiZuh8BTeg3+9tF8tK91lNJ2D/khESNTjWWMCRPXOM08eGIWSZqE1QecDnxhLGmYMz4/
 3ljOcfk+DGfIl53LYOZGlb/GruN0qWGS1fXDQvLGtWyQsBEvsHOKXYYQgNZH1P0kxXAfqPwrPzX
 K45mvKMpeCP3mEK2wtFfboDODkdB/ZrpWQCuXbajpMowAahJPCKxDkg1j9pWTv5/nGDvKOk1fM3
 31A6huK5GQ+wZbS2Nr9P7cOHlUO+KG5kFHHqbQFQkv4zzX3xuAkyc6ZW8HEomOdDiiwMQGNCB0g
 8moXb05XPmS5ZM2961w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX4HDl2oPkkwYV
 jfBjRm+CRmlUnfGnUaDErEstAe/YVnHxM66dYiMujtt4spiFtXOa95nHfd+UejVTUTHuABp0mio
 yu64137l2IKIAtIEqFuHa5A73LCbeSM=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0eca52 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=JzrJ_Sg-2Mb9xXUzIV4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 12/1/26 1:31 PM, Guangshuo Li wrote:
> Failures after registering the power-domain provider leave it pointing
> to managed storage that probe cleanup frees. The mailbox allocation
> failure also skips removing the domain itself.
> 
> Unregister the provider and remove the domain on these error paths.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: a6199bb514d8 ("irqchip: Add Qualcomm MPM controller driver")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
