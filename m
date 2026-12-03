Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305425;
	b=3SOeOz+XE0FgsbFF4/ppN00YpJU38VlQ+5yrf7zLSp2sFOfz60EKuiYH00V501xs6lbd
	 fZpI5PPcgmLu4NLPJZ3EpQnj6L4hXTlQVt6EajsHihQNQtH8coBaxqfPbrRijwgQAC60R
	 Xf3ORtrzjFWy2vmrou5DB1WIqf47sScMQcQS4P6voOxq9E6M56F97jl43HxLibJZWYgCm
	 MG8AEeoTwUvnUuTN1i8i76zsmIwaSWkSjiLaYYdDlgkheh8DQl5bTYlBxsKitLL38kdQo
	 xQl7aYx/jdNbyvjW1qYAHlyEjZUhYnYxVZ/yVIBKASWgfkiuIqqttDkFY49AcGBhFvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=;
	b=VEQTtst4+3ebn1wcZTiG6wnCkhokBvBiaDxqCxksw/IVczLFXH2ehKn3DiXoS4HoIG1s
	 f7+1CirYOtE97+TZwkGtKHEs3dKJfcH8Obnt51p4NvwolLeJZhT5Amy1gNDicEuHaiPcY
	 2fLXxvjFl3t6nXylb9v3dj5B/XuIKmZXLDsCZiAq/D79ZviqwesGbXvGZjnMafw6QF25a
	 db4bw0lgosbeLUXr0hRqH5nPY8bZomD+OQ9JnBJrNelN1VUBYtu9I1CMRSA6yVCFYSfsr
	 OYPuKXzQ3XCYfjwa2wutcK+6Z8WexQfpgWQ95Zk3iJkNMQ6fLhZLk+j87wIJUo3QOww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BHSBaHJE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xtbe5L1Y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BAD606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BAD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BHSBaHJE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xtbe5L1Y
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGAQu2089682
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:43:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=; b=BHSBaHJEl4be3SDs
	tBabHjxC1RUCjB4e6JcskIWSlsX1gdusxQU4An4uD3lZzabuCTB9rbFBzJTkwiO6
	QRgRm1SYhLnwAHxYDn2coAkZ+ksjad31PoIxUJu2onhva4b5CyNo6xnG2ECyZNJT
	oPLNLP4sTV16tF0chl2xLrLsB7rROi8Wr3q8g+HvPJ11lDuXBt6le+6ZKVmjGz5Z
	i4M/i7bp8e3OIiV8PSHlXlAPAUj1oeVIkfQ9AHDtpE5kSLH681dAGbORA71gQKJD
	MdhfT5XcbNhHWOHg+i7NZTKrU+r29Aczn61Aj7pgUQJMlne/NEqTWUjqymLXRlwp
	bBYRnA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6duru3x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:43:43 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2d60a8bf5so2474505137.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305423; x=1796910223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=;
        b=Xtbe5L1Y08CGs/vD7OucBvfiTyHr8gr5xsb7YLsPhfNtc1B62cV/yQ6blrvWoo8W5R
         9BRkNWYsKkriDDXcFaB+kamyycX64xpbeupPX8SJve/nbuOwETUPGwP8Ulq8lM1ituX4
         V9BbWOz5bV721LJyOta2PleVinncqrDbPnOtS0plMlFGKUykl6epdMq11HvZWch4E05x
         K33OmZCUK1j7AMDCQVC6TERz6+7ccfjR6GrUU4TEaDYrMR48sKneyV9QxfVAH64L88hJ
         BTyO+j47qzIP1Bp6y0X3ygeBcJwFmx60zobzFQUnB3jIztCQvZ9Jd4hzQspOr1u5Nfu0
         iryw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305423; x=1796910223;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=;
        b=EOhTSvudxWQ1IKXEdoql9k73reiTiEILzo0tv7UpOS+fSC4fJ1C9oiju0PayBiAv87
         GmASkc3sAIt45HM4Wg5jXrSjmRHcH7l8hqXhbfbAUrXhY78OLTCBKxVFLWKgvk/dCB9S
         1REEdRupfeavnKQbyKUB4CHGxvqilYFm7/Kp6UJK58byHFEwuFB36ynjBPZqNtQVuhdO
         O813EozvUZ2+SzZP46//CrzjI+Pd4IwgpD/rjtlwu37naE5KDAYDzaThBqIpKFa0DmIv
         losFMYn26WpMaph851ZdefnXn/UMct4NbgCqO1ZsfidwYU1NpNbZ4KUkddScqzWu68hs
         Sr3A==
X-Forwarded-Encrypted: i=1; AL+hErFgjd2IHPgX/+K8JEJGL05pFkJEokkyIBGkAjorg01EFjMHsfu7kx4eRd0BWxPJP8vBTFok8TU/L6S9bbY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HHk+KwNiC5SyZuu+uo7zyQP2P69TheymcZVgD67GAqCheCnE9
	O8rVG98KdF3y3A8wxmFwWj+VatEcP3KojOVRE5RBFmRHh9HYWKLBczxL3DM2fKHQx7atzQKVH0j
	sK1vhzG2OBVAQWkeu4bvD54Wdqln1c+6ftyOWqrmccPETIfuSnJmVS2aD2t5f5hf3WSs=
