Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212703;
	b=f2WeHkK/jvnEKwJGYJqE6rNEarxTjjSaT/zHa+ol0SV5tVcFE4ui4TrTuoOa06Sf9wwS
	 UAX8XcNOby2p8FrvLLs/hViPVHUX9VbQ/31nwY3De8Rmr5mmCYwNgxrbhjzS3hLYvowVu
	 6bvt0m5UyQxkOZsrPy3DD10BDlfe5UovaZ8OguAZwvId1UuKc6TEUEWRClIW6P7PRw+xv
	 IgChieL5uwm1VBHmN496vsI/NWkc1IKo60xX9WRPPv6K4HEUgfPxV1gK0qrbS9oPIV/0F
	 FJTalkdoAfvOYjDO6HKnF4tHnXbDJfC0Ucidc24zqv0bpx6lfO32HNCUg/4m/2r4Bow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iZN5UfeGSU+l+CJP9b5BXZYraCGlU80JU4yvS17w/5s=;
	b=ohVFooLkq6KWWRm2SQBJkSa0EnleWC1JYaGld51H1j0Gjcs1aKvYzNlZXdT/Wx7SXeCE
	 0o386Yne9qy/iRMqw1ipuZjRjtKzshLO0rebALb+IEvUjWssBoRTJDYz/lgKw3U9qeEkD
	 jARL5+nF30UyKO6xta5slpKMOgDaGkqpOyFniCdG9J5wbXYYj5+2givQ8QfnJOKzbGm99
	 sBoKt1K+jcn/BxVhin5qiq1bzyJiJ4v9flAXs/a9yzxaI4Eh7Kv0tmAYaXaq8aBqeMtk1
	 elSPV9wJNP7UP0W0B0mwnHnxoBTMFo9hMssinae6lVLwyBVXvEfsfahvy/8i2zVhZpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVSsVrE4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QP6YKq4W;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9CB606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B9CB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVSsVrE4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QP6YKq4W
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BeCFM2382915
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:58:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iZN5UfeGSU+l+CJP9b5BXZYraCGlU80JU4yvS17w/5s=; b=nVSsVrE46sOOYzQO
	RS+UbVOgsc/vYrBnZPOcShkC/f7G/uuZ3PaDK+ldJBo13X6QA+P8zJi4rTik+ipv
	vM2ILr1PZREVpU7U7EyYac0zpStD/QRj7EOnxDG9Qeyu0PPhxL/UCq6g68V/MK93
	+X0pi0YmfLl58WK14/mE7CEmAwGJz+U5++GPNfR+Bf5zUn7Uh2mRm/crGNeaZqOR
	7u99BHkJyfMZ6UgZH1e8BIJpS+id/dk1G3t4yQTDI8hq3BI+qHPhzc4FGv7ACxVU
	LhbfQMlb41z7b95yZca0iNc96ZLu7DYvc2cw/NTKYPoBNRY8yZdD1oEvumk0v2Pt
	DVr4jw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9k73f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:58:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so1447100485a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796212701; x=1796817501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZN5UfeGSU+l+CJP9b5BXZYraCGlU80JU4yvS17w/5s=;
        b=QP6YKq4WK5fb1siDsiP1UtTZ4hfQTTWuaFH9AC8MBOIT1CxbiO4HdlyOqIguVQes+9
         MNiZRZamMhwkBKW0xmr6i+3AAh2eCeSxdxHQGjRSrqI4aL9hOU6q9bFDZ56vKHCuLr5Z
         q7Btv5gg281UqBEtj+6zY9fgYhUe3wVTpOa14pmBWbcd4zoCFJE2UdYlV2vA+ZtQ2kXi
         ds82GoqgGsDAOGmh2VWKJJO/2+NfAnAojm6UUPLsmmpyrxwzzScjvWMW/FubtjGJkTp2
         lGzXJ4hCNx5oUr10nngEmMCEmsPg01VorvzAFzglTAXh2NS41qKMjtTVxW+JKPF+haaT
         Xzjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212701; x=1796817501;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZN5UfeGSU+l+CJP9b5BXZYraCGlU80JU4yvS17w/5s=;
        b=KHecJU+ur91KaVFfbazWb95n15/V7vdGkEnNA61RZ2jqWTZ8+P/8/4ouADhqdPULup
         tAF4b2y0GeiBxI0Rsl3cdohR16NS7xAyWI59gArr0bCqDlplXE+GbVum0BjurJzf68DT
         hjRJdE6PAwpcUT9aRUhrq0AKF++flujoQbwcPZHAEJlWGen/tfL2fnPWlieRz29d1Icn
         ZUaJMHPN6snQfXMDG5TubznofqjJ1lA1AdJ4nMkWCplK08yYTagdsEH69DbLf7vsuIC/
         VSE3V3GWNWgVLNjsjZLXKAHNE2CdoAR62hKl0VIKjRRXJgs8E6PR1xtbvBHxXBMCjsqX
         qtcw==
