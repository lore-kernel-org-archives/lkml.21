Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647814;
	b=LaVe5lr6UwBTqfE8YxuEke1IZVB9gz96oIvkqPA1ufOsJr/0tm6X6GXVYGAHmypXan+J
	 UPtOCkqiNF+FH/f2tqo1wIhR0U25oXo/JdugmgUjZ0AjdGORRIfkcreDPCdDfUEtAfLhy
	 bXq60EaGqS0IccKfE7wDy2HsCx7gvx/t4QAci1TpDh6H0Qqj533KnzxPPL1DDkH9EM0q4
	 FBEURyqbScuCVcVX/QTCln7nrD3euRXZCC8AlQ2tklA3ErPezR2wj0Y17ukjKTx+tn3pq
	 QXCbyn+SoroqWA1thZbsbR0dq4obIQCFKIxLZKunVO36RiffcSi9JxkwO6ql4cBeoOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VefGtCnqx0d/ZGhlftyzpfRWIbZL8vuODxlCPAUaIuo=;
	b=xhvf9t9kEwhb5pjWlpPFCuzWXbJAEZIc6ky2LUf4/aSCyrVfeENkZ48/5dlSkmsspfxv
	 ZADgRA5oCmcU+Hi3O57vJQFi/t6GXEewE/C1GWPEInWOkliodDbXQrJ+yJNy/zFlgfz0X
	 NROSESv2HpI6PSz1p4zfB3ZCztpfV88vre7MmmW0bNJqk6IHWxJSaazqlGw9TzTBBarJr
	 BtK8yQC+GYy3hmfMxkQ+od1vDqu//TdYbQvKGko2J/KotWlw/8h0TJJlvIzC/CaCBq03i
	 So7mnO1CXpA3L8wIS7PejNARKCotbOQskYidOJxdg+s+SDSwFPpu10IcP6NEFItudqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M02FCqrD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZs7778F;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609AC606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 609AC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M02FCqrD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZs7778F
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBI31408789
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 12:50:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VefGtCnqx0d/ZGhlftyzpfRWIbZL8vuODxlCPAUaIuo=; b=M02FCqrDr2n18+z1
	0mqe4ZkcuovSqMlz9gPxNPoZ0X1sunCCwy6P0opBZEJzx2PCdfHYesC3JiLjz/DT
	PJSCsYKjqkyByBl6o/5R1TbkR8PofPKjt9PCN1kz6LSO19GfMkGbA0O6EnUemJGU
	NCRQPRss5ELuxETEqYE9iCDDW2io8nTTpOOHOkt6nrHgcRH+U1yldquLYsiNDXdc
	ay8Xw3iLjsr8xwU4IUO2UtTCO79wdTwh2Y54C8cawjIbEAvW30SdLxTB98RKGMfZ
	pvraNZ1thcHMMAnf5fJUEOSHI63zzbh+bHdHnZ1wM6Fn5N63Qy5qwqBVoKgPZ7cR
	U3fVjg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvykyd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:50:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5360b8cf8f5so6023311cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647813; x=1797252613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VefGtCnqx0d/ZGhlftyzpfRWIbZL8vuODxlCPAUaIuo=;
        b=WZs7778FtiL88XZ73fSkzBbzXm6c93Ol3hMt3zsf7Fw3g0s078/MLG5brXARsaiyFF
         tC3MnthUFbVQmtcWpC2LFQWquiyU7RC2y1s7XFh5UVr3aa+I/fHuG5TW4KzJVgp/4blV
         n3BiPfXl7I+NQ6R5P5GsARQ0HYsCSWOczgdlcUH999oyC67YJW/pg7vrctTWPA3g/cQz
         ywNNX8UdJqpdVmR5BxvdAdrSQd84M6CHhoAS3xgpE6XV0NCtsnVro6MjwCn5AUF7WjbD
         XqFHvV9dPt/5QrBaatORHQuT4UTs4JVCWsnkqSu6FVYNNCQYhXbAolAax6fJpaiJOoFZ
         cRuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647813; x=1797252613;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VefGtCnqx0d/ZGhlftyzpfRWIbZL8vuODxlCPAUaIuo=;
        b=I4ufkW+5p0CjJR+jTLWAvlpO8CidYFm3TJKb2fWy6O16lMqVpkRex/ldYTlyDlMnqd
         3RZw/f1OjlUahOURKm9ayRxK21cFNpp0/0trnRou88q4tadknRTPHxq85+wBz1ws17Cu
         t9nBuzVwKKUU6ZRmuehEqx7+ka3cIrFWI3DSfV0ubBTM7TnsF8vhVAiWgb4yGMGGnQN+
         b4aCGnZt/OgVtBfiY2vhPMWdu4Yf4qA6DNJawF4xoOpoeqHA4BrbDVvPnjn1POGxNSkO
         ef3vmCSrsE/cAevow7IoGJ5iocY6v+jsiOMApsvSLBEDPQ8XO2uzSgtnYqVkifDQe/VB
         kUVg==
