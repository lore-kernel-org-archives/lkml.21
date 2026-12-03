Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304566;
	b=T2zFq417KSMsdZA5j5SXhxxwt1FQLRIG3BaY5GtAtusXl6AOb+zl0cZ9xTZp5Hlkv/KJ
	 LXxYakFrb27piuAXNWymQquNN0F+neTtowTNxM7GgrsQ7U4XpTOrukxgkqsIkpYOkP7RL
	 gzGhm1nSe0Hlt0wsWZ+M6OSYXnu12U3kkm3dUnDyA8AUZf/twyunSfkoKakyIRFIQgXJK
	 m3dq0QxBkhHXNJCqUugvcX5sQu8DpM/2mQlHbtaD4Kx0UNK4r3EQsYIi/q+5fQTVDgM9I
	 ap+v/I+MQK0PjilELBvF3iZHT6eDW+CsygD3XGBApNG+XTsoi5DCm8irXT5PdTsMZtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
	b=OniroWy3t4Za17m2bwDgxu08byCBaGNg9KGQXlBOCH1S+jMzh1zzAUbsZX5/u7xswAzY
	 lB9legFF+G9EQ28uRPnluBaXGeS1P3XwKtfT8DeZhEpNkS8NeE+l4mzNkK+rGLXSo2wxe
	 LLdC70LS9JmJYJAdea32POQdBDROsGwDfoA/1Hixtc66zsyymDZsV6pioqdbwP84PF+e2
	 UqtvRCctqryszy2Yb75KZXgMl3BW260gRuyXjl8sCjQjWei2cyShLV5vw5X0Fm6UArWFD
	 NYlTzmC42dD+ncHJfcEEbC9dWWQZdAmoVNq0oJhmTicw6lZasKtxK1SPLWAHZUNcA9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkSMNaMz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZhZAsNo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FAD606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FAD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkSMNaMz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZhZAsNo
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGKw82283621
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:29:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=; b=XkSMNaMzFZw2gWuI
	SHk/01Dstz7rwtNj0ruJmGk1H8C+XvrYwQv0Jc0x5w8nP3kh2Mo1+J8si34L3S/C
	mgOfxkFa//zAoV7zII9LiWEShSKf4h5VdsLLpnmXD3564dD6T4+WSg1Bc2UbdJNR
	MDfJodqT1IgLaguR527OV7sY/02nW3Ftq2JfTBXOqIRvnAxAoZd+0UF+6OhFmPox
	BC7cdb6v5HO9BUa/Xx1GzHkRZ3RZSsGBG+Mqyt01xUj/qxiIPAmMaOpeVNfdBjP5
	5JT/DZ9bObuHNTQsK0Q5q88JmmywroGbj98wC8MQS0pXOZnzHmQGhyNJn0Tc74CW
	SSR4qQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29n45-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:29:24 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55c4997063aso37710131cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304564; x=1796909364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
        b=QZhZAsNoQR0ohFbsgGxFZVSMuP19m3NoSVz6hoVf3Z6BlQCZJjoSBvT0dzGS6Zmexv
         5P61PLLZ35xChfdAsSpQq4N15LZ0QP+Z6q+GHVuypgUeVYKIgp+jWCYYRL1BAmhL0K0j
         tCTDjMypuVhdNj67TZ7+THBX/YwN6YOSdKlQ8nMJZPR6u0N5jkjrs2QiZV18jABPse+E
         hSyTe0YBd37Dh0yocWznT+f+vV6s3jN6acr+BqZA1VTn3QfEMarWWYdN+hGydjtGE0b8
         nElT2CPpXU5FXCFHlEePe0b2J4/xZcjlGB5Lq+kXHAskVmWgcRmLPItT30Um6Xr/mfwd
         QfjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304564; x=1796909364;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
        b=O6VLHEdfLDrNeJx8/OynRXIRD+OH2Pl5D73yBrwCwsu3R1cRmxJF7iFr5HPD5PYybX
         Nj75wgZUK0016Lo8QDfq/UvEaGypsO+qxoZQX5u9o2Gp6AME73OQHL8Gi40tjI4kNQz0
         P+g0w6bRT1moKjvuRnezyiBHnENrSv0vzHdDIJfFi3ZNrbcrlqj/jyYPyjJrljIcj1f2
         R+CtHLH6OrLXnlhiBcwoUSVrCu66sFp2ETqpfRswsySh5ylozhAP+udTwfjtgnowNKeP
         nRg2+ZZWztUY5eYGQN/kCsOjkVBukc448iRlqbNynUlpNEXg4ihUHygb1XINb5vXEe8A
         0JRA==
