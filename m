Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326769;
	b=cASnbDDf+qXOyW/PggXijWbdStPDGobfQRY1+DI2J4hhr8zKR1vHDl3K6Oho5EzYE4R2
	 RwFRqJeeFEHQqIqItP83zqXtJLV9rift7hoc+azPhpORCPfIWfCqPeHcz4EyFD9sLl9Ml
	 fz1xWNOd9ITjXz3TAwP+ETEgVyZjTl3hbwLT+S8vvB+RdXI3tR1s7AzIU6mY1Zf1Qe8fy
	 1gZlfp3ADjv6EYIcbxhAI0JblJH4MJTiey75Yvs5uWWA3R11DTsBegPKvRj0S2ZBFmljr
	 vKD2BObldMJz9CPRUn2gGu4TVRId8BjhWvEpEvJN0pu5nyW1frj7LCdtG/tIi9keO/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
	b=pB0D5hlSy879bKRR0O2ezBLXJF8Yt/Y+J6zsJD93wOFxtCDKNVzfoAtlMVP05bo4nLKC
	 8OW5sEcgPq5tdJlUvbSk0Z16ii0B8TnumMzBd830JAMYhzr7A9ckTkgoCkCTjmgj1oObM
	 yx8/GnPzWykBoRufxY66XBaS2k734cQY5UXW7zV410+hgxzo5evbLHClan/l/5BN7Jx16
	 489dU8CsnF8stQGTbUpsFyTHBgblwtiglCoWyZeAYAsE/RElTt6RCPy0TTZ3NyzFOd8SW
	 5gZrF0lVR/SbUxHnh0chWnN0PFllcGnUqQlTG1rnHGes/5J5qnz+b/YB3MXRJlYaVTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDVtXbQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcmToxpf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B8F606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDVtXbQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcmToxpf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7ckV23917485
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=; b=oDVtXbQeoM0oblOl
	hNn7CDwqGNcBWBteRISW+TiBJs6ItqIK5WT82wZa3Ryf/r2sWMmBtMxmUOnzeIRp
	Kb42b8FcrJUPWcdCmTSkLSmqO4UEyVo7UyFV2uMpDX3k9+isXekwhnuIFENpGBcl
	BUTK659c5MAPujyKTGxsKsw/3GVOYcuUbtIAJgQAdCAhy9716l6ZvpKeiEdA/WxN
	gU/98ymm5OeQRdIu0VcgZkqvuZr5fTdW37Pmt2uL5W4J/ht21xzhDAvrKCaS2357
	IYGIPJBpGbQkNW7v7qjW3MBk17ozraN0aBbKYv8VLXrAPCleLUsq5sddlVbOyrwM
	KFb9dA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrfk5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so565161cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326768; x=1797931568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
        b=DcmToxpftiUs/lmQTNgiBt0P51dVXkpHQm4p5nVaX/hdMS9PXh4MaQyhHYRGsFATRR
         9Nv1qG+OcsFh0ry0r8Iz5QaXgzaj+/em1e4HcjzNQi0UHu7N58iohpiCwZtfpiGuTfLr
         o36dPFe9J6hm7NTWNemEujBKXxdRUiWTammozs/1VI/1bfN+fJqCvaMWb18gUqcMR1Ql
         ea+DPMXMSOr+iexzX8n/zW1X1sxtlWrdx5LH2+PVKOUu2ht4TOQZCtbHW/HEeqs0loPQ
         UUOpz4tMh7VrVzHXKywP11s/rsTBL4Qnaek1M5SumTtNPaS6wZOAyuGrxJ5CTN4Joe6F
         oO0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326768; x=1797931568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
        b=2eH14d5FN+FS3A+zjLbioxqHY1B2aGXnQoHJDNGKfNGUwO3MW3h8v7i6KYgQVZTbbA
         BhETIOkKM32i3ZIpggnGuozqmfAkfW6mUa/45q9tml8tLfOLvjON5e1ug79foSL0EDKC
         jlxYaHXZwQ/EjPrUeAFRQjj+ngGUjbmXwf6oDpyqucI8OEU0Eoc5rx7dBGg6QEIQwTLm
         1P+s5JHufXuvNFmeS5N8Wx9Bc91BfE9LbKXuiw7KaSgiTB4UZd2dF26ZkfjDX+DOc+xE
         VYWQ5dm872PGZl2ZYzHk8Iu8b5jIeL58ldhLc373N3wc1MVor4Y7LHbXxuRSj+lgl07S
         i6jA==
