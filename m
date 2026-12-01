Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126216;
	b=fPXktXOc9fZr9zjbq6jLNrZ0zrxYlHIF6hqcmvYCemHFHG64FbO/riAjfz4b4tkdO5u2
	 7wqdT9pgHPn8JNVDZfEXNj29O4btvd9SvWudXKGwUJiMqJarPHPmpQg4T4aXzaSMg3680
	 2OY6rWGsmJFYFFEp/5cKSx6jR1AZWM3ClBmIJhyJjrjukCOS5PfjaQL7/UcsQsp9XTADq
	 lB9BpXcmhWepe0NM8frVqeJM/fkm0nfC63WSpA9BoJ2dFW9bs9r4W1zfeFzXAlHaIzVPq
	 vawn6MKurXAz/ks4ICB2ZHv44xqEYmat4i8cyZ20jn1HdTu5G/0aBdaJABI2LP3Dttw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v0rNR63vvToPZUSbpk9HLKrThNO7Gt9gpxCBFtoeFFY=;
	b=jZsdKvAFhxm8P+lCbwHY65pDnPE2ufTcpS0fH6faqZqGg3X5760FRj0fcd9ZESabPYxC
	 S7zemmbhs8loNdBzBuVfTK59tK+u8YaAN9QlfJhFlLBTh/TuEjy93LY6KlmgkdOF+ZK+N
	 +ZZasL0OvXI9PyageShsZVmi1JOAVrw+o0pp6jq7m7TlENZDzh5yaNgqOuaIMhKXMiBde
	 sLCg8+3Nhc2rojM+Wvxm39gHFSFMMWiyvqls8eZK0w0C7xMvDv12fV2gGccHa5e8h2o+r
	 18Q/Faf2DT/z3COqEa8zfyn8UZG2Q7Betao0WxUyVTmi6EGrnBN6QW6Tp2E8Htp/vbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8+6J9R+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HoslZXvD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3B9606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C3B9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8+6J9R+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HoslZXvD
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQAIa1099127
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 11:56:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0rNR63vvToPZUSbpk9HLKrThNO7Gt9gpxCBFtoeFFY=; b=U8+6J9R+P5OoLZDq
	yRLtepaQYRYYt1JUt5butXVxS53EtrSegP2obo9xiKuYHeVVY9uT4m9obFabsqYQ
	Dd6cMI/ZohcXJGYzLFPeu2xXSlx1bnGeE4/3CTJBhRYTjoxWhe0cpt6VHzoVQhy9
	ODpeyL4p3JETPg/+JiSyrFBuMCUdKYULVsF1kldkLvl0qQ/LdtcQyB58agYbKWZ+
	W4YMb31tEbM9QIPudM6Pjb/TYYJc4SKbKXjR3AmKHF7i7TaUOGo77UH2Os0pPiDM
	s6/lQoQXUAOsmWyyQfApcVMuNxCxcmZSc307Zxy1rEz7gx3EJvX1RGEVbOkFzLUO
	TtIsCg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg8tqs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:56:55 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so26697921cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796126214; x=1796731014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0rNR63vvToPZUSbpk9HLKrThNO7Gt9gpxCBFtoeFFY=;
        b=HoslZXvDcYEEdjFboxSTGz9m3fpUeHyZt3YxUsCm5mazpoy3do1yhnxoqelPO/Rnyh
         OT08fTFcMchlYgEsIwND9eiTc7dDjgy7cG19ciq0lgiKDagjG0CCSVkdW4xzlomAaP1s
         2ycvGovf/UB7bNIHJdpjuC2+ImSR+skhhU3cENgTHb3CNb6uOV91Su7A+rAzsE+y/ELD
         F5B1KjTouqUBC8/YZHbZMt8WzViFk2jr39ZY3NlkbZr8HZcZdi8Uax5F1VaiGVxRzZV6
         aO3QxTmuJgI6UKhGAojxmpzkgSCh5p2HsXfKC/mx3yDZ4GD9RNiGBhrJq1O+6PsCGiNM
         WVvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126214; x=1796731014;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0rNR63vvToPZUSbpk9HLKrThNO7Gt9gpxCBFtoeFFY=;
        b=RDy8RC2vkRRfeN7db9abfgpEs9pgjCJ0RHebD+T6/rm9n7j5j0qjHq/dShOV1Qyoyv
         Qm1LHqXpFSCZ5CzKrjiajDY2FaUov2Hm7xooKN4i0W/CamX4x8/k043PQeqZF/Ioscwj
         FLVLWNHtTr00Q0qvcIzjveGwKfRj+H1XLXqrva52fT+iQI2WJmDV9W9SKAGX1juhWGiW
         IUd+eEiXtqOxiTeTSrvizvjxGbK/2moYKH3ytJKyjhfG/Ey3UZODQQJWrRBEPT1FUiS2
         NY09b9tMREkzx5x0RiYggakyRRqe0jHGuIVITxxS8iwJ5RRDJs5aed9bQF+fjRNUoa6b
         6rqQ==