X-Forwarded-Encrypted: i=1; AL+hErGanY0DdDfzHPzG3ukBBqUp/4Babh8yrA6jL+O9OaMS6AKrH7CDmYCahwH7W2ZIJ4ln5b8D0jivWqQG/V0=@vger.kernel.org
X-Gm-Message-State: APuU4Z84KxELY298722nq2nzUPmXdaVv9PHkypUjdCSVu0YRcVnYPrUD
	mAA/zEQ8++BMrwjVjd3sfgIWZq0EvnrLFCG06gYwDjTAaRzoNl3qsuHe63VeYPfMb1hFvAf08Bx
	/39CT4ihdSwGzoCOnrF+Wsqgjn1nAezaAD4txJOJZlUG6YJf2fmCyfDIGBds6KG4M6/0=
X-Gm-Gg: AZFdTZd1lwtEMLwkU2oSZAGT0uPOMoQ949LpBn0aryrLO1viMeG7M+UftYz1TiIRc/7
	kOpadgPHroVs2y5PX7A/t5D0RXiElrzhf+As88fv1WG1h4eYRvkm4emQ43gYQ5fFgwXwjviLTxo
	YU8VR32r8za7Wl2Rh1utISGQIzj9tvNwYYLe5Eojc50OaxluymLuVmzpKQdMacreymXzlEEbFgF
	RsyBv7htRYgXzbtWV63Pr/+1zZLYiKFoApymo+L57WkN97w61ul4IWkXBIH+6DmRwrdXomh8FBm
	OLR4yKk1YUTQ8Iu55bGrMvGG7tLpL5SF+BTNNZgplr++xxnQTGkYw06i9UOR+JjdAnz6Kfq06JF
	NPt8kyVlLHNe4FqLuXAsk4+p/FXYSzPo63sXXxjpZ9vGGx3S02EHCU4LTe/d+kLFV4MFkEg==
X-Received: by 2002:a05:622a:4f0c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e2a7d1437mr27965981cf.2.1796304563707;
        Thu, 03 Dec 2026 05:29:23 -0800 (PST)
X-Received: by 2002:a05:622a:4f0c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e2a7d1437mr27965421cf.2.1796304563140;
        Thu, 03 Dec 2026 05:29:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:22 -0800 (PST)
Message-ID: <52937431-7806-4372-961d-2c67a662eeea@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:18 +0100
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
Subject: Re: [PATCH v27 07/10] arm64: dts: qcom: Add psci reboot-modes for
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
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-7-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-7-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX9MRHkpRsJ6ov
 wkQxPAAQ/7orBN9/F0j51BGWJxN7PKNjf78IIIxFLLskKALpD0mO4jySuxK/AdIkWt3gE362oNX
 5C+l6IfQW0Q0aLx4iO7EzEu7X2yDgAi5gdC9SLU/v3hPQw0a8KygZzVS5UgE2/mGEwoQ+NMd7b0
 DUAw0zD1ZC+3DWcpUFQIDK8+5COY/sgZz5ghp0PaAx8tELHS9JlGylWJO4Yc00RDFnzvpjF/Nvu
 zzjlJLx32BepM1oK8W4A23zCvWuXShOVWu4ycyy8XRK2G+UCkWvWGUtSOFPINdX2KXE/Kn7Tfj2
 qwOrO6ySrH/xKMI9EEcyiEnQKNmvOk9Ocn4ladch+qPHMbunrFe6izHbYQE6vQcbyL7CzMCz66m
 dLomAC8yhqNtc5WOq/Z/6hw64s/ban9mCF+K24GyplOfQJkFhfT+J1kXtoH6C2/z7RzgBGH0Rbt
 n8l224I10VkF9rMHFDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX3L++swZoB45C
 y3x1vC1U2qwj+Oy0AUH1+Y1RGpmNDjKqoKD5HVSCg4jfF7XrxEAQ0R99oZw2Thzmd4+qk/J5nAo
 zV7dLcNtBL0+nUoAR6koIGzYmplG/e4=
X-Proofpoint-ORIG-GUID: 6ihyYbuYe24P11nuXutVC5o4AoJJ9F0p
X-Proofpoint-GUID: 6ihyYbuYe24P11nuXutVC5o4AoJJ9F0p
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b116eb4 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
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
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
