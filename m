Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930456;
	b=PM2NDaBi5QJEoBwDnVNaSbPoevq7192j1c92HRloNThY5PA3E5LB8WKnbv+lLd5iH9aM
	 8Xmf0fk2qOAKVk14GAVx8nVgYH3dAA0sTFL5XJSEzODLB2w7vtoeGhiDcGBaQdEEIDC0K
	 JECoG+yUY2J/uOYfr7guoMZDeMl0Dm4qvNF9oosn5cIM0qJPGEuquvLbHKTKwImtqLJla
	 FZRDzaJUoVT4a9xUl5BRCIjOwXmIweIWJWAZMCna+rEaOlERuJ44jLCGmIKAzfYVJPYmX
	 jEFbIQ8H8KbjJ6jt3BllZCNpDF/GyaGpBdrRnFcM3qhLL7KpXCKED6eGtcDsv5kW3Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930456;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=;
	b=lEdd8ZZ4UBR5vY7cgn2TAarOM1/jDFQXQtH2/ZkDIOPWt7bSonmNOS07JRTxS24ebUzE
	 M/8k77YIxjILgcEsPR5JwULumr90uOXGBlUuup4PUFK7M/plzxraW4Ix/3XiiPIYTmkOG
	 xqcRO1iDrH5w5kj8qwn/mGqzXe2xmRGxa/fZ4tqHH1A6vCMtV9/TMzeEqeviPlkpAIjng
	 KMXzD7312cRXuF+/Piksi9ob+TZupfbLW/7YpGCP1SLlsgr8vKRHACzgdnSyW7FepjP0m
	 7Gu1NV9f/MkwurNPIJQgAoYQnson1lXVnCOHXalDq+3gZaTg/TvB4c0xzgiTMWKFrHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nfIBr8YY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S9llH4Gu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE71606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nfIBr8YY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S9llH4Gu
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIxYC73177835
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:20:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=; b=nfIBr8YYqlhRwpRq
	rzdNt2YHtlJCvXBj8FOxB/G65tPubs1YghFC3DqI+IL3addwulnGdgwUFIt8woTY
	RnTIjoJ6E+/+Ri0GGY2NVxTRH9FXuUcvguq4Yo/x75TkLOPyNDcjlLqJlvSbu8SH
	+SpnmsCCKPdQsNL5IFkGThIec5e0O/75SlaZQgdo0Uma93xgZCUMpJRNn9WiH4m6
	dZV12JtDlcJZIZqI4xYSEcLeG1XXCeZ3kT5npndXrd8H/vqrT/f4CtIub8kXmJX/
	qmc6CT7DxzCppcy6zy0ng/58lLZcJonnzjz3Xtq8gqisLjnxreoekLtG953CZF0W
	BYj+Rw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8k5pd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:20:55 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387504b29bfso165629eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796930455; x=1797535255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=;
        b=S9llH4Gunw4Ynu8jJocILLysOmtJQBwSBsyV/ah2vzAqhQYUT5aHQOW/KBOW5rouJY
         97GuaipdkTGHm34tvifCVK3GlBPRAPFciF0ZTQJgrJ9X67vzXFHc0zkVd6nTJ9gnW+6F
         I+99CbfdOdepdbD+huO4+vTTJr7wYuPp3JwSY6YovdRdyyMyQUMaHeWGdFx7sF8Fd7uK
         P6QGqp2+tPI+sgubOen200QPJC4C3LM4/p72V3OFxuF+jsFdQkZvPkupmJiPRMmFdCPB
         5AvxAxvWn+7jC+SW9rY82IfKzyrHwFDFHfZHGmxdX3P7eeJ0re+6xKQ7NbjOq6UhBSR3
         aTEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930455; x=1797535255;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=;
        b=q5ZKnC0TlEcR54t+l9X/43dqYiEEasGBFoz9bPn9atEkbZHP5UfTEF1M7Nia3/h8fD
         NCfnErzyMT9f41JvAETmOdeiKRb0UHc0xUXfICWzquKttS9xFXo3VAD6VV46qGn83gks
         M6d2tfoGIYGDoAmdJeJxiIW8ka0QOSOxBmEe/7GPrBa5nw4i5PImgB/cgG235ZigmkBN
         pZl4usJ5xuDnFVeVKKZgQQL7+jfvQsu3G0lkEQLwm7fTUk6fvL3A6PpsrKZmLrydim0y
         LhAZ8GI/taOXNc3G7/SiHBfzY9IdeOMr/7not6a0JFf46I0Do8dEQfR72qpxHzCGqEga
         H6Dw==
X-Forwarded-Encrypted: i=1; AL+hErEXXeNLP0caQL/dq9cLNLWswmuEd+hCTAzeRQOc97HgBe1KgH90vV+hWJ+FUvD/lVDjSeSSae++t4gNQIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGok5xTX6oOcotcJNa1EiPKnb5sJ0Mf0ngoO12vPf0PxkxukdQE
	35BO5CzsKbf7KP5WJSzNvG1dIVwSuVIDtp1qEA4t8LGfbru4xtWk0ZudHebHF/gMbayyyKaUX3E
	twOdVcM0MfOHfh2Pi1pqykj1mzWNveklarmFXCsQuXvW+1uZE1lzu9VhNr1YtUL6sO4E=
