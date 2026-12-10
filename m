Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896943;
	b=TeAHsg5Pk0jKxPZSSphdTuGw6xk564Lqtuea9J+2uTQCnoOTQaXs4ufffjhRZ6ZMmCWF
	 U/r4JBl6l2EgSijTfbqdhoBMcjGTIZfC9ADL4Ph566FNHO+kSZcb56UvKMDHYWpoaHCoE
	 /hUDO6B03aWnmoJNNY9hQTbyjiw6BmimCn3vv8wredeEXdAf+C80YOJmku3tgkx1uxmsl
	 /bBm6zI/CMLQFMJuHm8yu1q+M6A4TOVFJ0aP/1i2P3brZZTZVfvzwhqz634toPM/RWrQZ
	 ZKoBWa8YnfBpB6WawSXQYrZQe+W3w4pkhOnxZzEQAQm0MS/Q92Vstt8WYVDM7Ag1/Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896943;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=;
	b=ai8t0CVJ3z0gKqA22muwmzLUgzSCDR7eUtyLNhZizR0zy81bdAG3ULvO8qDmQPnDlW4x
	 t/pr57+Q9MIsHMfDT0ELuidMiUgaQ0JtO9EXGl3P4blGx8fzIknmAtrBYZPd/fXPBRjge
	 k9JLj/EKzczo5WfkBOZk0yJKIvlB219IXYWRZ/dqpaY0DxZyezsl3hpEfwejU8VO2YD92
	 To+ZZVzl89Lteg3gFxVaVKv+HIHqE97C05Ek40go4PvRHGIf/ItvtZK4vNvls/uRaVM6r
	 jtM/kkvol1Iym4GYnEbusbtykEW3faV0qsCqdMs5FrmUZpbpofzr3gzynnHy8NA3PRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X9hiABbs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWbJHa+4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE03960A3810
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE03960A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X9hiABbs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWbJHa+4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7wd8v513334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:02:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=; b=X9hiABbsWKLaZVb2
	aRMNV1k5diFJR7r1KaOy2W/QgcsO5lRCMkqYDTkcK9geu+nAsFspevltX4DPXFN3
	RZtM5AIRzCNNo5x2RVZodch7YMewJ4emcfTP2Btb6JKoM5JBIbH6EVTC4OQzOb0Y
	J74mxRVh5PT1ffG8uk4Jdoae5MPbk9YKTuPF91xvtzxA8HIXEBh6CKKps3IkKJgy
	PsVAfYivzGmtikbkkm9Ncmo+yqVKJt63kze+pcN+lwqoAUPu0WSj4DPEcI6d7bVM
	sSftKaWCNuKhXBzPEZv5I4u3vvqpSZKUkxT/zlWtz52nm4jNVAOAALuWFrtxNwGm
	7F/k6g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k37q8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:02:13 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so6478465ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796896933; x=1797501733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=;
        b=MWbJHa+42YFbMmRRcnJ3P6Rc8YOiy96yEVHVOUc2ikXjNxRdt2wb8M78VHBo5AHRjs
         /kuJ34WvKZpxXUDuAMEd3lzAgERtv+IiBP+f4dnsR6/fYpZ3JyiYUF6xt3beCVT6by2o
         eY7a8+EHcDD2YqCPccQTZd9012q4Rw6029/4eKDDVuL68mejJbmcYDWrrK4VAxw0KPs/
         mirQKi52BNJSoSBSgtjsdLW+AOS65Q7LrEaofZwm+wzOLYLlkdvQi+m9j9PU9kDG0LB3
         Nzp5FuD4qffgmdg1nd9ewedtxLhVfoFIKM4c6+fBY91cNhT/acgDXvRjIb6t5F7GdCXc
         zwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896933; x=1797501733;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=;
        b=szL1kv1/0OZsNaKzlY0O9mslbkkjsdjNEG2QIkzU9NIrbWE7vWAjUY+hi7N3lws9ia
         tXvohff4f9eUUqVo0HwDdKs+QtMozQmKUEhXSiZBeHYWVhFZj8Yp8UU7xWnYozg1Y5Hm
         xfe4UD+YY/few9aPjMuAjFi31PmbALJUPw+MZrIdFZxkT1HuZ5uCVJkqmD4QrmCFDYT8
         kw8dAUaKfMFKIzW74t90aUKgOyT324bbodg6+O5+cqSPfmoibwVkNVgQQDuM4H8acRuk
         uamescCkvZWpJZeKKEwemXaGi+8+iZoxydH8mogeKkiXbt1Gw7CrdQ74R0IadpISuLqc
         5fMQ==
X-Forwarded-Encrypted: i=1; AL+hErFfPMhp8XbEOvonSOLHD2DSOljoRLlHlfUOMyllvt4cCA7h+cien7N3cJthCQ7xTxEyE8dqR0qKEnj+jaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7gfyG4rC9ElU+GN5yg5KRReKa3fjmLAK9SQjuJRtsnqnwdL/Q
	J3q8bQY70Ohy/T+I3BkK6kWKZ2QeG5jRMJ5XggJQznuF0fmCOP+uAFrE5HDIlFSZ1OIjUVbNv+x
	hliaXkRI1WUiAwvXO934M4MOYASDjoshSkzGUc4WybJckixuymZlpoz8jhm79PGHLdG8=
