Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828960;
	b=TdA/uUk6GhmbUXP+XCl7uo2LtLna7nYi5J4Cy6MvmOjkemrUd7qwfG/bKTBbPQ9s218r
	 5RYQ89+mVmIKJlpCnKF6uV6D96Ue1n7V3XmnctgTqS5f/JLU0jQrdGv2o1DPo204qpU21
	 bXPSXDL8TqO5DBixnUnF9guvTJc4DAvF8+oknM2OQUGgcbN4jr33nTumvuvbsvzKG5fkz
	 Sf1+ZVOVMCX05ceoenIIlZAoLcGi3G5F0As5tbZgdVHjdIJI97TNjDXnh6WIGHItC62X1
	 J1T2r42F/oPhMGktum+ga2sDxOUJM0DajRDLrM1eHAfAithq/b/I6kZIWfq1gTyNIeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b7+iv9vR1MNUo0z1CUcegXu4ilsZvGEsoFZeVE0/6I0=;
	b=fZDXJFMtKOL5fBO36nCazGhP6hRRNJ4KjskWlWhLc+t70z2ofckAteo3u2BdeImCiQju
	 EzFiys3RFQKSQPfnbDss9GavWMPdtIsglWoH5Tmq3YvRhAInKgj0HCrMWkarCwBGUZC3u
	 L2t4R0knnEoVQ39jobLg4+5HhgqsI5B4Oy0IgT2dYfG5VCvQ87sOROP7MhUedHSbDtm9D
	 MB+S6rrk3fyMR0mItI+gzRzuVlB9ovza6onjM/LYKPlqwrI9JKCbmcPAblvZNuawE6/jv
	 9y03dN87YCqn/bH8x4Ehs4AUdNDEGaVgFUL91/X3nANj2lE48PpMJGjDjuvqufPxbJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C5i8LTqW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U4xKKTDE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2080A606A6BC
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2080A606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C5i8LTqW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U4xKKTDE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhFZ1062889
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 15:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b7+iv9vR1MNUo0z1CUcegXu4ilsZvGEsoFZeVE0/6I0=; b=C5i8LTqWRwWbrSrI
	3Jtkbqw74iF+cGXrCNt+ht9lhWT/mchegMWcf2lhd2g7dajAcOvrtxSgrE/eQQ/P
	B9gEqn0DlcTcrL2ghrVbVHYaeVA0HQw/V86lqxeu7dC6Ps8LplelzsaE7h3E125W
	POQNaGVKY6g0+Bkza6MXWT5OdyKXMVpmgygLX6xlJ+AM0amqOkmNUCKAxZbqu822
	fEoQz/Yb0B/9zWFBFUJEozqqkz4efvPiK6swR/iEvoToWqEMU4haAgk9j4e58VCW
	aUb/IJuU3XUEIWP07IoSqumPuJNJY4sWXK3cigtCL9BJrano7pgxjGuWx1qVG2LC
	VpA10w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqs21v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:09:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f1f2ecfso27545385a.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828958; x=1797433758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b7+iv9vR1MNUo0z1CUcegXu4ilsZvGEsoFZeVE0/6I0=;
        b=U4xKKTDELgp90Ok79q+OW8q7BTMgvMFaUYN/AlhEF9raJswygtTnp1od2B2Xqlxefo
         azpT33vZmPj0mrOe1t5V/MAZwDX/oOq1wmVxbLa+bPOfIppKCvNEYrbU02czOpS6CFx1
         /LKEXEHXumOiOD5mteyTxEKVuWYxKkn2IyVo/1lD8PUl6+3madjb+y20qomj1dxZRF9E
         maOQDey8AbopofAzR6wlNhPYm7LR9mRJZ44TWStDkQom2XtDlKqiKfRY/6bpEo5+rq4w
         Nqe9/Wr5SfwakO6yiZUXa4gH3CMNkwx3CKGZ0QtihsEfzdNOjn5S2J2IdiimgWGZd9m6
         NNVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828958; x=1797433758;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b7+iv9vR1MNUo0z1CUcegXu4ilsZvGEsoFZeVE0/6I0=;
        b=hc95xyF9FDWXK8bTnx45LXlESVlWby/NtH1lgNbEV4gKp9LMkWdaLAnvWtGMSj7AcI
         wdMh/HIlPe1pPSVSqsNuJRWZmcp16IJPk7DImiM9M+zlOeg5a33SCQW6nPVpO/D26/y7
         TnYqKx9RSIqNHOZPVz/NQVLu9Y2jw9MMIAi5E3z5t5G1fZKDPsIN0+JuOpnN2uYaHQRW
         tmlzMwDw50A+kDwJ9QWGVtpMbCdWNrWkAUad9LGfhBt+qLpqayIQB/QPUKv0kiSjNYzO
         rpmDi2MkJSJWpxdr+xsnjpQP6DAotWYX7wGfcltRN6YgoQ+w+iuEJ7ZFGuf9i1XMBcPv
         guBA==
