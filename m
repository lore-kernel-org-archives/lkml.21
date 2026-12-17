Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505756;
	b=D4D5ZtP3tg0vgriHIEse2fEzSmjfFv9cU/cLS0zspGvc2zQr+t1HlNAbXCtDh7HCVUKf
	 PoEYInkeAH7TjOrUjDXUs9bTFP1E8BUqVCePnzVfW32ob0U/pSltah8HM+w42YmelQr9P
	 2nia4r616YfDw//3lKejW6kz4FppQczbE7Ve1+4EdmfovlYq+i5keuZIutcL5dV/+GPxz
	 UW3cDJCf6xZQaL5u87x239IheGEgZxJTh2dyA1s7rx9v440KUe+NBnE0AMAnfJ15p+rgG
	 F3sEiG4c5LuFsfwshDyllY3JpVs7/7AXppQB22O12qPPzVeMW+y2MYTENo8ohHUnbkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u4/t2GhqtScVScHnyTw9tkSF58hhTjcj7/BXZ2SuPt4=;
	b=MpsvHKnjq+/WyqgLgBNs7h1HT4jC9gViid0ms+qKbrd/3WlLuXDFOCkkTU5IeL8rC0Yj
	 G+hsFbRI0Qs04IuFyaeIcBEJ0k35q2rYdDRVe/qpjvn51XdNSCfzC4Xrc8jhjIjkh7B+M
	 Te9ibj/Cr5poiF5oz2LNl9eDy3ya16dwP8kpl3RFWJETg8LnGl9eJwOgMvHOp+cHX+UO9
	 GIrV4zyaD3/ODEqQ3gHO6WEHP/IeCmZcn6dXJrWxUPjKeBQOUNF8ONUGkhqc4vmJUaINT
	 O0ox2lcoW8ta2R52krGEi521PyKkWNN55vCR8nfTPzF6+tPyrynMWsYTNJ4KLSi5bKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfKg475T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C9Cn3hDO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE996606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE996606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfKg475T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C9Cn3hDO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoMA01239982
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:09:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u4/t2GhqtScVScHnyTw9tkSF58hhTjcj7/BXZ2SuPt4=; b=WfKg475TY+SBY3IC
	dSnbpMQKn9NdOfI7QF8eAAIyWavX1kJGUYdtaiaEmvrXVT67HuPdpqNXToqPumOI
	/CPusyjDvo0vbc7KeRK8lsI+qZbe/jsWwwm1ADxPBca0+YY2nfIFuPPudsLOp5ZY
	gfLQZd3cTBVVxTPfntbCQvex7H1WruEPBbnPMpd/JkIY6/WsYrPPB8Tmdr/pZigi
	OsTTqpdR/7xHoezaFCOMXtnL2sz8TgfniOfufbv3gg99BKxOUe/p/UAOHnp6NlJ/
	AUVUwKzfjLZ74XMGEbE3D4dETHosLM7INGpz1vGctABdD6wOMkIZA2RDiBWC6nW8
	iDq2mw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegdyh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:09:14 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602cdecf95so1601061cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505754; x=1798110554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u4/t2GhqtScVScHnyTw9tkSF58hhTjcj7/BXZ2SuPt4=;
        b=C9Cn3hDO/vZyE4ruTtLgVNUhnCrGS75iCTqvHV/vZfrfvcpQhAQwt0LKYomE62pA4O
         A7WI1yW9NELLS7eReUxbLFnWURmvOqBqeDp/fHgran9ASbNw7QzhX+SSuRZU8J6mFELq
         IXEVA5NAZEc7WGl172OQnUukUR/qtRuZiZG+EzAhiWPGK/Szvezrt8eVHSLB5jM+jZwE
         haxXcFLoknCLO+WUMepx6r3W936Y3ufJrQmPNXEPoXO9rjXK5/9tVWAz+GYXds4p3t1C
         JF8nvHAmTAGG65BcdJ+bfRPp0GOuevEp6XFjldqfF9/vBF0/JXHgQb00n+lyvRcZIDqx
         yH/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505754; x=1798110554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4/t2GhqtScVScHnyTw9tkSF58hhTjcj7/BXZ2SuPt4=;
        b=o7PMKrL/RSdCbZVt5qoK/DaAZSXI24dtU+ikdk3tLmYDO5TLpTY+oZo296XOn9L7HV
         plIx/HFPdIjGXjqvR2vvZfyVSx7Zp0FZUdDQTnyl6sw0ECjdYxwq07zgon2Neo79sQeR
         KoKEmt2KvLKEbZSHmkvLSiIcZ3XQ5ETSJYkYkAqDANnslZ2oxHvfBKmVCWAih2fMF1Fz
         hgl1GiLOltrhkY+rgfQDfUgtoRBU8sS9SMcp7DrxBYEoOe4ySD9GeBDzO2LsyGke//lJ
         e2w+yfiC2Z9caCA3nGSL2W/48A8+JTHaZTanjvE9ZJS6jD5HQ31v8ncX99FsOMSBLfPx
         Zh+g==
