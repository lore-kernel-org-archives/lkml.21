Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451321;
	b=3cVLvB9UOmZSZlXMITv2/naNMs1mnvKD6Wm2+gExXk7KISwV0qUaR+P/CmR09OtSAHpX
	 4u1Ulq2fjCSs6TH88dTLpSp4aNG5XgJEqXda17T1k6QCv7F6Z5wHSzWn9CaF64oCiKMBg
	 wbd6+Mz96SCgYMmz2n2Y0x3rmA6P6wZTICw7ZfMmdfsgXiAX126NelLxF6HRO9JglZs2G
	 YOSYbOFS7zvC8NPyDxbpjF9Xf/7op34ebW0NqfAMHMmVY5wj12Z6zCEZTwyFrCWnLzGcw
	 1I+fpdjQDlreiTJT2bDJVAKxFbQmkToyy1TPZZT1v+T6wU46gUr4vZYMN6crFzuhvGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=;
	b=VxYmo+CrKgFkCG8oKjXrnYDlk3c5JFjz3v/r3ci1KxJVdMYt7hZpXAV7Hy/kCsFSAMJg
	 oJCg3ToD0KmKviCQDRhuZOZhGtCD4CJh2uogJJxaQso4o40fSn0WViZiMFkS2PBdQs3YP
	 0pS/IKmhVxBKvEVHOoxnJR671dLsPUg9AUshqK+JhxNPHf8aluW0AbR1WO/Xf3BoLXKrO
	 qq5TWLrtj5P+bG8Jxpe5zPR6LBa1QF1EhUNeq5pwVoWC5xe4QMJX7D8w8a7guhDp1CTHH
	 L29ZWAKGmtxCk/vV8CeizvHrHBnRvzypDIitzWp8eA42h17nP9elZF6+yNzWtXLb76g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K4njb/Yq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+lpEk5l;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6B6606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F6B6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K4njb/Yq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+lpEk5l
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pMAK2110056
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:48:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=; b=K4njb/YqMAjHoacf
	5um0DxowHXnKjHv7Kat7KA+1Xvw+NLAWwv8sWrSyH9N3SC4E/DtjByHDmXV9T+o8
	4LPS+WQR+Q+xT/bwd/6OYGS/abQ3ywS9RuLddDGyN64VX2vvljGEmarZZU1kZIao
	s8NFaRLlbfaQ7SHjYAnz7ESZrnuPTwPedT90aCHYJnW2hS78jGcUFiAaN/z0q5Zx
	CRYfsxOt+Ru4xHFO7oOZb3zlP9OW8ug4OLfgSuorGsaZNaZozrtuo8QMPS7lESOk
	PRb7Wj285dzQOvup93MIDon3VPpILnZticn9TpMsncgo6FlBE5zMs3haX+rXvOYl
	NPe5Jw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7mrxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:48:39 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso2607988a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451318; x=1799056118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=;
        b=j+lpEk5lsLx4bhAQvAuLsp6ozBXkwwwNPmByYioDdcV0LvRsAMsKMQbGCNW2+mRwk3
         X8l99PD1LS13+dzVbFYmcbnY3gV82MISOCSweRZWaDifFn7wz80TA9M7Hwc2QP7z8Aaz
         iq2VxMwMrseixdZH+d7WkmOQ9HW0irUuNHJDzKauhe2v+7OEwSQTJsCBLu5eSMCHzahO
         11f2NZyImifYqgfjhDc4rF2XHSroGAW2MDx+CmV5cAH5DuMhQBiYSL86ziQaf4DbnjgI
         VmznJ2hveI5NMZyVDy3L/DvlZMFvnqz2NiU8daYbCZXjRMD3v7k07Rp5VGEmnJIUx6T/
         NJzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451318; x=1799056118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RW9ku6FVpQgz3yFOLuQ4b0Olx2CFhxmJlCRCXkm5pcc=;
        b=vSKYUhQtbKnzlQGhOMXqr3PpvjvLpthrsL/cmxOsBL1/sD4aJ6P6kB4dXCCJ0C1fvQ
         /3guVUUtaE25EB2HqTyo6yuCxe7RN2w7PT6ByzfjTkclG8d9jpIR+MlYfUCirB9hIaz+
         BVinBSzNpvwwtg9jJ700BFR/jeHLj9G11/XKl8vIgHRXxQjjSrOJSrSLvx5GpbM/M6WI
         KIsSCn8Hhh9IQQp6wtFZMK5M0nri5OofxgaeRxD5qmiC7dy7AKT2/MYUtzm1c/IIYZ3P
         CGnQ863/uDL/aWyZg2tI7C6wWsd74WngouWeAVQ86+PQmCL5++2hUhL18igiFmCM6YGi
         gcqQ==
