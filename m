Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832383;
	b=st2J9q16VDyQU5qzuXFForDcNHv/PsK4iYrwycS251f0v/iWAmZ3EuKBXM0EZiD0my3s
	 e+8iO2pFY+79kZnKQJsQnfI8UkefPx+E2BkdnwKtSKLynmzzkbHniZkHwsXquK7y9KpBY
	 Hstaj66nD70AL+8oZ6LMB+ydt9Lbu1LlR9wD+LfWLX1Q72hULnb3nFwHSfGfT9pblHeSo
	 ftgfW4UPNvwyJc9DgCQvFKRs2iKQJfzmumB+XDjV1LzYPFoHiFAybqOE6DR0NkCF3xHSn
	 w2NCMtvvBf/jqEYVc/1hNE2mZQ9txM846FZOk0gCFZob4cAZ57zkARNJAQi9Dk1FOww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=;
	b=yjgd5SqJGYWP3rQH1qFbqn4jNkeC0GppP8SWsvxcNSHsr/g96EUtf86A9FbaHRlhm4zp
	 WFjSiXoeRZGrWERHZam7Ua1SDvqB5vFzAvVLepyi7ijftapgk+xHJHFi5v2qms/yAC0y5
	 CKLR41u+EKMLacyfGL2kh98EhtFj/L7UQUZvETNbKWTCSyI8GMmy1jOBtkFepwRWkfUyJ
	 L3d/cVtt7MQ5/ThGLfqa8//Gbkw0pJdF2wyCGBxcHdYclbaf9vmloI2jxEIml7O0cfm49
	 SeAPfKMjkwoDNAkSHwpcFW//nYRg03jvNiPZt7KJi4UO8+nCcDJX4NJR2evDnV9Dlig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N2stc2Nm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NXT0S6Ma;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5AB606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N2stc2Nm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NXT0S6Ma
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4bA4S2356445
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:53:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=; b=N2stc2NmZQ0FNH5H
	Drulys9r2ZW9RLFnwCECSVjnV1JjnqzXIHcTPdXzJhi+ejjJ+WGtKSqcP4/uhFpq
	rCXzK4lf6GZ9OkTFQZHC4hCCsTSsvMuIQVN1iXRxjGX22eX7VqedOogiuyoFwSwz
	prj4DLat4haGXhvWluv2msGb0pvzaW6GX9YzqXn4xpNvUVUdzMWU5e3zRIDC0bba
	/tZjWil7Lxc3AbjtUuVcRrADt6PojQcxMtsWPhHD50+a7r6wEiI9zyH8lSTyH4bG
	TrudL2vvQVCykErS/mI8XRPCcoCZ5pxeKbeGoRSciqD3dKFmefWnkGsLdHfXqUuw
	9p1mSA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6mxrh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:53:01 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f712ccdbd2so6648715ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797832381; x=1798437181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=;
        b=NXT0S6MaK9v1pQoK8BzkQpQ5rKtJlJoyIACmli1prtgHUpJTBp7kT62JjlR5TIDPyW
         /8GGBtjB54lR7jz3Lw3XYnthCX4GLx4CN0HtEosgXioT2zyATNYWaEsDGtaqY3kI9pAk
         5tyy7Oj6G5z3skxWdywjx/XEu+mav4wP+kxQPiDOBB5aM+GMt8GvZagiT3Lvhr7qEcqs
         b3oq1dwLMV08a+mhLcmj5QK1Atg/SzMsIu5cP+qHuGvIO0ZPRogcHdtxIUXTk2Fe70Td
         DEgKHbgBpaA9xasCsi2I0EoZwvUszTwo0lwIJW+hhAZRkdfQDb8rD5FY7ANpbWouIOOi
         SJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832381; x=1798437181;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=;
        b=MvMQvrsMqzY48sr37EMi2xOfQsKBefdmmg4JhCuoYcUIuSc0yV4r20ZHPDK/+8L5/q
         MfUQ7uqNEliRH4zF8wV1hzwjd8ef9KSZEf4M0g+yLGAMAG3xobBWn93CoFSeEkJzqKN8
         S/+EHpwgkMaYkX3jwU6E+9vCrJqyw0gfO9oSiRTZGb/XGyq648NhDN4wyCEHInsCmeve
         V2665eh2kzLnE/oSAUFS4TKCJ2imnPD93Lyk+Smp51YWXBe6z3E0Zy2ZueesDPAFkya+
         qvVsSqD6/RiDwCWjLnMU/jpHPI2MmfH+zkjrZrkPZNYj6gTnzhgNyMpwR3aJZoPJRE97
         DC6g==
