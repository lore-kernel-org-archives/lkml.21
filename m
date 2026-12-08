Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720225;
	b=fgr0h+pwB9JmieLxPMJRWZ7iOSMAStwHl+p1XzUz8c8YzFlhEJfHPLkNTK1W/gMDWxv3
	 MEPYvbUeKve4MqQC5fywLRBcVdj4s1ZgUGRp5b6i+ciMzIIqXZaBG1Ov/xDe3vLu4ey+D
	 jIUT1yNrmxmJQL8YlY1kP74yk1Z1DA/rYTFaNqFCNOmXBlyJ7/8/OBfhTGwe6l9D/FJb6
	 20hToUM/9PrXTMmOYU+JDz7fMpocctTNcdlMBS8kigruBxvKkfHp9PzHSqKrQdbgawNEJ
	 KabiML+mIrE9FPCmDk6dY0FlPAwXrElLxjhK2N2A1IVruBWUyQGHfQxrvMt8Oq2yTQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F/Y8Yb+m90hnFtu34Gr9YCP+jaSQZd7N5BWI9iLBJWM=;
	b=WL/7ckp8EXoP40+ushCSz0mXcvCI17+5V+x6xzykiPYHLD9m30ifogqv/pjc35kALBGJ
	 qb9LoY4v+rOEEfgTe2G0HO3wIe3opl6sWcQj+lxB/3IGgOFBkUKcN+JnHTny5bXG5YLOk
	 Vw1or1szPfqqlKQiOqbh+0tOGVwuoN0X41w1BQsKJAWLFbkHLtPyPYAJQrtELzJFhO2hz
	 LCnmWRQoJxX89gFUFGocuzyX3hayWS4c5GmkvCU6G6/pQTuosWpBH2GcvdnhhvmuRS/p5
	 vr7xL24vqaRQ1tzetpFLTJdU2WY4+vtGCaR6U0BSELlly6CoxCoQEAIqkTLyoNwIR7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzyLVBXW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZ6ovG7K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4B2606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B4B2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzyLVBXW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZ6ovG7K
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887Hwp2872460
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 08:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F/Y8Yb+m90hnFtu34Gr9YCP+jaSQZd7N5BWI9iLBJWM=; b=PzyLVBXWiCGs3rDa
	SLgPEqvfmenYCCuphAf1GIW/zunGg52Xw8dt+6c2rfwHcc81uBTifKxs6zUXJjqt
	FIB0B6f8lYvWDoqXQnnt2jR6mk24W0jgeEmtBErnnlXoC81QAVjVJoY9dVCt7/RU
	8722bdPLXp7RJXFvSVhPNNIP2n/ahlVIZxr9d9UCD6wn+H3EkMSrJssjR3zFTp35
	8PhHSfpIxsIcBk7poWeA5I4kZZ57HLv19bL/NGx5OTijOA9H297Uwa08ssRBc7rJ
	TIBgt8tJ+crJEp7gxI37haP9LCs5N7gCMKj3Rp6ozx19AaTP1jdp8PdRK6RvTOm4
	NmUpuA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8696-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:57:03 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f19a986336so30530305ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720222; x=1797325022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/Y8Yb+m90hnFtu34Gr9YCP+jaSQZd7N5BWI9iLBJWM=;
        b=IZ6ovG7KyXzTT/AiWLI0cBLM9zmQzRoXEac+DGkSnz6IFDy0Bd+oTmoxSwwsWXK2C9
         VUrVmEHS+6gftGrVQ3cuITCEoCt1KQGLmIcGQyjCkfTOmRSULtk9W9zW/vVzTISe8E8i
         Tnkdcv7FfT76IjGzk8YcJXCihBilCBr9yFCDdmkbpK995bmp9vbdGO4J5M0iZDZ67iLK
         v8RK9vfBfRgfcm5mAV05fElC6MzdAHFPh4YgtPCTpIcDgabP4MFUGgA8Y78FrOdcb/q4
         8S6byc+9FFugB4slfhX7ELIzZOCtnONPcY48OJwVkBi/sVeE8I0k6P7bCxLXB/L4nMej
         0dDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720222; x=1797325022;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/Y8Yb+m90hnFtu34Gr9YCP+jaSQZd7N5BWI9iLBJWM=;
        b=SXPDC9FSkEBLqxL2U7VK7SkTPcmAtDt2z30nn6luEY9QUXm/n16+m5ta/BYDjVANug
         Hj4+oqylGelGYPQkDQIIBg/smhVTgqoDO3EpCgAGDcNjr3WP6mKyamn1RUaQu17K8FRl
         dlS/+k9AQi3Y2ghrnJWEEotbfC09RhVYGZZHooaestimwJ9WxmdA9wQnmp67E4yL0cPS
         jRgR76NZFbVyf+kOCl/5RQiTkPv+PMJl/dI1WiHN9VckqgC0ixBQAngsYW38dwVbaTEL
         WX0NPYT1PTpaw+3CGbfYszB0D6I6hJ/+oRoBUpkX3JD0KvbBot74FlQEU9VOKBNQTFfH
         WGkw==
