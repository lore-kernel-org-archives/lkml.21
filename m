Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337653;
	b=Kc51du/g4rLlau6JUkoR1mUeUKyiZPZq9cfdqtqfJVn7Zk6+CXNzYgDfI+jaelSEtP66
	 09fdNGhKUqIv41yo06/nDJbZIB/Z0x0LyVWd5F0HL0ZCkcbN4mw+fZXflCvaWr+RJVEpy
	 ZjS2RKmiZiTy+uPhkLqZGg6q26h3d6C/inJvDos+j9gnCTsrzc9liCJ8e+ZTuoCOh1Muz
	 7hLU8pE0/4s6LkgSSAIeAeZ5/o8LDCn15eP52B+fyQs1FGfGUdqo41/uo/XcHhv5oixbt
	 VLLKC56maaLqfue+2akqKsaFOl6CMW5joP1Os/TDThMiba8gcGpin2LjK9QqSaquO7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IJIBhgGeEs7tUmyrWAXIc02x/TdLt+iiYWZCCZ5NPYI=;
	b=JPAYhYB07tdx2Z4iyX+HV+jqxS8/HeqTyh0xMbOpnWpZK7G59zPjZ+iIkfyBEpcl6+Im
	 aPzcdjOMPO2hrEzhPQ3bP3xZTZHWYUk9aR0H7IA9GKvt7jTLibWu+oToqVci28ALotOU5
	 cchvuK8irMVUOOUGygdQfRvMFmVDE3sgGQET9Zya6AL667jGAK4w0M7bvPgqPYs0LGsjg
	 wdOYVu/oOZkY1natYfgbLi9P5P+gCg1GVfJ4eI6PNPpMvxJwID9YmQ8nhy75M/tyMOd/m
	 c1/19CPzI/KfFCzv3Zw/PNT+hqU0YqWfZNeFwqb4VcBg13FP99aZNLmeko7m2EZuu/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZvyE2eo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dXfit21f;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23616606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23616606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZvyE2eo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dXfit21f
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCJdG22476044
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:27:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IJIBhgGeEs7tUmyrWAXIc02x/TdLt+iiYWZCCZ5NPYI=; b=jZvyE2eoo59zO9zG
	lU5Ao72Y9aHn12lpQxB5jv8TPoupOFMwRaeVd2RUR/6FWetT2U4kIklh5TxrLWYK
	gBDMH98OgA3953Mvd7nJmSLiYPTUwe298IuP4Xh2z70yX7KZ3rrxEzQw3q86bYfm
	XKi6+wgn5IQojmoh8RuRL66TyqCMkoxRHAP0OyhfT6qNBwsfXV8azHsI7D0GiPvL
	F2M0gyoFP38trVTvVGQrSKoEKPG4LHs9QyfE7SahEgWeSCm3pFRZSjw/H1jVaZdt
	Pnp3CJhXMQ6llPwtPLA+8VhdrDancve30uI+I4tlqyZaRqtaQSQ/7Q9EGlFHYk5C
	fBLVIQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41w0s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:27:31 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602cdecf95so784521cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337650; x=1797942450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IJIBhgGeEs7tUmyrWAXIc02x/TdLt+iiYWZCCZ5NPYI=;
        b=dXfit21fzZvezdNbhggMEdJcGm6i0TyUFFMcnjURoRy1rcTHUucF/PdCRxz6lKbnz+
         sP8P1Oa2XHZCMr8N0ozQYpY4Y2bGAy01yzipX/oNsvXE7ZNH8ckc3whOhwrbZoFG9r2z
         uyo04cRn3qwStoqqwcZk+AxuSMnsA4cLi2NGlm/dxuJFiS3FzNLZka/VNn5svWhJLhfd
         uvURl2O3fYVf/agEyrsOxRqQoitM/avkUbIjFVCr2rxsSYD0YxbVLWizOSEJfjE5OKtq
         Vth2g2YVjEKlU8YipUkWsWlJ2QV8WKwD9e46NiFVPEf9QMJMVfupm+caEGeSmfyVZOWu
         0+6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337650; x=1797942450;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJIBhgGeEs7tUmyrWAXIc02x/TdLt+iiYWZCCZ5NPYI=;
        b=zCk6i1RH97NP1tX6i8lielPE6tKHugkQD2jxP8olRd2Vu6fiSmq8CCLqMGP96oBrj5
         Ncwkle7KLRVYoFInQqhFrWdVLS9fzlvQcYRGanNwc96DVa+Nd/mOKG3a/5gHNgBOsBMA
         ukn2SdB9n4/FbB6CDpaSOtSZSAj50342WTY7j5d+uCMc2UFdyDN2hANVu6WIUOk0GU2x
         WWyZMEnPG6NmD1QwCCba+14fFsBY/zM6jIByjE328u+Aj6WF34QQf8Xc0CPxdDwWw2a8
         ZhwcWs+qGiCyTPwPU/TYhUVQ/hwztn8pMBf+VtUXk5L5svjXJfLG5AorJONp1CKPj9/U
         c35Q==
