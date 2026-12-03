Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304906;
	b=rDzjTYZ59b4s0jozYh/LukgrLl2qaNQqzhiMqnBuf/rMRvbA0+9+HbMK7tYk8TUfpLf1
	 oms3GHttigbBlRSjhEjd59ERyuiLxEDD6HPacWpcEKNwt8JBodk61ES9i+5pGQs7UtPvu
	 giE1TkR35Qed0UdOsI/NmC8fp5tVAvNBYaDtFMXIfyTFCJq0c+2cGx1eaqWeIte7PlJXM
	 TPbOwUR/Pt2Q/zmdlQ/hCjYAGTUEv8RxRbUo49EjFoQCc0ihNqChOwp7kVpWSPlrHZzxv
	 HnhKnENW1eNYrW6IH9N3OBcYvbubb+TZmibI96aJSeDMcAPYCpU8rB31flMv26AFOJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
	b=Q8wHywEKaiKoJg+aHjnlAQUKnPVBkS6As61lfMkIaLhSgSO6yRStBnfTpK9modoJtrAY
	 C6tstfBLTh43rk1thGGpw4W+bDec8UQeZSmtgx8BNkI11MJiCP4wBLReRV+m5K0xMk3SW
	 MVtpVlSsxqNgy2wT3HYMGaE20o/G+Uro3WGxDmq383UnI7bojLX+QvUrK7xIXQo6bz02u
	 gfpyuBlV4XX1CLOH6aQMmSU16UsWKp+U/g7jnQlJ0Dz1iN1K8N+GktN0RavRPqRLZ04Ld
	 /U/p/WOp2dwnalpJz9ql4JGPVcfhdsIhf8nD4OqBPVkFewn5tFFchndofIABFv8Cn6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPBnA98f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Id6A8caA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251E7606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251E7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPBnA98f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Id6A8caA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGU8h3485545
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=; b=QPBnA98fgryErJSt
	+5aeBVYSuZCrfCjp+fCX+L/Ts5KoTfYrVhCvH5sbQTNE2uUkt2v170u+q9holzDT
	Lu+HaWfXJUHJmOouqsjeDxJie/H/2u2bmtcb9PkBIBjWHb6mwc3M8wVXH3VyDzga
	nHPSaQL0pTzImfsyJbjYVq6wa0TZIlAzNMV2OlMXBvWzxCcBT1p/Vau5iffhYi8H
	9rgQD86+cItY2gcZQkUuzDZ3SKOxHw4TtucF1TZBPQsRVe4gmQ8OBqU6XCyATIl1
	uRFb9HpCvRI3F9s7ROEVIqTQQxpAcs0EHFbVazvQqHsyk5uwqkJsnDkGkGimlPjG
	g+oEqA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41p5q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:35:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94961511b61so2294373485a.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304903; x=1796909703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
        b=Id6A8caAeq4fZzGdWgVzdyGn42i/8KeYk3yMD1qdtwr2KQLXdPXG90zmEq8NLZpsP+
         mNMNP1WPLeoso0XNIklnBIDOV1OU8X/uWSWxCKjjPhHXzC4LHqGst4vbOBRkEMtXppXb
         58dtACL6RGf4V/NbVBAZ1m7/ad+RUdJNTnwWPTqDYar+uYL41uVDAajoYgedzECE67gg
         uvV7JO03b6YTgvRsBOKFzeD1ANzsnoO5P6PfJ2Z3DU3HiC0qVvrCPUf0or3UBIrSG+mJ
         hmIQ4FWFGauLyIXsgTXOW0vczpigGBlDUBX+C707rGob+mLHGUSALeUEkwUcXRe4PT4f
         doHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304903; x=1796909703;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
        b=cIWk09/ADtT7vxNzzo+KDSbRB9NyhVC0UnKc6Pon3ZUyxAYX+R5B3gAGZmwL4k0oao
         xz2TqUvtTKDc40uYe18S32IPZ+2+lzwAx85nAZ3QvvE/9b1/bB2zXd5Iqyn44EqoPQmq
         GfIOHnYxnPTXvOL9XyBsu8UqREz/LpX8YbBBlvfIVh97Edz/ybdwCUvrhyQ/17hFuo+B
         iE0BPRny+Ro+00SQR1wqLd83TZOesbnOJM/fuFFhmVRSRbQiuXH2zKvaW/RomdGa63pb
         xtKn0K3N/9UvwX+fplDVF5K5bzewo9gei3zOtgZNJ6FHxYd//siyg1YK1WACPUuC08sO
         LtXg==
X-Forwarded-Encrypted: i=1; AL+hErFR0eoBhChIJ8inxN/GOEVcoIw/dISaWk+LjTFJwyjPMbOlIhAVqz7dq4HC/6NzxpBJMzv1mrlMkfYhDxg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ckvEeUHgXa7Th4CavrKCO6tndV2jJgcFo5F7D4i83H7yPkPJb
	4m279r/51ni5xvUCSPi85tys8mqfOv5YJKyafW/W5y9OPCjHc22VYoXnrYsoktBjU8vzQ/QyIwZ
	mkloT7PZ1CkbnBbtvEVqX/lB+dqvxwJ/t2nN6EGjJ0FQ8m7fh+93B/1TlhkW3K0FeJUw=
