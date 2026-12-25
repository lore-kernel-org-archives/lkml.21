Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798209776;
	b=pgi0ot0g1AeDizLutnaqFvbE+NJ4JeN4gkY0XSHjLHCQmmMMG8J0Cv+MsN4CtGT0/Jkv
	 CVAtdqvWmb7zBWijSAOjsS/nEzf6ZA+Nrz0pj8FLTM4L6vAsQKVsfUKBzRFyuRC/bLY8Y
	 cmMcLQVvlHhTPruHKWkNuLRhF7rI0LTfrRDrBXV8btfbKgceJgmg6DPkCSaJhGtip99AS
	 aCOrX9JOQK2G5kLU0YSA52rUZD+ioRTAX1RIgzKZCcv1B+x1u4XTYWALlbctWTsGNAu0i
	 E+fLwkmVlauiwoiNw43a9zgEUxFTCdCN+T1U1Hu1yCod4wrTdAlENuqUveS9jkO0tlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209776;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
	b=5NQs4QonXlCd+hr47ORDHBQ0laSWGkihivu4gX3kTgZZyO80vH4NBvrcc94tFNUhII1i
	 gqGaXG6VccsEzos7sjm0tWtLkILnKMYL5dUm4js2/I/RBx7U3gyTdABzSsYBqBOBsLLdd
	 1qVxaJ3qj5iHpjlJhRMXHwyF/qbOORFIQcxfLj+c7+SKKi0IPugwEMhbxU5Xko1mNhBH8
	 MsikRx6aqy7cmJ4eH/lzNJiQcFR+h1ejfiPokHuEzrKLVlkseAPhKcqZdtaYz6oeafRE7
	 uOgZ2JySN3TUJlo9bLjopSAyKZDgnL4cRQEZZw7TwykcNVY7ckOZFDg2gJ6bpk4HhJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsUlDzq0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VN0kH19g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDBB606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EDBB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsUlDzq0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VN0kH19g
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCB1jF2535673
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:42:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=; b=WsUlDzq0bocEbHC1
	iLaKDg2AZ4rt2WG4pMXTkwNhttcY53Fjx3Oct2TTOXgeint3r1bixN6ikWK5l7cA
	W1cSaD/fPVPoORhV7T5Oq8531rUMnJbvtuywseakV7uNL7T0dyMDeqxj+kCYiRUV
	ge83n+RwZ8NOyUrW4iXG8emYwJluXNe/UWJfay3jhFe7vHWteoJAlZv4Cikh9G3u
	HvCScYMhi5cd7ZpC0N0B8N423Rn8vTChd8Ofcz1XvIwqlhI5CBzs6dum0vZFUse7
	y42/mm8tuuhkibnpbbwXgiL2bS37bJmFwaJGCMVBT3gBAlgSKHMMGJ3d9Kz0w/4v
	m9fmag==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992t59e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:42:54 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aac41160eso8596971eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:42:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798209774; cv=none;
        d=google.com; s=arc-20260327;
        b=SySZjxvezZoXehd33Zr+klnDz19Kl/QWR/x37l1ItfgpTlW8fqYV/VzbzkDyHbqNxQ
         i/QIrzhxnLiNroJviAdTEXzlkGA3C+Sm9mDmHxkcYc6hOILZjueVGQLClNajCsbEaaaZ
         w9EbgDWPF7o5aMtQCMRjd7+g3aJFND30tRDdDWkGkJF8zZ8BmXG0QVr34qyO8xTWg+Y7
         mNylnBJIiY/cGlpKKVAGrJ+Bs0tA9kgGFFpgc3BprN2mLxpjXQCsMQ4/v/Pc9ZupfYkW
         6KPvZC4fPaj/sK18Ls/s8hA/68/dYDoGhgWGIeBXNn55EHy4iORvo1VF1ywnuiPjF4eQ
         v/aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
        fh=HfNC0l+5xc4klxrWyjlrNtr+wk0SVKOFRfqrCGsS7DM=;
        b=rxVr5IMU9mHv1yYCpkpUHBJaY2zxR+8i4DV7g1exyxJDhwYufMdbPQm4kYV9fGgcYg
         RLhMzMlO5j7Mk1PvUUfp6GW1GCsGGsuyxGPGs0vFkInhHIM1cHtCIEmkmFNDMLfHg3aG
         uKviBDzI87uAB6SUkKwACuyUmiuIYO2ms5WT2vlr1aD1sMLgu4bI/YPjaXlen4mY64LE
         599r4/vW/hLMbADL2+EdOnxDefKfkusPsEADMlsHkfNg+Y3o8pcvcxMjBI2w9QoLEipb
         hh3Vscqar/Sfv50PGFDo4qW/7y04F4OuF4eja0NWXX8xhaHBIT6dYWn2p0mjs1k/Njy/
         45Wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798209774; x=1798814574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
        b=VN0kH19gTwPpSrCcweyU/VY3vu3lp2zpT4UNyKeUxkVQW7eSLCDlktjwAXOboRaIXc
         TUdKMlUqEu27Z3vucyJdKYEdZkyI9HgDI+mBjv1exwPesF3Y4K/I0fHDPsbmq9wh08nI
         V4m4A/xI4n+ysrd9WvPyEaNu6cXvqHeKF0I/T5pFmzEbmd5EGrJYLCLd9F89LShzZgdr
         Cnaq06jm9IPF1R4+hilAvzyUpK4FjcCtB6HWI2KWuy0uKO7xNIj25LQwphfGiwdkJ5V1
         so90TIhmmRGjioj6UJc4zsckQBb5ISBWy+BriCV44xWZozebRAjGP/DXXi+5v6A8nuKy
         lgpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209774; x=1798814574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
        b=qzwCW8Fe8gQtKsNEzYeDh6pOhuUsF/zdGp/L2q8jR+GcmT3HcPMYcNMwpODdgXiTdS
         WFDOjaIbOUJv7KaGlitf0deMbyBc4EHXPS96euJzdZEoZDjLgbeNPg9+cHzYPwmTzTin
         1dRxCovxHHWfE+8gaahXd3DcDzdsKj3M0K+ojFbHead8TYUVIYxGskMGRLZDSIvc7XtI
         8Ae1A2jfPKd6tGPPIcr3qoPVK40dr/TfpXgMhzb7CJx3/95cFxG6JNsrntB3Ac1CoPE1
         dVW8EvQkUkGxDu/DY/uLGewP5eNKDeWXsspdfilTw9VV55F+VRb4ls8tcJNG0n9QoPk/
         OoeA==
