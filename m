Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424331;
	b=47EiXWfdggZzwqchR8uUB46EUjMuIrWLos/Um0AuPImArZHRyTKuxag4xuxxDASPnwT1
	 UnMIe2vt0e6ttRxA9VRrmWbLf/PzLZrzvzM01nkK56eYoGbDFDrqYLrZStOzHZ7rg+KFc
	 f06Xo+CU5ma4wILVedFYrqorZtQO/3inIRH3hp10EGynyFOCeLKheVOh+kFvtiItR4n3T
	 URNSJroNakFlxqtK137Uw92pf6zXS1cp92eohpHcAolePPzF8kpAz9wr+zRugoqFiVdfk
	 EmPuP0wqYX25uHLhDQ6cDoLEUFJXz2m52cCQhBUoiN7vn4jvjkECtoGpo52ct/v+P7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=;
	b=rDXM+9GROWoJ63iELhktiaRO8o3arLjskKKbHBODvqRihuTtXtEldxp08EWRnPekmWe4
	 eWwg51mBUNoj1vRT72ePaTpFPHefxs2fUG4PjL5lD5xeX4MBrCdvhVHz482cW9e/3CKE8
	 9Es29WXVlNpup4FgQ01hqAf8BqcgQniWsATj1u8SodUfCFAxZRix6ubFF9UkIwzQtDIk5
	 rPYcj807yC2sFz1lRD7q8r6yuDan/bNxL/duBu3NntA7op/KSqxlpatueQ5Ia764w9YTc
	 swL4MHbecMIhsFs6rujMjReZXvEde9vXL0s47nhHtGjAhw29ysoogcwK3qGf8P+f9gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JE6GYIT8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Tf/wAVc1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6FA606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6FA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JE6GYIT8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tf/wAVc1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb5Aj3380512
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:32:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=; b=JE6GYIT8sdYR1Opl
	wpt4Ix7l50CQSykOcFzz7ABTZeqOVH7esw7d+Ji2S2Nt3HUckLef5xcwV4giNSVP
	xTqOAlr+13UYxDRS8VljDWjlATxIi3uz3pIaF8dJVJSDshdFffI9Lgh8+AXTeubE
	b9jzqCT4XLCt3HyQtHwVZaLsyKBqexlu0ufd3ieO8upEiv3/b+e1EdKLfGo8DtH4
	UZo9MeA1gUGGhSIiAWTtafBhiQ9Ve5khxOMV00DLjeeDJFBdDFrfjxIBcsuI0+s4
	ARYHnN7IsUklwNRG0bSfvySdq5sxrhjG6psa/SlmPA71mc8RA1/9CoIzXrNY/O/h
	Ray2Ow==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9313-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:32:09 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc36b97a77so308328137.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424329; x=1798029129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=;
        b=Tf/wAVc1Hp9H+aofda0xssU43ysgtVQLSHgdm9pBtBuFG+jV+8ciGLRJfNxUvnjg+e
         ExtXzZ3w8TBzlxTC1QfxwOmxkEyKCswIxVD7LMVzYYskyuW0uZoyX62wkaISXS71EVyW
         9ezdQuu3iwv0Ce6ImyyvpS9A0wCGeqZ8oQJaX+vA8QLmn5jaONKkGQoPUSR/pvv45yGM
         X2j2YCv5U6XxCYVpAXJTP1/tJEJ48obUm0fYdVwJT1TpxEIehw5GcbDsXZnnGC/KNqnq
         NbNDDJ+fEODUgffs2QQhB60rpVePu8jK7+TnbLEgHnMNu+gRQvTQZJxAKVBncFVXKdUr
         uPaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424329; x=1798029129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=;
        b=mmxcwIwJxVZ3FlBoKIz02BPG7SCiLgIqP1q/PU0RIkNe1HfZOq1YZ5D8SnGIX7irgm
         vVdrYOLIrmSXieWnklfpb/olUlznFB5wWk6n7P1c25ZOqpcICQluplx4HpWf+3jm4R8B
         uYzQAqfxmVXekjwVj3NK1hP862vaE0HwZKCYYPcQDSp4CU8+/1nvsiUUI353rnhMtWy8
         Da1vtE7T9FlX/lDM3C+hmCjd8OXG4LU7IHVKxvJ5bLx8wvJpFzLx2uBCTsShMwfTUV4d
         c8G4Ad6Em4sOJdCM8sJT7CWCEyDvBeZDfgYLmUJaky6VVNRGHJWXn13aWDepJPfHQUFn
         zo5Q==
X-Forwarded-Encrypted: i=1; AL+hErES9CFWr1uqcLq0k5OiN/8fuRKTzW8cHgEBFy+xaUek7aFeuEiBsHrpSBV4F5dV5P66sKeY4YzIlj80JRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSL+NXwK5dgskNZjTHmWqFUvSvZOIdgMnDi/hisMQtga2vVqJF
	RsfS8XS9zNxNlZnPYAONadrznhfvP6WAosv2QnssbryATtLaIV+zyVxc1d3CaIETVQLJm5fyxfz
	Cx8VW7dGt7sE1Uu+0ssN582CStpWzTP9TrFVdnIVB20GBzr2ZO+DMSqe/YXVEC6bY8HU=