X-Forwarded-Encrypted: i=1; AL+hErHZP9hv85e10mIBKBGcgNGYjFTd3nzmlZjqH4++5oNeeqeIxScw6ElAzy5fp/4mDqbgm2Ub5Y+/H2jTn9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0KSziNVHqe8ZeOW9VmpOPFGw9AgjzXE3/jO18UYE29Foe8OlW
	4OeL+cOjI+EPYG/gMYGJL+bpFgVC+1PU4yQWF7S9bZcu+DzOzLTAzIiQXkfhKCkGXcHh8l4lCwB
	Lx4BBah/KlKCwg+o8HM+UyXXG39sEQkUVuELAU5THSnllmWPtH3D+WDqyL031/6Ds11Y=
X-Gm-Gg: AZFdTZcoiFMbYI+631NlwdSHhXEqpXa/LRYIDhG0/y+m00Dpksn0BH/APbnDND5N5oP
	3X0Agq775zm1khDGACzDan2nsioWl4P/vfV9CDRIYIhHo68E4dySHdwBMJX0g7ZR2ECFWe/00DS
	wFHNHr0SjDqZhfF5c57EkoToG2+3pvVH9HSA8GxjOw8Fhdl+1WzmosJ0sT4/yynxx2QrSj2sytZ
	sl7Gzl48pFaZtwp1pPq0GwnfAQzMqflpyYPTJGFkkz3hodwevv9aztueIbSTLHzvOmhFsbKVwL9
	/cP0uXf4ZdbobpCq2LsOmAivlIHs3vjt+0sye5ZIlAWL4bE9EOut2K1Fv0OWO0cmeH4g+4a1ti8
	FAE+sfojN978gRRypLAXCBvMmakMQ6xf4hJHonSZqt9Fp1NOmbYMNhvYdBJmn+WfAahgadI7hil
	BhiMacbMfGiOB+0Q==
X-Received: by 2002:a17:90b:2692:b0:3bc:7653:5524 with SMTP id 98e67ed59e1d1-3bc7653a622mr2808039a91.49.1798451318461;
        Mon, 28 Dec 2026 01:48:38 -0800 (PST)
X-Received: by 2002:a17:90b:2692:b0:3bc:7653:5524 with SMTP id 98e67ed59e1d1-3bc7653a622mr2808018a91.49.1798451317956;
        Mon, 28 Dec 2026 01:48:37 -0800 (PST)
Received: from [10.218.4.26] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm40029097a91.15.2026.12.28.01.48.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 01:48:37 -0800 (PST)
Message-ID: <dcfae5ec-0b71-4109-ac7b-118487bb9d09@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:18:33 +0530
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
Subject: Re: [PATCH v6 0/2] Add Qualcomm I2C target controller driver
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>
 <ay7jW8BXZ85KhQpO@zenone.zhora.eu>
Content-Language: en-US
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
In-Reply-To: <ay7jW8BXZ85KhQpO@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: yF04ZxG8uOqhwWd4wuT0XepCjK4ci6Rg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNyBTYWx0ZWRfX7j2DKyLSgMhd
 YQYUqFP+gA6SJb45GD/shM3ogIOSzPq8R/AwNI6gPBfArtwKF8O7jW3RrfFUTxm4dPdD19uThKl
 YJMGcFUa37HTC1gf/1eKFxh29UvAwhUZp33UxA3yXaaStAsIHgVY+VnDiwbtMq1SFhj+nyQHHQ2
 oUJziulPTiYUuwWOUOhGifrSvP2+0nZi6wonVVqSeVnSTXra/cY9OCUbqLh0iIg0U8+QpFGxNlK
 HL0Ik1LTHYxLNNeETywqzoDDsba+35qfK+QSjVm5FTWR+xpAVDkNaqnDsOnrneXofleaIQZO3Zg
 On3VYuyuOA2HizHQPfJ6ApBR3ZOen06aU1D7Q10Adz6X/mA/tW5M+DkxcFs7YYKPjuLk0e3yWxe
 aSGKugMg07aIBtB74QyKw+DU/F+bGqZUDEUNVJsgTEi/UGOidKwUEg4x0zbPy4xdhvHrBf/sE0z
 xNLmrWX3KpFUO+afiBg==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b323077 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=TtE7i8I6neXHbxci5zQA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: yF04ZxG8uOqhwWd4wuT0XepCjK4ci6Rg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNyBTYWx0ZWRfX9C3xIwUFxaSB
 OCkK+XJhHupcjW0T/Wy0MCw1r3zg+m9u0fdAdUjQUP6Fl7vtuxHBPZyWX5bpWqxq/BVlju3kRnG
 4cvzGD5yblD3Urcy3tH0dQuNN+/Kk2U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280037



On 12/26/2026 3:13 AM, Andi Shyti wrote:
> Hi Viken,
> 
>> Viken Dadhaniya (2):
>>       dt-bindings: i2c: Add Qualcomm I2C target controller
>>       i2c: qcom-target: Add driver for Qualcomm I2C target controller
> 
> can you please check Sashiko's comments? They make sense to me.
> 
> Thanks,
> Andi

Hi Andi,

I have addressed them in v7.

Thanks
Viken