X-Forwarded-Encrypted: i=1; AL+hErFlTk1BghwUg5LDhIEzDMVvWYowaUkOHFwuXAA75D8DfhLzXXjJoFtQX/nyamOpZIkotrtQuqlSPb591BI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMrYTWtOt/SsX02D1+my1SfAmZr8ZakCb2clSiZS9bdiHeXwAO
	g7u65CgnWMIRP+vNW/lhdHZZhsRffM3QhRUukdTCPUKqjCGWweg8mC9ZAH1H4TWCb0bBwq9BKJG
	bbRAy4ua71T7gpVzSYDhBXKFr6TKWLhFSQ6O+7TIagEbIxaFh4g8660DeoVlB9gw1yZQ=
X-Gm-Gg: AZFdTZcsajBs7bxqm2cd1CPJ2wJDtK3Gh9rN0LkmQFMm+v1EmeJm1Ieh65f6eaWlYjo
	GLl4kyJ/xwB9BHQOj6nT17pFFvlbraIBIZjzS2kvCiEXyOq8pwEWsZRqvDnn7S52dW/fXY3Ja00
	7ouYP8VxpOfrBFusMoytt1hXuizdiJWVCtTz2pqJ4Ylx35BTRdMuAwiMBIy/XKVQ31k0ao2Zm8t
	niNtnwcdZWZo6wfOWRzDTaPalZDRzMkyxyyALOYBQiGt1k6jROirm2U5/LuH2IK3HY55fi0f32h
	c3th6tPY8vex5by21Mv6/L3AhAImQXAHu5noKzWvzO3yDWLVMqSLtIOaETwg2t5SQNsPiCrbjzo
	jhVRrjBPcjp/Qfnuw1qtuHDEGsRjBp9qtuaCd0PE9463Bo5kzRU6M2T2lzmfkLyKsOpZ6ay37rC
	/xTOnPidTc8g==
X-Received: by 2002:a17:902:e544:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f58cce4407mr48841865ad.59.1797832380483;
        Sun, 20 Dec 2026 21:53:00 -0800 (PST)
X-Received: by 2002:a17:902:e544:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f58cce4407mr48841555ad.59.1797832379888;
        Sun, 20 Dec 2026 21:52:59 -0800 (PST)
Received: from [10.218.2.197] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm29469695ad.33.2026.12.20.21.52.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:52:59 -0800 (PST)
Message-ID: <81bf0b76-65e1-4e53-b719-343b99bac0f9@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:22:52 +0530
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
Subject: Re: [PATCH v4 1/2] irqchip: irq-qcom-mpm: Register MPM with cpu_pm
 for RPM notification
To: Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261118-b4-shikra_lpm_addition-v4-0-46ee87e22576@oss.qualcomm.com>
 <20261118-b4-shikra_lpm_addition-v4-1-46ee87e22576@oss.qualcomm.com>
 <154b04aa-8aa5-4110-b452-a5bb689471b8@oss.qualcomm.com>
