Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585004;
	b=NKwrb3F/0wV8CUs26N622OLAXBJAR6/+e/jHWXDLDMywh5JCHgCHRqzV/KOpAmtZzoVJ
	 UthrT1D2dkcKaRjTOZq/qhy3p7mDXr9q/CoZwsrPl3nbHz+spQIVIuMLF6hICisXmslZh
	 fFqiZ4UsnrSfyWSYqBNS3xFsRjDqHBtKyEwNTI0WtAr3M4AKAbTHsnVLbzXJlFtisbMsw
	 S6LXW5zH4s5xwvFUlQfxsKB7p0OVNrkDwTqTm7jl5Q1XHw9onk7pkp2iH8A6re6Pt88C9
	 35Z4ZFWcvTm6OS44sJGQxs6xBj54s0n12yn6xCZKATI0RhEX6bire3mLUTMypcQTVYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
	b=hAInG1qJmSzTePphGFTuOHvl1DhLm2aNgNmfKMm1VdmVB8s2MQtIrab5qUvePFqfdP9S
	 fqMOE7maSW9iOF0fy4cyODiDkNk1toR5l9BWE4Kw8Ia9HqgYz1XM/wRZLm2IY/vIi/8Ty
	 OQqIfJhq4IE4Pnt9DFpJU6htuRJShLUEQ2MFDBoxiwSAB5RHBGqTUvfB6ByG/HcDKP2yV
	 LwGYN/6RCqRrRvvtpWUpe1R+BkCncg6jXyk6Y/9WEjvNWayV/MdHPhZ7DpCAzq58260qd
	 TzvZ59U/tJJolMwPSV2I3GJ8XCLrUSxyOROYbhWaS581+yzztvnPl3VvTuJEf5ytlZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QV1tOT0S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gd7mRo/R";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69EF606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69EF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QV1tOT0S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gd7mRo/R
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pwo91470333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:10:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=; b=QV1tOT0SFz/Mhdoi
	jc5ZTgqhjdXmTzIp3aMEJOF8PcUc/Ew5fbm+fCk6AIqP9xTnAJe1NpGpcWOXSzKw
	yYwmiKMICbLmGOsbl4Cx1t0yKoG4G77QZAk/baGz0jhSPkkep3bP6WAmkvNCUZOY
	sXEkG0D7m0Yjl3XHzHyqgRjJj5qxOamvp9wT6OErTOnQJtIiGLgTlNQg70NTQBOB
	5NHuSQmDG2OGXr4Isd2OKC+Kc4B8155AoNgQ/OAaluyD1J9pSCN0bRG9yhWJZXVa
	GgBzODFX7B8MzU9cQTCNqQpNZ/M0q4cmYDA28rU0L71dEs6RR3PLkkj6NVuq5P7S
	mINdbw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59grc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:10:02 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a37bdbae0so365128985a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585002; x=1798189802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
        b=gd7mRo/RLiq999E0k+MM627Kt8rBlbgbEwfjGkOYsKTFnJntPhv6jnw01E+tG7ovpZ
         V80Qn4i9njCuP2b4ScMNgxSMQFlWbf/NErerXr6n8lONLCiMkEQIJkVDwz6yTBQke+tz
         FNV2s6pIYuBchslq4HIu55iJ6Du2pepLN02c952dRs2PnkcpwPxKkkJI2TY0RWig/nLW
         d6vVhcEewsnMg2+kIHy2rFIWbFq7yhkjfAwbFEDN9MwJbMIQEU3gj6212/Yy72A79vlm
         hh81q7tYZrY+IBd9aA4r48C5JtynN7tWB1vabIdJU36ZCPqNsoumYtGXWdhyDkAqzo13
         +cGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585002; x=1798189802;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
        b=QTiwrQ7oIsT7UcuUf+pHXZ1A2Fi6prk4ZSLJ/DNcdqhAHGH2Iu/wolmPNPbOOOBzIP
         y2/MVh0qiboJ8ODAcsCeXwCq5M02ypwdfUbG3NlWOT6Wkh9oGSmObKLekjG4hfEjTnxM
         01eE/kkDQHwGIVZyal24O5wmDiNUbNmEB2U8/UGTElVYwU+8NUdsSdTlro5qlbW4JD/i
         Thwy/nqWaZhirNgdfYNiWSCSBDiNeXd12v0bIaWBMkSmcsXeb6HGQRpXglwMwd1Ji0uL
         reHA9EY//8oHqnwOodpg4cigHM6aK0EIJD2ep8xn52bwqAhs1sjx/B1eWNBaiVPbcRbs
         4kWQ==