X-Gm-Gg: AZFdTZd37HR+qVpXRDNL/rsQf+5RWYCxyFhb+Vl6zOtmE+03uuTtXuB0aMyGFBwdQJ7
	iNMz8jFoWTQuq3rT1pgwGaqND27EURma713z/Y0ehGY7hNLD+rdMwkQmesYFlTrmPPiMzUee8QE
	8t4ZiI37dd5oG6MdKkAQ5SXbZI+K3+9xX/f3IdLlhNZskzDUmr6DqOuTFpU3HXp+HNHFBxF6qZS
	l34flCg1jrIfrtUmhJdNG6Cf/qCIpLa2vc8FUG4N+u+hyp24nSBSGrVAPfJspJt61xN6OIerACV
	Rr45yZrL+O5rkmaJ+8/ZUamD7O0fldbcBRKDPHDylNs2Tt8Tlcq9lHXeKnWnHX0mSC4okkxfgel
	zcJdm8QNKjD2ge8zGT+daSu//BRFCa+dx7YC/xc7z4jt8hyKrR7BREN+RYeHkA0tCfnMW9yJzGf
	9N
X-Received: by 2002:a05:6102:509f:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7d73959f3cbmr27521288137.27.1796305422530;
        Thu, 03 Dec 2026 05:43:42 -0800 (PST)
X-Received: by 2002:a05:6102:509f:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7d73959f3cbmr27521252137.27.1796305421991;
        Thu, 03 Dec 2026 05:43:41 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm86583371f8f.16.2026.12.03.05.43.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:43:41 -0800 (PST)
Message-ID: <cf855506-bd89-4ef1-9a71-fabc515e61e9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:43:40 +0000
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
Subject: Re: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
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
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
 <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OE_7x06uUupmi3xcepMhP3pf06CGEYlV
X-Proofpoint-ORIG-GUID: OE_7x06uUupmi3xcepMhP3pf06CGEYlV
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b11720f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=1_QmtBK7PyBu8Y27UPoA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX7YBr3Vh3vv98
 xlFIBpIjdKuDT6P7di/iWbPAeRFZyjgbY7qyVPC4pK25Mxs8FDlT4H8AsmWOYGXexfZloWLtBXc
 k6g+SqOFwkazSr/UatZi05Wwu3Jogusae+THOf1wt6Uv2epA5hqtq4MqeqtAV37nnVFRxqZ8u1k
 0vPzIkGoIyoVLvHZCFmVtCuwNzzlj0AFf5sfLii+X1jiN/uzMfsU6NdSdqizia6mOS2IocpU0Cf
 d08r3E0hpRgRza2DJW1R/H6DEAmsDp3hBEBSMOFNo2MNonmVPXP6B8XDVD//43deTj8V++Uz8x5
 ceFaM0+r8zpR6OrkDTtxfPhUO4XoXFumG6ptva3nKZsSeg0Bfw0jZd84AT0VUSDWdXTGM3hklpn
 LNhEXJr5gHn3T+MJTo/nb7/etgIuqVTNW0Bd3yAB5XfEfZqFemLcAFO+OoxOjM67laEp6fTTIsY
 Wj2jhaoyWu5Ph8YO8Ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX5oT0ts7GtjxU
 4tr9HlbNwf7c48UlE1wCCGexje0rbXPG/QV6eqZJ2NtQFkMtQLgxeCl1SlH43Roj3B9NDWRvJhl
 36SvCX9c1r/YP1mq45PESoCbnwX4tNo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 12/2/26 9:30 AM, Konrad Dybcio wrote:
> On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
>> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>>
>> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
>> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
>> speaker protection. The speakers now expose two DAIs, so give them a
>> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
>>
>> The playback-side WSA SPKR codec DAIs sit next to the speaker-
>> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
>> buses on the same WSA Playback link. One MM1 playback open brings up
>> both chains via the machine driver's multi_direction_codecs flag; the
>> SP<->SP_VI control link in the topology handles the DSP-side pairing.
>>
>> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
>>  1 file changed, 13 insertions(+), 7 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> index 58158b51fe29..93bee2a97e54 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> @@ -257,10 +257,16 @@ cpu {
>>  			};
>>  
>>  			codec {
>> -				sound-dai = <&left_woofer>, <&left_tweeter>,
>> +				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
> 
> I think we could use some bindings for this, perhaps 0=AUDIO_DATA
> and 1=VI_FEEDBACK? (the names are very tentative)

Good idea. But I dont want to put the series at risk for delay. I will
keep it as it for now. We could always get back to this enhancement.

--srini
> 
> Konrad

