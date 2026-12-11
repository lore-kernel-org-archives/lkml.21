Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986840;
	b=0hII6wUEBkSJo+xGNi1HBpDOqOPWzukRnVUlUjfBggUMwpt5TYEbkQ0U7Lr8KkVzsYgc
	 OtoPtxssLr0oN8He984z47vORT1ixP0oe4lbYdaSgo0L/nhn8Q4kNR4ANDcKLs7qkaUa/
	 E3P+BmKWwX9Gl6HCTMzrQq6KBAKConKdhpb1wKav+3DPp1T8ZBt2HeuvOlvCEr3Q7dY9o
	 rTnv46ydIvZGNyPzzEvDRBt1FzTxYzVfMmuXcWhbEEP3j6/5/pE1EmLimXIfM2hmgHbVI
	 q52dmJbaLYIuhlQZm+uykuLRgK5OFB0kbutgtaJ1CkGsoHT/U59w9hgY9lAhiFdPn2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=;
	b=0CBotwT1sNjxXp4BuD20UGjUlh1DqeZSWVTFaMchqBh30DUGMkkAcTh6bImJuPpucdtw
	 IgatwktldJxTcsubCwEmEPq7uaoz3w5w+Pbufh008u3HlyWx9Uj/d2kWIrgorNLOZ+S96
	 BH/sAjCQhwXFKeVyGv2xZQQQKCrPw7XBJ/Eqn7lqWOGvp8quSygFJ/8qcTPvQN3gnRE7S
	 8IHuoCYCLOVJ4b5qvMb7TrCRIeAOg9xIAMOyxjkgZmYToXj4h/sryy69hfzSx4QTksZiG
	 OiVKb7Fw5KRsjD7g7pCv8uyYHsx79pRKOgN5ruyr954ZsaOnYG1D1ZZSMCFxMH/qwDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oU1ygjuY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1Qjtfup;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89ED606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89ED606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oU1ygjuY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1Qjtfup
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pC1k2380312
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:00:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=; b=oU1ygjuYHCuNO2yp
	ACMrZAAWpSObetYzcWrpRvNtVBt0Ektoo314IIEIRiTx0RVtFodnUkD9ltXhFZlj
	rxfctHie8T7VGL05eXHbIKAfD9zE4nabLLILcW46EaJ7sXiQOtWppy+llOWyTgLN
	ppwIM9tMl01ZdhtUhUbkIaOINOOIMmkaeoGDmpVHyHf9WHS3B2Z8/k3W74cuqdw/
	7Hk0WYwu4GavT19H6JWyQsVAyH6GyMRC248ZKQpSRYomjJ6G2WL2Qx8TDhw3OB9o
	5KWrIUY7o7GLFUr3XF/bU1EE4EtzuhjWLnGDNZTJF394gmHlTBC1jOqUy7IbvRs/
	6STB/g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fba38q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:00:39 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so2223381cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986838; x=1797591638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=;
        b=B1QjtfupKYXajZY4FNge7V5BIvIU2zpsxv9eyIDK7dGssgSeRbMSuVeSOFR63DFUP0
         GGqpEFwb2ZTdL0OH45S0lmrOTi1a/SGKJSdN51DndKswLGAoXauqeNMM9YgTtXw9weUm
         7oTcqTpgKp8O9H0iYzFbPOqulLbza4q34QYDqiRJzRxfYnmoYfhGqXqA9sJVfVW6X9OP
         yjzMEjypdrW1aGKCY5qSCCfT9cXyTrFDITTDPFHVx59OwHd0vWObEpq/pCtW3XWmu5gO
         9zouDJg7XXkItiER6v1otly9zLL3VSAJ4oHNm4rdSKAmycNuMveRvmtrs2ol467uO7ev
         lKWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986838; x=1797591638;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=;
        b=0OLp4QyMdAd4NAXqFdg1vENS9QOtUzYBnrfsKk7yINbAII+Bn1aSB8kRrDwxziO0HU
         4+gcSI0kkl+hlXPc7iInXHhQDab33Ao4auNuX0XPie40YpgWB42FduHCs/MM7XXoSdfS
         6DloAbZul7cqr0l4JAkZqJ4jmTfF2q5dFg/9bds5Dk/L23g9xxGsj6JeFh0gw4wER3bc
         zY4kjGdHfeqlShSFkCDmGe5OnmsK+1UHtpvNfawdySTLQcwC1momRz4Ih1x3Vdri24xg
         scO0weCfOMhOzdgEHRcFoXUQTq/Z8a7SeqcP+omsxc2GRx65FlVfE4YjWnSQ9NtRUCCC
         DhPw==