X-Gm-Message-State: AB4q+uG9wu18TjlFBMtxdlDYdP+MiV9xNBTRH4cVyP1/kqvrzpHGZgMD
	Svbh1G4V4RKPowG2I/9jzyAFvCYKuN0DcXIX2GLzJWy5zvJ2TeCHPtxFaj6t+2DyjWXBEA50q2S
	bI0AMFzZgrBEpnUpE2iJs7NyS6l+f7f9f0I8lE7tBHbVHwZxtyRr6rXSOZq3yAXo1N+A=
X-Gm-Gg: AZFdTZehG6G8CfCFQlxcYOl7kV2ooWXapLPdi752LiwgCT95wviDaaPWLYGknY/sXAs
	Dh899ZKDUOjaKl8Gte6HdEXdln7dHEpVJOXUT/QfSIDZ2sGpTf0L54VFHcwZS1QI2WYM7NKfEnF
	sBhGRYnQUIgJk4MqVnX16wQm9i9CUL4iWdZEpXXrRbfXlucSNzNQO+kxtV6wFaI9g+nTdaPJ11D
	KNFjF0fftEGsWfxYJ75URSP8XsqiVq6Vry51/N+PUEV0Q3S5+7DtJz00wyvffd6dTZAXJDKRITL
	syh1yM3OflMqeoWBcE4GA7ZML0yBlT5K5m9q97uSNJLEPjjagGpZry89tcAAGE1SH04+7zeWDVh
	QjjuOv7bIISjRxk+Fk+UuL6yh+/FRU9/sMtEqC2QFkgEuj2C+KaQoRAU7IxhXhDOvczQ5ON+lNt
	Rh
X-Received: by 2002:a17:902:ea01:b0:2e4:b37a:d577 with SMTP id d9443c01a7336-2f1ba1e4332mr130788685ad.43.1796720222259;
        Tue, 08 Dec 2026 00:57:02 -0800 (PST)
X-Received: by 2002:a17:902:ea01:b0:2e4:b37a:d577 with SMTP id d9443c01a7336-2f1ba1e4332mr130788435ad.43.1796720221624;
        Tue, 08 Dec 2026 00:57:01 -0800 (PST)
Received: from [10.218.7.34] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm64007695ad.34.2026.12.08.00.56.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:57:01 -0800 (PST)
Message-ID: <2f8d8810-5bbd-4f88-8619-340877a10f41@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:26:58 +0530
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
Subject: Re: [PATCH v3 2/3] iio: adc: qcom-spmi-adc5-gen3: Reject empty reg
 property in probe
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>,
        David Lechner <dlechner@baylibre.com>,
        Jonathan Cameron <jic23@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-iio@vger.kernel.org
References: <cover.1796242847.git.lee@kernel.org>
 <d9bad47b19f3a0401f3a9c460b385321b711686a.1796242847.git.lee@kernel.org>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <d9bad47b19f3a0401f3a9c460b385321b711686a.1796242847.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: lfioMYfIqcuPaVpp6ZyjFKuAK6i0UnEp
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17c65f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Pw5YA6NbrWedUUOgHvEA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2sVAJUQu1dKf
 /wgFPL+sYSOmDBvDKG30Glh5sebHLuY1tkAI+WuhHRXoI+MQGFQ6ZIxgyES0dSAFFh/UhOpT5e2
 2Q3kKBj/8n7X/y1NmmfgYSTGEeaxuYw=
X-Proofpoint-GUID: lfioMYfIqcuPaVpp6ZyjFKuAK6i0UnEp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX82GSOMx746mC
 ETo9OLxrndYLbHMLznbSA9tGOhxRwFUTH8bJW0/caxKXnesIkaA3DVSs8yNTlxhURktGksKMGKG
 o7DHvWd0d5fAbmkXOHo3birTlCqdc1VdDPhn9DZTlIujiic25iNDjMDY4579LcIHxkUphFdCrpW
 8qmC6ve7q0EioVyN6V2ubw2t6Rc/BuQkUZ4RCBnYzRCBEdtKW6p2T7Zsz8pKP2vAYHAGPz2om+h
 EMhRNHytycOdZse9n0OlVXcLbe8FUzYLJ/3uk5khaeBUy2dnGoqtaetjctYmWQ3S6JqnWhs0L3g
 KmJ/pzixoexkJo17sWPzOThtoUDUk1C7tEtWzUwdyYGQwwNcDI5McHA5jwXE9pFrRAXB0J+42rB
 BTi0cj9hK6Ya5PlAgwttNJuBLQi5ZdvCzBDXPLTy/vXj6O/ifVfDwNzlexu4XDt6OLIo+YTf8BC
 wlDnqLmWfiufS/11AsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 12/3/2026 1:51 AM, Lee Jones wrote:
> If a firmware node supplies an empty reg property,
> device_property_count_u32() returns 0, which passes the negative error
> check in adc5_gen3_probe() and leaves num_sdams set to 0.  Subsequent
> zero-length allocations return ZERO_SIZE_PTR, which is then dereferenced
> when requesting the VADC SDAM interrupt, and num_sdams * 8 - 1 wraps in
> unsigned comparisons when counting TM channels.
> 
> Return -ENOENT when device_property_count_u32() reports zero elements.
> 

Reviewed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

> Fixes: baff45179e90 ("iio: adc: Add support for QCOM PMIC5 Gen3 ADC")
> Closes: https://sashiko.dev/#/bug/linux-d8ad5868-82f5-4c97-bc67-84ceebb10a1a
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> 
>  

