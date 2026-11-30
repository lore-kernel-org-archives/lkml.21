Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032279;
	b=HcmQmSqt3Cz7gqp5uObqZXuPfx5JhSUiA1v4ppZHmtxs7CT+UpbVdz1P0y5p4BqGTR/V
	 6ipczSie+dbjVXRTuxvfLXWayxwtakA0W15VV9U8b35wFwK1wchWA+Y+HN0Irp/oc7TFJ
	 uIoSUnQ9ZzBofw2KC2jSFEVopKsPO70KLhZN7Yu9e+zQjTn2sC8j/LyyRDR0jqYzIYwFN
	 WmJx5+IdyRCsBUZzpcql9DlAFPQ9qnCBtYyOGiV7hQLlNWo36tQIo8lKBMKoqFdjqPRcA
	 hP8DerOfMlC0yaGDSfDouaF3RNWDjP4/oBNHWOG6/DQfuIBX4WFYCp1biFJHux+I2pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=;
	b=SAwkfsssdXYOORZdBRVcm6HDm1sx2DJYJ9rlNNzvqybRT7c2ISeBzP9XMEiUASjhgSAV
	 1F7ZrASc6YATUaVGvQlG/YQ41M6rAM9ZbcwJLw+ywe0q48iFBthanUwUHG4zq6hzvwm2s
	 BnIedNDLx5u5RTide6LxQcPwNvrYvQ8F9pOiVoJ2+aNJ75DEltpPdtovL5cp9l4o2ZlbX
	 j3GMMzWEmp8LKlANEycRqnvF8RYLtRb94Cj1DlCYHq8QsKcqANQYATYSAWm+R17MJZWs/
	 6UWzQJDYmPLSM3PTzbGpL3B9eY4ye96zpi3ldkRTiOk5EMY1w6qZPTo/sInAanGL7vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYVpoAiC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dx1MEVMw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A252606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A252606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYVpoAiC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dx1MEVMw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XfIE3935069
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=; b=BYVpoAiCxnutMyHg
	WF/epduMvikTPWpzxS+oj1Lda9bulYrGoeNMtX7WRombIrdSsYAaRhCWjQNaSj0T
	NepVGmAqNlCNE5V4OdDQdH3gOaSgwd6xy4EpHfi/5cXqD0FpwN5gyMhy5jNqcKL5
	BOp1qK33XNkAKKdhlSNbu02J1xDmw6sAqslEfp4+NWSUOm9u3RrNqEg9tq7vJrE8
	cvnrVnI/ykLX1SOgihtq8F3GO76/u3f273MM0V9VmiaQ/jE5QeAPfb6ytG8wnef+
	SXdBisBTnvLqr1W80J8su8L9q4lXDLkqyHOBu/gApQ6VenOtALeqwCAqLtp+Plor
	qv6efg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj6e1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:18 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53630cded29so32400171cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032277; x=1796637077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=;
        b=Dx1MEVMwkCeV9crrJXvCrRzaxL95/nPWw/vQ0IyQkD5CDzFA2nEgpjSuXyO7dulfET
         AJXLekl3p3MHOJcmpIdj4FYV/dxHyupE17vZ3iK9i4Ju8vjaSGClK+1bmGWpgeMKSNrv
         1pG1reA0E76lDTmtGx9T4FH5/dXFPRBNK56XBd5gAhnQYJRYLDt7k7ZUFbTUv6f9N058
         +N1KWQCZWKHyNCg+6YlG2kQSOrvc70pW4PFk+yKrlGI2TBTj6SjesmxPPIeRIxW3Q8RP
         QUCxrMDjFv/sUra1vhqf0wd1XGPUe6JVhhXP1et6ryiNJzyJ8BPeOW+6BFnLaynpblVQ
         22Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032277; x=1796637077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=;
        b=SPfOtuSPZkbkezLgqNn0/N+NG3RLv2R/XpN2uA81VC+tGk692rUINmvou6p6UH0v89
         ffXLsGVC6Kccg8M71Gba71d5pmgAFNzLa2l+1rTjRkKAu+dX4fPqDh6Ktg3SOJIysm8W
         m8Kn4ZPdbqy88QvS0SDhOkhFkQ7kEiCzv/w/DZxItoUAqM5F3WN5dv0XvpmCJbDsdTIP
         OXMNrv65bo37AL9NYEOTt+gnXzHDcx9ooWaQJpvHKGcrl7gNZhV89nHMETQlYdTR1+G0
         coh5h4CJYOAvzRwAwqjQPUu6GBcDFCJr1/GlQ7fKK2TTFLri+RxviQpZxfjaMNpgT2VO
         95Yg==
