Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486144;
	b=MEEBHaMC7HKV0bg7IEoP+NV+bEnCj4kGJK/3VWMekvOUZ4d1etBsZy8u0JsVoj/N7j3V
	 mIt14L3ZQWuUg2EnPyL82DafTpPeJV8mGyjO9RQwWIvmxVXQb698ECqVy9OdmZrQVG+yC
	 /0u+tMPu/VU7kq3GPyzLiUoJEVbRARjVsioHRrYyv9fCkKPnUrIIyvrh27Xon2UKsX1Zy
	 6vb+rWFYiUUUFc8XQMaYKweEI8tNTGhX9MOsLXdY4+fjAnSe5R/EfhifKfbgqCDD8N3wc
	 VoCq0tDrkJ2bX0E+Xq0PN/3OXr2PUP8I5h3re94FxHCyTqQr9Sqtp8mp9wt6VmM49tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Wc7DWqiDK8K8kK7FuxuBtw723auDGe8KsAEyv5/ft9w=;
	b=mpS9jcBLzdNCxPp0zWd2/AWElBQr6DliXp2X3nVOR4HICtvc0Nrdk239DEXog2G3C9Ia
	 hnsPafIjJ2fp9eBofwYcUrU4D7anT+OTaXO2nQ9dZzKE0y/lIEgOmGnJRNfMIIRe1Ij+X
	 iCapI5aI/AK1ydumnQN0b17iyzS2f2QQ1IcLaCXBi66508NiFOPbinRrXsf9K9Oi+3R42
	 QJ5XuoFu1gr3ZR9Wi8s7xxRLHzG45cYdkEel71yXA5nMQU9tTCGCIarUFy32d19wd3iDf
	 fhSJo3KIv4TD0gc1jT83+u9KelARrecpjGdAuSjHvOKRSguLIg9VjpbDLW0QTx9fc0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pAJdJ+mx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QYR0G+IN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8931C606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8931C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pAJdJ+mx;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QYR0G+IN
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b21H263928
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:42:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Wc7DWqiDK8K8kK7FuxuBtw723auDGe8KsAEyv5/ft9w=; b=pAJdJ+mxdApB57/w
	KrhiDBZ+0RoF/J0RmkxHSkZzB5zBukq1e6wJdXJTkadE0IOb2Ld3wXZRz5PgtWny
	B3ECreuY67ON9ygzfLZFMvIEhjkth5tmdwiZr+aOVMUNTQyd+StCy/AoS4YrvM8T
	VpqKor1fLtqJeb7NQ59Lbhi9Ts3IHqRKw9nz3x+za9o/b3WGPAoiH/OX/M1855Xa
	qC8VYLgBM3eGx0RuS+MG8y14HQY/ZzaJyaFc/RfL+PbGEyqo/bWe+glvA5ZpyiA7
	UNPaOYw0Iom+vSZtoeK6t8tH72mb3y5CqBrjtKRsN7ptdLA4sIRiH5zucMg/4AZD
	NwZAWA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cuf87-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:42:22 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so306950b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797486142; x=1798090942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wc7DWqiDK8K8kK7FuxuBtw723auDGe8KsAEyv5/ft9w=;
        b=QYR0G+INfxZrM4YT8384l/NaWtnaWnyc6NjZrIM4Elid4POx5l1D26ilcrgn7JvgOP
         MW9GV2z2JHMCVAQRM50+uUNQZG2rzZRTDJwvR1Flo7JXHEFQZwIfo3NgKFXVD0zzzhf0
         fz2O7odLMx46as5Ubgwi1riQWVxGzDkGsxprk+4TM9nvuaMD5Ezy4I19b3wqluuY68Qd
         xdip+sELHG2GGczOCcFfqXzXwADh8yIqOXDIY8iZEsaGVY3eh99pKWk1HV+udvHfGArH
         7CuWc72/bx3RwTVqjnlTlW49Q13x8ycZm3TTXCpaHeyVV/CyXTqg4d9DLBSmz5Id5Vus
         wnkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486142; x=1798090942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wc7DWqiDK8K8kK7FuxuBtw723auDGe8KsAEyv5/ft9w=;
        b=egFqEClyi304WYEDQYAAL737M4lLceoPensUeI3tZ8cfAa7kwDlojVRQM/XKb3CuGv
         G1Ha77MSVb13dzTluFbI6En7GFrcjsR2EctYzzbkDWYi83XvjCSWhTufBi3mSXMTO4/U
         9LhsYK97dOk6tXeSZaTFrJd5fX0V2A1ToPXFhKM9ncBjVXwZ6WA7iFHabFOZ3RRW8vaZ
         MRpL3+xlGDoEvQ0G+MTwz/Wx12k3/gGrb91nBUcW4BV3UPT/cdes/NtItCswRxUzvyKW
         sTuC8P18XO2gJPK0FwjK2hi97coT7PRCfWwbGn1/4sINASDXArTzO2DVnqHC/671Th9U
         w3aw==
