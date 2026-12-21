Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849553;
	b=gSM3WX1du2juy9m+zYczSk4NIeGKoG+O2SgI9Hr+sUnNEfL114p+PgAdETnccBCmgvM5
	 xwaiDSjdsSjyoIKxj5SfyCJ27IIcI9fTyIdpK2kFvSpwZOseeADZCTD/QAtsHrFyLzRlD
	 2kADfehNQI/jEp5E6CS5kCbZJ0Ck0LlGOj0LnZzOtmYI3Ws0kXLqa1/qXcetJ8ofHyrXg
	 Zzu61CgzmJCybhBzLwN7je1nZtaD/zDpNzr9IIR0b4fVgeubUmhQdwMRggGYUqwVUY/F9
	 y7os2lACQa8UkGOkDXFGxKMigug7aI0a6VkHz6gR7ULRqRMKw3ZQSyEYGshvLP3LY9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=;
	b=3EMkx+Ch7KIMT3avQhd0pkMIC1UMqpjgYKAwhmcCO+1KydKUB+KKwUTLVfXq6NKSuFMP
	 gvbGhAdgpiRkDNpSBxPdqdxoVCwwJRtwkEBqfQAxoWvjlpyt/3MGAtVwUEuQpVbh1SSHY
	 qZyVE7yn+pU1Rq9iy7fI2yh0C3UJfESsgbubwtXN+ZK7VDGutPKidrZ4wtf4vJIPp50yE
	 MavmZonrnnVaeyciW81/OQwJYotPpbEF4aZGqdlUmYBVXWbVA0XPyqmIzfFkWiZY8ACnp
	 oYlFCVlYp4d7t7hPweLPggDg9czNqWYTkiW2Kt1vq0Iu9NV/5Lj/sspmMX0D3C4Q4Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3L6ou9Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lm89vS9b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32A4606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C32A4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3L6ou9Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lm89vS9b
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nhv72695734
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:39:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=; b=c3L6ou9ZL/y4XCat
	vd6Y4TVrzWy2R+o3QjQVKuLbNRMR/6sIHikukfrCpp9Y7zdPQ4lx6XN0+bAEmzcg
	Y/V9uDBPG0kDqFfo9NNf54c1/z5gr/WPTqVF+Jvcgoje3nVndMKjpqMM9g/G3eFV
	uehngO/fG9Pv9nafcQjQPTBbZb6Mhe4fNFRFYWZSndezzjsnqrfI2xUTJNVwnUIP
	QPGvb5eIp+cgrzG8/sPaK5Dj4PF3PmioXprfvjn1UsLQOGqilqZqjdPIMnkPsUcU
	5pHeGIggGYGbITUvn5bFOnvIMccdba2/j6EPzo9UbioWNRK2nLCB8WY6I+E6qR43
	hW2LNA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jru9n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:39:12 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b3ed724ecso140176885a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797849551; x=1798454351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=;
        b=Lm89vS9bpY41UxCP0/r8R53eJP6XLhNsycY62rMRNbaJVkB9GUk0wjRH2GAz/hhgLO
         LJu7h0fQ84lRaOKA+gEeUQCrdpLMQUSBRNA9wB0kCTBTbVu91Npa1DuHk9TnhmkpbsAO
         2GVRAe//zPnPWMu3enajy84u/+bYucvdVJqf3pJaE/wkevH6dEe8bwXBKaMSJpg8VeVq
         q1+buCBTu9OAaBalWNidSm9dwgnnOXdkVr2kdDzNXAjZJiZw/RoA87xkyuOB5HCL7j0C
         M3aQweWzF2r+47+0xNbvf6KPwQh2jTkAVpQIF1Q8JoW7NmtRH/3z3Kus10LO74RnsysO
         GnCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849551; x=1798454351;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=;
        b=X9RLdFCm02p3eZcJ2tS245v1MMYzd2TE8JPYg4+Q4FjYvBo7DoRzcM2eDivCRArRK9
         apA41zBJt+eAB4RIoP9mnNPoWaliiJi19oKnFSh719aoqUEGYoWM1nufr91bZ4vZE1zw
         HIw24+5E3JMTrANQJgWRyxuhlNbz6AfnwjUVEYc5yRqUJd3PurKxNGWXCDhkwBAZZckv
         YdZxpUqNDZlebUn0Gz6CEPanBcuBR5j/Ln1RIv2wKOxcuEPMD0zMwaw5AHdil7Lb/5NM
         7F4K3Rihots+hLK4E+kxLXPpymJ9c4GRzm/ywWWzEqhZvbmrtI1e5eupEXWzjdn3f54g
         gHWQ==