X-Forwarded-Encrypted: i=1; AL+hErFncfr/ED4ih7W0SETmW2tWUuObYkLX5B5khhqNda+lYgrofxOLxxYa12SoyxrABywzgzXCbYMtFFj5HZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqpPdf8IyZzrjwda1pK0CGUC21bRgLUrC1/7QqYjn4p2uSupu7
	GJQQInhXKyMa1TGNce/bBLbK6Sg2vDPEVx3jHJC4TOE/CKDS8vN8J9KRnxbxTAY7JslF9hFz86M
	Ki5vn2QHwz7rZVYq4oFBaG9O13ICkeiuXZvaWil9twRFwfSS28OysY1zJehOiu+fvdTw15HzuX8
	k=
X-Gm-Gg: AZFdTZej7LsS0erqyHfwG/riypLrcsWbFHr/ZP/l4P/Jir5dvIELynzGpigox/R7HhN
	YUY5e9xf94jvj9JXXx6BQc9iP0NP/y+UWhfU6fnA6/vbxqUSknbIzXpjdV2HEeGa1kTZ4EhEPeE
	Bw7yV8CNtyYaIsH39LZqYTZHLvFmZ2+rlu8KN471EQgQTKwvmz18oFGB+HXKOxHUfQyjF+qXCCd
	UBmWfj7Om6PaY/wt9ICTHmbmoeA7MqalSQ2YxlonuXMqHvn2h/2pUkmqPWglHflh3/qqOb7RgEH
	YTdgRFs5ggn9OgO1TMRbrAVUHJkYmsJfo9BOojh4ZAlpFukg3d91E2B7gsrIGIu/334cpxw27KD
	tZznrs/nntBOmcOAr0VlRaUJCru9j65pmjr7QHK5AfUzDP4mM/B3t+l0z83+5r8iOy1M8v/5LBi
	G7gMpxlw==
X-Received: by 2002:a05:622a:8685:b0:560:370d:1426 with SMTP id d75a77b69052e-560509f83e0mr23308321cf.3.1797505753863;
        Thu, 17 Dec 2026 03:09:13 -0800 (PST)
X-Received: by 2002:a05:622a:8685:b0:560:370d:1426 with SMTP id d75a77b69052e-560509f83e0mr23307771cf.3.1797505753387;
        Thu, 17 Dec 2026 03:09:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae328sm163386966b.11.2026.12.17.03.09.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:09:12 -0800 (PST)
