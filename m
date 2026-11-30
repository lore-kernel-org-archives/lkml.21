Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045513;
	b=CLli9f0aOO3yboMsKgCe2va1vqMjFkPoeCziRZQVsnVCeTgrWLwe3jBdm8ymV+rl0W8+
	 CUEJuFb+FyOJhsSCadB2HMGPIuvjXRibKe2ICru8rJqfOvVcI7P6lbq9A8UMKWks0XGT9
	 0X8AbHaaQrXknPXSoqS/+C8+RaD6EtBaO7q1sqpBHY2lJc5asNcGrUUimml+HIVMabOSE
	 cWeWBCsCRA16MsSikPeHmQzgxJBW710zoNYYb97K01cUOJuahp0se5NQ/UtUQUeTSpZdK
	 2+EcgBRbXB5LR6wp8/qlkJtHzTOLUL1aZKvLyWn6rZPmrN3dDh9cEXiUM8puMGNIJQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FJYlyfuuhxPWF1mH1t5mKMF43zeCv9J0uqAr2jPX0Bw=;
	b=OA0g90DW1oS19LRdgf8u03m2SOOdcHQNEAyKasIaE+45KPvi+GFxBqrIplryK4YPtpJE
	 oZ8TVP61QjXCnA6Lv8edc4JZXHa4qSsdQ5Lzk0hPbbOpVNSs8Ns+O+rUu38fh3+K+WWQS
	 BcLia+LWbSSC8OZZeKlreDmPSnjZkoV81DhhVNtdLYu+EpIPAfdfeWzNqSXtoJHm7DE5X
	 MX8dlEsuI1R0dZjx244e19rfpF3ICYAy0X0Rcm6dZCwUx9PHxDwMVX2aSdbSGRawtYPkr
	 Gu/T326wOMiJU1q4y1pa9l8MiReY7AgON4JrVtGDr3ead0X0vie0mgyAAO2OetWOShg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KrE2OdG/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enNOvrbE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADBD606A337
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADBD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KrE2OdG/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enNOvrbE
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8VcI1058028
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:31:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FJYlyfuuhxPWF1mH1t5mKMF43zeCv9J0uqAr2jPX0Bw=; b=KrE2OdG/A2uEFSTT
	4UX8yFzvJXDL+nlPG8NUEUc+/A6m86NoSz+vRmnzFnrfF7Bh9XviIVxfTwe72FYA
	TuuVSmRvYf53hi57iIhOB/IX912Gjclzmr279N3P4ySlDFzBMR0I951C4xJ6PYK3
	q1MZuR2cUZxvOtVastRn6e5kO33KNDSooUpFAapKJ+tmdza1I3SMLlAacUZBfX43
	/R6OFow3HKRJEYIM9Z6O3JzWKvCeUbjGl/dYUJoLLpY515X2+Dp2RGY9jvx4BCeT
	lKcSgnLIXid0fQmIs+1dKPhg1nk28WEVRlExlg5YESVKo0STMvapho3dfh51a/D1
	Pcafpw==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhey8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:31:52 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-716edfadfecso255913eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045512; x=1796650312; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJYlyfuuhxPWF1mH1t5mKMF43zeCv9J0uqAr2jPX0Bw=;
        b=enNOvrbESYoN1kaP/DE9pUreWEMMwbb3AyAYHtldPbvK99E4NfInG7q6foJTipvp/x
         IHWS1CSy9vKBVfrs2jg2xCR6a7Qu4SjtWgHGPXOe9YQARxFYG4DFDr/iCZwmbobzw3kP
         pzrSA5VTSqjPjJnnRrFJsKbtI9vC+qf47JbotUHWKAnama8JSAD0zP9tJsP/oi7ZV/9/
         zY+q7ckQTuzxA2QNP8DgJaqBKHdBvfDtGYvOoqYq1KblST41KV/9WSa2eyFQ6AIqbRjl
         pPgGQurs2JVx9R3UsavCAvaOZ86IGr3l7LromVSmy3yNhc+Au+sUMCTST/XbPjRthZcE
         qxQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045512; x=1796650312;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJYlyfuuhxPWF1mH1t5mKMF43zeCv9J0uqAr2jPX0Bw=;
        b=bI3LSztFXyWfe4nTL2fAXXugB6gMixgXea3ND9gBZRuN3FtvT0ne4/SmgXU9iIiTLs
         ixytg0EhfjkO98ANyc155ghB3nzLpqqdAk+rEWzbrwRsQzOtK0YaEMVvSK9KVtgs4zoM
         IlVBtlxKDhKoIfvEppe7uO/QkLZYg1cQl11LOj6m9UDzzz9G1VnoqtLrt/jd/ZEzVSJ+
         o8T1DGAQ458YVdhhJXAyRgXCdLU1DNqA9vblkSqEzttzt7+oIIXgngNzMapsJBkL+n6W
         5dO+8x0fDfYYAH0fCYW0N+f7OEapviA2IJpG4pU7g1LCvH60hrBkmhCgIDGQqdpGupJm
         FKCA==
