Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143382;
	b=f6jeDInVlqDEhK0H+BNH1ThjUVsE3LCyfk/cAFlm7to8RmjpA/wkeX0wTcv+HNXgiJWj
	 89Qyqw3r+SkKAYaVFW+lUJvehajqZeJKQX8CbFatbB0Y2hUjIKlan9YYmCkc8K1/wX/Ns
	 XhMC2JRYFsV/1jAdJcu3KZ/EQrCHEhVEaQrT6H3DWXH/aXBNlnbaC2bfif/DB5lMkX8X+
	 3VV7UO4/ut+Y2sfdRoUOeRws7b+me0epXkTljLZiI/Q1eSgH6ySof0E/Ay1wou1y68XWa
	 zWz5KPe2f6UC0ZMZde9hl9QXdmgrg+dF32YDSNNjii0NJlltzSjojEs36ebJM92OPtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
	b=XWEhAOcaBD8DeXpBoO//r+1stE5Wpbh1JLA9Kz+N1RJnS/VIbVGqFGQCD04cknZ51oWH
	 /aeaz7RZw6YujTXy39tzb2DCBdE3rNyYziKpplcR1WMyQSIDVhkX4ZeF2+OyRc9/ePcAU
	 /0JvGhGduH+jH+ID3Cvu4zn73mZIIS+f0Ao0xPcL1GZwvUpPXEHyW7kJ4lLD/t7lHFJxJ
	 6JncCFwXieQSAQur8FSFoc7QY57UWucMfKkmfAYOjOS9TcvAgSJUCihKiIYucHjnmpenv
	 QJhcWHI/mPffUbRN3R/rm0yEOHcGIFHE0+xwuP/Ueo8Wut6lTIeVXehXX1nWqvttDnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBBeuzHx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geCUKK2k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E07606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E07606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBBeuzHx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geCUKK2k
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F73R71451652
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 16:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=; b=hBBeuzHxrMh8lA+I
	0M3NXHWXiye7/zkdWl7r7Id9XwD458sRmH0VlWj367v+1on0XRPxHOH8sw3mTiw3
	3wTBo89wFw+EFT2GjmLjDhDRll4/wnpGPUL5vuyV9woIesONoINVR2X2GBbdgx56
	y2rTo+4AN4GVCK8CcADbNxC6e7Gu6WcpfPPznqSbFksLrbrpblIlo2B0OnrQE+u5
	52lS3eO6GtCRV+iL8up3sKcQBi8cTgdA4JWpxjHdAZ/3snUIammKDHZ80jhE4jha
	pmB2fEhdDrSEpBXIlkYoqP2LYQtvCjk+Ca7xH7orQwAzePSsSp8zuAN3b7BuOsmq
	riNZpg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts32ry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:43:01 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e2ae86687so261323241.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796143380; x=1796748180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=geCUKK2k10aLI7lvLF41FplI1YKIeXUPYuIhu4fiv8VzqBNu+1+G703KS0pCETLgM4
         hkqtZaClPPXo+LrQzXDlW8+SmewkZRzSNZu+wG8pjM8P/5+ZU2nIlnNHfd3Ld+lm8YBw
         cvFAAuI5qhNxD2reoUlIjMq36RxXy9qh1kCWfIfUltszZK3RbK5uTxupB2by7x7o+yXj
         vKgv1g0/38647M+yVkcegUnTZusxaFHHvSKd/LZXM1ojTDZ/Hwc5TmE98gok9Ba9s66+
         CyPJHiBuqYlMsFgo2WMWdzzhNb8AogN6Dtp6f+b0G1B7xNB93CDTnaujmRAQf85EbpTI
         FyEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143380; x=1796748180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=u6wNOQZ9hv+lP1jSP140CS6N7BgqidPetgdy6a7oBgFZDe+EWV+d/yBXQyGRKFD8ZW
         ruALs/ucdiWOpCo20hLuUXyxYPRYcJX9cVRN8dG+x/vZnqV/uDk1B9KnroAowBMEaOhz
         nL56eRK6rPuGqtLnksKXHpDyPKUnMKTGvRXGhT3o5kHsvEf0okzu6/aCPegyCb7uDBa3
         AB8OaYLwSviUKQVWtquUvg8uAKUTFOUH7vz9SJwbCbexjLPDq3f8vpGJgRqMZvwqtNj/
         bU7W6KbrLu5EATAGzzrGSfzOoNO0OkUTMaF2kcgLLZJ0y3e6Ydk3qhmuN/VxJEG/WY3m
         PT3g==