X-Gm-Message-State: AB4q+uH2S3hfhW8GP6rjmXuCwnb4V0bwQC5lFDIQ1jX1O4PxwDnPyKw2
	b2RvJbB8vqa2brUIJ1sOdeZFK9z4R/+022L7+bJ8XraDBWhmGKPBHlC2RWujCeUTlbX5cOHp5oO
	d08herScw1895rqXGXOipZ5R5zHEs/J0gO9sNJv1l+O/dhZkv8BDn7tM23wEOdc+RXjrMuSL90Y
	Q=
X-Gm-Gg: AZFdTZdf6bM6n2FPivoOMuH6ddKOLYFGHm3c8U6d79TVuH70duBDTpmMblC5c9slidc
	qHfiFagkF7AKpyPQnPWuGzN9AocaPXNRYfvK7EtDakDkEEsIQqgjvLP725xwShQCW83pkrmWv/K
	s7QnfdKOixoTAopJkJBZL/emQGkTRVQfNd8a4/6M+I2S+9AwwDpeXgakMU0HX8Zkyh6wIiUuBSg
	sqhO9s+KKFYl6yHGw9rCDY+mV5XqK6aIQBDDWp4alL86lw/nEOUsQD3bVeom1U5glDauYTcZoQR
	jVqmZ/FBgVmz6QXju7AC3ihK2A0Hf2z0DbrcRYMASZhn3aD/dnPTy8I/tcba3daeshGcsyLk9NL
	0i7J8eAliQTqMbQGQgwBrLYXa/7Oz9qBcp2+je3AMKCXaH/zdaYnVUSMtRNDGNfUGlNmo/8QqCo
	sl3icxKO0Thve7
X-Received: by 2002:a05:6a00:3319:b0:8dc:e196:d122 with SMTP id d2e1a72fcca58-8f210ee618cmr514091b3a.26.1797486142076;
        Wed, 16 Dec 2026 21:42:22 -0800 (PST)
X-Received: by 2002:a05:6a00:3319:b0:8dc:e196:d122 with SMTP id d2e1a72fcca58-8f210ee618cmr514077b3a.26.1797486141532;
        Wed, 16 Dec 2026 21:42:21 -0800 (PST)
Received: from [10.92.182.55] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm7112503b3a.10.2026.12.16.21.42.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 21:42:21 -0800 (PST)
Message-ID: <2d1b7940-a756-4c5a-b654-a937b6eb24f2@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:12:17 +0530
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
Subject: Re: [PATCH RFC 1/2] firmware: qcom: Introduce qcom_secure_log
 interface to display QTEE logs
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
 <20261202-qcom_secure_log_rfc-v1-1-9eaf98f14605@oss.qualcomm.com>
 <f961a479-0ea9-4224-b76f-32e3b5950457@oss.qualcomm.com>
 <b6e70073-4124-4da8-b85d-a08e136916ff@oss.qualcomm.com>
 <2d353c3a-b656-49e0-b3ac-85c1ed7a515a@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <2d353c3a-b656-49e0-b3ac-85c1ed7a515a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b23763e cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bTDzsV0E7ByXg4lXFzkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMiBTYWx0ZWRfX2OIwvpJc8aHL
 a5MVVQYvie8xvFBNEKLsMyB+yTkeAsCC7kQUGIR+nFCODrwrRhx6S9dlSIRkS37P/hiZh5lfQff
 ApChAeiCq76RD4PSS9AZn87G0nB0iEA=
X-Proofpoint-ORIG-GUID: hgh72YxWYT6tsno2CMag26rVgpZ07ILK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMiBTYWx0ZWRfX13ET+rtmJkNx
 h7jllvqxWMf2RoAdIbq6gKcsszrxLz4zYU89lI/f202F7fBAsYokOeOTqdROPdQwLsMHyDPXRAS
 ocAvmlZUMHArmSYXZ4yYKABOlBxcYwNgAYwr342RJ/2MtfTNSjE0cT/4XaC2l+Do+9ny95jvv4Z
 FOBmSFtK2s8NXFIUdc9ovfbRGJ57TPOp3nTqKqv/IGx5ZYTI819Z5jJ+4Pl6+APQvQfogO49VQu
 2/r6pU2jnjIU57NgSrmy92DqegFbQL9m2Nr+upE2qN0wg8uxm4i0qhA+aDaR5p7op3QRKq6f3ff
 mZDCjFh4suNHDVA9OkkJ2jMQdAUs8sAqHCXlVTaRl7ptc/cn1f1yuAnp6yUxdrlKuylB1f0V4yw
 sd89SmoOTRleuk81MSVC9niu050rRA==
