Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040905;
	b=s9Z1OdnakjC/AFbd90K3S5ogolMM1DJXjXamkSZquB0kuIZky7oXkO2+HG0pswyvryPY
	 ew2ikLZnHyFD2ep6kH9fRGkI5rAewX6w8hqJi74tQ5ysWvy9p+MMvO6DGe1hRZ0iW20jI
	 lIRxiRQFf2X/VifvHq9WPsDrBU4X4ZTNyb6ix/suMhYj+fnM+cF7OhLpNVuN7srSKe03K
	 D1Ub0zyN2mKjoTrlqZ7SI4lxzJS+lH1ukhefNrvGH/cgwzjV13qgP8ubbWaSik/PHklYE
	 Owup1F1sHYSJcb5Xw0Wlfe9ILgw+zFRYAEiJFBMmv3A6iwoUB1Ohz1bg/LE6olpQ3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m+q3uNY91YmbAx1psii7E/JWbDeeIBC52SSdYbV0Sb0=;
	b=CxTJ9yszWcD347S9bXeFJlQOdUHuPyhRP1aPB3RIf5Ws3WbP6ZmwqHzgCukjeb9Iwc4k
	 ulRT+7KkW0j1QUWhzyaC8uO7P4PpXmgn9yw9UYMR17hupItE+4ttjxn81j1/QpofXERaV
	 UhW5t3MpGj4bmZhXlTA96Mq6egUsxcGUnTKoFuoqbN5vd1TqWXvZUPci+671ttARVruIB
	 GFEZWEFDKJbbdeDe9IOs+50UTySj0AyzIE4A/Y1sv9DOFJPYki5ETeIwglDuWl6wsyPIe
	 Pp1WsG4wWmM3tREJH59Zu5Pn/YXeZCJS61VObNwt5Nv3SJcL9R9sLeaTpjxOtjNbjzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JecmMcUy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImMFSao2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DA9606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DA9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JecmMcUy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImMFSao2
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrsH1721290
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:15:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m+q3uNY91YmbAx1psii7E/JWbDeeIBC52SSdYbV0Sb0=; b=JecmMcUynFO7Ss7n
	o6IvllT4xzNqWMC34kMdemrhDtJXqwJjm4II7xf3MqHgGL1oovCksjc76NQoE0R0
	u5WtGWi8c9d1JYRm+ZvKgMtppN7MdAXDy/QI8PiTWPsgdxXpnz+o0rA01yi0260v
	ZY7A3L6eBLNC30mn6utlBzTHaTfWmpaWw7kwQy742weilrn13erUDDnKwqBTRNLe
	WqmhYcnAdcJXvJcCbT5nEgQDLugwKjZc1gV5vtcHnbJuw5N5PhT7PSxIdejINsNh
	qYLu8KCQphj6s1O+H32ux8IygEBr9iqaAqvrgx588MOsz2gg7zL2OC7+tOmKZlSn
	47aNNQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfs4b1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:15:04 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e2ae86687so230334241.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040903; x=1796645703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m+q3uNY91YmbAx1psii7E/JWbDeeIBC52SSdYbV0Sb0=;
        b=ImMFSao2LYoqT804fIsseR8ABfXkuHq0b6tEuWQEYD3xHBYLslKp23UiaQHwe1WTdw
         WJzEDh1anVK3kGbkouZSs6eG3dWy3RLhDGBCUCf9ci89fmXzH9ONwkRDnwnta2izW3hu
         P2/ht7qu+2WzzTZz6kcSiBghvvAHwaSIogkuGpwxn/Y+ogQ4JQwJbVzn3TiHONzHSF9x
         bAhW0HsLTM8ZXBQu3zKF8GtajWqe8eWJKvnkptq8JvhgsMjWBVXj//WtKiZQ60jd86js
         CBStKUvzCXyiAnx2mD9OEQDaT1nlpWUbZL56r1w8ovnA/sCtUCdekEVZECjf+gk0RyRO
         nPKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040903; x=1796645703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+q3uNY91YmbAx1psii7E/JWbDeeIBC52SSdYbV0Sb0=;
        b=dh3QDoY39ICP93Uy5+FZ+p3yrvyktV+466CnDgJs+5hk9cYqEpfXAaksIzK4i07RPu
         JbECH0StI2bZfFZDzfyH0VLs4x9VcysH3CubI9qPklxuWciaywDqlGrzPVXgwzSsdK7J
         pfjJ6pNDzSv9HSki6j/9Mx59Vd4HXePbVIlHEutr01Id7pPKrM7Kpk+0DNe4PjPVWf32
         bOfpGu706uAl9I52/Rg/Lgv/HHG+6VC86BQdc32ctAbCyJ1idhWewZdB3ObWejL4relf
         xYVa9uU5w0h7nNt5gl41nA6k6+a4n0gEoN6WPTbehJdllgP2sp8wbrT5U7zJIehICl5Z
         Nt8w==
