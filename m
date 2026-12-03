Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304872;
	b=dqTnOPcfwOWGy1Df0IQOXtOFqMoFF7kSd8C5MYpWgRKG2TvG1dPa37QPbVQ0jI06dHZc
	 hgZq2GOs7iQ+JqS+/6yPfSIQbSSRNAshvuDjZb+AfFrZP9JkQKNpV0Ol5lmd+VgQo7aWV
	 G+1ilo4KVUM2EDKwCTiA73BNhl2nXRjqpUrgZQtK9WJQjMgt2ptkSnyv4tfV5GL84kOJ9
	 1dGvZEcVuiTcp3w2ToCNOcnGVp+0iAb/knr9KwUe4Cd9wQ6NqAbe4gDdUEg5p6pg72ZuS
	 zsIcFXtU11ZpeMRUXO1tgOWY/EaaD71pysXYntWnByR21IQTbmnlholHu8aFivk8G2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=;
	b=okkRyBfeC99g2Vpr20YYp8P2Tc22kgXcHSYFLPtHnhZdluCikmbaudVi16GoOino31KJ
	 bSIEGa4uWaU8BN/OIG+WK0lo1K5SfO5h8ExprhC6Tuy58kriiILXzogxsOc2NrTvDAErl
	 XVjhc0nO9vzzgkPot0lvlkG4ldyot69QmKWx2V8thzKRZjNJ0w8mAVs5oK+14isspM6Mm
	 XzIZXQnTXlh4vs5aQqOEomJfDncoh2DX7ea1e8EnN8W6tERekVkwh1GS+VbbbfVnDPdyU
	 AnF/8Ra5nYgjQzvWupAnnOdi3Il5URiv7PYZUmXxC8lTFjONtVFl1NShq/eGuUVozbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AH9SeKq/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TgrtGl2y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F859606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F859606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AH9SeKq/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TgrtGl2y
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DG5UT3102998
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:34:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=; b=AH9SeKq/e+QI/B09
	FP1Uae0ED5OYegxIIlp4Zxyqe4JBEWcSpKx1oe1Q25ZB/jfORKZupzPqTWWogjz6
	eD/GBW5xl2I9oRAcOAorTOBLLyek1fFCSaDKsEUqHUua8Jhc2tNuGbpMZ7sedz6B
	IFKul/O77/36WBMLoaS8D3RLkiCRSXWYn+X6MZQPimruvvLe1uEyBp32aX99PrPW
	9WDXWgPpTPN4i9tEux3aPE5c/pEx4WoKdQDvWkJRnvEr50eC8ZIdiM2r2SzjTII5
	2fTsn0F652aq0bHjgx7H655oFjTRG+2s+nE7YMbT1s39+lLW77Vpcl/KkM4ijjX5
	zV0b4w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28ga0px-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:34:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9496156f74fso188014485a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304870; x=1796909670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=;
        b=TgrtGl2yAj6OfKqp/aMwyZJ4ToV3VKtRkmKpt6T8i56UOeYB70JcjdK6Kta2d4SQUI
         9u2i9mW0E6HZnip1d2raq9C6MkEnCbQkKSlhFkhHO+JEF0AjqAkqLDlL4qoV6lDKn82k
         abf74VHGlCCPFkLFCoQWdzywyyeSsXMcM8BNc1Hc8Sr4sfySz7UWuW6CNoAZmXXFM50E
         MDsUCTshfq3OE+VLvU3sa5+ujbfsDUYgWgw6zS1qEIl8p1ED0myH+MIVTtj+4BOlJfvT
         LjVIBYdezh6xGsGchBwMHDu+RgmIFKGJ/lgelE2Cav7iTJ7xneSJS/XwLmucH2JBH6Tf
         ENpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304870; x=1796909670;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=;
        b=a6sskI7qcZpYsgOzCcm/2n2L8qhMRnozxUshQJOliDAsuctGfEQIyolkJYaQ+z76x4
         jiy8uZ7st4eP6gHoAUHtJCl/qElR18a1hzi8DqY7WTLtF+qW8oh8Boa5FjIeF4Nls8WG
         hOLnGWRhFrEUejo4mxUHRzf8ZXs+dQOVTM4g8+2Up/1RP7IR+zNMDaIA1d33TzZDWean
         LOF0ORTsYUHi9Rf3/aV7ogbH49LtmFrzN3z8BeEbbF+hHohlt6hekMznCvXlo4BUH7m1
         7Dex10W9MzbuYWFgHs9KhjbFS0S6QBGDykuj+oTUSW51xGgCy/s35Iyn/RCKiLZG9Sb8
         q1AA==
