Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435677;
	b=ZUt4j9krXYm6fcjKXxYbyDeoF2Ki1xTGqQz+/sp/kUUP7xvrAezoHP1mvI9zaIBx4+g4
	 t0rGqCZ3jFZf6FIcrMr2PsPTRc6s0l7/ErJTG6k1Gsdl/j0SbWywH1e3C8Fcm8lWNw45l
	 OqE53Xa5nku9PY6MbJclI0E6W8FGpMPKEpM0sexkoNmQh+IczghJ9Q9puBXqiN3wFP9PH
	 apoxHdI8qctPM9s0UrEVusx4cpLhYAwobsiuluFOKTIyDyx1oRmxRADl8exHLfLdeOjJi
	 WAjW/sp2vsmOyz4ENckf4XuTZvnwdRcPtqv+HzI2CZvFC/haqZ4OAQlhQubivSQYXgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R7rs95KwMtxImANxAAKb92R4TnugEszNqSmnAPw20oc=;
	b=wphagp0p9u4cMSNt1su6lw5R1YFL0DDiVLX9K4HL6eY7x/q66YQsB1gpAtAnYWMw/14O
	 6l2FF7huw98XSqKTOHNkqRSbPRyjuefJonURkPCFpjL9/fiiyYafG5XRatuiAEHWiJlwz
	 9mXpQI5WgJas41gwq4x0NebIH8QgVBnxZo9Jh7bc6XfEZFi0wZ+tB7q4tY3zn55iox5TP
	 B+yrNk9DGNyRk3g9VdF2KAw5Kwzh0Vys2uO23lAYSO5AVGJcnkegPRRQW8qFactfsJ6TE
	 6vd0TsHDRdv+jajMIus69Alj8pSbnjIHhHzBRRQ8I+KEOMLJrmVLh68WjXMH8apr7ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ODDAXsZ/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EwziybC2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9684F606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9684F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ODDAXsZ/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EwziybC2
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbNlG2030870
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:41:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R7rs95KwMtxImANxAAKb92R4TnugEszNqSmnAPw20oc=; b=ODDAXsZ/kJTC2tQ6
	3XiztpAwmnJc34I9GwjLT+U7Ic8x09fHzuUOsgcqAFagp5ZTHTrC1f7t2xUMTh1Y
	+QhQz2VooHE98klj8kA6AKdu6MqKriJm4T67QiQT1EBM7QS7ys4b/aigNGFQ5quE
	GnOmO2rMmWxUgeKSny9UFDgZLfCb7MJlz70X+dALx3kXBXwQUGbcoaww3uHu7CRm
	r9CAUVII9kMgNkBwe5KRwID0w+eX/GHM2Wbbd6AYkLOmiDVt2kYgfTGGEQmnW+5Q
	CTB1YYhzN6jS46tCkA5uJnT5eRRHRwtwj3j1mRX08My52hpwjq442tQAI/htzvk0
	xsLvFg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjk5mj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:41:15 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so142877e0c.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435675; x=1798040475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7rs95KwMtxImANxAAKb92R4TnugEszNqSmnAPw20oc=;
        b=EwziybC2A0qHdYGiXqSg87tamlBLo9P1DxH8Fp+UGxGK7pa1Z+eYMlj3gamwK29KXm
         yApGVd+IKxWJ0XVzISgx7bhA3WhhLy/BkqYaLFSRFlIz7WM5cvW/CH3iYjSPHsHUnn37
         Z+5DsyZUa8XWdgnCjcCe5lQ5BAN8vjpKgBkS5ScSWa+u7mJNQf5hyuBGxN1LskpgzYSe
         X+EtQiUG0+Thq63LFYJuMdc74B9Dr+hdICotDQYIndQ0txLQ+9uYx5/CvAj1uvwy2GWm
         6QYsMv4p6u9ev5qqZSc+qZHxJpRnfVYamWhlCeVg4SY0+JPv2ugaxSY0baredDbmY4B1
         X/Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435675; x=1798040475;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7rs95KwMtxImANxAAKb92R4TnugEszNqSmnAPw20oc=;
        b=NUTyBlBI+xKw4iRGU6Rh/Tdnyl09pNj0rUN5M1IGfzeHqBT21oNm/4Ws2jb9Hh2BpP
         bpIHko62khnSJr4trTDoI4K/P98DbxgXHJKChFWdOZlG4af0I4BxdroWEqTjLZ7DVtrs
         JPxelXuhwvuCg/bYK9+gu1kzYz9v8rLoYLDwCC0CLNT+V7TvA5AFF69j2o8dJMvf9LaC
         0FBT1vjXVLL/JBAW3orEbxqEJQeEsv7VY4Fp85HZwf9WfAFUFIqd557qPrM0iXZfrgkF
         kjK3Mb0zOCTsOdtjzXlhWT5Vd48usdeJ2DfxfY4//NmOJno2aqwfpxiRONimJo/xfVio
         pkJA==
X-Forwarded-Encrypted: i=1; AL+hErHrCr7H1ousavpnnSlTgGfONGFNylRe3NIfDflE4bpZYKJecrUs6YzBYBYc1xOFl56TM2p7KPvo/LlmLa8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdJ1YL9JAA44iE+hPlVC+eZbW+BatiMwXeb68z7IM13uTq9pKu
	6OgVA/IIS9MR03NXkdMY2YIjb+UoDW7aX3Sfx0sBeoWqMLsnIS8T88/Oxu93TgsjlF76Gz1aayA
	/8qHxa+b3ceh8m6Bsz0Vij/VwZ8VzuLE//0ajmylCEu4eBSuysHx5oFOQRSnIBx22tOxtNp5yR1
	E=