X-Forwarded-Encrypted: i=1; AL+hErEB66utvmGJOGwthFQecDmWJWAP0f0RQMMH0OhwCwYaKRHJgwPdKdQiiGyYl+bocVraF45bl+McixhQ5KA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoW4mBz78+0CCESffy2Pn78RugyoZ/3q45xYFeureaxnqRSsgw
	lhb/IMwsZAbOQ8f+w5lWnI1RSi7PIWc4G5dUyCsfqescTbkL3x3JFDyZRdzxxq1gTQHeg4symbC
	TEqZwtII+sLjAut1Rppu5QyJM3iqSxL5PgeG8rvv+pUy33O+ipUw9AnCw0pMEKCliUCI=
X-Gm-Gg: AZFdTZdCC1kVOK+kHxpCLKKdkzfvzxnFBDMGapmBzguOmQ3SMGFPrAbSghrwyHIke5R
	MALwoh4QUunThnQ5gg4cuvZWPy1P72THAzW04NUtOVe94zDPWXJoabqnHOP/d2AETddo953P1/8
	J/CTJeWO9UoOcM2/rXEN0UsoYXtke5y48YLSiM1NjmwQToRiagbdhui4kJM6Au7cuG2vf3vTRnH
	vnNdiQnoqkLDfGQO2yX/4G9/JZzoqielteuSjyirfkdp1VcfbHP4uV8ijGBcpuNrD4KS42lCxWo
	MCH+IPw671K4HKkENECVdjnNbX0LvsGQrUdttmVcShXpROGbhAoTE0wMSb5lBidLwPL8NQ4dYIp
	p9B71HKp3pPnkOmt7oc6rZ3JzuEyJvGtdB2EyWFw+Eaet+pHD7F2xWHcuAcxLYtYYbcGDLT+xEk
	rqddsq8w==
X-Received: by 2002:a05:622a:a911:b0:560:7b8d:15cb with SMTP id d75a77b69052e-5607b8d1892mr59737311cf.4.1797849551133;
        Mon, 21 Dec 2026 02:39:11 -0800 (PST)
X-Received: by 2002:a05:622a:a911:b0:560:7b8d:15cb with SMTP id d75a77b69052e-5607b8d1892mr59736951cf.4.1797849550545;
        Mon, 21 Dec 2026 02:39:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm160364266b.47.2026.12.21.02.39.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:39:09 -0800 (PST)
Message-ID: <1290a179-75f2-4269-94d9-f27dc39ce0a3@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:39:06 +0100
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
Subject: Re: [PATCH] drm/msm/a5xx: NULL hlsqregs after crashdumper free
To: Ziheng Wei <zihengw03@163.com>, Rob Clark <robin.clark@oss.qualcomm.com>,
        Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, stable@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261220093427.183398-1-zihengw03@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261220093427.183398-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: k4EDnnavhTJuvQdrC_rntS0D9cX_QWhZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX9FwxOlwuesKi
 v1XziLGUoKFledJKQc2tDGvBO9th/LWPfk8Bx11uD8FeVxRG/jZl3e3Wsr36cRdfw9aceyrzCtK
 cIr17YJyOj6KBl30iGX29TrWch4Mv/8=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b2901d0 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=saiNxoTd3I62sVBXaX0A:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: k4EDnnavhTJuvQdrC_rntS0D9cX_QWhZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX2KSPIokNO62e
 a20eC2q36bFLnyCg4HkoeiczZVto2GPZA2CWu09YZK6E5pesqpZx6Kp3Iw8ncGvlhaRL/KX60pm
 4uoqapAqYi0AKBH+UFmw5hgUJH6ZhEKy+YILjKUSwhq6idohSgRRqudEp5ppczNFLvPMOb/ToYW
 pUlU7c+TnQ+Zjnl9g8RvWDDKfLdhFyXdlY7h1TiSgpizz78GSSL9bUJsfJelCRrJfBm1JgkCiur
 TbLLL12y3n7QOuVYl2ZZ5J0uarT5vvheWGDG6UcXUn2hU6hHq5DKrznhxUNqhp5RsIyIlaphNKZ
 NYTr5WuythEQ47ZdZXCoQGmQ5dFo9SKw4b2GCLxpwu7j5ydIL/bXl/eyRgoUy4GNek5YNHQaZAU
 JgpRsYk8nyCzHtuOQPqdi6DtX1xQ4r6apJAvpIaL5eyZDMashvP6lqKYdkywpBbUFWvR65dd6k4
 0ADxcVBKw4BoG3AKMEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210027

On 12/20/26 10:34 AM, Ziheng Wei wrote:
> a5xx_gpu_state_get_hlsq_regs() allocates a5xx_state->hlsqregs and, if
> a5xx_crashdumper_run() fails, frees the buffer without clearing the
> pointer. a5xx_show() then treats the dangling pointer as valid, and
> a5xx_gpu_state_destroy() frees it again.
> 
> Set hlsqregs to NULL after the error-path kfree().
> 
> Fixes: 50f8d21863b9 ("drm/msm/adreno: Add a5xx specific registers for the GPU state")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