X-Forwarded-Encrypted: i=1; AL+hErHGiaGeTBDRp1D/v99mLdcAUNaYSQSgynQkRfnn+j0JlqWwdmGv2GhH4kdb0O8hPhYYdJJfMjUXGioeB60=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTCGUN7zdIzKNHjbZWUWWA/2feYURgHe3ei+zK9IdPwLVuS/Ey
	dQI3E1jkom974MLznWnWFveL1KoEMCqP4akF9XBlZTAIg/xA3DN8OV0Kd4TvgLrtXcrbt4YxuWI
	8nBGji6bPrU/0Bpyeg0ilJO2LKQ7hFxLg0ahKUwJxGEJ1m/23+9dY+qXGVODVYcwbnMBmxIKDya
	hlRhaRf4zpfnL88Q0X5ySJiQ8E+Dm3d5jwFqKu1VyoCA==
X-Gm-Gg: AZFdTZdZBKpGYbGAMz2L6avPTjBVbg/prW2ujacEDapR5UkI5hbmgBMAhDdlXR2GIfd
	/2tpnz9yXArbzKXU/vRnjL5YfD6rhE9YaACLUwOQd9wCPkFVFz8Beg62PZIYdPVEmIDcYfbK4bk
	1flLM+VQ5GLMvad1X7H55eGAMPYvL/idBTRB8Tc/LBrPefV1e0LCc3oUAEOnQgMIwGcw==
X-Received: by 2002:a05:693c:2294:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-38b1fc8a16emr21426079eec.22.1798209773946;
        Fri, 25 Dec 2026 06:42:53 -0800 (PST)
