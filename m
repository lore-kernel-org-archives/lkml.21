Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421847;
	b=hfj/hM/QJMfuNl5sDhoeUfOtZs01jxilsZEJW3WWgVfQYextQdUKzhI8PNkrDtkmuMUW
	 OxNnY+MKfvkGQEmF9flTW0zd4owHYkdDdUTUySkGybVDZIo1BdwJhIcHloPcjYZdgDhVV
	 tavjPgNeluOVpzGCYSIynQKaGGByNMFXZfq1J/xFyoS51xuCMZr1LzESfBUKaCtHnbCpo
	 vO2zPefR47GKWC/69CdxI3pBDf8ytQSnJfNoq4lkGjANtid6qp9H7hAM9QM27ns6/Du0G
	 AqsV2LKiS3Zzw834Vr6LOxeP7jtrYSP/onGhrKlQgwfcDDTkGcjuKFwp4rYB6Zx0B/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5kGBOGJh8Lu+79cshD07WqahBquiv7ZZ5u667sIfkGc=;
	b=G035a4VP5oZVKWFF7YW6FpcV7tfwYbLG4HQzMV3/tMf/gs/dW1hPJ4KazrC5p3TH9FPt
	 xYlh6/eiIeRC0cXPuCY1TZzL4Ye/ycKTg1dl7XDAUdkVEwvyaf18LwUUhWKbYBlhWP8K1
	 MdLm0oartvYadW+lErvOrufxQCDHLffg3GMldjsOPNd8tecKaNC/Lp+NVIbbj6Bp2iJ44
	 9zQSsBeMKGYaFFRp6z107+IuGTGPTd22A4JJXhbLqcayf3h6v/ZxiC/83HAT73OWzJip+
	 lTdCRKcZ01NF8gH41UNV7qU5rGHYcoBzP09ZIO1TAATNo4gaytCaNNTszVKifmGewQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EbSO/Ycp";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IaQVqCpP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A0E606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A0E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EbSO/Ycp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IaQVqCpP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb7ct2935567
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:50:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5kGBOGJh8Lu+79cshD07WqahBquiv7ZZ5u667sIfkGc=; b=EbSO/YcpsdxIEIWv
	kFPz5GKZjVTvucGGv+MG8cg94a4WSc+Y/Ek72+21IW4zwgMt2wxTyExAbETdHZ2S
	msOnoMfs7VuIdUF22XfMhxi0sPCppfWsUxIG1UXiKvg5FHY+PHthAOPvHqWeIpDD
	MnIkVgQ86crVPQND/lbo7Kr3FOgdIt7zWWp0OuKXX0ss0qIfhQHciBKWgX7xbcPq
	JXK02FVN88DNK8BW3Nulw8xHHPg7IF+6AfX7uM4fmd2Fh3WR5suXVTxpL4LZtWma
	lbGV1M/DouogGNkU3FctQ1K0Bj4kS731/TXhPoZe9UGLSKYa35HeDh33ml7jDGaG
	r+AL8g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gq1u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:50:46 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55f5dd405cbso4086741cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421845; x=1798026645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5kGBOGJh8Lu+79cshD07WqahBquiv7ZZ5u667sIfkGc=;
        b=IaQVqCpPgvc7kP/n1LXw1ePHLsVA/iqhmC4hs++klhSrCHQuZJ4KtIxkNhL3Nt471L
         TG3ZKWcqlmTqwHnSKiHI6aWbxOpUzFBJn3WqNkI3EhYdQmvjzj7eOkE8e0OusLr/4C/1
         29ej6mywCXAC2L0GYPFAHGSbrYI4XBTBTAltXQ1XZYWrKE7vh0TVtIBJls/eNXV9gggx
         AUAvgjHfxZvc8fg3FBm33CqGn/2no86hdx7k4feaB0bXkim5VyLgCakYmTwdNk9Q98Qe
         h3ScT578py/pEnT+tzVLcvLO08U7Z3SUHVA+mhYzNcxCeJvpt8HhLBXNoAk0zJZ19ufj
         wPVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421845; x=1798026645;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kGBOGJh8Lu+79cshD07WqahBquiv7ZZ5u667sIfkGc=;
        b=FzkWPt5m6ZcFLSGvVFeh5S37j+aXDvz0tfSxA3KqUQAT4ODOaMlLthMru9pbjLX7+d
         QDRoxXlGCclkawuKr87aeEaCr8INQPPks6G+qxJoHaQgRRzD0M6vwDBZHn2n/F7NoBYC
         cLvS5yzDVt/hoa8s4tkRdWgOgJqK42qAkkieuffj0H1D2FbRnxy7GWnIXHgg1ydGAVWb
         cf3qfo1OsAwtsKeniWOLoL5CkXr8P4mTsLlYzRt/+7vB56GHCWa/RsbMSF/sFU6Mo+2Z
         QMDvqzVToyvB6zFUi6qCMaA4k8IxYFgRXVzToV5Y6+gK66IRkpeTR/fc1yXMTyYPxsbc
         3i/g==