X-Forwarded-Encrypted: i=1; AL+hErE0U1OFUhjRXntIBMdIf4u6iFBzcNUX23F3LqFK4Vt5UWZou2yxDZMPRNPmjZLFn0SjYJZ3yqU7uReOrMQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8finox7mpVsySVBePZU9qu8JjghHPK6iDCLcDBs+5AAVb8cvDF
	fHYtlU/CReXv7hYmct9yNLjDl8vQiUtIhjjtYFrbKL6BOsE6M7AE3EP9twOR5f6QYtgBlw5Tbqu
	Cr38pUdhsYohncSVpBaQgteVydBmF3kQwcznMKm1mZG8WwzsWkexvHeejdg2DBYxrP2g=
X-Gm-Gg: AZFdTZeiUwov/CvKE3WtyEioH3hZl0Pc7kF+MHhnmy8Xd695p86R9SX2Oej3Ojd9QSY
	eg9N5mcXDxnZaXwQ/xxK5ygXWNKJPuzsZK0GrS+eM2aKCuovUE6+spPVvOrWg49cnsKYa0sNs2/
	xEDhvUhQCUVfF7MWUXwgmhr0Ou75xkZtAQlzgoTU2mMSPLe3VX4mS0u7DOIoGqjAbpKu46WC0ij
	DMh0c9zrPFELBc2ZWo0DBa1vKVk2JOjIZkv14RyCjxp9bT7STKuj6lZqBol5DJTq2iWEulBwmji
	+d+sFVufHZuGgSwt/VLikKyyxMvV2hQud2FJElPP6TQUUhIQwMW3TVYGPpBAiiSBRVQI58+fSeQ
	4fKtfxcdCECNZbSnpPRvQjDDQOjY96bSnUWIvr6vkrVpCa/dSoMq7I/Rg5wF5cdcCvHuL5MU=
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr19881799e0c.0.1796040903099;
        Mon, 30 Nov 2026 04:15:03 -0800 (PST)
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr19881755e0c.0.1796040902627;
        Mon, 30 Nov 2026 04:15:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aec3c60sm1119948866b.50.2026.11.30.04.15.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:15:01 -0800 (PST)
Message-ID: <3bc1a018-2456-4b93-a16d-9d256a217f4b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:14:59 +0100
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
Subject: Re: [PATCH v3 2/5] arm64: dts: qcom: nord: Add gpr node
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261111073121.3707030-1-shengchao.guo@oss.qualcomm.com>
 <20261111073121.3707030-3-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111073121.3707030-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXzDWzRi9rzS3M
 rb1VWlbSccqfjgiYiPsZW3S9mEJX3IFwD/AX3Gf5Ht47kxeQ4hKT9haaY2HnfDXq/c5mdTj/F57
 GMCTzIo4Edp6haYG1km7ta59bC1T1j0=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d68c8 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=iSz2WJSI46T3I7h2rz4A:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: E7BTAPoscs1DA5qxPS2JAD2vOuPJxx-0
X-Proofpoint-GUID: E7BTAPoscs1DA5qxPS2JAD2vOuPJxx-0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXxh9Lck94TpBj
 pPzSxAHspNF3qvTD9yH0UDmaWuu5qDYAthtzgei9Q6Ah5N+HVkfb2YxbeEX4td7WeAlNvqSfyAS
 xPoeiKwldhfUPuOMchCcbfInOs8gD4ehrVKr8kx6vbCk0+5ibnceeC8AUgEYbYHBBmaFsc1gjNl
 t6T3fFU/JcZWFDHQqabSgsRcQsx/FRNKjdAFWRMSBijycQWPIq+9OVoJSs5vie0da9Wy0iPNtf9
 euMGQ4DdtRwdJsjMhmHJoSsvIKqUsrsd47siH89v3eYbreBXNMCATmSnELzaGR8bT5N0u/5hCSM
 rHEUmV9jLzyqb/4qJ7rHUshdqb18jUB6ACqdUR0MOOToNV4BdrTd1d6jRKLTRVK/l85kT91U68W
 f6e6dlIfq4fPJ4SoSnHFRyrccIPDQMtaqqryldCt/0ph3dtWI9NUoZsxShfSwnjZa4edE0rgG5i
 eywZ/UXH5DF+jvLbvRg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/11/26 8:31 AM, Shawn Guo wrote:
> From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
> 
> Add the GPR (Generic Packet Router) node to the Nord SoC DTSI along
> with the APM (Audio Process Manager) and PRM (Proxy Resource Manager)
> audio services. These nodes are required by the Q6APM audio stack to
> route audio packets between the application processor and the DSP.
> 
> Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