Message-ID: <77f63f15-922f-4506-932e-b8e1ece00ece@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:07 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: add missing Iris IOMMU SID
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: sophon@radxa.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, David Heidelberg <david@ixit.cz>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dragon@radxa.com
References: <20261030-sc8280xp-iris-iommu-v1-1-1e3fb8562b3d@radxa.com>
 <e1d97fe8-3af1-4429-978e-9f2ce59e87b1@oss.qualcomm.com>
 <A31EF798FBEB36C7+17454013-501a-429a-8918-1087baefd339@radxa.com>
 <8771620c-3ef4-4d8e-8c7b-cfc7681753c4@oss.qualcomm.com>
 <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
 <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
 <n5e33suevpfaw26kexnui2x5jleltdx7c3qyke65m4zvcwcuea@3hwxixoj53xr>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <n5e33suevpfaw26kexnui2x5jleltdx7c3qyke65m4zvcwcuea@3hwxixoj53xr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfX5eIB4GyJU9Ub
 1+4sP/mw1hLvMh26YGkj3CDck5oz1P3CzYoceo23hyCPAZ74MxeqksxhlPMCaTre4gOhofjAYvK
 QSBUNuCgOy4wuq0IcqrSlhLPgr6vSgM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfX6RQRrY529yGU
 CMwVD6ZzaX7C7ITYP3gyKRnjXe2qh4u+Wvi4UEBX4ntCbFRnbxKGwc1FZ9SSV10E2J0KIF+DkAy
 d4zn/tnQCO0/PL1l0dUcWZMeAwx8S7trBvxYh7Ty78sb5HsdiEYQvOU4bmxDH+LIopg0th6z6c+
 gJjxaVCHnUP7jZmyMKNPRxciOqbjo8Vo4HzjsWkr6IBwerAEAjqbrI4A7gTXi0JDa7jLkZ0o6k1
 eI73H7/Afe6seTICYANwe8rcE7ITdn1mbnRtcCuCGzzIgtjJifW9xzxyakEsz7Hi+yD4uzkWTJ6
 89PtWCeQwgdboqe086asPcGWg0BfQkV4LK4HYK1u2CevKINf5yeOVCZA0qxgp/oO0F6An+DlB7H
 fg/fffrQpwiTxnxPGBtjEqn4x3hhXdYX4mu3tS3i2zBG6rPxB/mCXj08BCCPeVu/uVmVx4Wgp2+
 S2vWBsd1zPofeZOMs/Q==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23c2da cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=ksxQWNrZAAAA:8 a=ohjyUbL5KE5WuTpQ018A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-GUID: 3fU01o2nbz0_ExBZVd_-2XGni2JYA_zL
X-Proofpoint-ORIG-GUID: 3fU01o2nbz0_ExBZVd_-2XGni2JYA_zL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170044

On 12/17/26 11:56 AM, Dmitry Baryshkov wrote:
> On Thu, Dec 17, 2026 at 11:04:00AM +0100, Konrad Dybcio wrote:
>> On 12/10/26 3:40 PM, Xilin Wu wrote:
>>> On 11/27/2026 10:21 PM, Konrad Dybcio wrote:
>>>> On 11/27/26 9:31 AM, Xilin Wu wrote:
>>>>> On 10/30/2026 8:54 PM, Konrad Dybcio wrote:
>>>>>> On 10/29/26 5:14 PM, Xilin Wu wrote:
>>>>>>> The Iris VPU on SC8280XP can issue memory transactions using stream ID
>>>>>>> 0x2a07. With only the 0x2a00 SID described in the IOMMU list, those
>>>>>>> transactions are not attached to the Iris IOMMU domain and can trigger a
>>>>>>> non-secure SMMU global fault during video decode.
>>>>>>>
>>>>>>> This was observed while decoding H.264, where the faulting address fell
>>>>>>> inside a DPB buffer mapped for the Iris device.
>>>>>>>
>>>>>>> Add the missing 0x2a07 stream ID so both Iris access paths are mapped by
>>>>>>> the SMMU.
>>>>>>>
>>>>>>> Note that the issue was observed using Gen2 HFI firmware.
>>>>>>>
>>>>>>> Signed-off-by: Xilin Wu <sophon@radxa.com>
>>>>>>> ---

[...]

>> And given Dmitry's semi-recent advancements in gen1 firmware feature
>> parity, I think we may just drop venus support for newer-than-sdm845
>> in a cycle or two.
> 
> I have this patch ready, but I was a bit reluctant to post it. Maybe I
> should, listing the recent iris fixup series as a dependency.

Let's slow down with new platform submisions until we can fix the
iommu dependency..

>> Perhaps someone with enough tokens would be interested to move that
>> needle even further back one day (+David?)
> 
> I have SC7180 working with Iris (patches pending, sorry, I'll try to get
> them posted soon). SDM845 uses the same IP core, but in a different
> configuration: it's a dual-core arch. I'd like to get Glymur landed
> first (it's also a dual-core system and it neatly reworks Iris core
> parts).

Great, thanks

Konrad
