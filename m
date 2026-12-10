Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920492;
	b=JcxtBr6kTUG47H7VQKY3cPVG/0moJL075a2D2MxrzXJCFbHkkxyWbJaNYwTbBVcHSGgD
	 I7g1FiBV2+eRXjGdLxh39oiPRS2gm43oKGsVaRxeXJMc6obvxNd0Ui09xThsCu54VMBAI
	 I0oFE7RRMECzkv/Y8XAwqi81fN7Gs6W2u5N3YMwfZEELI0DLtq8zUFwkWwts+9TMIBi4z
	 6+Oxb31TvX2FIdI5xkWUJxrdOlMwn4L05IBwYn3dBUNgfCGfxE3+6KpMsYji25VZqaxxP
	 LYgKdaaMwmU6fBtt/rpYEKjVEb5pjl1TM6rl6CQOB2Vfohw9pIbBHIUldwEB/hymEqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
	b=nBiyu6+AkPuBcPO5WF7UoQ2Ly0XvnrcIeU840hVUZDMCn2DIIk2NUYwbhkt+m7GqKnYc
	 s0PdfCnAN/slcoxFc44TR0t/m1Q2L37l0P51TLW/WyF6b+oEX/9DxH7wVlUCGN5Roz66y
	 EmP6CM7GMwoO7IlKZF3+7Nos00hwpb3EqQxBguGlb5HqTg7aqOCEsIf/L/9yrTIugJHns
	 Sr48KvUmt5e/LjPJKUXPfKfAbhagSwXi0CEDINpPWPuDAp7I4rs9kbZRUvQy3RSvwHRwn
	 DPTJizaQwPBIcrd7a9Nq6wwI00jS/hZJhvPHbdTP1jlZrYJlSZ37x9/8yNH6Erz6bwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd7qruH3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VuolMJWh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A7C606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd7qruH3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VuolMJWh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFrO2q2667654
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=; b=Cd7qruH32Rgyh7Vk
	FYpJhWNtqQazHi3XsLvmacteu8kqnE4TK4ra+X/eeKTwF31yaK9J6rZgz+nTHcIy
	TdvL+SSp+gqvE8fY3eSVA2BnI2SAwBy8IfIceM8txXHH9lHFqP2eK7KfWOfOFoq4
	zsS45eBcJOpTNXi/O3rm4daXhVEnhUFA+ej/97L3JZPyW105Hl0dVp9hgCr+yOZ8
	iYbKBnP36DE0V+NBT2Lawkjt+rE4fpj5xzJu6HMP78fYuyeyD88LiyNVXTvJLf2L
	1Khb7hEmd63EbJFh55rhS1DkA3qswAkPsGgzRXddco59ISFuw6d/21yTWjtq5qTB
	yw8o3Q==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s1myj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:34:51 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db061f9f1eso382137.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796920490; x=1797525290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
        b=VuolMJWhmFxPECGuHNx2Ylo+BTfdv36lhHIb2DQWWNP7VOFzTA6dEQ6S55Nha1eH3v
         1LitTi/INQIpiXaloN3iMlgbiJB1uIM9nMjQtNtlY6nBamS0fdWmEP628CDM5N5RqwUj
         ygUOQ3Pplg63QfQ+guD5Xen7F1UpIgsD7SFJgaTb1Xp+ZG21Whb464/v3Rdu8CEddf5t
         llySihJ9MnlxLRj3AI+TKffkX7QtaixwsA8j80tiRjKDaeTID+l5hjxK3/E2bxNJmgwi
         Pp+hAPrW1cxQtPGS7cSgaT03WoIA8CP7+3F0kicF0GKBt7gtknr2JYmQE4iVX5aV2sah
         qReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920490; x=1797525290;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
        b=d7FJFkcRDO23rut5CKi74VMzbaJQmmZe54t74tMfes2hrfoJNHkJid/d2aEbt2zPD9
         2ewwSgP4z9IlHjPh3eNeXgsCFOGwhCvRy+pLq5xRXaewWbbuupXo8d2jH3GRoI7SGIzr
         JRaJJ8uoizXeomtyliieseauuEnyK9N/FX2owwUBJalDv6Xw23OVk8396Fha4by0jYLJ
         GqhwBCcCrode8IKnHv8eHCNqMizLECMx8WstAIkMeI1ntjX9Qa8UIXgUphFmYCSQeMul
         O1CS8SX1LUDCeuVE24c2Yw4vPpMH8ScJXHPi5Gb9eUWzMn9f2HmZHje1vjFtryFLj5e8
         2kqQ==
