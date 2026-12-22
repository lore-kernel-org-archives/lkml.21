Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957359;
	b=VVs/0lmAduOH3cgU9vtypSZYUHzbCPLW5kMVTajCNJoj3VGJMbrBznN/e5w/ed0+z62H
	 9YaFxrNwPuGogQYwYgHMC/OY2dreUeF+oDR7MudCSvjzzOMENd7NDzhT+eF6G29oreO1c
	 sYFl7tUISge80oPR2jEWONQMc383eBahgJPrtHLESraLoGG9Xred3i3FCz/s33zS28USr
	 zRR2u8zR0l9pEyd/6aApyhCgwvJKeXnSE2Ko3xlGn4+4wkdlV4Pnp8EvxOizwa3+etLcj
	 HF2v4Fh1/Ungbt7Q5OdVP8cnYjiGbe0Lrael0il16E2Qh+y41AG1flaDSZecv4TglbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=;
	b=i8LpGK8gYhHTbaGYKblQRFgxlUBbSEc3rpaB1zLADGDcXD7uvAiM7cpo/U0OJipCL8ba
	 iU1b6+usfluv/4NlCSkmOor2v18dcjLb8svp0kvf5w5JmTymau6ko/qeJ0+z2nFCzidND
	 fEUTgt7GtaWgyRgtByNO6GKOZhHQ9NBeVSoJ9I1X5996SBZVQLi6S4Wo+I+KYC1Zd+cXj
	 SSdje6b6myU58MU+4Pzg/8PFF9U001+AfgYd9P3b80EXBTnmJz2cjRpJGzzJ4zASrAPF4
	 CeKN+6uF7RGN6P+/tqH9ehuPphLHtUjp5wA7l3kO3DCHwcxFzvG3KTylKblzdkYBeyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMnunJw4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iHGigiHk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617F7606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 617F7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMnunJw4;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iHGigiHk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELNo71773710
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=; b=iMnunJw4Ty4frJr8
	G7ILXIheQT8IDYcxAr6eTE3ajnYG92XtMAe5Pwtxeypu/LcvZeuCEK3KhijwA77c
	acnByp6VHDD9IlGmZ7oriBmJp7j5nAYDm8E8gmgLqLX7eSIyJIE8If84ifkpigkM
	K0NP081+TcpnmRWJweI7EnP978wS0XEURbTT0Hr61oaL9A3WBGUlXyHChsSt3fpl
	CmfUx/i4wHeXAaCKmczj6VyeukDYhCuwfOE1GxmhKINsPkO5j0QTQXNoHxh8T60Y
	tFE3WfBwfafWOfOPWmRgznyLhoQKBqmJEDZyzsgNaIdOQARXUZt9GFGkdJeOuVA0
	BfRLUQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqrj0p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:35:58 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f76729f505so10585885ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797957358; x=1798562158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=;
        b=iHGigiHkMpcFdzCDSNuqQCW9aUl+W3igZoVikpb0qNaBMcUZxl02RwjRuhDVgtKrph
         8pGabQE5PIyxzOz7iwRePavuLXYZrzv5KyAkOV+kelCkSr0SeFBkxBCf7P6P8QeBgEm7
         vZ3RlU9VVwyQHjnuojUX5DT8p11U7KBC3WyTMy/RnZriKYM5QuhsIaT4eAlLwEAQDXz6
         g9Zkt6MMt5NnmSSDX3rlCqrsJZ3FPseuumoYugP9cWRlK42x1zDtpfY+bT7QrC3swR7F
         b2h5oAS7yorIPVzynYwGg8WbmSli75ZUYJoOtdqcGK5no7ZQMqjMmwXoNnDpuZfYJgJv
         8UOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957358; x=1798562158;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=;
        b=gM8DQ72dkc5xHtMpTDh6piqMIYrJ5wu8JxMWiSLdNZvnJ4vgwwysyNp5ckBM+OXeUH
         ccisFkCJeMv+ePM2/ptL63SEhQ5XbQ4uI/peFvcvKxbJ2RtDAkNkB/NYWwKJNq8SQCwQ
         GeYiTHUbgZsJS1E2MV6kGPYSrSS7LuH+WZ7LJRvdBDaTJSfe3d6WCJQkrresBxAArX9N
         ViPVh8sqh7KLJYjYyJiz4SeTQIZzxXi5lXcCoY96PFpdJ0iH1GSh1L6Nlmo352vxTy6D
         aGhcj5EpZutWIOCXAAw1fqQZOnDjSXG67A8CHO9DnmSESVs3D2LVKcQPHGg2WDc+ReAE
         /MTg==
X-Forwarded-Encrypted: i=1; AL+hErEGirj0IUJczCqHlssydHh/4INwy0630Fu7lRfGnrudjcLmJeU5p2e/Z1HUNt25ShJynYuQJovXfTSB2E4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2enn3WQzNePL4pFQZlb58FMmnoDVtbNmWzLbc6GavOTREoPWd
	ZS1/doyJSEdGDLBYOVK/8F+j8t4CyPgXsmmzVVCMroxwpgCHyZ4F/3ObRhNsvdzBNin7hAeWnH5
	obAt3KbfWguJHC15KyB2B90y+iV9EBp4PGlug8AIH3lrpNNG5gT0aJau09LAGZ/viyaM=