X-Forwarded-Encrypted: i=1; AL+hErEMRYAM6lnhvLJUF4dn7K50qQFW4/b60MBDXHkmTIYjLtJLNGzL3jYD7TNrh/a7aqx0Pkf8busbnpQY84k=@vger.kernel.org
X-Gm-Message-State: APuU4Z++H3oMAzL0RIKEDm6BQ1qZqlYF+7KlnaHpW42Am+74wkCu9SqR
	60h+/WoDjrGg9xyhq3rNYuPMPxymeWyQ+78+teRE1uJvnp7ebVazVBzXYLWkhoKKh4OPNRwpOC8
	N5slSWyAM/I+Wu7yDGSMwYh379s76CRpgMq6CPvJHv06rbd/iEPVt4YT68gms6Titdi4=
X-Gm-Gg: AZFdTZeL5ce+h22wwTdmmeZJ1YOXACgsCAQmlmSR/RaccV4pPZ9IV42DUHKLIVnWPJv
	aUL15d5r5KZzKwMw2LjpXcUQd6xbIH3SGQet1JcmPgFiulTmA1ed3TzEF5Z1sLVFDk91tygwVV2
	W9AUR+6z0mH5uOTJdtJlp9uPfba4Cn5KUYVGI1ytQW5lDOCGqvJS/kQUBo1llHhR0/iAvaA+1z9
	jj4gLb6Mmz0vQmDWjekLsd/ej/ZcI3ZG47soyW3VuVaunI2EP1EPMPhMsxwWDIDjrz4wllTHYA6
	BJb+dl99yGM8AVM/DtLdCq1+jMxY6V/KwKYEtcgMCxKPoQnj2JRAdsP+nCe6IpZ3p4DYZeInul6
	YmkPh+DCe5K6M1CLmHjckA6ZUYH7LsztzWvWmSGjnSXeP2K1BU2m0ZfWKUbKVfL/40D3NcA==
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr24495153e0c.0.1796143380067;
        Tue, 01 Dec 2026 08:43:00 -0800 (PST)
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr24495109e0c.0.1796143379558;
        Tue, 01 Dec 2026 08:42:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1257436466b.62.2026.12.01.08.42.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:42:58 -0800 (PST)
Message-ID: <b640aa76-98e7-4040-9605-c63d4268ea14@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:42:55 +0100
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
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NiBTYWx0ZWRfX8l9ofU6NdDD8
 NxFvUl5w9uECjlQhXTZsm4zShmkC4mcKMDnzzrzWtAK50bqOWThFfLzhyb0d/4Ef/Uh/KNl42VW
 ZnJtlUmNRSihUpchipj/vVKJP5OmoOs7z4zKE0fxbOMlcMXnI9BLd5C2D1J7EA6h7nfS3Iwd6VJ
 +QB4R6lMoWoMZz/YVmheQnOLDg5L4qd7j2hFwcxLg53DBdKQzyyWeLdprrAG4bK3W1o9PGJPBDL
 W5371r5U3O2mbOdmnYdET2hV1OZMafq4NcdFqkUYbU/hdjmVDECoqj120VY0E4kQtokL+lrXMGp
 5PPnVpvimuLeXbgAOYcB+qVDR9Xp24ssjHLLWlPc0UOB8gy6Jflyf63XISYIz8jf6qYFsLNzwwK
 XlauaqK8ok3/YTiWxvCnRF+nen7veAVia3PaE8MBfm5e1gaH7Y0cZ0tudwmjS1WFrPTKzgmKEwF
 ZLnY0JA7dMAv9IIdRUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NiBTYWx0ZWRfX+5TltWjzjAfi
 7E6Y57HXOGeNPpGEw4wGtz5BWHWSD0I1rE0fXl09yDUGZ9Bzy+vcT2rkjflaui/V4pAyi55cOJE
 PMcV+J1F2bT6+sek9/hTRFLZ+nTWKI0=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ef915 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: EqUyM63X0FSEPL0XYYcx5KDNghEdA1XS
X-Proofpoint-GUID: EqUyM63X0FSEPL0XYYcx5KDNghEdA1XS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010066

On 12/1/26 4:31 PM, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