X-Received: by 2002:a05:693c:2294:b0:386:ebc5:3dfe with SMTP id
 5a478bee46e88-38b1fc8a16emr21426029eec.22.1798209773314; Fri, 25 Dec 2026
 06:42:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
 <20261225-qca6595-bt-support-v5-1-e46f548b0d61@oss.qualcomm.com>
 <20261225-sweet-therapeutic-dove-2edac7@quoll> <d4f52cf8-a597-4630-9e85-6027e1cf604f@kernel.org>
In-Reply-To: <d4f52cf8-a597-4630-9e85-6027e1cf604f@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 22:42:41 +0800
X-Gm-Features: Aa3M54oh6F50X8Qy_voS8PRJg07ZXQHY415nTyaXCBnx3gbjc6jG2qgJ9VPLrnw
Message-ID: <CABEgwVNGHVHhXpj-23ia6pE+613EsoP7duiFp3dOpok_yoOwLQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Ui4_R9Htcmj5cVv9TSLGkgiFKzdepmmd
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2e80ee cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=bFpduCsOeZ74tSISwroA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA1OCBTYWx0ZWRfX5IqvtjsAJov/
 eZqvM8b5E59OK+mv18nYl9IuEYUPZD3hbq/VKBq/V+tz6Sen0nT5b6Ab07SuErA0z888IlsGP8f
 bq52TWDSbCZYnRR18xDivgk787XMyts=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA1OCBTYWx0ZWRfX4kcpE/Q0OmEB
 b4bibunAqaJ2oT6ushLI2cAXIntvJE+Lhv8ezDzmisVZvnx10e8l2wIeJCzmrQi2O8+t5OvKrEK
 3+W7Jh9QOyhmE6BxonVik65m1YFgfvRWdRsAqlrcYYBgY9QIXV9wekQBwemd+KVFoj8LSR5MRB1
 Jn7dGKAc38Q3FwSnrapOtzqnixcxLc+CppZtGyu9yC2u2CmF7mZ3bqKRk43UHUlFL3pLfJbLOdJ
 1F/LMTVZ5ktTIQdczU+S/8SFB84HdCJhYEZMC56FFfeU8a3vnsfBCgljze2e8aUEYWPcS28Eujw
 rUygs1SbTfOt5PHYuTELzhdbH1JU4rgqT/ieX1XU8ytgS4nszERumvXhXZC6Bd7sd4yqBCfasg/
 6SuT85lTB0dYJ2oFJMp3DzudnwRReNh9akZprQMfaeiXM4wgH80XYzjX8eLbRvgoboRTl4k+doF
 vUKDKIpaGmdZEcpxsbg==
X-Proofpoint-GUID: Ui4_R9Htcmj5cVv9TSLGkgiFKzdepmmd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250058

Hi Krzysztof,

You are right, and I apologize for not addressing this earlier.
I misread the review comment as flagging missing regulator entries,
rather than asking for a hardware explanation in the description.

The QCA6595 is an M.2 Key-E module that draws power from the M.2 Key-E
connector and contains all necessary voltage regulators on-board. No
host-controlled regulators or enable GPIOs are involved.

The description in v6 has been updated to reflect this:

    "The module draws power from the M.2 Key-E connector and contains
    all necessary voltage regulators on-board, requiring no regulator
    supplies or enable GPIOs in the Device Tree."

Sorry for the noise across multiple versions.


Best regards,
Junlin


On Fri, Dec 25, 2026 at 4:24=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On 25/12/2026 09:22, Krzysztof Kozlowski wrote:
> > On Fri, Dec 25, 2026 at 10:09:39AM +0800, Junlin Zhang wrote:
> >> Add device tree binding documentation for the Qualcomm QCA6595
> >> (Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
> >> controller in M.2 Key-E form factor. When the PCIe device
> >> (0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
> >> automatically creates a serdev child node; no regulator supplies
> >> or enable GPIOs are needed in the Device Tree.
> >
> > Why? Device takes power from thin air?
>
> Not mentioning that you GOT already this comment from Sashiko at v2.
> Again at v3, then v4 and v5.
>
> So you will get it now, next time at v6, v7 and every version you send,
> if you keep sending the same.
>
> Best regards,
> Krzysztof
