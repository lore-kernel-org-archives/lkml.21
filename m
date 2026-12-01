Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119704;
	b=a44zo14jnUTpKyphIF7kiiVXKTPMdJjE9NAmND2XYIXyeV1VXM+wle4HsMXIYBC3bnmk
	 I4dLD3x28f27BNNr93Z7hzi68V5rEvuiTkAAXutKFa6vrfi8ZVbJ1YwA/Da+HktW2nO+k
	 46MQK7ZI+JleuM3Bc1RxZDOaQvzDiCPG0uGkCG4VDlIb36oxIUhxJVDiPbJpc2xlBo/fp
	 6G4YkQGPp+RXg1bu8/7aW21rr10KAaP6SCjc9EdVBX3eLJ60UJzoAnXEQ3tTWzB7DccEK
	 6mfK1Fig8HwcPvkPXlLXlpyN8DiuoR5XRkz2dYETC/wYOWCHv2WnoMjU0GIebNxiBKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
	b=mvlJsoQgMa898Xg4HjxM8WRX1ltdGAq5BDE5eAuMckfSZOpwmVl0YRXxLDKFaKEK+bMx
	 QSdiulYeiZXdqBcqWzEO4NfYO0fSDhDONzUdIdH7PT5od7uvY8rAWglKHN1xfu4cXkgdD
	 uy8ECUDZwZuiEnm+5m2bkTp98lvm8CemPgxVLhPBv9Kg8oYnd6t1YNYNh/0xpFE0V5z9G
	 iESH6o6Js10gtJ8tTMf1p/VvnmiBYCNCIpY6H1O0v7/Zq4C7nj81RKWDxdQofsCWBFTa2
	 T5LkJz5posbzTIN9i83qhcVwDpQ4XPBwDIpHwmw6Uc67WSkZiOTtDr7TrGU/WjOW9ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVzVCguv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfIyG2yV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D22606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5D22606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVzVCguv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfIyG2yV
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1A2fMb742461
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 10:08:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=; b=BVzVCguvFCURx19O
	yKDysWg4mF+/Ta54/doQHLNjbGcAm+qKLXAADFVYKisKciEalOfGfBPn5UMJr8Xp
	+02LC3xl9jDrQxwqVxdyOVEq+tyfWEjqTmcFuXNJh2GgvqhSjBpvCseMxLssWR9a
	X+GgkXwdFG9J+W9DtuOhJtZfJ1tbpcP0f0p/mE5k2bZMZiXcraF5oSlvXrw/fOph
	47lm6SPDAfbo47DALsF4KF7tjrufWZlNEslym8J1l3RZ8sdPNuFjuGVuLDiVa4iB
	OCQFThf0uOCApAnTyUvXmjYJW+ngWrG682WzcAER3cMtaK/14K2JR7/sB1Br0yx+
	G3NJCQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4s8sn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:08:22 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d659d9d106so452380137.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119700; x=1796724500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
        b=ZfIyG2yVPDl4UkJuSqhhV3j/wsMSC4x/xnyxGIGCY6LjvKq+n1/+xifj5h+2jqBGwB
         Gt+xKivGd1Bgr3bcn3BWk3Hv3H+X/mAKnLS6EIRnjzTbvBVJk5nJJ46J+26FvMsqzvIK
         d/elwDNH5vgQgj9uciTx9NTVbrTz3apehmBJyvdYnDHnTJ/8Xs05ZHBUkUYDAO8q6N1V
         40b1t/rEvEV8gTgTShZJUC37M8UJGtM8G+CWG4RqmNwLHs4qOCtmqSLYPRiJlTDz/ndK
         n7Cix16czYFdwJEbNfCWBMbYsVQ9kt2X3jzOwsbU5ehVyRHdlZZTp/FmSuw2NywpPG9I
         Fbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119700; x=1796724500;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
        b=fvLeZV6KNikIwshHEjj75KYHmTctrX3L2vPz68dJRJUzvtqYXbNz7d8wGi5FKDUm6S
         LrmgmAKUX1UWe2gWfaanOOYLnDNNtyl+0owIWK0VGGByjlCytcn3TVQIlRndTQLSTZJ+
         4PnAmkGGuHCFtBkjMdt0AvaQ3Xke1jRaRlNHKp9XV+N6VbxqZFK8K5TsxwTyHGN0+Mtr
         5gHQzkTS8gOqyDxFL0FCE1vZXV7DajcI0aoOIGtICtZRKVNX4TDgB/3e9fGR8wymrqDY
         tC8JS2VX/oGiMwfVRoF4ZkEqUIgm8evH0nntR0MMayuqPWYUlfq+WnEut8LP7BijprEh
         Xbbg==