X-Proofpoint-GUID: hgh72YxWYT6tsno2CMag26rVgpZ07ILK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 phishscore=0 bulkscore=0
 suspectscore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170022

> I read through the cover letter, and my understanding is that there are
> a number of ways where we acquire a ringbuffer that TZ wrote into:
> 
>  ┌────────────────────────────── header ──────────────────────────────┐
>  │ ...                    +28: ring_off = R    +32: ring_len = L      │
>  ├────────────────────────────────────────────────────────────────────┤
>  │ R-8  │  R-4  │ producer position                                   │
>  │ wrap │offset │                                                     │
>  ├────────────────────────────────────────────────────────────────────┤
>  │ R ───────────────── ring data, L bytes ─────────────────────────▶  │
>  └────────────────────────────────────────────────────────────────────┘
> 
> meaning we only have to parse 2 trivial structs and should have
> plaintext at the given address.. I don't see a need for a userspace
> tool here, it only adds unnecessary friction.

Actually, apart from 32bit producer layout we have 16bit producer layout
too for older TZ versions.
Something like below:
┌────────────────────────── header ──────────────────────────┐
│ ...            +28: ring_off = R    +32: ring_len = L      │
├─────────────────────────────────────────────────────────── ┤
│ R-4                    │ R-2                               │
│ wrap counter (u16)     │ producer offset (u16)             │
├─────────────────────────────────────────────────────────── ┤
│ R ─────────────── ring data, L bytes ────────────────────▶│
└─────────────────────────────────────────────────────────── ┘

But yeah, ring data size is always fixed per target.
One more thing, TZ diag data is actually numeric format to accomodate
more data in small 12K buffer(example) rather than having plain text
format(which occupies more space).

[0488a7e64][3](50001d ffffffff)
[0488a80f2][3](4009c5 ffffffff)
[0488a8368][3](40015f 171 1)
[0488a85ac][3](400128 1 1 10000 55d175c20 1001)
[0488a894c][3](400033 2000)
[0488a8b78]3 (500007)
[0488a8d4a][3](50001d ffffffff)
[06f29f3c8][3](1a0000c 5)
[06f29f5f5][3](4001df ffffffff)
[0760d3422][3](400033 2000)
[0760d364f]3 (500002)
[0760d381b][3](4001e1 ffffffff)

And after parsing with print_tz_log.py(and dictionary file as input,
both are present in TZ builds), get below(just for reference may not
match 100% for above log):

[06f29f3c8 / 97.136477][3](TZBSP_CEML_KDF_WRAP_ERR  UCLIB Error Code
(CeML KDF wrap Module) = 5)
[06f29f5f5 / 97.136506][3](TZBSP_MINK_PROVISION_KEY_FAILED
tzos_rpmb_provision_key(): RPMB key provisioning failed (ffffffff))
[0760d3422 / 103.155041][3](TZBSP_MINK_LIST_UNAVAILABLE
qsee_get_and_lock_listener(): listener id 2000 dne or is not idle)
[0760d364f / 103.155070][3](TZBSP_COUNTER_LIST_LOCK_FAILEDcounter:
Failure obtaining listener)
[0760d381b / 103.155094][3](TZBSP_MINK_CHECK_PROV_STATUS_FAILED
tzos_rpmb_check_prov_status(): Provisoning status check failed (ffffffff))

It doesn't create much difference on type of data being dumped as it's
\n delimeter separated after all.

> 
> Linux already supports a number of such log buffers (and unfortunately
> Qualcomm is great at inventing new ones every week!), see e.g.
> 
> drivers/soc/qcom/
> 	pmic_pdcharger_ulog.c (closest conceptually)

I went over this driver implementation and noticed how trace events can
be used.

I see one major point here is it's going to make driver quite bulky with
tz logs(16 and 32bit producer) and qsee logs implementation.
In future, we plan to introduce qsee logs over qcomtee(given precendence
with current approach applicable too) and then over FFA once FFA is
supported over qcomtee.
I mean we can go ahead with kernel but it won't be a thin layer.
-- 
Regards
Kuldeep