X-Forwarded-Encrypted: i=1; AL+hErHzZtwdpJrul9F/4kayWC1qzCtN/GBsOdnHAsMWSdnnC1DEnrNDD+iSs+JPPVnAZ1Sk8HWBOXhwAyKtOrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMf4pXdMEJr8CnQfXuGiZB91TSA6UHatPQMHfK/sjL7CarlNcK
	3swCXJTZztqaUdNC3R14t5bfU67+VKMP+3EDgLYlbiah1UPcWXClO7x/In+TbpcqlzxXUOHTk+e
	glSS27uVdmOS3x3BP8XINEt5DUpjWTsuKgi7PzZOuXjP/nkDZwTcDP0Aopxxj8UFcPec=
X-Gm-Gg: AZFdTZf20VpcajVws3z5O+rUdcz11+KgGbf9PW0PexxMU8yUC4OPXBrpFjYcDeJL4Z9
	dhzWs+39i35Q0yQgOm7ruupLdef7uiLyApH3M7V5kKbKgfwuAIRHrF43K/FTK1BVWjayNcEbdVU
	VlJqn9mjxUxfsroNbIUFjj7FcCvJxC0DLg4Xv0f9/TNKZMdPO/N+jjmJP58KcuF/bdJuzN+TFAN
	eV7tFoiv+aUROjagT3zEn4IbhO8Vzx4Sq5hORfWH5JcV1Z7B03dJIuTF+l+PwTethoexZOhj03Q
	XeXA83ikVmOgvFLG32tiBnNFYCU08NDqVz8TFHrPoHu3jvvnbk55A7MBoRBmiOCv40sCUUyH1UP
	/howybVHK8LU449PehCAaHFDB3fCS9DkNMsgpB4MAir2YybRd6KLnljQOizF2Xjogh2bl9wE=
X-Received: by 2002:a05:622b:3c8:b0:560:369c:1a62 with SMTP id d75a77b69052e-560369c1fddmr11461301cf.1.1797337650143;
        Tue, 15 Dec 2026 04:27:30 -0800 (PST)
X-Received: by 2002:a05:622b:3c8:b0:560:369c:1a62 with SMTP id d75a77b69052e-560369c1fddmr11460741cf.1.1797337649639;
        Tue, 15 Dec 2026 04:27:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3914sm52694966b.69.2026.12.15.04.27.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:27:28 -0800 (PST)
Message-ID: <54166774-d513-4bc3-8984-725ef02986fe@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:27:26 +0100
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
Subject: Re: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
 <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX80O7Y7J7OiQy
 EMir5wyCNdCagr+C9tuRt/V2QXYY9uoZzB81MXIGdyjXp43lyabDS4CHAK/THGs6JugYmrd2Ev7
 AfscGdLgIQdMrF1K5m+N0u43u81I060=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b213233 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=UwdpKx-fOaSEFqaQeXcA:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: zVbgJdMjG89CKrXFi_WT_kFqGtGPkrh6
X-Proofpoint-GUID: zVbgJdMjG89CKrXFi_WT_kFqGtGPkrh6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX31OVPOhl+IHm
 mpBv1wLgHYr8iPd8CgVGR62VxQn/oHJbOTIjV2PFf8Xd9b9d/7FEaFZDQbtNBdh4buiRyf5gMVN
 FL/yo4s4ElhGzjAH+hsXo9Sm3cCYJHaF9zY2hnMME9yVlj1vyG9NevLOKdtomhL8WKyB7d/PXqG
 eAkefHTOqpbpUcIXkkvduZcE7DFmlrkI4njGCajCv1Wq6LRet0KjY0vjmcHigYBlOiHaNbTWw9a
 xmDZo4b0miw7zuIJNDpzc3tSd1z/pCNg8SZRSzM/V/5jbHAvZEH+7pH7fyBNEXSdrL10zh9zVMg
 kt9uUaCkYwBiAEw8UvJxNcAI1FlSFvuDTjLanSmMtf84jPG9KNCXrftlYiLXtljd8o5bk9HFCEh
 zbH6hg09ozdZ7q4xRidv1qJ4RbB/Pw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150049

On 12/14/26 10:47 PM, Abel Vesa wrote:
> On 26-12-14 15:33:11, Konrad Dybcio wrote:
>> On 12/7/26 1:12 PM, Abel Vesa wrote:
>>> The alpha value of the Zonda and Regera PLLs is a signed fraction.
>>> clk_zonda_pll_set_rate() accounts for that by programming L one higher
>>> whenever the alpha value has its MSB set, but both PLL types use
>>> clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
>>> For such a configuration, the rate reported to the clock framework, and
>>> so to all the children of the PLL, is higher than the actual one by the
>>> parent rate.
>>>
>>> Add a recalc_rate operation for these PLLs that takes the sign of the
>>> alpha value into account. Use the alpha width of the PLL to find the
>>> sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
>>> alpha value, which share the Zonda ops.
>>>
>>> Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
>>> Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
>>> Cc: stable@vger.kernel.org
>>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>>> Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
>>> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> ---
>>> Tested on the X1E80100 CRD, which boots without new warnings, but does
>>> not exercise this change: the registers of gpu_cc_pll0 read as zero
>>> while the GX domain is off, so its rate is reported as 0 either way.
>>
>> You should be able to test that on an x13s if you have one
>> (camcc pll2)
> 
> Already tried.
> 
> The OV5675 uses mclk at 19.2 MHz, which comes straight from TCXO.
> 
> For camcc pll2 to be used, it would need a different sensor.

Get crafty ;)

- F(19200000, P_BI_TCXO, 1, 0, 0),
+ F(19200000, P_CAMCC_PLL2_OUT_EARLY, 10, 1, 5),

Konrad
