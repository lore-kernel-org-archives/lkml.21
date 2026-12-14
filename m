Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248219;
	b=AAIrIsF0enaphSxabLkBk5ACwaoxMw9d5xWituhoHELmeip8TNmnYPuizQDo2h9Wv2mI
	 8IOJnYWDG+D+qJd3h1lxn/rirR+VrbUlsRPU5nXzkYoMoRJjTTeKr2x4xRCEHAOH/VRHC
	 TeWoSp5Fx1pZTv0TpRTNIBSXXlStGDvFrpsh1wnn4vIKE5ZQrsIO3pHFCGXCd8o8a1ca6
	 DK4Hmrtv/NSHiUIehhP69ARdmJ4ed4oUH0wC0laP3vsXPD8LKKKSyJ4HP/m11eFV611gz
	 wlhw6qb8LOk2RWrVuZ4R7nY5rEiN1T1f9b+7EV/r//3iZAkFp6WlIaqrWhXO0pGFJJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cy8G4h/Riyax6GEJaA24drgx1aRfcX2R3x7DWjuUUxg=;
	b=fW2XFhLWyahk6jPYKWQ/AFgA0L/Y0Lp1I7Va35yts87yUSF/Q5pFaozLIYC5npRv+k33
	 moc6V7VpRHr0Kt4gg+MjhJNMltybQTDm8EAnGShHGsQPw4SwWM0VdwLFqK2SrR+DvWJDM
	 Vawc/t1o8o+sgx/XsXkj5OrFtzMjO8/pgvw/8aDoi2G4+Uoc/I04sfDB6Oq8vhoOnFDA2
	 UY1LKQozGNbCD9DXfoxqgy6fa8JiB7nWYG499e43RaJIXG1axkyQF4JP7WPE/R0xGAmbq
	 GEgtUtC1jXSW3IHG+M8ISTon01pkZEQMXnSisznGIPiYmed0R4/av5qOQDaUgk89Hmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mN1P5l9x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CNSX0U66;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C287D606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C287D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mN1P5l9x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CNSX0U66
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHTo0633807
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:36:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cy8G4h/Riyax6GEJaA24drgx1aRfcX2R3x7DWjuUUxg=; b=mN1P5l9x7r46kUvp
	Y5456ws1/e5AYrtLW1nIBsFSRaNF9mpusRS/eiNaKas3NT9fiKYHt5njWzDo0MZs
	RhCe+gzFiG3uuhgBdkc2i3AGBtYlyI0trcC3Bc+KWeoBAonhGaAKBKF6Bb3Bnxnn
	oZaaswrO7bD88iIIx/iAC+84lz7H588uzjBelhV9rN0Eybi007TpyR6PHYzsXzd8
	dkbU+L620eVtZ3/B9o5pikn62x4jATxWejdTbAbSBpMRusgiyh1V4oy9iF+P2G1n
	dijBcE0O1JZKeG+lHXkuhDv/Hbm3bRlnMWyTZmVNuAYoknKZSRK6pecSvIo8w593
	14M8Og==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsj092-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:36:50 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c4b74fe36so5862185a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797248210; x=1797853010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cy8G4h/Riyax6GEJaA24drgx1aRfcX2R3x7DWjuUUxg=;
        b=CNSX0U66oUZFv9ti4SOF/6f1Kz0pRT4HkEPDaejkxa5NYSk9KkyTnpHM4o/buAAGBI
         ALEE65aKZ/qJmw3FvNWyzmg6q36oXSlna+ozMaQKFuj+M8B/ztKXZrPU4mEY2RO5myZ4
         I64OH6G2njb90EfV2b9rIwoTIO4a96IB55o4QZPq4/EaJEajqEDa7nDsz46rZcpTibCz
         i6/BCA3vDTl6uQ+YHwL/nQHPJaDSiqGsHAZYydaQ+5CgoZrnSdL2/2Ev4d7Xu07pFvYA
         XYUEPZWNTutGOuosmtApMNPTXl69eEVfDC2UPXt1Zk/ibEuyJ4gSP1DTZi/nbxTKJFvh
         WkVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248210; x=1797853010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cy8G4h/Riyax6GEJaA24drgx1aRfcX2R3x7DWjuUUxg=;
        b=X4rnb39B0Nonk9+o4ETx9yivYXjv/vQ3s87+fihbaVt7Qq7L7g3sUMJGLeZjFw9uun
         U98pnHpUtigWIaLI6HMBUwl//b9k2M3/j2276A0DjUEtAWUlCyYBtVGWfThhp9Zw7/9Z
         oV7FHkwBCpsAth/s19TCFaoCr5JN0XreuBLvuK1wqWcvE40E8/Uf99587wheyCmmePfU
         xEM/qj3B8zuwtFgup8Ctbg+mjxhcn2UAbG+ryhGvuye/0bXG36cJA9Y+gfMmY501nc4f
         clnluq0YJmg+I2K75z+OpzeAMNRXuLTIqFSxReACL4luauctAI0YTy5Sm06qkdVtY/XK
         JDXg==
