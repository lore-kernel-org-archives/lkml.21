Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587884;
	b=Aa5Ll2ha2oRWWGskJjwB32HPYf9nO9hgFOldlg6VIVkh0d54eqIH9KPSEwzfBENpjry1
	 /HblywSIquBi+P9UasBVF7cvK2r9iUnhLSjBvH2GHK4Y2vyQ4tc/c5g2GpzHvWM8WcdDV
	 +wRMfXgncepCoNBH0u5N3jYPXkux5LJCpCWNxuajsDKMEAoykQ70pnBpZHlRJUfIY3sz9
	 kOIEvrC7CMxJy+46pw1WFeBZQwNtBftBV4LA21q3qMJnyayr4NdVqNVCtvVxySWEKQWV2
	 GWIlhPg9wGgBuInBZSylF9Le/w9aShXwBktfM3dDYGkHyJAZ39cCYQUAA93jfcocjKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
	b=fwyieMgT/UtTtIdxgkLyyVTQyW4Wpbli3RLFFCWG+6WZaoz3Q7Wo95pc7LNodqph81u9
	 snemMzWJ7jmXgRarVG2MwmgGEv1WTzhfHyq165zCrk2ScYcvSpr/5hGPTbRtYuJQfkgZ7
	 A6BwPUR7NLdHt8VblS2NhF3n9urYF/Wkh3PAvNwNWkaNyMdTMbEjLpHOJXxhIr56FCPZx
	 yVwOke3Rff9pQ1tTkRYznkYRPeabqPEdyFY3SWL4tDpFSV0aiAd5a9BqNzBVlwudi4XDn
	 isxjEwetQSBb/JTRBpHnjUeJf6g4bG8V4W7zlhlRJHVx4mV/8d8Cbfq5z5OyNRX+CHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLQHKTZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1ak3MEZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C24606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C24606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLQHKTZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1ak3MEZ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5Pp3189077
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:58:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=; b=GLQHKTZvU2u4rwni
	T4TFWvSvyxoh2DgsZlCiLuJ2p69Z7AWbMBhcQcQdPJUGf9mNeyb7eBagYI4ZZ4fa
	vf/U/G5iWSvTfZGmG0XOT3/3MHLTsZC2y4d6wkEXPOtxrhV8w+bNM5agd3QX5R1r
	4YDH63Rs1vBWokS+0d1Tgf5bpsdhU/r7XDbLml58DfFGfUUSBMsq1ibOTE1Oc3SM
	VuaIDbixgTM8j8xXzBR01ajUiw/g/B55oVVYhZtJJ98OndTTPhNsK21ZlFxu9N40
	hcpTquynVe8++9dXpwdaERaIi+XTS7ERhcfDQ8YXSvkZjofMoRENsHCGcdu5j2sR
	c1I2qg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313mn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:58:02 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9243e09e167so4984006d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587882; x=1798192682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
        b=c1ak3MEZIcHpinTlfyRVY/mvTc1sCtw+12XA0vPJsy9/wZe05+72t1/FasoRMXuFJT
         HMTs9ohbqRk3WUeW64Mn22cBYijeTAcXNTytC4t6g0/qY6mYQN7WjWXFfOcxiz/w5Al7
         7gGF+DQSSnelxEFFDALuapwdSwlkSVzQTqETYMBLkXSGmdsQSMR60Q7dFJRPpFIW/MhN
         +Ler5CXLb7eOK8RwKHmoEsvLO1EvpIqefQ9VDnDQvvvf5Qqfsjy13xFz4YYS+hiyqBjF
         5iUc64yv4zucTk2ygk45NbORMlFvvivH0EmYTMjjTsnYaoT07Dboh9hwIFOu1Lj+6lbh
         2qqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587882; x=1798192682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
        b=PJGFN8Ai75RSSRqWWextDitjSVYJb55GIsNbAFh1AuRmP89qEfMuoVG6BApmDxXkus
         ZyTMEQfJr9YvqUjaJArS1JXZn0pqG1rFH7xUF4mZpQXqVcAGsLeuBKLgglZw95RRHxye
         hFn7MjiYQpMmc8eIHQnadWgCbG+XOd/O2MYiLJ4yhI342ZAgmgtFwUHsRNe7blshI6Z0
         HBtmRXo/KKCg1gzZEm6UHhYOLS77laeeAp7bssAbuxqNHoATSwC5jNXFK52/GC6iRwir
         Xie2QVKIiiSl3vRh2rYril7p/jSg1QqwJ2wWxUpS0fNI0jBiP7XMs8ig/Em8kpCyggRp
         yGdg==
