Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000267;
	b=dsMJ4nHdvk/rNyd3dwtX1kTyzn60gzLq/SJAuwOP4t5FEW1zTaGfwjHRX7nSYAOZ3OQ2
	 tJDEdgKOWjtfTv4CNp6ocZDvlIln2mMDGhT58kKOatDqEQ0sz+mVEShg9aAK3e2Dq62kS
	 9j8DGKBPEi7kud3dnT+tmIH+L5E6lGN+OtOvfcl7jlN/l65ZFjX3Y0Pp69HXOqEnFsaSz
	 KQ32FZanKh7F1jK1EKbdQY/oyPfFtXrBioaJ3ymnHOjSkaZJxZwcJkc3ZoJCsMJk+loD/
	 5LDhywCWF+GYRwLAZSr5vwsZRstbTBKeY53KYXzuwMLIlvQpwbSzGmfI01v9CNqfFYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000267;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=;
	b=REDRZ2eiVlq8linzoUN9lpuE7PJloNgoLIdqdjS8/Eheik54O50KkyVNt4sJePrKgMgs
	 1iwHSRVrwQZwSM6tw94eijgnloOUoctSBcMEi5k5Pl8Q6JdECy+4EH2o0Xj4v+JjZHFGJ
	 QmViX6J93bl/fx/YXbX0Qn1KM5mpTHZKTRBsEmuMgAA9E+FdSoVU9KQMccg1G0Cb1rmLH
	 omreRKLSI4EbgzK4A/ala4BBTkYXrKnVM7ZH6EizCwB5hE/XKZPBo/iri2GK75yrLuQWB
	 JhENWBRAuVxDdL68JAvOhnu1X7zHg5u6Z++7lbw1wxen4iQogJVkK5Mj7Zppmq8YPEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItsH74AV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETacgP3W;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F46606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F46606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItsH74AV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETacgP3W
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4HZ130741
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:44:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=; b=ItsH74AV1n08K22H
	/emFlfQ912vOmvopGzr9D2kUSRxu4/n/nfE5uu2aWC7N7vtBNnc55uebygLj4J6z
	GG3DXkUWZ5FFtdweiQw4/dpY4q+qX4ZwOdJxZI1DBQrFMCwVEyebY/dwfBsJsMjE
	28035LFiiKl76vx0kQTxtitOZn1lIIfFvNbRJRZ89Y8kqjgze94zAmqpn/YRv00L
	eQliewIaqNtLqevV9pV3aRin9LI7eAbE1CRBJH9utRxrze/Mx897aMOFTk4UY243
	foLnhslBT61LZLhGZ9O83jnTpl3KtDllEgrGz5wu0NXkfg9PUdh6MxTGBmSc7W05
	GUR3Vg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hpk2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:44:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a82728c30so5648985a.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000265; x=1797605065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=;
        b=ETacgP3W8cxJ1xKn0ZbjkchpUD5vEmYiRqD3N0JibYY3RsQWVillvstQXBKhpueUg9
         c6zr3n/wLPPwSJO2mY/PVmeQxt7GDPh1+cmH/4RZtFF2nulsElFGb0ErEEGfYwEEPqDd
         aaTEPLG6JBOoJ8HKsuubvgNfiALLsrL6byEEZbC/wVVp3rzOgskDVFPXIzvhp3lkAcYe
         GpSxYQRRwX7aDhWFBdBYH07lFStAPBW8R5jf1jksiBEl4uM8uMLiNGKBMbN2ZBZECozo
         bHt/VmoxwMjlycsrONGpTQ/RYDQ42NlhE1+nM616BxC8+tADowbIXUhd6GEC05qnJYsT
         Us6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000265; x=1797605065;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=;
        b=eTc3NxoWCsedrinV3dMbhiVF8eehSLFCT8qL0ot2GYVp+8uDLT1c08cipTNys9B8Up
         Crf6ET2r+FpzF4BdkA2ONzS/vG45dcB8UPv56t/zvMrX6ulJVmznc6Mv0kDUc5iHUh0B
         i29Fx34ElCexXUyP7o0MmVieond1ohGasdWx5vz5+RRCO7ntyb2buPFeqbauk/ZVBYLO
         bPvKYf+OiTJrGZOJjlK6x+5JjODidGUOgYn+lCb2LzEtvLuZMQ3jNx8CNomrxobJIoop
         qRiye/bdD3ZCAS6K3vtBzQlIpVL15sSj+EzPRSFX2d/EaV78CDYzodKtGUHuHDfFa9v7
         7Xfw==
X-Forwarded-Encrypted: i=1; AL+hErFk8+aoLm5O9O37yqAQd1a9fGvfNSIQXlLdQJxLwUrn5FLrPD4A+F+9WnNBxXd/OXeD4/gIoRh5djsd1LU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CWDC13iTuHifPWs/iCfl47pmT6wcfGa/Wj8CZO/hzXU5RVI9S
	ABNvVua1iBwWtbdeL2q+cv/x9tg3wmDH/OqwrYwL0NA7xiN4s48art0FvacOuRKQEY1TcVEs+91
	mTY26SfYqpXkC0OyUeaTHmKfjU8KfZHQoDfKvdDt/Y4Sz/Z70XEuKaCoNABaogVE4S6c=
