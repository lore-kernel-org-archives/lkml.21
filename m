Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497165;
	b=ZJ5qAGvpvK7BRxNU1OF3MpNlf2W5jmT7x6eflqBQoLL5hY0QBTPLPr6JuRR9/s/Xgfgv
	 XVO2Q3W1It2DRYAzGtBdkEgE1o0N1exZhYXZowF9v7ghG1XZywM6EwXn+iN02nCqIovGN
	 OqOJvT9Fru/sDV2P4t57zUYY3xn1HypDI4KcRkbDOZH3MgtxrOntt1MqK+J8ltmO+nVtm
	 fXV639F2EAbkpYs4uoScWAnWIjIuy9kUYZOV3uyOYCpwXtFjCvZz5rlioKZmoA5P9OG3K
	 lKkQzQCsCDSpxCJMs4EYswsGr0MVVQJazUXYjROMBb1kwt6DBBArT5OaOiD2Fce/bbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497165;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jL14xo/OTmz7/YUGYntAaOv5OGo+l2TYiFNTTCHDnD4=;
	b=S+mUP1fWaJs/oG5rQ+tohechEp5aLI1Sk9ybXZ8aIfMwiU/MJMheEKM9huNXfB5pOeLp
	 ip+baGrOWRD0q7Bv1Sp8vUsTzHPZgCEyk2oQzaazcDIhXDeiEKRaeuJYciquLrE+3d0ba
	 AfA8FiY5xzJWq/oLKmEdHiA67Fp90eVNQXDEi4AkPiCdw/BQroQNsWkI/2TyW1I2m26FX
	 5I+mnOKL2YmhIkwHwfWJOSS5qth5DbqpyqjSG74PfXMq6EjVTVAO1QJGmmKoYRqeAtvIN
	 nrgknvH4CXQnbVZdF1A+37UYWVvvlRTmMdVWNY+HAnx76YlFA8I37jqBc9EVZ9CgEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ics0FLSf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ib/Obtvc";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3288E606A685
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3288E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ics0FLSf;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ib/Obtvc
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cSDP508755
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:46:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jL14xo/OTmz7/YUGYntAaOv5OGo+l2TYiFNTTCHDnD4=; b=ics0FLSfv6QB7EpY
	V8CW0J0h1XZXpVGw88UHJlcOpYJnsGNZ5eKjnM4L1Iqxc/jPvP+WFKpsJvsiVUzR
	9ceIkkgijMvCJd3wF3eT/irbOIXPDHsn0qIxJ9064DjtgSDTTccLZsMV56wMcMM3
	lfti2opCW6HIcGDtSb7eCg0znzjJZ4jBKaqTtdT/zdHlBiZ2dt18tTUmtMH/T+GI
	I1JF1F8A38AMtZHeR3PccGnrexoxEqFBGVr2vr2Xz1Jltay+HdeaZdtJVv8mTSJn
	JZzkmb1FBqGaK6fptff3aMLyw7xk9fK17+sBYNy8TMOEaj60TaU8tcIB1lPdZNqA
	NgKpHg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2s18-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:46:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so98556085a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797497163; x=1798101963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jL14xo/OTmz7/YUGYntAaOv5OGo+l2TYiFNTTCHDnD4=;
        b=Ib/ObtvczNMDt1qc3dUyKrn4kkVJG97Fuvu816eOGq2h4IfbnmJ19cNyeljpOBbHZo
         ZYbDUlzx+pDw4mI7MsHweMYAZ0fewEnDEL4x3uxEdMrCYJLUUqNwXQvQJ03qij0mk7r6
         uv9XcbqIrNtYOgRQ4/6yxRMzXP9p5SxpPPvc5oP685lo42+LZHbVQ1Idqt+95yWM5QRQ
         lkTZFtsruvPg75YcnU+C6qvqwRSoSfZEMyFsJ89Z+VZdeDciv3kQKNEYfCf2AmrDiUOV
         oSpO0t5o+DjO0bCaQKTjCR9pd7E/31kf1SDSyQ4OqTExNiqO9i+rzwI84ZusK6yx3Jvq
         h92A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497163; x=1798101963;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jL14xo/OTmz7/YUGYntAaOv5OGo+l2TYiFNTTCHDnD4=;
        b=c2SMdYBOv+eUdTbUiqqbtQyhaZFhFxP08EKFrXdh1q+p8UT7FIehh41ojfTNXp6o+m
         z0w0ztz85VqsXOcasy8rxxliIMXBCIRnYa3r4zLja7Vnzz/gQ4eY0Dp9+WRz+7xwTsy4
         N3o4VxiFqKzpDP++CuDEB6PzrSf4/QiIYxhR4uoHWKdmh1Qc9BSjspEJAJK5GmYQKc5u
         DD1K3FEQWJUlGGiQynGsbT++05MCDQdLBNHr3Ys+Y+JE0rRvyOdkF0yR+sqCyYZkytk8
         W9EBx9AHhG6Iq1Kqyj7ZqJXYtT9iO+Y3QmQUvkjHsYoNUMF/IuNzhMW8SZKPnickT85z
         7pLw==