X-Forwarded-Encrypted: i=1; AL+hErFMqIRzVDrGVl+PwT0smYDZyT6a+AaZHZqZdokQlqoXRlZzIYz26QgSW/vMuwcPvvevPsRVK+sOtNkuKP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhygnIPbYMbHzHqk+bJEiq14U2yhfdIIMkEoMam+1iBQtY5big
	r0MMstZLE4TLD8XcAcIt6QBrATqot2jOfwsVFz27XLJdxK0taNVa7Z4+J2ezq9lhsJvm6WPzLBV
	W8WNUOukszAN0jxd/lS66QhHdEJidnCIo1Xi9W01jk0KsNrhZfRvCnnPRHeeEggn8FFk=
X-Gm-Gg: AZFdTZdU6yx1f2ea158YfjDpBMZwy5f8E7fmdLejK83sQrWGPdih4T8jI4FBNTIQ8KB
	6IvBtW6wbLLpF8wyeXrxjWuxi9rl1NIK/Q9GfVPgwHvHDOqCEx1IGXA+trf/eGK9MsFh6SmNuRG
	EGD2GKWpeMyelBhcLYMhiFmmxOEDz4dqVmGEWsx7SGq4tueAnUnH7Fk/BFg+YI8CSTi/1a+9w9J
	z0MjQc1hAMyyxWYmtNzGXE5vgEN4ZXQAjTevNqAZytBrSh9fOvYrW+yt1MH9CXRG6Jq5sZng0gF
	grq0ydSXsVSTkKc43WnsTmjBQVyK6w4Z+3TvhHFg1DmkNU/IFAoUfMmOed4kyZ6X+0cu6ry4a3L
	ZPujhP/V5hffGGXAEk5+Jy9MHbMsLra08XZFi+8zbWW+Yp7jfYoelfSJ8ERBI/rlcMkpm0c0=
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3778837137.0.1796920490248;
        Thu, 10 Dec 2026 08:34:50 -0800 (PST)
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3778783137.0.1796920489664;
        Thu, 10 Dec 2026 08:34:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a453c0sm2214e87.61.2026.12.10.08.34.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:34:48 -0800 (PST)
Message-ID: <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:34:44 +0100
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
Subject: Re: [PATCH v2 6/7] ASoC: qcom: sm8250: Set the SLIMbus channel map of
 a CS47L35
To: fabricioakio@gmail.com, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Charles Keepax
 <ckeepax@opensource.cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Rob Herring
 <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com,
        Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
        linux-arm-msm@vger.kernel.org
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
 <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX0+Hhjo0UfUdI
 FoF2+NT+bcIfq8rt0pm2KYdTwyJDUu4wVotM9MCojPIDIgzON6tsmCo5Gu0RjiVTOhCOXQTaEhS
 OO3bEex6oXuHOz++ImWK8qvU2bIjqhR4Q6h2xx2bT/pegu8liVGniaX8JE6goJtglNOLJ85Thxf
 KOO4bRTXmG96fJvK2qr7W8Y8p3/RVPG0EfkGKfdmWPXzuLmN7CrJw4ll1lPtwMulrKQlRd2Qsl7
 GwnQqeW2FXR2oVlYs11RVBhym+R/QKMdyAmWWOasm2LNVE/pNxL0FBkKtEvWGNXyGIX1YfWdS/k
 kOs0G/MzmzkxJ61I28JxNB60I4VuvUSq+ZWxJC0WlYJoozvwFWXRbutBK5uCWUKRr6au6PgCumL
 J3hUsq1PEcIIsTaJfkFg4yS4LlV3bCHZ/2Fn5/GbamymefiTNTe7XRzdev65iHaR+E4rnAnsZ7i
 kmkggl2swUhTyDLuw7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfXytQ1Ns4/C2j5
 jP4esyZN8stvKmo7EJtA9QHrn4BLi98fJU/hDYGQjDdn0fqXdqaLh7vNT06NVWwV0aBTBRI2JNu
 H1lp3nQYfKrcS0jO6ZIIMliOhE3YNqE=
X-Proofpoint-ORIG-GUID: crvSoBnDa3MSHuCZbiMBvuc_BJpYMxOA
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ad4ab cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=FOIhp0Z3fCaOPVzacNEA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: crvSoBnDa3MSHuCZbiMBvuc_BJpYMxOA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

On 12/10/26 5:32 PM, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> The CS47L35's two SLIMbus DAIs carry no channel numbers of their own.
> Give them the numbers the DSP's SLIMbus ports are then given, the vendor
> kernel's: receive 144 and 145 and transmit 128 to 131 for the first DAI,
> receive 146 and 147 and transmit 132 and 133 for the second.

Are there any defines for that?

Konrad