X-Forwarded-Encrypted: i=1; AL+hErE3Ha9w6mrJIQe/nq2slT9PFf4O9fhm/WjfibzNQPC7RXcgSVPHVF3k2EVOZWJT5R3gpzX7Y+HwsHScUJc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BYPz1AAnWPTzpgPAckHHGYO8dyDEkiynWIZw5q6whQItOUoat
	VuhSTKpQYD2ko9tVlEwrIWIXq7C3schyxUdwNPlJjzvw6B+ohDXsgok1KAwKtTVQlmeDg/qqi9N
	NadvLknYWxPGXDKhSj0qm6veoWmkdFwWZA3IaWhPHKuqIP4YcBDg5u+fhw/oVHkLO7KE=
X-Gm-Gg: AZFdTZd9Iv17kp6oGVEgpe4szDM1JDbXkErlK0wGhjKs+Mpueeq4W0Gk4fXG5r9kNgu
	VZREdZ/T0NHzEN4aGgMPTwvAJ9aIEQBw75sRonNCy7LvzPbPIHWcROa93q+NyBTWg6dJOKOj21W
	RHrAZe0etYfDkaYkt0edKNOIZrlTGOGrhqhFVl/YTGFluNWIaoCAvgi1ZrBoOuZ2plfLiim9SO6
	rKoI0FdtFnsCF/yN7QOE/UG1iRBQcGRV3R5snNbg32czdoplpSfdy46aCjL++fX7KOeVOo/u8qq
	NQfGXyCJJ+TgGh2eESxIIrwb1efW3I0PwVkKyOCYvGiwNLSnNy8kjH+wwIV6OS0X/8/Sc/CAy5G
	B6S1JH4ULnS2zwjtpT0gQrz5oJxedDCQwmp86O0/Ye8DlcYAYViLiODntOXTn2en1B9xplA==
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1258645385a.0.1796647812668;
        Mon, 07 Dec 2026 04:50:12 -0800 (PST)
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1258639885a.0.1796647812187;
        Mon, 07 Dec 2026 04:50:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa2d1asm3052127a12.9.2026.12.07.04.50.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:50:11 -0800 (PST)
Message-ID: <0b9ad0a7-7866-4add-8331-0510ea8f6f7f@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:50:06 +0100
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
Subject: Re: [PATCH v28 07/10] arm64: dts: qcom: Add psci reboot-modes for
 kodiak boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-7-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-7-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: j_ifGb1ueVhp15qA8OzmdFMsHlqlcDBD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX44+6vqnAdT6y
 tAvS17FqqB9wDjsyUW+7FyuvPWv+zdykTusu0xx392EiArhPZ00MMOV5xgdD3o4YKNbBH5OCznq
 POfZUQYBIY1WuK/LBnZZJHmZk/Ory84XGmhLwMTpvrIB762RuHH90uUvBBTHz6ihPviJaqx1lz9
 V97nTAvhQlaTh6AXNBVYMv0jAR/vHb22Ev5PSCXvv3Bm9JpqUEeMuW4OGc6nCn5vcq7fkIbnbDR
 Ttu+lAEyipQY7CfYxbNhisdo7eRCz7U+eFwbSEV+5HFJzsQcsTnXF5e1gkzezSU0xmnhvNqOmJe
 gnAx3EiIA1EDEM7nFdyZ/kMDK3d0ePEspV6S0YBW75CeOfQnedfUogkv55SXIKl7Cu9sWOb0OiU
 AQMxnEdiaKhlBze5e3bHlx3ZVCxs3OQfABTwMf9CINajRZfDD7amPfcelBn8g5tdl+GDcoEAlCK
 Rz208EfsU5CJslcF4Zw==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16ab85 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: j_ifGb1ueVhp15qA8OzmdFMsHlqlcDBD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXwTxWQqc2F0dI
 8Qo2VeVjbJa794XgqxapEeO7R1+5sOOtdODwd5KEuw1Apbet0BUTbWsWzOcqUzeVfdph0aRTe5V
 xibGmUwuBjcmvr4s53NNPlWQTspH6rc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070040

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcm6490-idp and qcs6490-rb3gen2
> for use by the psci-reboot-mode driver.
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent and not available across
> all kodiak based boards.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