X-Forwarded-Encrypted: i=1; AL+hErGlA773VpXGIuXcXDmoITcVRXhcCW/+g5sWIMdrjTQkeXCb4laNl0rfdm6NaMxaX+kWeYLzKhFWfIMLFr8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fhVUYg3IYT/cfhbCDR62ADRx3xX7GNtxS8tf5o0+fIgjKD4SK
	tVdQbbHDb/4OUXlWLme5R8A8SpqwyP/vmYyv8QtZnn4g8qAP46wDG4W+XqGtqg+mR1OpV3gdrV6
	EwodzLbmyjnYoSToXwvmcxJnsqrmjdE2oRDr9I+L7W2gLPZKbP/l/LkzU/sJqoUTvBPI=
X-Gm-Gg: AZFdTZcOqI+jfHGvfPoJZhWNfg2cxgWK0Dtkv717NhsQMeMqGzWRSzeM33AsaRVO5Cm
	/hoi18KgSAywgxYkrSQPrWvuk+mgjEPx+EZP+cym9/Bp103tY7PeQayQF1uZHbDBu59UMCvrlZW
	l/XeDd4NOSQpXQgX8udNhb9QcWGMoxQNmM/dujHwdS8V6miUHYMDbWjlc5BBocldxWGEWkJ20CQ
	7f40jZPNFINYZ5K8BZWdk/7UaFeEHX4XObJN+nUEWtp9XUx3Kn2/+IKTYgJR9tYChVZj6FDs1XO
	FfWJPD2Z3b9Tk+45s29S5hR9SFy7oCP4I/8B8/uDFMNW0YVOLZG5/P4x060RVXBGLIHIRpZOTAZ
	lgdJXT8byLUWmj78CSRq2lIxlIL+cvCBEUf9ronLb3rAjZFsqLL0cjdCLcw2eF00Alld+AA==
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr347706085a.5.1796304870369;
        Thu, 03 Dec 2026 05:34:30 -0800 (PST)
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr347700785a.5.1796304869929;
        Thu, 03 Dec 2026 05:34:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb34386705sm9701548a12.35.2026.12.03.05.34.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:34:29 -0800 (PST)
Message-ID: <8257f590-3e5e-4d74-8f4d-32e4895e4702@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:34:26 +0100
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
Subject: Re: [PATCH 2/4] arm64: dts: qcom: sdm632-fairphone-fp3: Wire up
 PMI632 LCDB
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-lcdb-enablement-v1-0-1dc40b49ed82@fairphone.com>
 <20261113-lcdb-enablement-v1-2-1dc40b49ed82@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-lcdb-enablement-v1-2-1dc40b49ed82@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: yYTI0CM25cuFc1dx7-w-Vzj9_2VoRm_v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX/v//1bAmJaS8
 hfA0r933zq0ex5yg6yEJ6eRtvAWcNkDE01M3avJPfWDn1ZYAGKMQbmZr0QYqk9H/gTJ3oezJeb6
 MU5PFeiOck+E/X2Es3xgkb0eM24JlcY8QFuObYEuYL9EPhMJxJ1WQspHlwjP7uLmYNPCSlf8h3H
 bXVKU/k3JIf1fhpltrLw2Um4nkFK2k7ETyYw8evu27MQE591r+/pSaiXje+h1xwT1TZW/77aB8z
 EXzQ+f19p+L6uUNrOC1L7k4RNTsXPi8wK5ldriMLXW54nUEIgVtorlSdUB3wkB0xDiCLXmr9e+n
 OgGWQ21TxWszBMNn8RHayR9nhO/0agiwbLoy3DML6bQL9GEsoDW+/aoyVguTsi1Y1cqQZiSWklV
 GR3D2FpcMheJoWLhgNCuuARzLHq/6i6B8cF1xlxvkvOH06lnCaQQKpsHLdI1SAx1yNNLtwi7oeC
 o+h7auR/zCNdOqPzgPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXyHurzvyaZjrk
 YH2XUgzZlyDnWeibYf3NbpidjyENgIbt1/dlb41XrqXQ3ZLr/RTQWtB79ixPuNwpBjIfFNIPZYl
 J1huRZh/C68NJCeB/6athHVxl15cxqs=
X-Proofpoint-GUID: yYTI0CM25cuFc1dx7-w-Vzj9_2VoRm_v
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b116fe7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=G98G56w7gPAcIS-rPTIA:9 a=QEXdDO2ut3YA:10
 a=AYr37p2UDEkA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 11/13/26 9:16 AM, Luca Weiss wrote:
> Since Linux has gained LCDB support now, wire up the LCDB regulators so
> we can turn them off and on as desired.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
