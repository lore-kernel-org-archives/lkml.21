Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004865;
	b=Jeo3fd00FQmE+ddkeXmranZfRsGwW2p9RuGhw1L+80fQVVyXSPgtOoYoIjMsWVjhOufT
	 rrr77uV70oXM4I70ynNU7kXNfICRwCNTl4Q/1lOzfIXd1Bhc/xHd2ZWMplwCYgr0/j2ui
	 tK09Pp/JTqRF9G0NU/xHpnlUgvaqzm1lFCiA/LBECU7cwUlq2PUnCOg8KRahNd0LcLCvW
	 OJfzDCBZ7YwWPHm48DHvl88O1WZGoeDS7osW1OfFMqnIqff7oLWEMlY72w/XdCy5ILpdE
	 JqviCAupEvmbDBzMz/zeNmYg2SozM2ZYrV3lq7U74Vp7jNyp9+zalvguUJMI0Mwj85g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=;
	b=EDgC1ZQ3cl2Sl4Jkahj/grYdY2tWMOtcj6ugg6/3pX7BLb1hcbLqFhnXJjZbnEVgFxC5
	 sNs2Zb6R6UV4UHZvlcqDG+k1dnfCehB6B1t695zFPCFj7YPobPjxDBWIgR1q4gmWIyFTt
	 5X3DcnMEPcwGRDhzSq4i+8g8HuN7qaKcLZCpKemMmMTtrIsrrCigPlLZxGyn2uRJM+l21
	 zE5gVPCb/K6ayJQDRLpNlV0WbVqVj/u+zCkHF+GfZm8pVynVDouoeJLXD4E1hi1R7Zdbt
	 AQeAlJY3L4ia0h99cbbqhi6qjxLcmdQJsXbEIn+QRgRZQti+SLpSi+e4+zATABT2RlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsRNlKLJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzdWH5oV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEBF606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEBF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsRNlKLJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzdWH5oV
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvMnH026541
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:01:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=; b=OsRNlKLJICQNtsXu
	T3HBruqpGsmZ/+qrqJWjj8ZijMHRJn+//p+s9i2uRQd7YmYRdlYbC4DUt8N8WjoO
	CG8bIEJhUkO0gwx2ujTe4H7kGMEXRyVKsCal3uc4B2MYLziXAXLui4BqC25zkeCf
	/GkJGe7KkEg6R3xwFxakeEgStd+EiZya8G1u0W4odzR86ndGrXb37/+ykXP6jdqd
	89pAzkmivat6gJDEZthICL4bdb4Zpms3QDNZA4recg2AhU/biLoTHwkOKutWzl+3
	nqBd8yGohJZ91apPU4BGtdmrhcjXutJEkUMKFlTE8GhkWUz0ChxuPQiBd0WOb+mj
	KjkUjA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbbaxw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:01:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a82728c30so7647285a.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797004863; x=1797609663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=;
        b=SzdWH5oVCthBXNW4rrGhioFNHEyiy5jZeCb1KpV+5JWuUejBARP3hbVEgZrd2q/yLB
         eUGvCc2KHiC2qkYQT9d7/2Muhqk7Fgw+dOBm84EjWzAjoTN6fQqEZ2EN4xVN3tsZAQqU
         Tr8RQ17sf835GIKjQT5vxK6U5JxIDo5AOZJOq9AWfFyT3guLARWu1Orvz1Nzx/iSkd/x
         9rlih0cozzyggG4ATfvjkbaUfw+sc9+6qgkyyZYfZqv8RkxGAM46Lcg5hJULs6BD7ip5
         L1YiuxPaI2NP+3Ord9gsGc3/SIN4m8x4kfP0D7lYsq8z0uS5mXOIP7HryoDcSDX4/QyN
         DZyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004863; x=1797609663;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=;
        b=Kq6Be7g9CMnk2H7QMaQWfYQk+Q9c/FD+PJecBHprC8ZX8HfpXQKean75J7jPnhaA7+
         nvGrg7kVwVO7UYyA7Acz0Kp22j0Qo9PExYFW7XphoMtNa+U5oJmqNCxXIwRkDUo46koL
         NvcWq7R7QL8A34sr0mcFGV//R0eo8+4J4mBDsuecM6PhIrVt6u1lTT0mO5X+yDBfzFCS
         s8CrfOiefiUgOc+iDkY8ukovhy+sudokf5UNmUs2TVP2GxVDhnW/FCBQbb8ngrmykAJl
         eWvKbdfiuFdd/xC+r1IZ54hFhwDH4S4+9n9etn3Xa5igVmSI8HRKgIAIE0hv6yuosEn8
         K5FQ==
