Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427658;
	b=wySi8uP5l3fjUvXtsyvm/SIVK2hEERm3KflroaZgx3uYjuO7kcyur28yw+w2bB8qhgnK
	 YqclLQAHkSzM3uJbDFWqDpEmS0SmOq7NgDH/zdbfFbwrzk8qftYPIHBTmKFE1HBVMHGm0
	 ozubFvJtTGUCsqbf1hIEX2RHRzUdjLTSufnkOM6tClD//Sbf8BwoElchagJG0CKoBRn0T
	 UgXBZlzVR4H/d4XC24+GgeE2VLkiS0OobiW6YSbK724oPOlvLzoMQVeuU/4Tsp64WLYnz
	 Ak5pMbK4K9NYQOJRxU08n4kariL7vP5EJBsn/+P3wmGISha3e4a4F0zjSoSmS7w8AVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C1UU7UiCcMzUsIgLW3ooSzEUPyCPpjr1+z+hkpMeC/0=;
	b=5adH11g+PZp1p6NGb9pC6VY3ynakV5KRvBb4GCwJPF1mRghkpL0FZGnict/GPefCE6q/
	 tjlCoyvrjJPX2yhrTirzEk6lf6sixdI8TqiXnG63icKwylsnVNFmJcRmkeRV+fp5ouxkM
	 teivlN56FEnIwB68ZrWrs0598Ri1k+LFPqMzSvF+YD8fl5YAxd7jf2GooiFD/WjRE8NJ8
	 C5LoJl1w1L94u4pU9MbketO+4ZM3lo/e5oVNKu2OhDAanGHUUh9c1lt9E36lTQQEZm9I6
	 GcD9KC2lFh7Bw/LAlfeNdqaXzOu2k+Jx99LRzS57RSK2ZG5yJmAQEBLrEbb7nGDTdAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKMVq+KF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M5as1TY4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F22606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F22606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKMVq+KF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M5as1TY4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb5Qq3380507
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:27:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C1UU7UiCcMzUsIgLW3ooSzEUPyCPpjr1+z+hkpMeC/0=; b=AKMVq+KFt6qDnUFr
	CWYVSlxOb8mxSH+fTu9JtoU0sItAcPGwCLpDbfCnyPhnkgn4XrivwrJCFttMarSf
	whR6f424CI17kzgzPnrF9Syj0sCzOPkzgjvx1wRMCPzd2Dkw7rLGjq/ZN2mP1+3a
	gG1CuPdJ01JE9yPwnP6BNxPLqiSWe2FA0UJahjI8AR9d7xCFbB64fYrIUJ8oqWwA
	D5z5w4djmmRdYBLKfbF8SZYmbwLqVEL+bIMz+TpS24pefgv+6/zEZVv3QlvTP+83
	/Uyo3cIbG1HLTxcm4ueQsPRjyL2psC/9KX2f5Tf4ae2HED4s1qqMVT54ZQQAJ8px
	SBAKLg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a99p3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:27:37 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so1687470a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427657; x=1798032457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1UU7UiCcMzUsIgLW3ooSzEUPyCPpjr1+z+hkpMeC/0=;
        b=M5as1TY4guj9nf8AMrJ1VECTrQc/6xNXbvjOQtpFPyBB1vX6L1Wc4L1XJF+2bw0JBe
         NWb6Imdjy6KfwL61J6gVSqmqUD9igacdTjEwR7Vmp3zwQIW0ispW9ZfYfZpqdXYzbMf8
         z5I6NQSMBWWXXEtOCiR4e0V+86JfRjTfEOitGS9M46X2CYf4SS4nXLAy3TDLuMol0hsN
         Jfw3PHzFJOvRXAQjEy3CjA9CdwMNmZQTNN7+8Mzsnnjbhuvt7RHdNT/va2+Ql3orsprE
         KHIeqMej1Ecp6eEoK+j2hxJjqAtnlpJU6XWWC9MW6QvQBITIYF/0QlDVhtmV0x3O7oZj
         4X2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427657; x=1798032457;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1UU7UiCcMzUsIgLW3ooSzEUPyCPpjr1+z+hkpMeC/0=;
        b=SrEIC+YnoeROpk7IevPoP+16pwG3oDyqTp23Mk+T+o0wQGSPRDgJo3xkkj5+ZAZpWN
         +RRODLkORPFPgqh1KvdJYldnBx3AlF76/N4HeJzCTuEdWMw6EUWwSQFJAmLkVky9noQ0
         JySYfje5Y9zj8Ec73ffciz2ZZcZ/3hbZDK82jqZk99X78EEEibUKd1ZsH4lSSg0fKPVz
         wzynr64jAfvXM7opK3jx+6vA799C6t/C7Vo9y05GcUIWyHRwzLgIDDkKzZ0AeVyQKvqf
         yz0Z7ZS60MN6GYBXhekFt1ncLuCxiU8VuOVHKmXo0d2RLKnJQ0udL4FnhTTuLMN5E8h/
         uXfA==