X-Forwarded-Encrypted: i=1; AL+hErFC9kRYcofxmvFFaGlekMPhUxr9GyuzoewV8kBg0b0jiGsC45Zz8muP73ECjGphEd0pQFrOS/skCKR3VIw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xDnkh2LuOiE5qZZy4963BdazAOmByENz8onAbpqBjJnjGoRod
	3dvCFSMCF5y1gxtpTHaXvWVyKwWbwXlvL38H34gJpTm7dsS6+pHUeP1c3l3n84RtOu6JoFrgsS5
	OJdJf1FPYcfGeu5ePO+MSDqVHEwproKCNa5Od0uc3bwzNEh6sxYR9DwMs8Z0+I2vx8pg=
X-Gm-Gg: AZFdTZdmdYIRejYdc7BNuT6magZemvQPJft1fp/tVSRFx0b6kw/wDuRWT2s70YzpA31
	nwi0qYGasLsZPIOOBwB6aI3rqFA+QkxxV0e9IYZQGqaAI8S7pWbX+MlFWfYbReT3TnK4YHyrhYa
	Q5lxNQtaSuTWTUxqnVMD8bv6lt6LR0zB4eBmN8J9kqakVR6ttRppjwuHBxlVICAPpmMT3eMA/8A
	NFz0SwoT6kBo8C7R2KGnyalyYD8K4XuB4yvKyJdcnhHtp4XphyhtgW+u55+m36NkyLYd96z/XiI
	QyOOwCqw2r+/mq7Cm1EVT0A2xFkJwxQdgME5anSXhBSmIBh40RzBDt732ESB9nhlG1wgZrqyJYv
	PATyfbwspDR1qbM0TQtR4UYpgpYGUvtWaIkbKawujW/03ljYDSwSda/3Qev1zbk/pdFvLFdd5aT
	vs
X-Received: by 2002:a05:620a:2708:b0:93e:7944:b869 with SMTP id af79cd13be357-949bab1dacfmr7081067785a.42.1796212700742;
        Wed, 02 Dec 2026 03:58:20 -0800 (PST)
X-Received: by 2002:a05:620a:2708:b0:93e:7944:b869 with SMTP id af79cd13be357-949bab1dacfmr7081064585a.42.1796212700315;
        Wed, 02 Dec 2026 03:58:20 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm79039228f8f.16.2026.12.02.03.58.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:58:19 -0800 (PST)
Message-ID: <9d8474c9-dac5-4a36-8bc9-0b96a606dea1@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:58:18 +0000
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
Subject: Re: [PATCH 2/2] soc: qcom: apr: Publish GPR callback before client
 probe
To: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mark Brown <broonie@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261022144130.2443667-1-mohit.sharma@oss.qualcomm.com>
 <20261022144130.2443667-3-mohit.sharma@oss.qualcomm.com>
 <bfd794ab-7c62-4627-9c96-44a8a3bf5d3e@oss.qualcomm.com>
 <20261202115458.3298480-1-mohit.sharma@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202115458.3298480-1-mohit.sharma@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b1007dd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=NfNxyCbOeKvCvTY2FrIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfXzpcBV/jsLc44
 UuEKFpEKECumkeYgs1Tuzug+KC7mSNRxKyWTmO4emxoBtD3ldQiVWks5gG4MgLflTkPUch2/eFi
 C2QbQsfUKCqZNxNTiCqMkcSTNYqxMmc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfXw9Ty53rhdr/h
 2vp8wcz0O4tGuebHoFX6dkP5CH/XK0WIzUhJscOIVQW6446aEdmpBrw6p3geta96POJf2nCwIVF
 JmuoZTkqBZFpcxwcvSd3PzR2aS+4GsQmfkVSj4eoTTPkofTPBw2E92CgTh6jce8Y0sqtrGJwvqV
 c+yjLe4qYh5e6X7gcwKrYrs5+BE3YxsW4FQ5OXYC7EckLOFuhzhH/EI0ygH6BtMHBqxC5UnqOXT
 +iY59L290vkdwf7rIAUe77zKgJiGcdeEIOiqZfQnLKdT+qIHJYATcRaF8t7B07zegTKViMsG/gJ
 MJBiTg+V5k03Ivo6pLMAmfz/Gnx6OuoRg1RrbRF0rGMWGoMHjmgqRqCBuy+gfI+UMCzDisNbOLP
 mb6OHeGYNY1Y1h4OeIxsR7FFf/zwkAyRq4MDxjc6RhFqFRYBr3ZTTw8Bq77xxMfv+GrV0Sc/rcu
 K5moGd9ruFFeZA1jn8w==
X-Proofpoint-ORIG-GUID: heIxwID8hlPHv1AhKa9CDUHjdOq0nlI2
X-Proofpoint-GUID: heIxwID8hlPHv1AhKa9CDUHjdOq0nlI2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020047

On 12/2/26 11:54 AM, Mohit Sharma wrote:
> Thanks for reviewing.
> 
> I added the PR_TYPE_GPR checks as a mechanism to keep the legacy APR paths
> unchanged and avoid causing regressions. The GPR RX path dispatches through
> svc->callback, whereas the APR RX path resolves the bound apr_driver and
> invokes adrv->callback() directly. Therefore, only GPR requires early
> publication of svc->callback. The matching check on the failure path only
> undoes the early callback publication performed for GPR.

Please be mindful when you are using AI, this seems to be done by an AI
bot without any context.

--srini

> 
> If removing these checks and using the same callback assignment ordering for
> APR is preferable, I will update this in a new series. Please let me know.
> 
> Thanks,
> Mohit