X-Forwarded-Encrypted: i=1; AL+hErG5KCpkl7SBVvbs2fvW6nbQiBTtiEfpkl44gNSxvwUZFLbACIFryiNplqTZUnIMBtSIJG7/FETG/4j1sIc=@vger.kernel.org
X-Gm-Message-State: APuU4Z81KIRUN/WAbxaXsDV5KRfQkW/74IBtzCG7U81W63qv+th85Rzk
	LsQI3l0DELPIyC66rV5CT0ev4EEQ/QaSKN0Qvy42FflIar6X4+tdual/1GRHHPHShqrCmoP9Zav
	6BHVGuKUnAeR3QVU6KFNKEO3pFKz4twAi3f7P4dOXTAOABqMrnKu+QkLDL6pKh6A+/Lg=
X-Gm-Gg: AZFdTZfmDD/0pGPzsHJJkylqaVTpx7nRKI1vQOKnLMoz9VHTggbjP+Oq964BseaVnJd
	1GiZxpYCzyZRDiBxlmFtSCkYG4/iONApWT1RSAAxu5k4FwHTo81ZgmHYolD2pFMoBt4r9H7LExo
	qOiSZom5BK/q0H17abWeYhXcpdYcPztyZ1NO2lcUg6FyJEbD096Ko/KWE4/pFpKuQprswA95kbI
	/mYYpaT7VQeSfAcQdIf0sdLZaOBvFGbuPgODuvkZgg3/jbQ3JfutwulK1MOC9fcELZ12qw3rKeD
	zXXqsM53adPc/vgsQ+MzZNaK7NpR+Css12rRI4doyMuuCO5C5QeluBeYOmRlhUng4arLazPjFj3
	Jal7jVqvIVzYFCwg8lbpgk5doNItkxfWouD7geRymQlsUGFHBk380PyfoXKI6mcm+WWsYfZs=
X-Received: by 2002:a05:620a:668f:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ae6ee3257mr416706985a.5.1797004862091;
        Fri, 11 Dec 2026 08:01:02 -0800 (PST)
X-Received: by 2002:a05:620a:668f:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ae6ee3257mr416661285a.5.1797004858620;
        Fri, 11 Dec 2026 08:00:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65e6sm95348266b.72.2026.12.11.08.00.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:00:57 -0800 (PST)
Message-ID: <4c592ccf-1842-48e8-8f3f-e5c65402377d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:00:54 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sm6125: Add CPU idle states
To: Majid Hajiheidari <majidhhdri@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Roman Linev <admin@mswin.me>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261125215550.1834075-1-majidhhdri@gmail.com>
 <20261125215550.1834075-3-majidhhdri@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125215550.1834075-3-majidhhdri@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: hjqA4zNN0Ha4p6w9tustcI2TlMYCqFEf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX0RnFCngx79YG
 9/ls36fQwhQhu4g1WeLcDN+k74/89hwAQT8guMIGFgfySaOe2G17QdM3W6BR/KAxFY/d4townW7
 K80lJFpxFIXfE6uLw31Rt2b4x3gJziaM5cUMx2qXzQlDMAUMQ/jTVCAHqkg5d09tFAQUexfGyTX
 6YKNu67GwIbxNzAO846QUssHrBILyL76qK4RQJNP0TgzzXB7GdLx66jqey53/MwLMt14N11i/b8
 WKKrJ8CPWVipDyGMbyRAvC51SI/gJfQsv6BpEdkOtbHnxY+SGnGQ6MMj3FfP8hjrH6hbpmmK+3c
 s4yqLazZNW0F6+CMB9dNsVN4CYAGaF+WqMendwQDomb8x6yF79TjXQSsmsAelwSfUCUr27P4p8q
 kEr7sRgN8svnMryg/f2AiyecbMI6OaeTVYz2WR/gn1QSHo6G4fQpY7yFWHAHHS0vMil2CIOMr8o
 Y4DYcBYPJ0w5d3ggn7w==
X-Proofpoint-GUID: hjqA4zNN0Ha4p6w9tustcI2TlMYCqFEf
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c1e3f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=IIRzOrr3bYH70qOWrVEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=mxCLXI9J2Rxn9BLtpMwc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX4EK8wxql9foV
 cdLOUVxoLlg6OHzfckEayJUYFRJDhxdj7Mo/jGT6TB/2XSd+EeTbvf4KqKsAwnb511qgKK4QXME
 BNArmqtWBz8X7w+fbL3OlNMewNo666c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110063

On 11/25/26 10:55 PM, Majid Hajiheidari wrote:
> Add per-CPU power collapse states. The downstream "trinket" low power
> levels use exactly the SM6115 numbers (silver: entry 290 us, exit
> 376 us, min residency 1182 us; gold: 297/324/1110 us; PSCI CPU mode 3),
> so reuse them in platform-coordinated mode.
> 
> Cluster (domain) idle states are left for later; their PSCI parameters
> still need to be checked against the downstream levels.
> 
> Tested on a Xiaomi Mi A3: WFI and cpu-sleep-N-0 show up in cpuidle and
> the usage counters increase.
> 
> Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
> ---

You might want to add the remaining ones (you can ask an LLM to
translate trinket-pm.dtsi into arm states) in a follow-up

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