X-Gm-Gg: AZFdTZc31pr+KEGzc+FgIQ3lMj0Nk0OfeYBbQ/msYE2qhN5Pjb8EDI8milRt9AI/kw8
	+Gi7+ZpwoZZ1LAuq+ft48WlhP4y0OUoES/c7Wz8nFJfDprT3cJm8mONGPS5oFbCVAWwDk7QpjL3
	r/6SiZ7wXaKrK3ww07VaV+dL68vwjklYJvGR0nTQJPi1/mbhF0KXSMm0OvP36G41yPnGKVQA/6Z
	U9H7wHLUb3PQZBcwOPJicu5kOcmj6PxlJ04uBVbocwIEZJhO5ROHu7RFZr6LcuCIk99h/s5R6n5
	dVac9r6JWSIb2E9XBsH4zaOY9ughn/775cRwJK6XUzcZ3D6Dx9ldb0m+EHMcENvyjQS6+553Nws
	Tb6xbF5wstdm+yHVFGrQ6ltSpyNKrSx8e24ZlV+yYBYmtA6J6x77nTnoo1+MOmuGS9VuBQaVRrs
	u+
X-Received: by 2002:a05:620a:4692:b0:93e:4e1e:aafc with SMTP id af79cd13be357-949ba9a05c6mr8077628485a.36.1796304903439;
        Thu, 03 Dec 2026 05:35:03 -0800 (PST)
X-Received: by 2002:a05:620a:4692:b0:93e:4e1e:aafc with SMTP id af79cd13be357-949ba9a05c6mr8077625185a.36.1796304903024;
        Thu, 03 Dec 2026 05:35:03 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbe005f3e6sm76189465e9.7.2026.12.03.05.35.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:35:02 -0800 (PST)
Message-ID: <67b8c4bb-82f4-4085-ad47-08e40212cf0c@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:35:01 +0000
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
Subject: Re: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker
 protection VI feedback
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
 <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b117008 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=qbwID_QRwwrUub8pYvkA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX7pcTaIIgrDnd
 MC56rhUOL1eI5WWxUJNf3tQ1V1dRahODPpLO4/2LkieyK62jLTGtrtRGhQ3mL9xw26b+Xq5EOVE
 aWPp1p+by+c5zNRz7domc60A3zd5jfn258tBPSEsjJi+PwFtzx1+UlQNxK1Q//QJEQ9zuZFYOce
 jTaUGm7Z4fkPXmC/wg+ZbQBrmM33hKXuG6QLMIcJ/UGDFXuQK9SL/CeE67cLLaOtkfjmvI94CLe
 0Y7Gt/JjmKqtq0WR1lFdo4YcfnxUEG78Rpv8aSEHQqQKS+FomR1aXmYMQHvGrtqr0E5lUfjhX66
 UNvWCXJWXr0tu5WCXk/erbB8RdMmMeMNdO6FsW81+j0AFnp14duYzHLfeHCsN/xW9WmfnR8Cgyv
 MxT90zohwXccNq21RD+mWUPJyM5qUsEaPfowOdXTq2eV08LjC79NArydK6srFYwPrjjCy4Se2v5
 9XA05wZembWsFhFKIMA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX5MqOfKq0gJMP
 Su+SQ9ATqyuLOPqlaC2FFEFTdNCt8ZpCWCrOvHJd+W0eoNnxTno1PSO4YJOv/h53kILE3L1Q0gj
 ZAAPLx4aUtg0OElCMcLjGwsyAZjAtwM=
X-Proofpoint-GUID: bjr_QqcymKSF1Q85HBcNSRrIcakghZG4
X-Proofpoint-ORIG-GUID: bjr_QqcymKSF1Q85HBcNSRrIcakghZG4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 12/2/26 9:31 AM, Konrad Dybcio wrote:
> On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
>> Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
>> ports and the WSA macro VI capture DAI to the WSA Playback link, for
>> speaker protection. The speakers now expose two DAIs, so give them a
>> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
>>
>> The VI sense master ports (10 and 11) are picked up from the VISENSE
>> slot of the per-speaker qcom,port-mapping, which differs from the
>> mahua-t14s Gen 7 layout (12/13).
>>
>> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> ---
>>  .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
>>  1 file changed, 15 insertions(+), 3 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> index 93c7e3a02041..c5fb20ef9f1c 100644
>> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> @@ -477,8 +477,20 @@ cpu {
>>  				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
>>  			};
>>  
>> +			/*
>> +			 * WSA SPKR playback-side codec DAIs plus the WSA
>> +			 * speaker-protection VI capture-side DAIs. One MM1
>> +			 * playback open brings up both chains via the
>> +			 * machine driver's multi_direction_codecs flag;
>> +			 * the SP<->SP_VI control link in the tplg handles
>> +			 * the DSP-side pairing.
>> +			 */
> 
> Other DTs didn't get this comment, so I think we could shed
> it from here as well

Will do that.

--srini
> 
> Konrad