X-Gm-Gg: AZFdTZc7ELRjrH+5hFjgbvbSj3xdzvxHF1aVOOxHAut8fNuSE9pMdmOD6wNU0MG7+OV
	VQijVEsll6XHnsTjwr9d4AnRSmAe90bz/WLTHzLN5qZxrBbFjOD2AJQXJKolIfFMfBflO2KSKIO
	CiMRAL9pLh0LtdmuldYfgxt56G3682t/FSOZvFm+d/j6JDQtF6a5ODTmhKWSYhMUYz6Hhgyy81F
	TOj+GvNnzyg8p/K0eylcTUsfaRAccY2Z64K8KQWxpoJKcnpdzDB4p6mIPYiXmRqTQu70MLAK2uZ
	Ller4lNlND/M1K+QzKgc+011A8hG635CCNfHwYg8qKLdRscI9l1JSXZigMAVblGB/1FNJZaeb0+
	TBFLXwFkkxdl4yu70wEHqkRGRvKCNdGEp5AhFM+xLeW6bKV2d3OyVf4YWd/t4Pg6SGgWL0Geteg
	==
X-Received: by 2002:a05:7301:580b:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389e368c136mr72618eec.41.1796930454892;
        Thu, 10 Dec 2026 11:20:54 -0800 (PST)
X-Received: by 2002:a05:7301:580b:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389e368c136mr72567eec.41.1796930454267;
        Thu, 10 Dec 2026 11:20:54 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61574bff0sm523314c88.9.2026.12.10.11.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:20:54 -0800 (PST)
Date: Thu, 10 Dec 2026 11:20:50 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
        fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
        aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 1/4] dt-bindings: firmware: arm,scmi: Add MPAM
 protocol
Message-ID: <20261210112050.0000515d@oss.qualcomm.com>
In-Reply-To: <20261210113420.128-2-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
	<20261210113420.128-2-huang.yiwei@oss.qualcomm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1afb97 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=HheOeTSIJhPMalFq_oIA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 7oKO8RjoKHczXyEp4RXr6FuZTZKvG7-C
X-Proofpoint-ORIG-GUID: 7oKO8RjoKHczXyEp4RXr6FuZTZKvG7-C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX3L1HzPYRM9hf
 r5opT9SaAAr2YuD9fcX1hNWvXosoT5XyIG/116p8Vh9hAyTm+nVP56aQnUBdu7JxEm9N9vOEBPB
 bwJ/merP97LLv1I9fCZPh+6C9aZMF+fxs3yOPyK2+IT+xzn4+JVXoyZh/mLdyKwOqep8DFcJ+jJ
 +Fukb0bhcJhCcOiRazgpoTiyOW7dAsvfxPQgIPK9L6fKao5CVCtU1yaCe5jU7RZT0B8bWJSw5K4
 KP+ZUYGXufUSR+q/ZPZ5E3G/xdraE2Rw4ajVc/oetlImse6wlRDdlvOYRTwZ260EfOtB+Wk4mH6
 cyYiJE05P9GaLnmNI48Iai++sND1yJVeYbSU9IkX6WPvprIjkQbZDThBOqCoTOz5Ep1Ikal/sLh
 RmFkmbNhLKtc9RX68CCLyP6cRatFX4o2vbqnDwUBT8MZ9feuZtmJBTLZTL6Se/MOUkC9NRGJ+nK
 fvLalIddZ05Y3c0gjlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX0dxUHONzHl70
 7JJLx2cc2lnZGJiLCR/QN0z32szC1AvX7gKNU01z+OGmExqAiy2trud5gMpMeWE5pc2JZfBWBw5
 mjopTnWWP/dJeEeDUB4zBY4W2tVh/Nk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100077

On Thu, 10 Dec 2026 19:34:16 +0800
Huang Yiwei <huang.yiwei@oss.qualcomm.com> wrote:

> The Arm MPAM Firmware-backed (Fb) profile (DEN0144) defines SCMI protocol
> 0x1a, which lets the OS access the registers of MPAM Memory System
> Components (MSC) through firmware, for MSCs that are not directly
> accessible from the OS.
> 
> Describe the protocol@1a node, so that MSCs can reference the SCMI
> instance that implements the protocol.
> 
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/firmware/arm,scmi.yaml       | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
> index 6fc44105f1c3..098ae3f74d3d 100644
> --- a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
> +++ b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
> @@ -324,6 +324,18 @@ properties:
>      required:
>        - reg
>  
> +  protocol@1a:
> +    $ref: '#/$defs/protocol-node'
> +    unevaluatedProperties: false
> +    description:
> +      MPAM Firmware-backed (MPAM-Fb) protocol, used to access the registers
> +      of MPAM MSCs that are not memory mapped. The MSCs reference this node
> +      with their 'arm,mpam-fb' property.

I've no objection to docs being here, but oddly there aren't equivalents
for the other protocols. I guess because they are documented elsewhere?

> +
> +    properties:
> +      reg:
> +        const: 0x1a
> +
>  unevaluatedProperties: false
>  
>  $defs:

