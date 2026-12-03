Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304582;
	b=W1reN+nlYdjOEZvqLgwqdf5v0GyycvKCKkoBaRqSKDjmtZvX6niVzutKGT2JVhecFiG5
	 fF8vhGwCNu/nxv6z01Yxpcs/gTQSWLdYRBfAPKInBDQH/PlM1mcXrLEKJHnLwBIiESmZe
	 pYjYUWosERF+mdtI+0BdpVQhL1Ao3uwu/pf7EzUyleiROXfmkibKNOOGSBl1EDiR01XYb
	 jl6LMioSDgY6RlVE1sV8ev4b2BgevUDt/2Pt+DEtnJZk6Ij5du0rq6guTB6LlRwK285rH
	 KzZX0m+eqXq80YwRrHWZl5NoFnCbpzZgUfQjejRSDzkZxzUrtDziCtC8/hENojTCPmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
	b=HZbbrs2LBUysf7ljJKcjxL9SEWFIHIrGxtQ6CILCUcW1xV0dzSC1TXn3mPrkTwY23WFG
	 d8UPjm+K41egPJNhQCyu+7mE/r9IfEvBj80Sa2Ox5VePW/XV61B7X2x/ZQU4Vz16SYEOq
	 n9W8V+qMA7uJz5Mn/UgZBlhf0xgZl3L2koDAWHzYyD/F/gwbbnpQMeN1j7Tbniswy43J0
	 l9qKn7Vc56C/v0Znb+Ttp5y246vH9GEoOUaG8nU0wrVgSfZpp5gGRg3enx/+riFDguf4Q
	 gblFg2tN5WerJdi921k5JlUdJlV/+Xisy6tq3ShWMVjWAQf5VJjoO464/N6yztUWwrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oCCqpq0Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f/vDmpik";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC10A606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC10A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oCCqpq0Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f/vDmpik
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DG3U6186066
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:29:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=; b=oCCqpq0QsGz3xKua
	q/SxhGY1v2A1xirEsfFsVmI4FW/P+nNZXqm5IURshGwZ7IuQxfI6aZKs7hF3Apjr
	Gf60+1D32FwzoxZeCo0JRS12iTfuwP303tuLQRTjT+9CWfLkZOOSturpa32X3KJV
	06jzmdYnzU/su+HSb1DNiU+RBOMo3Okh5sfo0pv/tkjlcnjpLLpXMIvHN/cvwwea
	J8azB+/O6LEB5elHBJzr2GVq1MK94/jnG4FSBSVarS75qWL/LPetLqy+2xclNkZw
	oqw+ZJwIUrM9+d9frMGdNHUK14kVWjZ9tqdVIiojykx+CuVh5WxpdSmRUWRhPQhe
	S78wgQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hqkd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:29:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94965dfec53so159587285a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304580; x=1796909380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
        b=f/vDmpik4K95/eIdHzs3x7S5jFMhL+dUfI68YbI3k9ka5feQWc1a6A87INendA6pKD
         OUZ6Jb3wLVbBD53T8CHWnnripANS65it3ZLLTivVx/xtEl5gc3bm+N3GDku2L2BTSnB8
         jkyPpmmia23lMOMByIipupliKxTpTROnoHF83IBSH1swlLRzEFnVuxiEN1BekPT+YlaZ
         WabLGrgxXmDFDevtD22w/9+1HmlASeMo2yWZ9lKoaZI0PIJm2AL4ZYOq2UBQxIUMl4GA
         F/x0EEf9hr3i2mqoP89svcKZh7wS4UX6izHLcwKM95G/nPXH3aOh31QTV3e/WsaSb2Kt
         ze2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304580; x=1796909380;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
        b=pYtJkNmrQ29s5Mjdqfcoxzf3SUP+gPnVqpc50sBZdVp7/CpIRqDOkB6PFHRpmKuVvc
         66/1aYTOPQ40f/imRfBj2iSs2aaXw8kmTI/t7Bb677pbhkHW1FXJXHygm/x+SROcmv/2
         okq4id8w8x6/BZ19GxqrPJ3pGW+zz8YDZJxkjVUPLY2OPOhRjJWQ4ujzwK78zjI5HmJH
         0XapM3vBEL8dVdqA1qOwkxzIxviHV+Z8S4H8f+pZDkUNw6vYH/QGEzOI2CPscyhqYzeW
         ZdTa14xEZZWacKhALypzjL6cCKJR72rgUf5FgCFVf58768Yt9DoPMvExCnV74UCXWXQc
         oiOA==