X-Gm-Gg: AZFdTZdokxmD3i97M5/m/ziD1kUG2jfAriiYE4PAUGjM1Nx3SvzovbUQlVXs4LGGf2u
	FdVtlrIvQ4/Hi0PBuItZkI5ccCHMkyJSW2AkH33i7M9YvMKG+QWWWHpT3gyHugUbpvknbTOz/yd
	dzvkoMi8OPsBmJZUej2xQgz6/KqJW7/lgJm2bdF6dBI6DlvI7KqHceyTLHFOVJRiGKIYQVTAum5
	GlDs+MQ7EIjs6T5fQn4TgITLsLHaHOSICzSKF/mjm5kVpnEHjuCKElop/DPaImnn7M8ofHtLC12
	D5KubW24fGG0eJmIS+e90KhTvkryE+u+/rRG/Qg1sPS6/NuAt/RtRc6g83P9KGFVtMWvVJKIM7Y
	HJYJjBk2Ml+I3WVnRFkqpqcG4q3u5IvETnYn3eeu9UWK0zS3n9rTDucpdOzrjRRJXlfHv24m2kd
	liDWV1FdrRMrx5MisGH7KGjWr6G4+5oTQ7qIcVDb9c
X-Received: by 2002:a05:6102:3c91:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7dbd2616943mr668524137.33.1797424328846;
        Wed, 16 Dec 2026 04:32:08 -0800 (PST)
X-Received: by 2002:a05:6102:3c91:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7dbd2616943mr668516137.33.1797424328412;
        Wed, 16 Dec 2026 04:32:08 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:b6e7:fb2:3099:32c? ([2a05:6e02:1041:c10:b6e7:fb2:3099:32c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm5215357f8f.41.2026.12.16.04.32.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:32:07 -0800 (PST)
Message-ID: <4a844159-3d2e-49be-a834-af210e955d7b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:32:06 +0100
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
To: Krzysztof Kozlowski <krzk@kernel.org>,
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-1-ba9d6842bd2c@oss.qualcomm.com>
 <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b2284c9 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=kDpRPQCD_wX7qpL5a7IA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: OlBNIm8N0IXrpL7vqjMlrYhUSns8-6-T
X-Proofpoint-GUID: OlBNIm8N0IXrpL7vqjMlrYhUSns8-6-T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX29/GBY2MO7um
 2J9Gs1hAJujt2wl7Ey9bZo8sTgFViIrsQsfDYlthVoKd2y8ahXiCeGpcvh312TbOMTVXmOBwuxJ
 VLI1X8/KYo9o7zTkbTujx91YAcBymLc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX29bxUNWZMh0l
 DQieLD2uK/lbhwAvIZjdE4R8DGssthkNWCevydHQZgj7AKNKfxKBw2alH9mDxs4VeNgbzH9E75Q
 4odu+Lflsgfe0tLb8BbibONBtmIT70WTzWdHfLQ4TX/0vE7HhQQhCBfJ4GfyybHiRgLrCvLCI37
 kAjAtIWAAUxr0vnDchi/OcYp7Xux2bksHVkei6MZS51gEL/tp/PAONm0/lsVXai8LQOrPDRdKPl
 tE2e9te7/6lWJ+FvGb/nQsOjKFso2YT5qMWioRW2xx5735BDB+RZVyg/9Amds4TocoSU7gBJDwY
 ceoaTISn/TiA9H7zHPEgYdu2Lmo5cEa6vJ7cOUTwMfsB9g3WMKxXKCNIJ1I8c3kFshZpKDuzNSv
 Od6T0aImp2GW3vNdokyvTXZyQuZ6nXnLWAAMd8dbxpSmW+KLHFQfVvB5Hb5+nOIti/QbVjFH2Vr
 eiS8IN5VomostWlh9sQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049


Hi Krzysztof,

On 12/16/26 08:43, Krzysztof Kozlowski wrote:
> On 15/12/2026 16:13, Manaf Meethalavalappu Pallikunhi wrote:
>> The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
>> that provides power monitoring and limiting capabilities for various
>> power domains in Qualcomm SoCs.
>>
>> SPEL enforces power consumption limits to prevent thermal overload,
>> maintain system stability, and comply with platform power budgets.
>> It provides:
>> - Hardware-enforced power capping with configurable power limits
>> - Time window controls for power averaging
>> - Energy counter monitoring for each power domain
>> - Automatic throttling when power limits are exceeded
>>
>> The hardware supports multiple power domains including system (SYS), SoC,
>> CPU clusters, GPU, memory, and peripheral subsystems, each with independent
>> energy monitoring. Configurable power limits are currently supported on the
>> SYS and SoC domains.
>>
>> Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>> Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
>> Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
> 
> Drop both.
> 
> Please drop the tag, this did not happen.

make ARCH=arm64 -s -j 32 dtbs_check 
DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml

make dt_binding_check 
DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml

They are not applicable for the Tested-by ?


 > In the future, please add only> applicable tags. Otherwise share how 
this code was executed and tested
> on the actual hardware (make process, like building code, is obviously
> not testing).