X-Forwarded-Encrypted: i=1; AL+hErE05FhgLtSvUpu8widGrPEXAeImmGC33vkNo4x5FR1upa2n/eRftvi/FzhOBuh9G95a6aBeMXYyr+fDuoE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CN5fR47iqGbndrNxe7J70qz1WCJ0PXf6hOsNHOJsiZigDRD+K
	KZMchp9KYeDoSJ5eigAtvjT2mDsQtubuwaUufsR9D5hKW22PrMzg7HKz3gnn22EWTI17UFCZpEn
	61pDesAG594GhFaOarlyEpK0a/UrKRgk8++9V4l0EBZrakrJxWzRx0OHHNKrWP/IiT2c=
X-Gm-Gg: AZFdTZcm233Jh2fOFdCVYwtw/QoC6MENx4jSg0hqDcPU053830e+9ORWbHVFuUqUkqm
	nbqlRb4nUe993lNwlkk8U1DCSwBRLBCXqXmr23yI/BuyFH7xso/6ezBTEUcuTkoz56BJxedmIT5
	vanS6/8Td3Ah5EIsDcieT5sUp06nM75Kw06Lvrlass/n/eoxZHoK3t7x4wtNIimym7eWUnlnB6K
	Ozq0C4FLYVX562YSUdvfsljzvU0iet4/1nVF4aeL+0alM6HDuwLzkIBETs9Lqh2xyA9DXyVQdMs
	JYtUhi+fUIbrTsf1+cqb26kNa+1scq7zylUpxYMQHJ6DP3OguFI314dJ2Zj9nUcr36Pnff5pMAq
	bxpdXk/fS7QuwPro4klxcigh6cFeNwAP0YvmPhzyXb2vW/dFmKCnttV+ZKQE8E+jCXm9Kz8E=
X-Received: by 2002:a05:6214:d41:b0:921:2308:9a40 with SMTP id 6a1803df08f44-923ed422412mr228951456d6.5.1797248209981;
        Mon, 14 Dec 2026 03:36:49 -0800 (PST)
X-Received: by 2002:a05:6214:d41:b0:921:2308:9a40 with SMTP id 6a1803df08f44-923ed422412mr228950946d6.5.1797248209326;
        Mon, 14 Dec 2026 03:36:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm168280466b.66.2026.12.14.03.36.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:36:48 -0800 (PST)
Message-ID: <01f61f1d-9e64-41bf-95c1-a8b0dbbc495d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:36:47 +0100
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
Subject: Re: [PATCH v2 2/2] i2c: qcom-geni: Add panic notifier to prevent
 transfers during panic
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-0-d3011344fee8@oss.qualcomm.com>
 <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-2-d3011344fee8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-2-d3011344fee8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfXz3mBbJ2pSx5Q
 pXUBToxzQdfpH1d5KqQkuYAEPULrCqIaG91HLKp4VJr8Eod6qLbdGxezMTD0P9j72XLrrxLz295
 xqst7wuZTHQVS/AWTe/afZ9u9EBo/5w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX1jn053due7yP
 5MuzzcD/DGd2A0RGNslxUCSgUgkh68Zvy06PvpJMWtChsHRz8aIQbzkKFUpeCpj1+RorMHUmP08
 YW0HceHp7+IxxxFyh4wbkhoDgq0+kHrDHeTRPHBsOgd2Bu/09pzCfhbAAPWWZiIB846XiOLlWZT
 ZUnvGisBtC9KUYySekBCxprNgrwkhSt8cQ7w14BG8xSSu/dSl3nv1rtqjBaonOoSdEXZY+j7jg3
 VhTnkQ4OnGI6XvzQtMCPTdCtE1FHCulPduC6Oj/V5ykZ95uGSe+PKXa6GL7wHZ18FhDF0lWsewq
 HzYJFlhPiLSp/cC1iPWOWk/72Qq8MSQayfe0XMTJvJmH2AJv39skDjzvxEJn9qaMWDrUrBBBFET
 BbcDad9jXvFBRuTsA1w8vp0RuQIsLRCH4EUfPTG843/yAZDcGM1AVosTi7qiCS/Y2oXJ7PsfAOs
 yWYGtg7mOQvyhVhKURA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fd4d2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=_Oor6WWTAxJwaDdBMhIA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=zZCYzV9kfG8A:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: TwvALg2lCODLnKVpS38mhkjPUptXTTBn
X-Proofpoint-GUID: TwvALg2lCODLnKVpS38mhkjPUptXTTBn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140046

On 11/6/26 3:29 PM, Praveen Talari wrote:
> When a VM crashes with an active I2C DMA transfer in progress, the
> SMMU raises context faults as the DMA engine continues to access IOVAs
> that are invalidated when the VM's memory context is torn down. These
> faults can affect other VMs sharing the same SMMU instance.
> 
> Register a panic notifier that calls the same geni_i2c_quiesce()
> helper used by the shutdown path. This marks the I2C adapter
> suspended, preventing new transfers from being initiated, and
> cancels/aborts any transfer already in flight, limiting the window
> during which the DMA engine can access IOVAs that are about to be
> invalidated.
> 
> Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
> ---

On another thought, shouldn't the GPI driver take care of
quiescing that hw as much as it can, instead of wiring this
up in every protocol driver?

Konrad