Content-Language: en-US
From: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
In-Reply-To: <154b04aa-8aa5-4110-b452-a5bb689471b8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfXzQBqg+M4H5Ws
 zPgkXGbQmv7x1Qm/sWM5tla5d4T+EOI24LAqLhsZPrqD67RjQxVYPFpJfE++hJCtl10cyN/+Vbq
 PQEvYWX9dL0t73v75hc0M4NDieFC5qEh5kLaujWWWLjWMLP+JKwbomf1DkcGc7B5kW9CuFbKEHe
 1+uFkIkZDAoscBgCFBVwL010dD+K14W6BFTQP6yUh6f93sWYGNU1A/TJgePWu3Z/GNqrRPtTr9Q
 yuBSxQ38bqu7T2qUSv9noRA+pG4btFu0hib4wvt8nQOzFcdZNBvneUi5DPPD7jOKrAuWAZ/2YHW
 V5KGp5RLrNw2lO8yEnc3pX4heH/J+o8+ImL1QPUy/uQILgzgOUqOs7zI0K7gchLoSq2F2ncZcNv
 mvEIy67GQ4YZ4iOjY4yw8mwig+c+2yw2F67QDhYwfR/s2L4sjDf19EdAxLIeUFjHRAnBVPOChJt
 2TgaIGYGybQaI/LjIBQ==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b28bebd cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=PQ0hFc4EjGqxCFXBQIEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 4UFkE27ShKnQ93lD0Y5rxSEPamxzDnQD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX5al4OQ8jCgb7
 3jdm5cXh9mwLmgeb2AJRTa9L9aSU9rfjUpeia1r0PuA69/fg+NOob7PN0OXIKpWDhbF1KXP/Q51
 0cLAeUYJyMR52g6Kj0IbBpgLTZ0R2L0=
X-Proofpoint-ORIG-GUID: 4UFkE27ShKnQ93lD0Y5rxSEPamxzDnQD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210016

On 30-11-2026 14:41, Maulik Shah wrote:
> [...]
> 
>> +
>> +static int mpm_cpu_pm_callback(struct notifier_block *nfb, unsigned long action, void *v)
>> +{
>> +	struct qcom_mpm_priv *priv = container_of(nfb, struct qcom_mpm_priv, mpm_pm);
>> +	int cpus_in_pm;
>> +
>> +	switch (action) {
>> +	case CPU_PM_ENTER:
> 
> 
> CPU's exit notification decrements cpus_in_pm without a matching entry, for the case when CPU is already in deeper idle
> state when the register for CPU PM callback happens via MPM irqchip.
> 
> To avoid this, one possible way is to have additional cpus_entered_pm, to track. 
> 
>                cpumask_set_cpu(cpu, &priv->cpus_entered_pm);
> 
Sorry for not replying earlier, I have taken these inputs and sent v5 for this series.

>> +		cpus_in_pm = atomic_inc_return(&priv->cpus_in_pm);
>> +		/*
>> +		 * NOTE: comments for num_online_cpus() point out that it's
>> +		 * only a snapshot so we need to be careful. It should be OK
>> +		 * for us to use, though.  It's important for us not to miss
>> +		 * if we're the last CPU going down so it would only be a
>> +		 * problem if a CPU went offline right after we did the check
>> +		 * AND that CPU was not idle AND that CPU was the last non-idle
>> +		 * CPU. That can't happen. CPUs would have to come out of idle
>> +		 * before the CPU could go offline.
>> +		 */
>> +		if (cpus_in_pm < num_online_cpus())
>> +			return NOTIFY_OK;
>> +		break;
>> +	case CPU_PM_ENTER_FAILED:
>> +	case CPU_PM_EXIT:
>> +		atomic_dec(&priv->cpus_in_pm);
>> +		return NOTIFY_OK;
> Decrement only if enter has tracked the CPU.
> 
>                /* A CPU may have entered idle before notifier registration. */
>                if (cpumask_test_and_clear_cpu(cpu, &priv->cpus_entered_pm))
>                        atomic_dec(&priv->cpus_in_pm);
> 
Implemented, please check the new revision of this series.

Thanks,
Sneh