X-Forwarded-Encrypted: i=1; AL+hErFYJKNX4Oxnyw6RKQpjycI04POYaHzzNw0Cfnb9EYa55MD5pLRZM3dZbB2BmSHK9TJ0GtAg/XWdVoME7Pc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XZhWN5+1FMdeWq8+y01wMPEbZbV0UtEELbXadsC1Z3UWvjmVO
	0RUyl4zXR5PYOxGF3H1o8EtSGX7dDRaKTEyVEaawRuI7/NnptkzMVIfmNw4NoXwpiuAcK5/fTv9
	hAqzePoEsmxdrW2M0znKLanFfNrcY1Hz1YialfX/piI1QdD/O8czq7Uu6N8YzUeeNsrM=
X-Gm-Gg: AZFdTZdZaXsuF7BGYVegEjdPG0FOMjlu3FGuqX7wMJnqTACGB2FNsiRLb/pnbd+L8UX
	C8TX/UrZ3zQPK7CLOHHBj9cLMID/JKJiJ6iKbzr4DTkQdmyKJo5hTLt9a/tGDq3aF/TVNLBot0l
	Cist0D1tzJXtscR5jYwPODCVjfLh43QdtlgnO6HBOaUz8wuG5pvhOfGQUtCF9oDmusWPKfj2SPn
	3AOscATryD88smf50dHsVrK6rgxDc5TIQeSK4InjxPKuG2ZMvs/NYUEZGuu0SBmQ+qcR7tBNK99
	PJmHX7JgTph2iyyojS3GBDKxSEEfiQSlEt6azwbEHVxRUmFo3SXaIZQ7+T+fNCaA1MGYab/ZKM8
	XJ3bQ5i0z7VqF5kq/ghX9GsMWFgubibXn/ZvkHnpS6zRBczrH/pHT8lZbHQI7pdeluErgew==
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr654423401cf.2.1796126214400;
        Tue, 01 Dec 2026 03:56:54 -0800 (PST)
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr654423011cf.2.1796126213880;
        Tue, 01 Dec 2026 03:56:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea6e29sm1229261566b.43.2026.12.01.03.56.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:56:53 -0800 (PST)
Message-ID: <2358756b-4107-410c-9d07-896d6c576921@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:56:51 +0100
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
Subject: Re: [PATCH] soc: qcom: aoss: Fix the prevent_aoss_sleep message
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201-qcom-aoss-prevent-sleep-v1-1-aaf987147148@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-aoss-prevent-sleep-v1-1-aaf987147148@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: gzERzlcJm8LDePddhhJPw0b3O7XxoEQw
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0eb607 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=tIYcIrDXasiv6poZackA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NyBTYWx0ZWRfX+dBr+EeNUpzv
 hTWKaRCxCM5Xb+q6RnVbYB23H0BfVr54yxNVz7ROH+GoLLmsWkLWKBU5P5ScpxxXlQm3sKbvE0C
 b/Yxj1oUXBCnRgndGTUgg5xaC6hc5AErvHfvs4bZfSUqFcw693buQlGhZPARvsfE5zz6YDeIfQJ
 yfe6Xt83oP6SzBkinJdycnri+Ex56OxffNmXpx3khT5pNczjCpvtvKyg5AEtii8dHGOJhI0e77P
 YJfcqp4QqKVuuHHhdHBTGbzjrVNNWcodycrngEFSJsE4yQIfN52IWe8YjNBii5fiBX7pEHktb32
 vGszrBltT+P8jTRpoLVRdxRCZMX8RpBpuOZcUFaDC/oyrT4idGty6bxyh90bBEJy6+Hrr6nrneh
 ngBCPfidVwllSL+mHwWeDyEDwhNnbHUEVJ07OJetpo+preXMxGXgPmH/DuR1pJZquPtUdbbLdBa
 fQRN4tYBOvFFNtdHmaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NyBTYWx0ZWRfXzNWTDuu5sWW9
 j1FIMKldrPAV42GxjhrQyZ2u5LN7HeJAcJi9urLyXRLDPRJCL0UTplt+OgjWsmoAiYt0GKvKYCP
 d30tFtFJaLE8C9QQY8hKl7IMkzRrao0=
X-Proofpoint-GUID: gzERzlcJm8LDePddhhJPw0b3O7XxoEQw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010047

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The AOP keeps the AOSS out of sleep on {class: aoss_slp, res: sleep,
> val: disable}. The prevent_aoss_sleep debugfs entry sends "res: sleep:
> %s" without the val key, and maps Y, which asks to prevent sleep, to
> "enable".
> 
> On a Samsung Galaxy Book4 Edge 14 (X1E-80-100), writing either Y or N
> to the entry left the AOSD residency at 97 to 98 % of a suspend, while
> the message above kept it at 0. Send that message, with "disable" for
> Y and "enable" for N.
> 
> Fixes: d51d984c5525 ("soc: qcom: aoss: Add debugfs interface for sending messages")
> Link: https://github.com/omacom/omarchy/discussions/15860#discussioncomment-19640176
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
