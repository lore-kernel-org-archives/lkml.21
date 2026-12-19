Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679069;
	b=ui0zmHkrszv4THr7qz89ihE2y4ncNqECYRsHLBj346Lke3dakB/0TZ5YIgNHxg9xIJNE
	 2ZDlInrypFwv6ScshVjMspCyhJljtTa/UKu4/l8K9s/6uXuBqbI7U0cJY1mvLPwdjSQlh
	 5z6iXAMavFPyUM3lZxf+uyXdV4x9rQXDRtR3GRJbmDWqmfj+SB29x4C0Y/agsIK+q0JIU
	 /a34IFW5bddPPOcAl5r62Rj4KXdqL2ynxjZHfoelJGX+1eMOg6WqY08WF10k2xuJ/lV54
	 /BrChiGOMqKPFw8PoTswXcIoWdYRB9N8sQ5jgQIHcVdWRwH3vI4tyH/Kkr1AdApHPOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
	b=4ewjzjjIhJKvwEPwrAI3DOJH7+FNlw05GkoEFS3BLM+JnkkxoYGDcIudi/5viUU0DGeT
	 w/ePTPRBhYaIUzMriZzX1Pnt49Hcexk6Fda5KHDhmHkytdKOGWBJ0RmhpJqnvtQdoONQc
	 LWaHiy+P0COKkHExcYTgWi1CApv4mbR/d/S5AnqIE3aEW2SPNrb4XwBqCWL4bZf7L3ak8
	 qPKE0EJ1mxY53DxWQxPl/Fv+ac0X1LqyxjkSfjYLG+c1VzJBQv8C7XX2mv7YpIKHVfJWF
	 ZUO7Ezqz3PJ/eAxGyyHKXFHeuZXxWGOa6eP9f4fwljyI3QHY4pmjFgdXRx4wvkXSktg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohcA7jIn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlV+jpB0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A5C606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A5C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohcA7jIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlV+jpB0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tnJw3004136
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:17:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=; b=ohcA7jIngBc72mAx
	qmG0Y9GpZrPy5hOKkuO7J2Vxz+Ek9h7xSaaDjSe5zk8pd33csT/4WgFyfSJT5npl
	6Cze6fHB55j1fDI4hS1foTQacyED/rR/bU/lk0qn0g4zeQkR8bfav2E+NP4U2G8r
	BF486a4Xc7gzDBlEOJUu8NLZpNef0zUHQqSovOsa2bgkinbrc/mF/0tnFmaBVYkJ
	c3rvmavugUBcBtqsmg0soHtgdai9emAEqiujX15z6lEY5w7ozcZYRTXBeyyj1rv9
	T9ksIuVochMaDiFZJ141xhdJsTDqkdiAr00xW5ucoc5+nCXJguQ9aoepWxLdLheh
	yPIGtQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rjjg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:17:48 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-943fffbc5dbso66467185a.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679067; x=1798283867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
        b=PlV+jpB08DSIxbAc4yq+4WA1m6ft8Cf86jHO7/IBazBoO/biTslnw9QThfmmAxceTn
         UfscnY8wSjtd2O9bQg5AfhIEzakHQgzcIQJxCHe/5OE4dAZe/QrUGU9qkIIxpWiSN0JI
         MDMXFqRJ3bjKNqEaKlU6M0ftcgeIwazRR8/+qu0iJSTEe68GyLS5tamHOpYP6qjYOtcu
         FCeLloA36t27OGfQuafZ8lTs1mfYW8ZQV1gWqQ54vDnv+eihiOKe6HAHqaKKs5OdL0ON
         dsJUADOWfGU4EogLwPIiPs0RLcl/nnt46NErDSHYOjGZRne0LLY/ngWZRweZ5b+6Vyjl
         qEpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679067; x=1798283867;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
        b=F8SBT/lxyWOEv/vX7joRARryuAOPLZmlD4qiE4cv1UKkP/k3WeuKa5AsKPyA+WxI8o
         sDMCmQY0nbvBqofepRiot7t7qOuPE69saJ2QJqJks6/D5sWRZAunje5n4WsSPCH5F2eS
         /YuttPz9FrJc8+k2uHj9pv6XjTsbBLTTz0aoV59nggOBi31yUrDO9F5MmPi9epN5y+8w
         Nbi+RXgRJQgeAh4nfwtD8HasTOkpUCdTqcyarGU1i3hCMN50Ravjk9PyJ9LDQikSn6NF
         r7o4XlUHb4Pn7F5SlaEfH9zoejQ+t3zjXg6J18hoHi78QAF/ZpOQYlbsaNE/1OWdQWO9
         gNYw==