X-Forwarded-Encrypted: i=1; AL+hErHmDztWTCuoVhGa+j6DLhlBs/GiYPI6z/Aq+5y75pARhFh42m9M5epv/9mx4cv3I/dn48VQn29Bt6j9dOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjUvNsR/3S+g5FbQ0oUuKMDddjo7l1DP8L1/HjBZEYGaDlOPJZ
	av/Tfp0wcmQahI5QzSgWwD2DoZcOGFFoMu+xOA6pQ34ItCLHc83gO6CF8JilfhIiuN3ABgP8c+T
	ge4lqA5sa7GU0hu7UnFuwNYuZF4Rl/ttNlWUKMcA4hMZemlmhlOVv/PcLVIVKuCCqOnioz8jbp2
	c=
X-Gm-Gg: AZFdTZdUeIYIfQ2kwx8WlwS9kImCbSJXDrNpZ2Yow31vdhk+Wluhvt3inHhOxM3qhOS
	67qd0dliDnXBWGcEkUsXn56PLlFPggJW4uaNk8oas8gA/yQzH5diCmgjPoMNjf6DfwcDo7OZlxV
	gJLC09Zw2De8F8BVJBTEUVg+th5QAq7gizENMNcERfGsPFfVdlJjx2LxWK/XLnZQ84YqW1dWx7U
	9phzfOfwmKJwNk2R1N3/sYiRIIrsX+TyI89foAoTmfT8owsKnI4KyxIn6WoetSAyzf0wO8zt8Mu
	+ck6PNJgix1vjZrm9hbAj7gG+y0MJqwvOEKAvu8mVE2RMZQnZUpGWCDJYwy3og0kJPYmWVCTUzS
	TRMgk38KCph1ApMIt+K0GekZXdQTcKNXJYVfK7GObn5CaV75zRf8YE2sMmtRmKVfYro56CA==
X-Received: by 2002:a05:6214:1248:b0:921:e1b1:77cb with SMTP id 6a1803df08f44-923c9ebdc93mr31576866d6.0.1796828958195;
        Wed, 09 Dec 2026 07:09:18 -0800 (PST)
X-Received: by 2002:a05:6122:35ca:b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f05668378cmr818988e0c.4.1796828459855;
        Wed, 09 Dec 2026 07:00:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c10ad5sm86962066b.51.2026.12.09.07.00.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:00:59 -0800 (PST)
Message-ID: <6af1fb8f-af45-49d9-b136-4e4d76fcc9d9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:00:56 +0100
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
Subject: Re: [PATCH v8 1/8] i2c: qcom-cci: Free the interrupt before disabling
 the clocks on probe error
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
 <20261209-cci-imp-v8-1-4f8457a4e6d3@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-1-4f8457a4e6d3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b196f1f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=8OAt1NAXr28wZ5iNr0kA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+zcKqyZks2eB
 mqIn935qeq4NXNm7zHv8za1H2WvVUTvOCOblypqa3FS6oL5dikB98kvg/PYMf568Cev9SIp6yQ5
 UXfKRy1BKkWmBvgmnu2q4Brs82G8tjQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX77ktYKzpkVv4
 zfZG7qJU/hCy3vGC/SyQRpqlIsZl9Gu1VpDwXUD0H9rCGjL19h0lU7gPV/2E1QHM4lkARM4B7iC
 INXm/mHToENwerRgC5MVOcR8z4FJkgYO5EuDVkVZD0YWfLRP2J+71Iqm8fV2AvpyqSb1jTtpgdx
 ZjOFgDSvf+ol5NaU7z0X5x+c4eC40wJ3yrml5IalUgCbiYjtRn6QQS03LjGV97gDDMJpbanwR8k
 uKXu7rT1KeM+lXp449nOd25EhyNOz9Wg2oYLN0NoU9QW57ht0udtnR3TaezMAC4GE11gs6Bmvdu
 AfKqJnMha2szcsm/eT6HGKfHmzHoosY4th8ruoc9jjQPXNQgoWp2MjxSVvfaJadA90RotH7kTIF
 jQassRXBM6HkQMa4PoVB9qgf9T4CvSsVRT0wRIC4SgFEuDkLBs+o/Z435SLD9VESRyyVDGty6OP
 CVRkNDE13IQgH/QWZKQ==
X-Proofpoint-ORIG-GUID: C768xYT4cUww_i-VpX0h_QaLFIGcpX31
X-Proofpoint-GUID: C768xYT4cUww_i-VpX0h_QaLFIGcpX31
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

On 12/9/26 3:53 PM, Loic Poulain wrote:
> Once devm_request_irq() has succeeded, cci_isr() can run until devres
> releases the interrupt, which only happens after cci_probe() has
> returned. The error unwind disables the CCI clocks before that, so an
> interrupt landing in that window makes the handler access unclocked
> registers.
> 
> Release the interrupt in the unwind, before the clocks are disabled.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
