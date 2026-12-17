Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514962;
	b=QMXgJzF1TEmhxAj9uMy+pVrZc1iUiM9riZMMgPsYuyXi/WPbaVsgM4VX1E5CEt2qfMgh
	 fQK9r1m5Shvxnx943/9x8iBGjKwb+BaavDKOVZjmzrC167vi7r71/6/f9+wY76Q48yOGK
	 TAYdMiVCBRK7qH0zMbYFptjuPJ0X2xnBnGekaA6ksk0N+NZZhEupS2eD9H3CgpoVe5oOC
	 Yz9D9/DX/8zl9RNdEI8IPORsaTXhdfmlAvi/7Fy+Trs4yQyl9X11OdlOacy8WmP1bFIvz
	 7kxr3svkoMpjMc+RC1Rvp2V5ryZJwgp93v75aP0dgploEQLTOYfasbwuwQdJrm1AE+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514962;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RxMFFpDzQD70AQmAjgMJhxvhm1ruQgREkw3LCeaZxl0=;
	b=sVs2M2YP/9+8CsQeFr4+wUQl1mRMwbFKIaboopXzUbu5T+mlyts8ynfyZhKkmDJduOG1
	 8jMaINGrIxQiWxQxvfhTTSzwUXqzGKxxtP/i4apnNRd2pzr3jysNTNoeO7B//jX0roCmo
	 iioKdHtcxiU+gZFWHIp89z2C6BXjf0SMit7cwHWZBPKrzB/0unhvSE0pSoYYsUmSvvJGF
	 NMHfdfpwcs61FSR+H9E+BRJA/UzJO75hVSQP/r6u/OhRXd6tPq/i3HMzlbtw8gH9dagpc
	 uruua0xQJ22dhIHtAMvY0CFG43QPm+Jzr8DBT92J1byzCMlqpWPa/5Ix4mSL0ULooSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmSvJOAR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f6JEMGz9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40B560A2605
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E40B560A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmSvJOAR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f6JEMGz9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQahc1937748
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:42:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=RxMFFpDzQD70AQmAjgMJhxvh
	m1ruQgREkw3LCeaZxl0=; b=lmSvJOAR++2MWXqzIdxkSGKgyura/it3xv2VXKAw
	TmxCygyGunPPrWcn0IFfMa2pVPnj4FdmVm+rc4DUqmLDt6orOUBoILP5c6xMewXX
	Tjxe+ULbct2FMmWeF9FcI0Ul7G2xmyesL03gUT449IrW3CdsZM9IatmTyGAt6jpr
	PcgxMLUBT/e3/UWz16hvbatZfkMfmMQ6QoJKI6izpumq+zyAqCmTecdS1IKpjYe2
	aD7EpVBh04ubQ8FMZd7XXnLo6R2nO2DLzleBSxR5/S40EzI5gfXpZq1qrSQIzt02
	7wb39dFIXJjvlCrdt8m2s0dmPYFQD2kT4iQCr5/+srLKIg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsu1c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:42:35 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso35820137.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514955; x=1798119755; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RxMFFpDzQD70AQmAjgMJhxvhm1ruQgREkw3LCeaZxl0=;
        b=f6JEMGz9GG1eGmKzLTTnFv4VtZJgi8B+XH7AFG4pWt9+yDcN1qsgrG1KoTMfOKh6pw
         IBlnJjxZmmqPS7EKCgrxREUOIXx9iv4WUtmxV2u6LzcgGWHsCFj7rVpMxg11LFtsJyFR
         zqNvEa4jqfJ+d0sR+/LJoT/0FBiFaMOKHQQO6lxeLJjfxBv+qVsBvoEWgLFaHHqWCD2a
         SOZVGgRvH63EmqwJKcvC4byme+bN8NJRIjUZbOH9qQxG1AQhNnpgiFMQNDx7PaSeOd5g
         oa/10cch6ypc3QevjYcY4C1cKMM8PUYrF5nsjPvQwlQ91POBz60y8yXrPBiRCrxnk9R9
         1qsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514955; x=1798119755;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxMFFpDzQD70AQmAjgMJhxvhm1ruQgREkw3LCeaZxl0=;
        b=2HGPcI4OZKYCQFgYlbVluXWUgn5cZCUOJ4HkuvvUkqAUWpy38Xmxh440VsP32/201X
         VqM2I3FGVLqSBjRQLwBEBAX1YdD1stCHLAWdyxq8YJeTXen2Nmg8Sx0qTqM8Qh/SdOm4
         je2xTwxAafP8jZLRPbY8dEyqsaY/N1YyKc3fMSAs1xZQaFd8zbaBd0zn3PkXsE1rANMo
         NgR+5BJZsI9ZTLNRBjafDVm1H2ArjawaYzpKOaay7CJy/ZANFxaKSYZ8xYWM7fyUrqGj
         441c1u9nSLn7cD9N/yJJF+v41u3dFMrdycZ8jwEeOM2gaWTakthRQQEzLfZKHzuAKIYd
         Y1jQ==