X-Forwarded-Encrypted: i=1; AL+hErHJE+7q1brL6nwptpxmUyelXUNRSCOuqhBFFp89MZrckDlF978MbjBII29JSi+X61SOv/ospNiPMTPnXEk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ozZume++tKCGCrUdlD95utSNpK4DmBwnOO1rp2GHmTDZG4NCg
	1woJcC6l2fP2Yxoxm/t8ihuLnrH7iH0WZ4Sgf0a7luF0VIQ7cz8PrdAqAp3YX1hDhCrCZiN+vyj
	KKxqw9PRBcpY1DtSaep7Czn+/YxTSKSaUAMb/KPZJvO5uL3wTRa7JyHachSJAkMD5hoc=
X-Gm-Gg: AZFdTZf2gppm9dI/bFj5K9qfxNyCex5YTWR6IM7POocs18Jn495OjL3Ed0DvcSQ0YZZ
	YCG0uJR55EEAS/U0nuY9sU2OieRHu5oNTQtqmlVqQRC9NLYbiIjWD2ieZnwrzB3h9yzIVoG77be
	eJnV570DshU35eJd/li8F1zqaYoBOakTS3CLQb9fgeuNxZ+mIkHTQATFrY+PFTQ8MWBmpXkSLjd
	JmiNTN9rscMUmrTGXz8m94MkEM+n/G/mnOEpm5LnsoK8dFlVZusW/B+5WGhPdLZkpynX/Jz3sqp
	4UWe3ecBLBTrWOo8cmXk/G4JQoBV+BUicro0M3nIRec/5B6XqXbbo+Ydy7aN2p0rrsMN3nA5Kag
	WRodNbqvb0SqMmmUw3sepFzE6X6uXgZofPRK4vsH60TFK6Z0M3r0akF8abohxjBBbTuhc9+I=
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr5806122085a.6.1796032277569;
        Mon, 30 Nov 2026 01:51:17 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr5806120185a.6.1796032277135;
        Mon, 30 Nov 2026 01:51:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:16 -0800 (PST)
Message-ID: <45df397d-bf52-4c2f-b3ef-74751eeb7c96@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:14 +0100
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
Subject: Re: [PATCH RESEND v4 15/20] arm64: dts: qcom: hamoa: Add GEM_NOC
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
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-15-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-15-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX25t2LC/hiCqq
 AqjR7lXad/hESmNMp6uNqoT+mP5RYSd0b7TBValp6MVz6F3mR4lzM1A8EUPXPBQ7GJdQAaKZmtn
 P1R2G2NOCMOOIyoC3iKWwJyAb2c2YB0HbG2Q8nk332uW+l22C2hekIRPLaQHiEOJye3dEbjxmMP
 u3UUS0CnSeDlrBMhItSbd/ze12eTJUWhKA1FliqGuOjZt2eAdnz5/PZmphBu7jVi20bJGH9VvmA
 bQHYAZf3ZESYFUP43cvuLPrqRUZVtgrlyXXncPdZe1SRSTMEy5laBdm2cSOt+sy1FTGLfiI8i3c
 tQTDb6ptqr6fenjyR3nYlf5zo/m1/h4mTkL6uRMkJG0tsFocsrAwowfnnGdODJxVqMyL25oPefB
 7GP109zs3eJBHkPtWMq/kzTXo4lwMNaHpJLUE7tOmw7day26SNVd6pp+ISQcjiwN0w4s8RkhtK9
 1D5SQerxviMOPglk3MQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXwZBVhkrYymiP
 OD/dmSUjojREFNz1JvGu2BcUSNXCzIxGQ4sKxgr3yGUPsevJWC/qySxq/W8wDYY7NJpNCJiPfhY
 QQjb7+5FG0ejAJ/Kui6oaaXySZy4n+M=
X-Proofpoint-ORIG-GUID: UXtq0Ra0LeuG1CoqySj9yv4DfKo6th-_
X-Proofpoint-GUID: UXtq0Ra0LeuG1CoqySj9yv4DfKo6th-_
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d4716 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=AOp_SCdKuZT4TQ9wWcUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On X1E80100 the Adreno SMMU GPU TCU is a separate hardware block with a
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