X-Forwarded-Encrypted: i=1; AL+hErGJNbnVdoUVZEnAW4ruzMkmPgwiNefjRhuWF2EyMkDGaOVgtbiLXK9Jw5JLfNggTdGjQ21Osaz8idrm/yo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUtNXCI6smJdZbqeHTB9KRtQVDIDffw+dlAj1dFxe7XcdVjRNW
	TlSbFbWVPN7YkUSdJduwN62IAJmkmUqbFYCxSgImVyCT+RmWBUHhCq/eufJTZ/K3Kbflgblmh3G
	8t91umh/Fu886NEi9ZxPld6iQy3dF/ZKpA0YDaCsDk6VkzuyZCOMAfZFt1P2Hxjw6Ids=
X-Gm-Gg: AZFdTZf8O0N4H7dzgFMMISd7QcwirBDIDyKdUyrx6qG/c7axV+VlXx/WDaoIyWT5x/W
	5CO+3//1LPxTm3oVi5MRhGA0l2skUC/rnvsZFfTCORvzsOgLAi0arjP6yR0lbB75LjrNfiHvZkp
	lCcyuSN3TtAPM5Uc4YNMjorDC3gYXU8XrVYQxBqf6fm2Rwn1faqlLnSJbjSNtdYytf0pldLxRBz
	yqTjjxRJ55AdAS1/OjGNpgW0CEq8wcVAIczRdyhR/4LprBttyd/jAKGg7AXfIIjuMYaC81Pc/wA
	VTRBEslM/DTlY0mIAX9THWIQNuCf9gbrfb39t2HhsA3gy5xuFKP1hgdipvRcErYPOq22ADsougP
	oEpODEsBuM0VnNsGUr4WZoUrNcQKP9zc78b0nDp1vxePWBde4a9M26nwWkT9ojsIJEn4jVvbK/p
	eNtnk/mr6BQq9j
X-Received: by 2002:a05:620a:a813:b0:94b:5b51:c346 with SMTP id af79cd13be357-94f11c0d109mr708865985a.24.1797585001895;
        Fri, 18 Dec 2026 01:10:01 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:94b:5b51:c346 with SMTP id af79cd13be357-94f11c0d109mr708862385a.24.1797585001445;
        Fri, 18 Dec 2026 01:10:01 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18561321f8f.8.2026.12.18.01.09.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:10:00 -0800 (PST)
Message-ID: <98cfc3f6-fb4e-41ad-8191-2ad3a81ab9c4@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:09:59 +0000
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
Subject: Re: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker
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
 <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
 <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX24qGbRmp0/K8
 8i0s2GFQ7VTkvAEMn+OYI+OclTcCQnDeOVeYwN4jZBSTXUMRxUjLrBCI9VtA8oFyF2wAFLkR703
 wTajbKmczbpPK+gqKrlz7rgo3nEu3wwgA/WuuXVxRzpVriR7wC3yEBonJfuKetJXB6nU8GkGWGf
 JbGu1WabhK3bFAS/gClhnaE/eBFiYZAV2bcARHFn9gLs/2frkTker8yqooZfBnftJBMQxXrYcZB
 tOe2yBkirBlahAHNcLg1vUo2cdAjmUkuwn6/tIWmXMDOu5xAXffKy+nu7N68swOzfraEubT/lha
 F8Q2dD5vba2FqZkwGXyyxstekgOHw6UUGAdvUWwyvvsqaXFeM9h7T3nRdnuo+iSf11THZgwKXjb
 gWOhcwIvykeRFZWKYYmPN483KJ4VBZ2f/WZJ0GhD6NXSPb2Fy0zHB0XvOsZrhygu2z4OKPOBdTc
 PUUJJ5F1CEbgIGvjQfA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX1D7eIxamSozo
 h1Bn0WeCX/Oo40ExYncMiJjsTJvLcXytNra9oGbQO2qwafbpj5+aY8wZ9ZzUZ/AmOyy1+cSA6AG
 vWD5G1blGwdRJiJbIKZ7uVBCc+xkmHY=
X-Proofpoint-ORIG-GUID: DiPlolO9MDBBU7uzmNKfe1vtNBEAzqKv
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24f86a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=1_QmtBK7PyBu8Y27UPoA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: DiPlolO9MDBBU7uzmNKfe1vtNBEAzqKv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

On 12/16/26 10:11 AM, Konrad Dybcio wrote:
> On 12/16/26 9:03 AM, Srinivas Kandagatla wrote:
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
> 
> Sashiko has 2 concerns for each DT patch
> 
> https://sashiko.dev/#/message/20261216080323.19893-24-srinivas.kandagatla%40oss.qualcomm.com
that is going to be fixed in soundwire driver changes, i have not posted
that patch yet on the list.
Will do that soon.

--srini
> 
> Konrad