X-Gm-Gg: AZFdTZclxn614qvzBU/C1gvBpuIsljxOCzyzmuNjLxxzKwyvRhOzWeRA+MOJ4Pn/5fA
	i1XWXgwFCf1IFNTTWorsCXGvBZR5plJ8wPrIHlSxCOnV1scmHp+eYqMZQZlZmVoA3eVD9Dl46Id
	fDCl3vRwS836WLxGbY0B2c2vrLi7hePZ0OQDxSAH1KZsrhi9/gWJcMPRT7gy3PNOdmELSkkkMxx
	jQpJ1XTyJNQqmCQhWZcxjej40VJTMmiJNoWBuNFr9DFJdvI8i/gCJLKPLmNW0yCixbE4S7Tsx2n
	8Nj5pceS7QhacGFBMopkvCvuCcrX8g278Tv0Z3CmKsjyHQBfJaX6f1O2ixk8YPEp5jk1ni20l3w
	9xdT2CZt/SMCNo4xCsj+xiJKAtacE2vCE4pKncSHzzfXZ+VjoIKGz+yCiFKwspuN1f8Ul3+05/l
	u0lIszaw==
X-Received: by 2002:a05:6123:4204:10b0:5f0:3fbb:a905 with SMTP id 71dfb90a1353d-5f1ab68a6e5mr1972484e0c.3.1797435674747;
        Wed, 16 Dec 2026 07:41:14 -0800 (PST)
X-Received: by 2002:a05:6123:4204:10b0:5f0:3fbb:a905 with SMTP id 71dfb90a1353d-5f1ab68a6e5mr1972446e0c.3.1797435674210;
        Wed, 16 Dec 2026 07:41:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90823sm90738066b.30.2026.12.16.07.41.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:41:13 -0800 (PST)
Message-ID: <fa72530a-b0af-4a4a-8019-0b574910e312@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:41:11 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: Add X1P64100 dtsi with fused-off
 cores removed
To: Dale Whinham <daleyo@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jtAQobDmWXfskftYpQ06HwjaK9iPKmqC
X-Proofpoint-ORIG-GUID: jtAQobDmWXfskftYpQ06HwjaK9iPKmqC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX8NpyfIrIerYz
 4OxB0e3c6eDWQCnZtzzWiU/hPS3TNX/OOnlivvq8eSw2IEeO4Lx4Ek8wXdmSCOnRCEfCdbHZfGY
 dY+N5kjob5UI/D1D2/ZmLOEK0U6OmN0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXx7zCSsRPQCpI
 odhdtyXKJ+E1FL3Fh6wDkfLFjL+1r66PoA1A/XKwollms+8rUdrSy0+7PCPbwlN824BJ0oytF1M
 lFbpV+4rtNxXBAa16djEeZtmS7KGDp42Wi+FhjmhC31Ul6HJMoC+XL5dFlw9pd5sOYT22ZWTr34
 XVLtPaGj/H16/FTk4aJGf5BImmI8nsvJNNJd1kMWRPPvN5aHNAo1riAv9Ht9WIPL1K+fL0OLdtM
 O57pzI2cFhvR6r7YuMYr6bCHlQh7SjYZNP9EfzodIEJ8lfdtvWNQykqBiFve0Nz9ONwygBFyX1K
 7YkeXpRCF4R6qROWyA23fWBpTKfzdpvKsLTm+/+nYhOGriUt4yOTp5U1Avs2NcqgCpq5T+Dvw31
 50N/pRIkjyigEBkiLmXjHjMxXCMdmeNhdcuMeQJGu0oaMDyUA/8W4GYcTdDq/wNKMVzOKozt3Wa
 jMurJaOUG47ItyynYww==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22b11b cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8 a=RicEkzRr8COnbafLahwA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160062

On 12/6/26 3:28 PM, Dale Whinham wrote:
> X1P64100 is a 10-core binning of hamoa: the last core of clusters 1 and
> 2 (MPIDR 0x10300 and 0x20300) is fused off. The Surface Pro 11 LCD MADT
> marks these two GICC entries as disabled, and booting them via PSCI
> fails:
> 
>   psci: failed to boot CPU7 (-22)
>   psci: failed to boot CPU11 (-22)
> 
> They also show up in the cpufreq policies' related_cpus.
> 
> Add an x1p64100.dtsi on top of hamoa.dtsi that drops cpu7, cpu11, their
> idle power domains and their cpu-map entries, and use it for the
> Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
> can be deleted by reference.
> 
> Signed-off-by: Dale Whinham <daleyo@gmail.com>
> ---
> Changes in v2:
> - Label the cpu-map core nodes in hamoa.dtsi and delete them by
>   reference instead of by path (Konrad)
> - Link to v1: https://patch.msgid.link/20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com
> ---
>  arch/arm64/boot/dts/qcom/hamoa.dtsi                    |  4 ++--
>  arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts |  2 +-
>  arch/arm64/boot/dts/qcom/x1p64100.dtsi                 | 14 ++++++++++++++

I gave it some more thought and I think it would be more obvious
if we just called it hamoa-10core.dtsi

Regarding my comment from v1, it seems like for the 10c variant
it's always the same cores that are removed

Konrad