X-Forwarded-Encrypted: i=1; AL+hErFz24im5w8K/A6c5vP/nOwP1doZHQflokIFioLorRultxTkh5GDyQ0XzKN8BrHj5ELgajK/PW9BDqVPnaM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9icb1/NSr2b7Gl24iHxWAE2Z9g4PJ6SOpYAenGsXh+DC5qQog
	/VEBv66zCxzcnCiWxDTwK7S9czR/WIJIllPChxd+jNgkF/hSMan3fRn0FwNXgjLBjS5gXBl8eYh
	gMIw+TtsY8Zcm5cy2bMhhc+XYAPOfhctdIGtM/o4MYQYoAeQvPXGcOkLAo9gQO6L0nxE=
X-Gm-Gg: AZFdTZfDfkLme9Ax73/hlD0+zCBHuwx77QeK7pU55ax9LqYlmqzhZIIvCNyrha4aAiN
	W6F7bTHk4oJt+qPtwBmOWfZbI7dUN7+R/nUac9ru4uzNrRyKbPqth4fE+H+rkJ8fjzMWvpQ1vt4
	UKEgLUaRZ5EkF1dtzp1pHzCJLYy6JKsSzhih/Rs5bfiKJQ5XEYoa672UjgxuJ7Q/U/aLsaCTxik
	rXs17XPtw0bnbj/S19M/3EuvHTJPl+AByD9lPoXSa+4gZLuvl1l6LUlAmzNE8vMC7o8Y/4NSilZ
	JI79g9qziVgUgHGKDK/jxt5MYDzhMLK6I7d6ghQNMqJ6K1kNEO86MGBSx992xM3zrznTq0wlCnR
	N0EORDpYolpsTIwk+Wn6A+kSVHZXoOtP+nIaYXFhPCNtRBhBsDvjOVPtPnxfhe+HXfvhSLQ==
X-Received: by 2002:a05:620a:6d03:b0:94a:7c46:8103 with SMTP id af79cd13be357-94a7c46813amr32736585a.1.1796304580120;
        Thu, 03 Dec 2026 05:29:40 -0800 (PST)
X-Received: by 2002:a05:620a:6d03:b0:94a:7c46:8103 with SMTP id af79cd13be357-94a7c46813amr32732885a.1.1796304579675;
        Thu, 03 Dec 2026 05:29:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:38 -0800 (PST)
Message-ID: <618c165b-4086-4ab6-b5d4-22a6ed080bd9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:36 +0100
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
Subject: Re: [PATCH v27 09/10] arm64: dts: qcom: Add psci reboot-modes for
 monaco boards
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
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-9-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-9-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b116ec5 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX2nftGHqq8irG
 aCWWCIwkx9nVO0Z8CvhGo+HV5CvBL0/9Q50kNLQIdmYavPB+wREgju5KnRDjzHZkaxybS2Wm5pg
 jq/pifYCB3N98zC7g+MFuNPhe9jVJl3VKj+hUbBJG8Tc4CXfpUnNvsHnUb0VvFvTuXDNuccdLS9
 BzAO00UnFmsKhd3rkD7lRyGCKmbbolcbr2rDcZrOphCnP01dl8vfml6/EgTB92yozUiJzUc/3uu
 coXFJUe2y1R/CtDbSMr7BlSKKIhFaYhVX8oqx4CYL/pgTEuSGsYJ7P5XarxMQq0PKR2Vli4osus
 whOwHL3yEsgb+GMNQrtmLlermyzkORQngS9VZGaaOt5ytPN4i9sCwM1JNr4Pp7vs6HtJ+btPhmo
 JbZ5mzK5nIWylHcku2IShy4SuPONojwZWmNLMaiCPEoneWRt5MYWKKg2V0C7hdV0c69Z2Um1mbe
 VQnqTtt2Zxd7rnh3eRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX0TRlJAQa+BsD
 ktuOCUy0L+oQAjFX2w2j2ESI1mtFXtmu0foIpWBamAAexKPguK8d6GCyEc1mwEm+MBSa/1JlVjW
 sR3CIuN4YFmw/fTMvtAcmsZ4W6rRnZc=
X-Proofpoint-ORIG-GUID: AvZeCgMI9nPIJeRRghELWVnsBQSTe2UV
X-Proofpoint-GUID: AvZeCgMI9nPIJeRRghELWVnsBQSTe2UV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for monaco-evk and
> qcs8300-ride for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