X-Gm-Gg: AZFdTZe14aGpPL/CFH8eIAGHa2XHfF/QiBPm0/de5CGKZ1Fbh8P9spzOvG23Q08+U/g
	IqWnAym4P/If4E3ILtao2k8WNHTYCl1oFxkXRKOHYYpl3VefOCjCnm1u1HAeADsf6TW7en+GpbS
	KmauJiY9+GzAZY8yxILX9aWRX+y0h1gxPFoCYDfHbhymKVA9hdsSVJ4a94Jt2r+ix5xnjwCfBAQ
	ExRlMv08dWnIFxup0UGxXF07be+bxq6dpXlLGT/OM9zGieGTclfQwPzX9vphJCOMeiHiZXhMl1Y
	/DTDnYnhTDr5Um7I5zzwQ5nUW+/xQnk57r0beND8IOxY74btcDTqdgI8Oef8kySHaIhYhmaMquS
	uoYmqb9VFVAhTh0V1U1JvpUdh6JanQheSGmvm9vcs86z5RYd8aqmp1/njTZN2w0kNo1E1k/k=
X-Received: by 2002:a05:620a:a0d4:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ae6db29c4mr367439285a.3.1797000264914;
        Fri, 11 Dec 2026 06:44:24 -0800 (PST)
X-Received: by 2002:a05:620a:a0d4:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ae6db29c4mr367432385a.3.1797000264249;
        Fri, 11 Dec 2026 06:44:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14af0sm605657e87.22.2026.12.11.06.44.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:44:23 -0800 (PST)
Message-ID: <539040de-e051-46fe-a2f5-58e38d9d2932@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:44:20 +0100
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
Subject: Re: [PATCH 03/11] dt-bindings: regulator: qcom,usb-vbus-regulator:
 Add pmi8998 and pm660
To: David Heidelberg <david@ixit.cz>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Robin Snyders
 <robin@snyders.xyz>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Sebastian Reichel <sre@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-pm@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261031-pmi8998-vbus-v1-0-4d805e5a0f27@ixit.cz>
 <20261031-pmi8998-vbus-v1-3-4d805e5a0f27@ixit.cz>
 <8433ec2e-0f0e-4816-b3a5-6cdd7a6d1040@oss.qualcomm.com>
 <3c21a85e-4aa4-4c95-808e-a73a6e4f43ab@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <3c21a85e-4aa4-4c95-808e-a73a6e4f43ab@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX7adFcW2Ebmtt
 39t4RyDw94A8Q9TBJ+05Yvg0zyaix/LguszM6aYzgnhN0o7Vnxe0uEOA1V4r+uNexW2KuiCZgFQ
 0jZyc+miZZUz6VKxvtvOR2yJqW0rQDiJGOcbR6Ufsds8/TUJpvbxLbkjligYWxYtZCP/mx69big
 dL6qOge9WcNPgAq96iJaU/JJ5gxU7Vxy+0dfK7HV6ow9sQb1tFvYU5dJayghTc2LACg55kJ5HUZ
 Yx4YOYZUghqACQS1UK+QECAkDCOCU2i29ZgowXSs2410D+BZYLYi8N+CrJsG0WgzlPHw0bQ/YY5
 /pkU7pKNWJ8yuJJd83MZQ1IVcJEaCEIn/ReomjH87FkkJYOCfPIOvcwNTicJSPkmNARFHOWtBdb
 hGADBEJOQdMLPERpWy6b+czRBR5NNfcDlbCHLfA0bo67fYq0axRtd0Ir5anmj8SsunkYMGipFGg
 SHSrYOb9XyreuwhB/4g==
X-Proofpoint-ORIG-GUID: _wQqQKmTT9ALLM2RUwKDBQrzA5KFn3aA
X-Proofpoint-GUID: _wQqQKmTT9ALLM2RUwKDBQrzA5KFn3aA
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c0c4a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=soiY5HRRP-u14HR2CXIA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX9re7lh2frNUp
 pP1rl+Rujj47eQrD+1duD1lN/W+gEqHrDIoLyonH3/JjuR/xQLdJJi63ZkEQXqTypchMAPnGPNE
 PBHevt+U7jXIA988z1IFATMO4X+FiaM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110058

On 11/2/26 11:04 AM, David Heidelberg wrote:
> On 02/11/2026 10:58, Konrad Dybcio wrote:
>> On 10/31/26 4:05 PM, David Heidelberg via B4 Relay wrote:
>>> From: David Heidelberg <david@ixit.cz>
>>>
>>> The VBUS register block on the PMI8998 and PM660 PMIC shares the design
>>> with the PM8150B one. Define corresponding compatible string, having the
>>> qcom,pm8150b-vbus-reg as a fallback.
>>>
>>> Signed-off-by: David Heidelberg <david@ixit.cz>
>>> ---
>>
>> This is absolutely not true. They both have a similar CMD_OTG
>> register at +0x40 which makes the driver seem like it's working
>> for you, but otherwise the register layout diverges a lot.
> 
> In that case, since current skeleton and implemented features are common, I would add separate pmi8998/pm660 compatible to the driver, without functional changes AND without the compatible fallback to 8150b?

Yes

Konrad