X-Forwarded-Encrypted: i=1; AL+hErFC1aElk6qQEdkLJehDG7LtbkBO1Tth5MD/07B/fLpKGzh23b3oRB3azLrpoUKYQ2e+Kp4D1c9kGppXzqY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ooOkWJkb82sWWDs+PiaN8m5Sg1M5CX2reRsGcwYKP9DoUSin2
	vu+YiKKDWl/6WrWEjvrhp04gikU/+JzUBwoSuoG3CRR5NiWzg+POJkFhMd9nFPA5E+9j7KpSzsj
	Efg4lQgEhgMp7iiEHuzMPZhNDfcId+wgpTO/TIJ50W9OhahYYqgoZf3akN09urAqBoZI=
X-Gm-Gg: AZFdTZdMWnWgU/VMkaCOPCz3ZoqeePdfLB5CEKL49V2DGktDFK8hId0LFINmUY+16zk
	8MmjB567ktb3+Dn7T9ZDpKj30L3aqfsQJyKiMMwZTw1yqN2CuDbx4ke53m5lKzl1GjVHxiVCDOm
	AZelUKT2IqosI8NWclnxN2s1QOEl+r9Ql3vfH+vYf9/sh+CWk4yhbfVxJKoQzjnA/GDBBQwF4q+
	6yPyVNz2nEvQpQw/p82FKMNrA6MZjA/I4Aihdqr6SPvYosF2Zzrf80UgmAysFLeclLUDkhlnGOH
	926xz3BTqq9d9cw9ZWiaJtjDE8uXH/J2ozFPq5rGhY9dDyZeL7EMat6ERh0z/HdMo6TIS9Yw/vf
	DHwpW4fLC1xsJWhmx1SSWHhxqht5jgqZJeLwycBe4HtShPk8P9EBQjaqbR53Eu3MFjF/YsA==
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr28049081e0c.1.1796119699934;
        Tue, 01 Dec 2026 02:08:19 -0800 (PST)
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr28049063e0c.1.1796119699484;
        Tue, 01 Dec 2026 02:08:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42bbsm1218929066b.61.2026.12.01.02.08.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:08:18 -0800 (PST)
Message-ID: <9cec8dc0-72eb-42c8-8d03-6231b44f2883@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:08:15 +0100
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
Subject: Re: [PATCH v3 5/5] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 battery temperature node
To: Luca Weiss <luca.weiss@fairphone.com>,
        Jonathan Cameron
 <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Laxman Dewangan <ldewangan@nvidia.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Hans de Goede <hansg@kernel.org>, Jens Reidel <adrian@mainlining.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Val Packett <val@packett.cool>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-bat-temp-adc-v3-0-743979a8fd90@fairphone.com>
 <20261113-bat-temp-adc-v3-5-743979a8fd90@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-bat-temp-adc-v3-5-743979a8fd90@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX83SpN2iUyE/x
 4jktKNTy3xb0IFWozFTwiN1JjY650V1mXk/+pp54qoKc3qtF5ExJ+/8rKcXWfT59HIMZZLAm+QX
 +x+g3PRmtNHF3w9MlB50nT5mGJOZINz+B5dExpq8i0UlZXGBlBw15CK6pOuP4bmJumjn98UyFD6
 XnMwmGMNJ1wKBhd0ulQPMAo0IKnoYuQ/97ZesLBDk67w7j8W5VZ/UGiHjgq2MV/w3uTD2wbMzzd
 YXr/xF5YDgP1GH9ZSiV+Yw3PZYDzySHAKI6yPqdLpXVat+8FBHBmRUSe78j4gcM+i/ZpPvVDR/n
 INdHbYR+MAen3oSh6cr/0bSGgNQChR4JzvTYalsMIcfEu9JmaJTRlQLJTunC9hZQYS98hwfuF5I
 qySdzy9nh1QyJqvhqZn1Y89EoEqNvAisNNl2vsu20LYnyYI04K9XzzeSqhmMoGTj0j9Yz8gYH2h
 IpQuetBY3SESXlr6DEA==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e9c96 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=lHOzC1Qmorwl0DmwTLYA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX7GEE6rQ8KPVb
 aF2lW6xlAe7vN6CxMM4l+gQAz1mUV5cd5PxOj5PboHxACQSrvg0szBnCnRNQhlKYwdO0b3SCOpz
 SJDtlUJjaBveAWJqhS7H8yCUXfHAthI=
X-Proofpoint-GUID: HWDBU04Rsv7Ao7rseg7JdEjmGYT-LkFs
X-Proofpoint-ORIG-GUID: HWDBU04Rsv7Ao7rseg7JdEjmGYT-LkFs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010040

On 11/13/26 4:56 PM, Luca Weiss wrote:
> Add a generic-adc-thermal node to convert the voltage read by the
> battery temperature ADC into degree Celsius using the provided lookup
> table.
> 
> This will later be used as input for the fuel gauge node (QGauge on the
> PM7250B).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