X-Forwarded-Encrypted: i=1; AL+hErEKi28ywHNg/v2+YXLNJWUcPRox8yu2922UQUT+5KF1VHpEAXSRyiIgkiFA5fmKAglo+ZuHCKH2DNQcH3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uERaHe3DMxbhDMlI1oH+KRoraPdtPIzPUNZbfYFIYXOUY+AuyPd
	Mx8lNXSs+AO2zSC/Z9kt8J4WOWB2M2RdXxocj5YVLd80jHg37JmuwqybTdQtx8MJJNvd/vud8pE
	zZlUztuNgt4jNTSLdV8C1PUDRD9JCVxUfxQiv/IzzQrW5DKqU4SDksFclI9fethk/4MY=
X-Gm-Gg: AZFdTZeYkVK5Qk4sf4i8X0QYR/UkaWGjH8uFFeuNsjyAAHC635T1kFLfFsqHdsJbzM1
	Xl53lnkrywiq2GXGFKNNHbn8U6oeQOaGzUhEFLEg2kgPNzcyFH4HgRM1AaIZ3Ay2cNcR0KbR6pJ
	GZREG9upGQH1VY7Qy8Lhz7MBHVKGqRolt9uEPFYAFpta+SFYcOFpjFX5fsSa7SoW9oHEwSH6O19
	N57jdqK5Puuq+qliDQtNoPPLYo1ofITZ+o86FWqcFx07406AuNRcvAP9MfNVTeKepdph2fxDjBL
	zBYZtGrP2yeH/vNG0fm1JaqqX21AasfOONm1K0pQJ0kz4d2xBxQuV17OwHKeGAsyiosSR7fZ6L+
	eHsPDD5dP+kBSF93ZWd9R2WBJHBlAe78Vt70j344yKEsDqsxo4PghxE+o4CIHz6LDYaYh4dIVLX
	HgxsAft22wIUDqih74RAtjD76OhUiOc1sqSENyFfgPZPB1Gg==
X-Received: by 2002:a05:620a:8c8f:b0:94b:4841:66bd with SMTP id af79cd13be357-94f11d04e68mr117763885a.19.1797497163121;
        Thu, 17 Dec 2026 00:46:03 -0800 (PST)
X-Received: by 2002:a05:620a:8c8f:b0:94b:4841:66bd with SMTP id af79cd13be357-94f11d04e68mr117760685a.19.1797497162474;
        Thu, 17 Dec 2026 00:46:02 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:2ac4:854a:c10b:98ac? ([2a05:6e02:1041:c10:2ac4:854a:c10b:98ac])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm276687f8f.6.2026.12.17.00.46.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:46:01 -0800 (PST)