X-Forwarded-Encrypted: i=1; AL+hErE2bTFS4UfcAMSH1xLHgtCNmpFnvzj6hw3jr+bP0fIGLS/CXAhxa71IK9XiorI1Ii9lIkvT+qlsJ+Z7K+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYf/VpfNlysp1uflhrjhaBkVx3ATGmRXBWbLvUb5o3xHvBsySZ
	rFGobDui/da67RZBo+bZK/XeR5lp4LEAGh/jPHysM4vTgOgnLw30g1zbxSKbTi9x/qSkYs06Ye0
	MeT5ri2uTp4aLYaa5bMsAkPe5X9DIY7xA8NNkAreGfHOG4f/QsyImhtwNur/3lIPFKdc=
X-Gm-Gg: AZFdTZeL76rXtIgONRnpGt+wJKhULwdN2DOmKghgAdw7N/iu3X1cmjVgtV9wM6KXO82
	VJXp5TMgV2Xfta7UXJFWz2AqSBE+dSKFbvLK4z7908gDZXk7oADyd9e4MCB0ghsoP28WDKysM2H
	+D4jQ4o3gbFufHKmHWgfqp9RKwUjsH+HYsxl4v/V1WxcIn3fMLye4vRJINOlAdXSRfr7HRfgdKL
	08Ao3Ia3pjHEKjZZWKVyZjxZrLyFZ82a3tTMSkaeUhjjpT0QsqdfZG4D5OE5c+uDikWOEYXdHVj
	AwePA6h9oTzYo6g4V22FqTID44I6xcjl7gG2TjEp/DC9n690KOckfp+VsVbJEo2JLQ1HPLL0AbM
	G2vnK4Q/4vzCTJ9KHnKrbKkxFKhqwhgo1PfDOJtSP7pqV79R+vqmtLfQoQCFpYIJDCU/Pg4dnDZ
	s8N+DKVw==
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr222035885a.6.1797679066994;
        Sat, 19 Dec 2026 03:17:46 -0800 (PST)
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr222029685a.6.1797679066406;
        Sat, 19 Dec 2026 03:17:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm34087666b.5.2026.12.19.03.17.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:17:45 -0800 (PST)
Message-ID: <a53f0283-526b-4add-9309-b6a86f236a9d@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:17:40 +0100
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
Subject: Re: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXybkkvPeJIb5v
 EVDg1TGjK9i/eTeR9od2XQraKPRwbois1eJor1xboFL959tKycgzhR4rBefPh9BcNh58NgZC0lW
 SHvGHDepRko3IEdi3WzregJ8yxcLCIg=
X-Proofpoint-GUID: 2dBD8n9SWT0KyGIaoYIISg2xhyIlDnml
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXxJQyZh2ulskh
 VvG1GMiF7Q8wyOW7Zy8R5Z5Gj+V1AhsmbXH5rGpHMZb/a3nwWlw7oKCw9YkoY1e4zUICTdGorlI
 r3Pefk3RvxlXN7qYiYjWnErSzxwsCBeXA113eLzkeJpaV9JjX1MeGghNxenEOn/pSFbsWS8MhXg
 qeNmumLbmbveO38AsgmYMs6Hn61n6fWMo497frKxI8uWbGtPEFPI8b5V7LDm8xpKraoFMYdpnle
 sJMNeMeu846eyte5yqxTM6XQWQWA+PGXoqZ6zQgtm9QUmwPQrNBh+RvpNz/hIG9thYb5FPCQXu7
 1jWPIgM8BsQdmo5yUJxPqDgKD6TBqDOfnuz/vmxdtV/8KO1TN6tZTS0G+FBBkHIXOHv/PcrGBY/
 5qddj12Dn9yFkG2XXJ2n+1377vsm+TJEaWmdLKRC9ZJY6qH0pkD6wwbfXVRLjsBev3RDRDHs0KJ
 KOBTMG7rzec4G40ILCA==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b2667dc cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=dWMOtqYE5K2LGFHnKUcA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 2dBD8n9SWT0KyGIaoYIISg2xhyIlDnml
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
> returns an error with the core clocks and regulators still on. The
> runtime PM core then considers the GPU suspended and never calls the
> suspend callback, so they stay on for good.
> 
> Undo msm_gpu_pm_resume() on these errors.
> 
> Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko suggests we need to fix this harder

Konrad