X-Forwarded-Encrypted: i=1; AL+hErHJSCTv/BnodZONfX5jMzgpirqvgaz5i3N+y74z1ZR6IMN1L22g8SPojvkKOt7leeOnATG+LFJpira8lUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGVqntPgUIqj+OyWkxwT4nfHNcYpuGC6IbcnQjVZNB/jzR1NZp
	wN8dngKqTQ/s1h4lhLtvMdyKeu8uJWigNfiD0R6ZFUCMzlTg2IKA0dw4z0vfPNGYbStG20nIX71
	pzNmyNKBROrjGTthzDAuOaBWFp99aPayzZ5h8d5lRzaTqYAkeNMHr2nzZiv39HY+3cCk=
X-Gm-Gg: AZFdTZdkguL5Cym71D+eWTywhW++ehY4D+vWZmPGyjrH9RWR6aif2XUoguM5so+Ol2w
	5MLED3lGrCZlQ0IUkxk0VKUCPnNxiccu9Cr9CaZxKzalDC/CihePfAzR9F3FvZYUCgCwe61NAWe
	839GEQdh7UumyOaReobSxcxmmftDTVekAr5cMx9mxaRnsowUSVp+ZIOad8UFxdNYb4pGD5c1aUQ
	V61A4AhUa1MY3g/bUu0uRxuEka+M3R3gfY7AFUne/HPpLObdE/GrSSzQOAgUDV9X5yg1MQ5ewHk
	J0HEtxniCayuQPFJIwYslux+aJ0cF6BXkjVrISZxi0GhPsx5JBk03XbGjitigomRYJEJ+bIKni0
	1+hQPrYvPWRpis2tdsV4DuADbMY9bn/gs5H/FBBS+C3lyAKWIRRVCeCZ7TZHrn42IWXkhOmRvH/
	ldeZuQpg==
X-Received: by 2002:a05:622a:e342:20b0:55e:d23e:834f with SMTP id d75a77b69052e-5603dd00175mr40965011cf.4.1797421845455;
        Wed, 16 Dec 2026 03:50:45 -0800 (PST)
X-Received: by 2002:a05:622a:e342:20b0:55e:d23e:834f with SMTP id d75a77b69052e-5603dd00175mr40964651cf.4.1797421844850;
        Wed, 16 Dec 2026 03:50:44 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf159sm69439366b.59.2026.12.16.03.50.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:50:44 -0800 (PST)
Message-ID: <973f5dd0-e301-4a30-88bd-d5d899d8d90d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:50:42 +0100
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
Subject: Re: [PATCH v2 6/7] arm64: dts: qcom: ideacentre-mini: Set the VA
 macro DMIC sample rate
To: jens.glathe@oldschoolsolutions.biz,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-6-83980f537640@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-6-83980f537640@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b227b16 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gxl3bz0cAAAA:8 a=EUspDBNiAAAA:8 a=sdqFdvtblmxrANMWvGgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-GUID: Yul8wMrKLT0qiBXqzfUdj5RLwMbBqCVN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX0ow3ju5bykgA
 a6Iusk+5j6TBuDY299ajVfQSkPFETq6KbhjNNltKBty1k/iMjvPxdDPpJX0x/ufhsWEhF0PFYFy
 FmceTEqOXNqadprTH68oRoBw+4SJ7FA=
X-Proofpoint-ORIG-GUID: Yul8wMrKLT0qiBXqzfUdj5RLwMbBqCVN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXx/qJvIcw40o1
 v0dvWrAhpB4N0zpNkbLuCtb03j6FI0aH4z6vuNsNAkFSPeyPiSJrVskSpm48dSFzap/j4hityyu
 yzELAE7vs+sFYY0JP7cEeJHk5z4UgDoCeQ4b1+zTtigTsQf8d0SHhPEX8UERurvzlI3iTLuWtJ+
 1uAIjn1Ht7UgImwNirosTtypVtiHPnJMUvlfgvvGE+VzIRG+SKXamgBhoGZJKOFh/0Ncm4khBtg
 BoQURwvFxyQYKVpRmARSZKyFPcUQqJZ9wSCpC+vx6t05YUiLpyp2al9GBg3zujkqRXwNHoYOAzn
 /b4ceFGiepU6t0ul5rpLAidFMpWQmDKmmMU/KDiTU/PfdJkd7jekIcU/+RM2XjbZYNEvXhirUKK
 x5cVuw70w/OKaKa7vbcQDj8P4fg6FX2yLKQ1BGzgdDQY/fEvfGzYXcj/dazcWRDzZExx1tt8oPN
 lmvOKfEycPi8rCHOTcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160047

On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> Set qcom,dmic-sample-rate on the LPASS VA macro. This chassis has no
> onboard DMICs, but the macro still provides the fsgen clock to tx_macro
> and rx_macro.
> 
> Tested on an IdeaCentre Mini 01Q8X10, Purwa (X1-26-100).
> 
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