X-Forwarded-Encrypted: i=1; AL+hErF5rPCqvsL5cSP6SrpvZx7jaT/zVzaVD92iIz8xbJQGjxFnON70H967YYWsaDuLG/fGTjj6BPyl9UCtx3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8FP8kNBkYVCVpFiPI+Bp4/3hVWhNdvvLcQYmqtdQcfAD/ID8f
	LeB5hZ1EWTf5zAPrKEaF5VllHL+pY1A/wVLCpJjxzxRlKNqktbr2z7mJotTPkN3fE52HweNNEAC
	PiPYphvpqtFJKIVZG0sLGoc09BfywprCHjVuojHlnWkt8IzXqzucx0Gd6TjYZd44wwkc=
X-Gm-Gg: AZFdTZcWgBNxR5xioxnPt58Jc0Q/5SKhwzfOTOvCl4iWClLKJLAu09Prnq6Xfrd59vc
	AqqmmMhezCK1XW2Ln93hpDHPYKRGEawYwBrcG11Yrb3JbbBsc5DH1bmukCyNNF6gCg02snUGIzW
	HzfpUyhEm7dKYJZg5yk5EsBuiX9NVKJL+PD0qqEIUTJKsITeGlQSwaGkKyX/sgmO92xOcytIiH8
	Hg/IuUxwaNPoEVesDwd6/ci6ayXRW2bB/0YNFjMl3cSNNuWvQN0xdySVOiFdll+O9NqKzZDL7M1
	pIigRNzeDSOifYXNOzSmL1waPgmZo+OUq7f9kaT6Fj0zz/CMxW15LjaWzn1YJQHoRbjtli3hASD
	wwigqXwOHUCk1dj7ts4ghTIvRhMYC7qCP4qXGcBstm4uKURtDPrbpRj8aCRMh5Ieaj5fuxd6E4K
	ne
X-Received: by 2002:a05:6102:5689:b0:7d2:d194:3dd7 with SMTP id ada2fe7eead31-7dd6c348e17mr466734137.36.1797514954980;
        Thu, 17 Dec 2026 05:42:34 -0800 (PST)
X-Received: by 2002:a05:6102:5689:b0:7d2:d194:3dd7 with SMTP id ada2fe7eead31-7dd6c348e17mr466708137.36.1797514954337;
        Thu, 17 Dec 2026 05:42:34 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm291146985e9.4.2026.12.17.05.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:42:33 -0800 (PST)
Date: Thu, 17 Dec 2026 15:42:31 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 04/12] clk: qcom: dispcc0/1-nord: Add support for Seca
Message-ID: <homkktwonlrmrqmdqxznvnbrlptobpdlgrcluy4pcm6dlyqyw5@b5st6ae5rtut>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-4-9ecfc2684fc9@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-seca_clocks-v1-4-9ecfc2684fc9@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23e6cb cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ED2ItMzxKs9l_-SZtz0A:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: apm4dD3odtD7sUjYRLev1smDMa1XgL6f
X-Proofpoint-GUID: apm4dD3odtD7sUjYRLev1smDMa1XgL6f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX4H7RITjJ70J3
 ToUYze0w69iNSshlO7yEEGN9GQghAi7PMbPn6RYhf5wvHDWSWgJknrCwOOFGtHUIQ1WOg7RDFZX
 NxVNuqe4uQcv9q0+CiAa2l9dmNsYdhgOmEyEyhPQ/ZS9d+YNuaFLcVs5h7kKrGUSPXFVI2ia+UE
 8GU+Jlq+kkkkJgob7GG1+5M7lNpQPsKYAtbl5kS+DRUEaOPHpNisP1ZMp2ox04Oh7+M9DHLbyDf
 KyiLQeWyzLs7M54nM1/TxVmqNEZaODVobKqG4w5Ylvvg55D/CSV1/80tCdt5aISn4EImVuZ7K7+
 gYPg+oG1ZohS82vDPXvA3w7mgOz35tuuWLlbhfDSFgT4YHGu9AreKK8IzH4YwGzDHwkgU/+D/qY
 LnGND3NYe+4REbLjPTENJRD0j0SH0ulG2d8LXsMoC9Q01rEP+tjNkX9roTP5PxiXVJtR7AQFOu9
 BwmNB2FtfvMtAHsRCFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX7Oc+tEm4WGRd
 HLfT2lTBP/a9i4/wJ42JwlBQ3xedc7Cw6kStCsJvvmkezhEoahd/At9/wxZG2b3JT+0N46VJ+UN
 SNmRbKh/fbOXaTyKiNGChLPdEb1PbeE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170054

On 26-12-17 09:26:06, Taniya Das wrote:
> The Seca SoC carries the same two display clock controllers as Qualcomm
> Nord, with an identical register layout and clock topology. Reuse the Nord
> display clock controller drivers for Seca by adding the Seca
> compatibles to their match tables, and extend the Kconfig help text to
> mention Seca.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