X-Forwarded-Encrypted: i=1; AL+hErHA8jObs9u05FagtZhb5pYlyWK88yp0QKVeLNvKr/O4KUTJtQ7zoi65lWRoeYFJoRiicxfScjQLPdQ380Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXpWowEeEH7y3KLqIUKu2ZDGi6RLEF4w9bkAltw9pVAFsBVn82
	Ua8x/qRC3z8JZh4B8M5ex0pT6j26PihrEdo0GbVjXV+iAR5Cjv1724cjDrHVTaoz1OBVZ99WqrB
	hImZVxeHuoAk/1ocoh1G4TcJzgjF2qYdms8USQuGvRO/WfBoQ8fRjymDD4tEP1l2niYo=
X-Gm-Gg: AZFdTZe8w431lJFLh/psuatQr0ZNbRVD9vI+vSEq66alkH2K6UAtQHIuSgbllIrAMuK
	eMqVjQo7k8mOdFIFaAn9n6BS7A/vYBTblZuqXO3EWVHb53ypMDdlGT+DGceZEP4RQkW4OJnfiVh
	jIY1d5hA8579W7jFsWsHk4yzEyR1ODyOHiGhzZdVvJ/7VR+Z1AC56ZyawjEzT/Fb9383wR/siLM
	Swn9jsigX5Y0ZCy0dFg2LEMWioQWFdgy639k+9DbCmpZNx4XQlJ7XMMMCj6tR12+rVFLbDWDGDT
	VvmphTuW6qGV1mmvVNY5sFAaBgB9F2/OV0zouF5EN04uM70s7Wmx9i/E5ZXtHSX85T8ThBR3cry
	5nVqrC1Ds1kO7Nr1Vy+4YolhKJfMt8D8YoBAn3eWxSqocZRhC6HCn1RZA4DTysc5WG1LlMUTlKF
	bMr1FPnSUkhCOwvSU33g==
X-Received: by 2002:a05:6300:210b:b0:41c:4cea:f06 with SMTP id adf61e73a8af0-4285fc9ce2cmr2364173637.51.1797427657150;
        Wed, 16 Dec 2026 05:27:37 -0800 (PST)
X-Received: by 2002:a05:6300:210b:b0:41c:4cea:f06 with SMTP id adf61e73a8af0-4285fc9ce2cmr2364148637.51.1797427656490;
        Wed, 16 Dec 2026 05:27:36 -0800 (PST)
Received: from [192.168.2.4] ([183.83.173.126])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm2701752a12.9.2026.12.16.05.27.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:27:36 -0800 (PST)
Message-ID: <4361bbfe-3354-47a5-a4e7-f7c3ac2fc1e2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:57:28 +0530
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
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-1-ba9d6842bd2c@oss.qualcomm.com>
 <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b2291c9 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Vr6TMahvwDGgwkmHNE6+8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=wg2axTnUDG2IPDjIJY4A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: _pvJmxqqg6pWWlUxjI4X-5QiG3YNQpAG
X-Proofpoint-GUID: _pvJmxqqg6pWWlUxjI4X-5QiG3YNQpAG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfXxq87uIKY7XWd
 38rPy3UQAntxikqC9bmnW0/p3nHIRheyQnBEalNajAh2LJoon9HxjGKUb/94SfgbfI5lrWC4e3d
 1M9dLsqxcvFi50TSMD+K8Tf5/d22YC8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX1AHFt86T3s4P
 4azJtuOkPA6Yv0bdhXoS5DmOyAV+AX+H01t4PaQ5yXJnEfyBUcZItUqdDrl2gaqpvQItGRYYbns
 uqZPHNkV6QtUrwvtXwt/s8mVHEeYzC/eEYgYg80iwAgXqN+kSP4cnOICJKQQsaboqOu1TaIxgIx
 5JJXkzHM1z9uFR8KFWaSYO1hXs8Ziod+JSpb0bfoGrsixHaqsLoDGRvm+O1jdyMkQ1ZNs5yVqYD
 kNQ0MTS12khwbVC4f55AauOOjhY/mZqgOIvhhjUvBYsGRe5O1YBnsdSFR/Fg+NY2YxYSzMXXQAR
 0RzFLsLBld5uS7cbatHildlIpGVTdUDZICd2GOKCurYRDXHgsqFoO3bhOvl2BcU3fVptDIgeoCT
 lCx58ZYrskneydBEKYs7m4x4h/ISRCQZVSO+DV7eZ7WIW+OwzgsD67g5AT9sMuKNX/1XUItQoYC
 2mp3CIZ/jlXBC1Gb00w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053

Hi Krzysztof,

On 12/16/2026 1:13 PM, Krzysztof Kozlowski wrote:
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

ACK

Thanks,
Manaf
> 
> Please drop the tag, this did not happen. In the future, please add only
> applicable tags. Otherwise share how this code was executed and tested
> on the actual hardware (make process, like building code, is obviously
> not testing).
> 
> 
> Best regards,
> Krzysztof