X-Forwarded-Encrypted: i=1; AL+hErHeJ0N/kHO1hLQUZ63EMh3+2vtnkkiDByQA8l7fdx72gyXTxeU31b5xyKOJhjlELmgqfV4DneMrzes0hZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8u5KtUC28dVygxKwgvh0BAfi2NZXOE9wrYXfB/vfzjqNksowtE
	7ITwbfDSEj1yAyxuyxfhhbCahMtXcoFNi6T9qdBWMeNSuhz94VWflyIrNKSTZpuvXbPaSBIBen2
	dRslhHms5GeC4jV2NIwm3ZE3avxad6Kud5X7/npejQkoVux/c0YAMDl4OFtB150ks5c8=
X-Gm-Gg: AZFdTZewuhAnlvD6+6GWSn9NgRqgpl78lWYi4neQZdsHkqviSCaR9MO7Sz8UVgsIun/
	DQYHl8aCQvKDvQP8cZ2yCMzsO4IgZGasccUaT5JROFNNpZ2F+I3m2qhH0xC23gBDYW3xawhKell
	TC3eek7PsABMsZIc68RL8KzPHBKV85O3IpmYaFkT852tbRggbiAW7NIhZzPxbOzU33A1wBnGPeT
	H5fcalAZ++m8acEET0JsbUWAKCRfAefMQ914hqv/zYLBiH2M5qzUwoGcVtWfCx9j0FsmYvODrOj
	8LhvHZp6inlxU88WJXnlkLgSukx1eJe+XUmPAwzlJROZ6i7OvOoFFbZBo8LYVy4b2kkFwgFqmJz
	VZ9bmBWZ/l10qjw6AK/H2rWW+LyIJTMHin7RtEpsIJtTRafcEjQPRD4VZb7IGaSN9v2iJLw0=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30461591cf.5.1797326767798;
        Tue, 15 Dec 2026 01:26:07 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30461161cf.5.1797326767151;
        Tue, 15 Dec 2026 01:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm36128166b.38.2026.12.15.01.26.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:06 -0800 (PST)
Message-ID: <3911ea27-6e56-463c-9d91-08d316a45ebf@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:04 +0100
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
Subject: Re: [PATCH 07/10] arm64: dts: qcom: sdm845-shift-axolotl: Enable fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: AC0dMAU9-Ha2z7DIZWfl4ltyvmCmbv48
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX7oUBWv3G9hqQ
 dQigg+MDkUDn8AR6fzjN7lPyaB4iN++R2IQReo20hk/UGQCmjTBIZQPCL+3FP1M+Otzr3YlQvpu
 /wedOmz+nTGm8s81WIwU9VR26bixZS8=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2107b0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=PRGuVaguvd1y0CeYFeAA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX/QctwIoKZCZI
 EUfZhY9AIMV3boFZ5OGVkft6q1f6xDpUEQMTAI7V4Zj5C0jIA1hg6hWp8D0Ycg6UaekK5V/VZUN
 SW2WxLXQR7gd4z0EhMP80IbD5NnzxdAjo/rmnpRZjD7gGOrXZSPX35nWGgmKu6MZCGWE0oqrOXJ
 LrNKaOhU6oTYt6YLa+kCsndDZae1fzkApr5VdNQFFJXSjnjIqf/XpJ2jW7jwec+XmbqD+X89Hgo
 6aS6vpMbHHAyVxRnktmWdFlw0H94jEka6fqm9i6nX6N2G/ilE6uUt30VJPqap4tcU28SRLa0WfT
 Gnhtb2hqjygs8rJyMtlTQMmgieEerB4nVWp7hreIqtkOiHHNWpEdxvA2Ehn4AJLfWGpxh/DDaVv
 BoBOOF+Gg5rQDkcNXnnS/dwgofgUSgspj5Ypx7/3BXQ6XhSY8IYFS96zkF+nE3lwl95fFiZiM1s
 0bNbLKtl57Z8p/8IvoQ==
X-Proofpoint-ORIG-GUID: AC0dMAU9-Ha2z7DIZWfl4ltyvmCmbv48
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on SHIFT6mq (axolotl) with its battery NTC
> thermistor coefficients and populate charge termination current and JEITA
> temperature ranges in the simple-battery node.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