Message-ID: <bfa390b0-025c-49ee-9b02-70b8f3123ed1@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:46:00 +0100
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
Subject: Re: [PATCH v6 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-1-ba9d6842bd2c@oss.qualcomm.com>
 <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
 <4a844159-3d2e-49be-a834-af210e955d7b@oss.qualcomm.com>
 <e671314c-10f3-4f91-8cb2-63e509f9addb@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <e671314c-10f3-4f91-8cb2-63e509f9addb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: dXtJSsoI0V_0JEY_bYmIIS4bQOBitIjt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNCBTYWx0ZWRfX0PtiHln8MwJt
 R3U96FWQjZgEctVXFli727hW21ZGJi03+zyhMZo3etKWcJpcohNLJQ/1Abmd9HQmAoz4KllqPma
 NF5ljs9pVj0lEp26gCiOLcAMGOGMIREK+J0sRLOjGs0OxCdg/hMlRFkFXvUaksS1Ym2x7mPTlyt
 I5YstUDMKikbKtUsQNMX2m4TXR0HuzqnP3etqGZigZgtJpnoYS2hathaqHkqfRNALlIm0OQH29l
 mATMZauvngP6cFXoUqvO/Q7yMmt/Zx+9rzW9CzSN9opP4Jm0ByoFNiP9LI18i6Q27XY0RO5bkfb
 leVQDIMaM6asSkRiThU+pHq/foo0nWsIPqZWjepwq43ew8X2fYageOds0CuH16++YoYWDGTkDwT
 VYimHHWL0pwt3fMz/iq8NsLxTpeIVanLvp8Y1emusobBUcjGVrC4r9m4Nw18vRIdnkH0+EnhZgW
 A+LxmQvqMtGzXozGqYA==
X-Proofpoint-GUID: dXtJSsoI0V_0JEY_bYmIIS4bQOBitIjt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNCBTYWx0ZWRfX9+drPf/9bwSW
 6b7Mt5rxqlD05IiTBVz7fVsyGKqFTD92j/1lMOCIY+RQUFpr2k3aIgrDzlM5LGHilkoSks7JCrc
 M8UQVIirt2mW1i7UOzfXNQKSBPhcDLI=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23a14c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=xTnLHweAqILS-DJxTeYA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170034

On 12/17/26 07:37, Krzysztof Kozlowski wrote:
> On 16/12/2026 13:32, Daniel Lezcano wrote:
>>
>> Hi Krzysztof,
>>
>> On 12/16/26 08:43, Krzysztof Kozlowski wrote:
>>> On 15/12/2026 16:13, Manaf Meethalavalappu Pallikunhi wrote:
>>>> The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
>>>> that provides power monitoring and limiting capabilities for various
>>>> power domains in Qualcomm SoCs.
>>>>
>>>> SPEL enforces power consumption limits to prevent thermal overload,
>>>> maintain system stability, and comply with platform power budgets.
>>>> It provides:
>>>> - Hardware-enforced power capping with configurable power limits
>>>> - Time window controls for power averaging
>>>> - Energy counter monitoring for each power domain
>>>> - Automatic throttling when power limits are exceeded
>>>>
>>>> The hardware supports multiple power domains including system (SYS), SoC,
>>>> CPU clusters, GPU, memory, and peripheral subsystems, each with independent
>>>> energy monitoring. Configurable power limits are currently supported on the
>>>> SYS and SoC domains.
>>>>
>>>> Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.
>>>>
>>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>>>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>>>> Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
>>>> Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
>>>
>>> Drop both.
>>>
>>> Please drop the tag, this did not happen.
>>
>> make ARCH=arm64 -s -j 32 dtbs_check
>> DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
>>
>> make dt_binding_check
>> DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
>>
>> They are not applicable for the Tested-by ?
> 
> That's a build command, just like running 'make CC=llvm W=1
> allyesconfig'. We do not add tested-by for compiler stuff, which is the
> same here. We credit tested by for people who actually test on hardware.
That is precisely what I find confusing. When I provide a Tested-by tag 
on a cover letter, I mean that I have tested the series as a whole on a 
specific hardware platform. This includes the bindings on which the DTS 
is based.

The definition of a Tested-by tag simply states that the patch has been 
successfully tested "in some environment". From my perspective, running 
a binding check satisfies this definition, as it is arguably the most 
relevant test we can perform on a standalone binding patch.

If I understand your reasoning correctly, does that mean that all tools 
propagating Tested-by tags from the cover letter to individual patches 
when applying a series should explicitly exclude binding patches?