X-Forwarded-Encrypted: i=1; AL+hErHRfWBmKG9mLUZVCgjkk/EgcG7yCWuFzWwqHVk4bsUJFZRppxEHuvAKESRsP64jLgzzC8494oJz0gDonCo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqzgP+hDpTXUoDBEGn8KTlz+7S3YXwDF6HggIQ+mKWGG+cKU01
	G25kZqmU7fgtZCJOTrn2r7w5rkst72AzzKVolTT5ckLwOEu+vVHGkWoKbvYJJ2EcfG9lV9DUTpn
	VGo0IoTpI4S5jMuhsyT0OPZZTUac3FGjG/Qckuj0v4SmunEI9IYNqWXwa1gguXUMrieY=
X-Gm-Gg: AZFdTZcffy7XSma/syYkWcYtligXKmGZMKq7Im+3fGpK3BM8+YJFYXPPgmt9ucYB7SX
	DSBQzmCQfCkpyfpP6QepCHGDP0NwwIVldmf4rJdbGXBBHiUWnVRa/ZVsD6s3vSrrOp/0k0zhHk5
	QrnhiJBq/TrZnmVs/PvOmdreg7bFwmm3d8juPll0ML80J3eSgbkjMazjqg0803w6bwJEkUbuxMv
	YKjCbHpDYalxE1b8YjHPHpH0FxJd8sSiKkYOhH3lFkXHmx+L3QR8/pszxy1bhIiBW6saMBgbirp
	HtCaMzwIpmxcUnzOyCmstBuRzDsUkQHMuaxUTxmQlK05smfTjwJnvGpYJiZPmvJDerRHX++LJm2
	+kOTXOwDEeadSJI+3dNhtSDyyPhqP7xT1s03Dprd56bYKYOrdlEWIdu0JTZhVdXVWumW/mfAu9g
	d0iGo+UA==
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr804485985a.2.1797587882035;
        Fri, 18 Dec 2026 01:58:02 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr804482985a.2.1797587881623;
        Fri, 18 Dec 2026 01:58:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4a3a7e36sm1563898a12.8.2026.12.18.01.57.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:58:00 -0800 (PST)
Message-ID: <6661697e-1d91-4644-8317-73547e37f198@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:57:58 +0100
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
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: shikra: Add the uart2 sleep
 state
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9cSIVcTuk+hX
 Vjm519zaAgz6+ez9hUqeuXg37iYFcbczte+gaW/SYZP17wR/ew03aa2R38mH741KplMZNqLJFj6
 fDlmHWOygQrrwuKa1+Q0a/ad3hki5l8=
X-Proofpoint-GUID: mq9VWEJrBHH14pd-ga5oKmFByLVIbKqS
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b2503aa cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=79uk6wlpNP8uZgNYfaYA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX6hEL/K46p2ZB
 gwvJGpVW4waemHB0kfG8nDjal+PzQPgHzbyh0tVOcDap1hnwKvvnHdvRVQ1e8OHBw/RdFQRC6aZ
 SKS8qefQWjCeuwJHj2fgwMyA8zBaRo7e5mw867e3RDnMlqrvDi48+li/x3h3rgn+q5Poe+XdCKo
 noF/0ogomuKGXHkovAQAVC3+BJzl1Iw/qwvOV8tCtNriswYkna8N+atUMxCF1XyECikFZHwzfJ3
 DJxZLRwfQEj5xvPsjDLpcRTz29QsFD2fz/7JTLC10+eZhgy7/Ooc872IW+OOQQuEOiMXIEDLGFS
 nwY+Nl0nwytJQFEbvCo1F6SBYhel3oJBkqC8Vkzk24adVQqzcp24MJlwGOImqk7F+QwRJEsyKP6
 wMWxQX7YR9A5QcxgqJn1nmkhgPWPwjmhImeaHAClzoAftc9DHZtBjnu8td1LwEoFSyMu0OrHntS
 tXuqMOywxFUOwIMca+Q==
X-Proofpoint-ORIG-GUID: mq9VWEJrBHH14pd-ga5oKmFByLVIbKqS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On 12/17/26 6:30 PM, Dmitry Baryshkov wrote:
> uart2 has a wakeup IRQ on its RX pin, but no sleep pinctrl state.
> Requesting the wakeup IRQ muxes RX to GPIO behind pinctrl's back, so once
> the port is enabled it would stop receiving, as happened on RB2. The GENI
> driver now skips the wakeup IRQ in this case instead.
> 
> Add a sleep state with all the UART pins muxed to GPIO, matching the
> Agatti and SM6115 boards, so that the GENI driver can switch RX between
> the UART and the wakeup IRQ.
> 
> Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