X-Gm-Gg: AZFdTZet6xqevbOia7q4qYKaL1CIPLNNkiVhQ92VedEWNwFdbKsXBqpRdx3ioJuMj4i
	yRrDJaZ/RBNaxMKg3iBfoOYwx2xHxteiPybRU5poGClTStKUZaWGVdec0yixR8FR7akLm7XrFTF
	iPHSwANSB06CiFMS7yecNyupUkt6gtPjZk4L8bvV/pRZV0S2dLsftZzyDpxmNkfYHxX7JbLVL5S
	Ur5+I/7uGGve9D3TS/BRbmTGUBglRlia+DnmbNnjv6vKS+xmhje9MRuzZnRgyJOckHpAqyhGGH4
	qaZxKtnSXAGa4/RmfcX4RjDkQ0zel9DcctcZDDScZvwZz7sdjtTh2LS0Nzd3nZoGPbHcKd92CnW
	dgri3N9Ejd3Wshh5UcXgR0r1auhCBiLgnoiyOo1MiW+vNC0aoRm7NrT6xqjCJctHuKrbHq1x97J
	Oy/aVDXtY+MI1azQoogQ==
X-Received: by 2002:a17:903:2301:b0:2f7:41d6:23a6 with SMTP id d9443c01a7336-2f772327f91mr23798015ad.41.1797957357551;
        Tue, 22 Dec 2026 08:35:57 -0800 (PST)
X-Received: by 2002:a17:903:2301:b0:2f7:41d6:23a6 with SMTP id d9443c01a7336-2f772327f91mr23797905ad.41.1797957357068;
        Tue, 22 Dec 2026 08:35:57 -0800 (PST)
Received: from [192.168.1.9] ([106.222.231.138])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm18555445ad.18.2026.12.22.08.35.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:35:56 -0800 (PST)
Message-ID: <b36c252d-69a4-42e7-8495-b3bba46ebc58@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:05:50 +0530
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
Subject: Re: [PATCH v8 1/3] dt-bindings: i3c: Add support for Qualcomm I3C
 controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, mukesh.savaliya@oss.qualcomm.com,
        linux-i3c@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
 <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
 <20261222-glittering-chinchilla-from-eldorado-6e5c27@quoll>
Content-Language: en-US
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
In-Reply-To: <20261222-glittering-chinchilla-from-eldorado-6e5c27@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6yZf8sL9CTzjHohLGABDgrbqOFCp5Qw8
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2aa6ee cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=c3rLT8g5qVy6DGLczvto+A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=4MzuqnXuDWUKXF-DoV8A:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: 6yZf8sL9CTzjHohLGABDgrbqOFCp5Qw8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MCBTYWx0ZWRfXwYccMwSvLdPo
 Yjp/HLjJP9EvpwaCVdNjaEwPmxx2bEQaLhajIUeet5+TaG4rroY7szOJHKi7ylsCxKDEQKNNpla
 +GfPnH7PfvDydXqog2XQD92A6D3DI+M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MCBTYWx0ZWRfX9P51tLU4PG7G
 rKTp+F/KOKplZa2xI9aEjBF0JSibsDU+iXATiNYSKMxs9QvalNn+vp3bf5L62Wq9xaIfRFBFXN2
 yrwS7QGC0f2j9X+59aMp+OMlRbvctc9+8rLu/oAhTMW8eWuVX8qlAXXWc75GEXtSmmDBE8Kg1OY
 0hf9nRD9rRj2JPUd3SiWo35QIHvra75O6NXwvdcmPINzQZHjbwt6NtAlhxDweO6MulTL0cjlt0j
 6gPZJRSqVNwY6nG2f1Y0GY3YIKqZi2c0MH2oJtvR9NNxFTFrUO1ayl1lQ+iI3Zsuu3tAq/mG/vy
 S685XzMxcNkX/Yr/6sekj96QN3O8dndkV8IdcrnqbzkbYXyrnKnaJibkrEQrWjNGofZ0D60/zG6
 WoZLsZAyVtZqJoaph97ZVHxBZHZUuvEVBcqc0T0AjJJfudhh+ZSbk0P5dxZtCFrevH1Z10BPk+u
 5KCL/pnOBw5t+uvvqXw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220050



On 12/22/2026 1:36 PM, Krzysztof Kozlowski wrote:
> On Mon, Dec 21, 2026 at 06:49:29PM +0530, Viken Dadhaniya wrote:
>> +properties:
>> +  compatible:
>> +    const: qcom,geni-i3c
>> +
>> +  reg:
>> +    items:
>> +      - description: SE (Serial Engine) register address space
>> +      - description: IBI controller (IBI_C) register address space
>> +
>> +  clocks:
>> +    maxItems: 1
>> +
>> +  interrupts-extended:
> 
> I don't get why correct binding is being changed that way.
> 
> Best regards,
> Krzysztof
> 

IBI_C initialization is required by QUPv3 GENI firmware for the I3C
address phase, including standalone SDR transfers. Without it, SDR does
not work.

Earlier revisions described these resources but did not initialize IBI_C;
v8 fixes that. interrupts-extended is needed because the SE IRQ uses GIC
while the IBI_C manager IRQ uses PDC.

Thanks,
Viken