X-Gm-Gg: AZFdTZcIV9NrF/Lm4w/fg5r0gkUQ6SgZ3TQDrTxf9EQNrCewNTVueLFrMXtmgXTyLw3
	RM7AAt7kjwCExQeCEpG/oOyEM5BuVO7j36K4zLixCDcKBw9/PsGEHzZ2wQ/RkjsOLqapczFYAg/
	lGiGPnUFMbcMbZjuGLW8ky0yaZNju6RZqCuvpR7AyzZ/kJ8a7SsZtjrlc+RHAiqRD2SxkyHfWFB
	X5GW8hmIvNMtYlORUOxN3UwL5dKersgDD0+dZd2VB5AdpHe3otuhA6d3HlJblk4J5ypJP0GreUT
	E7pc/J/UZw+zfsi1Er8/cLGJS1WBXSTNGd/Z0SjOAU8t8kV6ErgY89c2x125Ok7IG+BdKkcQqsa
	hMylG9sM6YYixR7fhb2VdGp0pHl3+YA35M3mQFUNXzBt+59Xqy8dT6ss58zRaXXMFsNByGpIccn
	U=
X-Received: by 2002:a17:90b:2d50:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b86f6ce764mr5641581a91.10.1796896932592;
        Thu, 10 Dec 2026 02:02:12 -0800 (PST)
X-Received: by 2002:a17:90b:2d50:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b86f6ce764mr5641542a91.10.1796896932137;
        Thu, 10 Dec 2026 02:02:12 -0800 (PST)
Received: from [10.217.217.47] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a8c1017esm684132a91.4.2026.12.10.02.02.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:02:11 -0800 (PST)
Message-ID: <a7508b06-ea31-415d-887a-b4320aee1c3e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:32:04 +0530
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
Subject: Re: [PATCH 1/3] dt-bindings: pwm: qcom: add Shikra PWM controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116-pwm_qcom_shikra-v1-0-67ee4553adc5@oss.qualcomm.com>
 <20261116-pwm_qcom_shikra-v1-1-67ee4553adc5@oss.qualcomm.com>
 <20261116-grumpy-pudu-of-reputation-9fb39e@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261116-grumpy-pudu-of-reputation-9fb39e@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ccCCYGnIVC3bw1bYXpBKls7Z5QgjKtUK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX0xJIqdsWzjo3
 SqI3ulNp1foWuNfBbrtaVkAZvLkj1vqO9M29fqDwNJ3odRIv/XvRvtcAUAznx3He/h8yNvoxckb
 onWGWg7cKw6NAQr3hrwLLvCE+oBmOGE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfXzz7jpMTSwTX2
 7aDrrZpebw+GGYwRInBrXEV0g1RB6hHlADIw96Yj/+/F1fYS9owl3ieskF9X5ghkacGQMi79nlv
 tArrcD1KhxmVV3F9XSZzv3aej6zi6zB+60GM8K/g4m5k9L7FSZHEt8qwJLeadVCOuFRR1XH+7Tf
 9mWc8r9RTKXiDb5yjMZqI6jFZ8Z3VqlvRp0JhQ13ysF48RTu2lzsIrhypLlWkJ/aleuhStTHCTY
 C+BDMTRv0MMdx1+aqWVTNArJ6BckH35ExC6ck4ABJlP1E+g24Fvb9HfrGzJ5ecSZ4RV2FgXtmBH
 ojhwOQaPJnJEqXLBesMnrpS/TIpNxUMpLaLspYWOjHdj/xe9e66D3j6J5cMOKd8bXvwmqtLlAzN
 r5H/Gd0hKevXSJQJ1otidvck6q1Jyf0F9a5vc95xu8EJSnaZiTPOUWbklzBD+o+ZR7Ifry42eVg
 eoE2XHHXthX2drWQFAg==
X-Proofpoint-ORIG-GUID: ccCCYGnIVC3bw1bYXpBKls7Z5QgjKtUK
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a78a5 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=hoXzU7p_9dS_LTsaEQkA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100039



On 11/16/2026 3:35 PM, Krzysztof Kozlowski wrote:
> On Mon, Nov 16, 2026 at 12:29:48PM +0530, Taniya Das wrote:
>> +patternProperties:
>> +  "^pwm@[0-9a-f]+$":
>> +    type: object
>> +    description: Per-frame PWM channel sub-node.
> 
> I don't get the need for the children. The the parent has pwm-cells, so
> it should be enough.
> 

The child nodes are intended to support a PWM hardware variant where
each frame has its own independent clock input. This structure provides
forward compatibility with that hardware configuration.

>> +
>> +    properties:
>> +      reg:
>> +        maxItems: 1
>> +        description: This frame's own absolute register range.
>> +
>> +      qcom,frame-index:
>> +        $ref: /schemas/types.yaml#/definitions/uint32
>> +        description:
>> +          Hardware frame index within the PWM block. It is the PWM index
>> +          used in the first cell of a consumer PWM specifier and selects
>> +          the corresponding enable bit in PWM_TOPCTL0.
> 
> And this seems to be duplicating the value passed through phandle/pwm-cells.
yes

-- 
Thanks,
Taniya Das