X-Gm-Message-State: APuU4Z9wRvd1qT1X+uQVfCklKNS+2Nz5Q4ksXApsdo+Oz/ASBLL4cP0X
	Qh2HLPNW4aobShi1JfxT3e9cA7WX6FzwN5OIXLdLYeovylBFg3OiDb63QP2zgiJG0q8BYO3LLDv
	GhFyH4cIA4EGrQrYSJv13wCVcL7rucKE76CQ7uM46xjWFVsJ6qd4liy8AZQByI1jfxzI=
X-Gm-Gg: AZFdTZezQ17BqVabDbkZ/V7FICd17zY0uURRre/7N2uJ+MSy1vNaHNYjrh72mOL5OPO
	h6O7uz217XodDlOAyaHPxcl29uCSNCOUSZkXh+qmlYM5IHHDAPp5pyMAHdtY7qwcqeIIfe2ML0t
	anHOwcaAe461W1MNyEzNIaEgUD60pnq/4XrDto1K5gtGba4mdivNUo01ImTYKq5XfFdF3L2VRMe
	RwHziqGZ7Q7IhKq4P4llqWmaRxjNW5yKzZaw1TfRvFq3NJrgi4N3DyPfVyhkNo5pBu5DronNNKv
	hC/AVgLH3oVZe4pn1/T+1Dheb9GZ1VmP3y42fwzRTRzzPbm7X5WYoS3B5mWipgj3oMex4Nxi0i7
	iMqGNOsdvCktRuhY7ZZckjFhtBXpZJgIx5wCcAe/Cdk7cNxklVabIkieMb7z+ULCh31I9fvs=
X-Received: by 2002:a05:6830:60dc:10b0:862:b556:3713 with SMTP id 46e09a7af769-863152dbf82mr36242852a34.1.1796045511810;
        Mon, 30 Nov 2026 05:31:51 -0800 (PST)
X-Received: by 2002:a05:6830:60dc:10b0:862:b556:3713 with SMTP id 46e09a7af769-863152dbf82mr36242813a34.1.1796045511343;
        Mon, 30 Nov 2026 05:31:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm14039488a12.25.2026.11.30.05.31.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:31:50 -0800 (PST)
Message-ID: <a7b465e7-33a2-4fa2-9c0a-7d1449730136@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:31:48 +0100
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
Subject: Re: [PATCH] mailbox: qcom-apcs-ipc: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>, jassisinghbrar@gmail.com
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261130131510.81257-1-hppiscas@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130131510.81257-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX6a7ckYzPaLpw
 N1mTh2jqMDCRYToHkMC/2TWG69TPjFw78xR/MsjE7lIHy2KlzERkhyVKGNq1+Ec5QUIUmmmaUnP
 X5y4ELV9eg/77gh3nNagd+OHeKxntCFpcPXXiDfsgTtL1zzytXIqknE6PuW0rtt4xYO3wBs5De/
 fqzrbda0r1tdcTPmP7roTeNVz+QbdvRmB+w2NmSKx0+1wlANJrPhb6CxI7FtH65HKbx7nQh8+q6
 mo0LsdTv5oyUXk1hlkabMwXt2yFKOZleb1JpbBJXVanWKXc4JqNnmvZRdxYGqyvEalKnu8RoTwl
 y4v4vo4Quz9XtYeLNoT6QuBRAmCA/I2Zxk3lZymK3u45DDnpusxmdKeJZ131/SqmGGVhX5bJqi5
 Q2QSQKbf8tcw2If4cp+pmrGDrhGegD9kPlBu7w3TWfQuQDLwwKXCODebKjHc4TTRdFB1XK6LeN8
 NwiTbssTiHIqYcARG4Q==
X-Proofpoint-ORIG-GUID: K3jmHQd6DuBpNRk0Iije-YKHPjVo2G1x
X-Proofpoint-GUID: K3jmHQd6DuBpNRk0Iije-YKHPjVo2G1x
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d7ac8 cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=QEXdDO2ut3YA:10
 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX2xnu+Gm9eXZi
 qlYeh9xVOeJxg+FOQjJR4kJpFd1PAk/9gCWFRA80XHzEqI//v4bC9OdKkN4W3ZKyPMSOiK2AH5p
 b4ytWc/gbpqgzRa00n0pRCAkmLy+SJM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300053

On 11/30/26 2:15 PM, Pengpeng Hou wrote:
> qcom-apcs-ipc-mailbox.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but QCOM_APCS_IPC does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: c6a8b171ca8e ("mailbox: qcom: Convert APCS IPC driver to use regmap")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