X-Forwarded-Encrypted: i=1; AL+hErFZpsnxXrEMnjC0BsT7bG8b+dTI3NwSj9ptNV7jRJEpggaipZEeSvUQu7nHt6VvULd6nmkWmkdfIc7KYXk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oqVVzEDoVuf8KDnE26HCq7BAzKKK/msitVu6OBl1JIYvFoqj9
	sJJd0MjIZelycIh+fFp7B478/8MaMhdji4ScJT/V25tzYccf4OClt65frNSAoQYUys2JkwMC3Ia
	q0fhZ14ryunD1v5cx8x8P7AOpcUxoRygRHW5OXEg983r1WxLVGVppE7WNqfDroGQLZN4=
X-Gm-Gg: AZFdTZdmr6ouqVkAAH/pkTxWfzekru7j8oT5a8fxfv2yG4a8+kl64+vJxmtxrHEooiX
	rXp1eJ9H17G0b1RCgliUr9X0PjX3Y+WbeWAbib0bz9r+BKtLmxMcbLz/TdAx/XbCGsbATq8d8ex
	FSP7B3AzhHn4KkEdhsFXY+lwAR94Xw4gCEpKYSQjXPbXyAC1JUtsfcz1ekP9vVGqGIvGDtbzT39
	TyVx8em69ohBCkMzpBXu4CLAr0p7QJ4jAfUMgbxmlsHUC87ipZkZIgf6EqpdqebiXXyWDGsUON7
	3tCddpdb7wnbp7liFEGr9QNLgMAtB4ZtBpatW4bjvHEvGGApouZ9dtdhSOjjDFsRRy/zxRoKsU8
	TmsOEhH4GcBJEfZ2tGrQzaUD1Z90+mRpTRVhU9WzH4+NS2eBnGdk7J5Dn5X4u47YkvAhpn+4=
X-Received: by 2002:ac8:5157:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e9921e7fdmr38497191cf.4.1796986837662;
        Fri, 11 Dec 2026 03:00:37 -0800 (PST)
X-Received: by 2002:ac8:5157:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e9921e7fdmr38495981cf.4.1796986836435;
        Fri, 11 Dec 2026 03:00:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm68332466b.23.2026.12.11.03.00.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:00:35 -0800 (PST)
Message-ID: <834e2091-2e06-4ffa-8b52-7d9b06f00e88@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:00:32 +0100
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
Subject: Re: [PATCH 5/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Rename the
 VPH_PWR regulator node
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-5-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-5-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX4QbIkOtvOlfw
 ZJ2JD4g/A5JF86w2GtVWSURP7d4i65JscITLmitLac19w4nP4zGbxSBVlKIBvKpDisVo1AcDBdb
 74BJ3xJWRw/QAgeQnjTgGpL6L72iiyw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX3YoKQ5/XIiSz
 oW8jVIKfbbVAcvGraZVbKn6v/sRCKWPc+g0CdPI1T4DOBPbim7busu7SpfEpFVJ+9iROXGKFbuo
 gTFsrxy2KyTaT5YTeD8XaHgl2kuvsxbZb1/A3LKa527h3tKldLFH5K5caufXP6YXN5tOEdi5MAX
 iHqxcT42szHuORNvN2kGRUNTlMYXp8ZHcHF5VYSrmhaIjWxlEKYQIcKjvzOou0hfcHqpXhUY0Zy
 BFZg2rZ3xOowoFAP7Ki8WH+2ukOsDmcK1w5N+UvbEThgK/UNIGRRLZX+6V5arHFAy+Xt6+L5xkv
 S7E9aDbMmDFpaTKtw9M7YBfOQK3bT32XiBGWwg1VPrGh1AhUpiazki70r+3tMQw5QqO4KjQE+In
 mKQg593VFS6NqQl6CBmTT9Cgspw6mkHw0dYDWjoC3DjnCGQNZNz3jj+L85Lic1LJzltg/MYvpIl
 ba6KPCodmiz8jXhVqeQ==
X-Proofpoint-ORIG-GUID: JjGj20yosDlYhNi9aCOqLzIwlInep7I2
X-Proofpoint-GUID: JjGj20yosDlYhNi9aCOqLzIwlInep7I2
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bd7d7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=Nt1mlb-hO7KH4zEZgDYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> Fixed regulator nodes are named regulator-*: rename vph-pwr-regulator
> and move it into place. Also drop a comment that asks for the splash
> memory region to be named "splash_region", which its node name is not
> and does not need to be.

The "also" suggests it's not right to couple these..

Konrad
