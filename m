Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135346;
	b=4StlIXDEN6g7T5kHEyKQvCPVNskcAdH6pWhSQjJrq+RbY2fpEXgbdO5sZj7hM/8WY/4p
	 ceSNV8D5RiHrt3MaXTA7MxDG94zI31oi1w3VXr12Ce0Tb9MTlwSAtG7BW1lepNUegHoMk
	 6SF8b3Y4nA2dBRYoJn5g9TYzXYWgmTzYkO/PzJOKoGDhOgkh8mDAyO3UYRFvowA5GkvyR
	 VUYbWXu71mdHpL7um/5kPTsTxpBHwPc+dLd8Fj6elIGxZ+wGOiN4OrwOaQ4h3evq799WA
	 WmbUyFTAMULO3dsAzqsIPlP3+BSHjVe+yj7t5GFyFm66/QQCVrjXwHNd+AAiK9/ApiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
	b=xFlC2lY/KL+ZLuxWXCLR+1s7fBmaa05VyI81ofxEk4wOvQORd1hnIu7DIwIDIp720LTc
	 C72Cki+us/tHXfL8b2A23Z1/FBV4RAsm9vvaAglIvuwUSnstWzN/weCDwztRDEExW1JPu
	 H0iXrzEIJmrgy6jjtXThi2sQ2N1jvwK6Ntj3A1xYHbjApmBdFvBL5RKvDrqj3dWdo/0Ss
	 IOkcC8T1RUzrt6GuyybTkHLxkNOG39/Q4Tgg6A8gPG4VsWkJ90RxEKI3Cq8XH50L4GixH
	 oAQVRLUAMiDRy97+o/xmggw0tPWo0CW27laEcccDgAMqr8Qu2hmknv+sy1B1CNMyBgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SP8tCqC2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=awBOqOIf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7253E606A334
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7253E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SP8tCqC2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=awBOqOIf
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1Wrt2072092
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 14:29:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=; b=SP8tCqC2J6TtRZCy
	K+dxlUNsOtBvLG2IGHUXX9HBwW5LWbF1EEq2o/ByvIX2XxH38Xo85fBWnR3ReBU5
	BuGBgU+sqmHlS2we8fOLY31WNCt2fDFkVbCho5xX737Lf05SN4mqqaOIW6l1lopx
	tq8O9/YzjdMdkYncl6QZXOqM9fbPtuGDoO7Wuv/vvNEv1zuKRxVs2xM+lK0P/wYT
	7FKpduFU7wiNAfAPgCruP5fcgg1rIQpHPbi6e8qvNKB5o9hSbmfxjbqGshFC3TfN
	vhXwAGBnxjDzTDZbaJvXE9DGi+IjUSAuUotq3kSx1vkhQ21xFg88ixvkA3B7vE7O
	nIt62Q==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhuxt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:29:05 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5edfa1bf94cso249742e0c.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796135345; x=1796740145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
        b=awBOqOIfXhXF+UQjJIMbzusNwfuAUSB0clxJKniaya5NWWzOoZVqeXbN9YuQxpPBwn
         UuCPyfYHxxFunk+er4znQUFCWQ2j/puN4TKRLblRs9Iy/w01gLPRMrZ8wqHvgqbZDJa6
         dweCC4245KmmzXFw5U9JxVBeTeO+Z1pHZ8OX7TQ9nB2iq/+ZuoDOkkCILr/kvmMhtxJj
         43/dZ1tb+owMklPUxhr0lU0W+o3Ksodfeg9s3RH4JGVX/Dp5MlrBf68pZyNGyww8xMKu
         GciU7CExVHjYlBunUgScueEAPqH3R1rZeJfiCn7pXVQnviS25SDyJSF2EGylON57e8+J
         jd/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135345; x=1796740145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
        b=e27hgMD9vFEiCc76oi1sMU4I6Gnj+Gwh2A7w5uIZE9oo27nVWRNRcU0DQQWS7wCfgj
         2thR4czXuNAg2jLVfEiPXnnKGB3kWWOrINQegndFB+2vO17KeGfb5bNQZxH9X16g0bwH
         zHLkpKnHqTVAzMflQtf975Eozh4kSbAwLgDM0OSvenBCpIFmDHrX7wvg26PaPk3KJAaG
         uOtNsGcoVdAW4GUJmep83ffx9x29aTpILSCQojnUArYzQOMPHCkmQ2zuZl9hNRlA1FHM
         8pSBARWVC0nBQNYQttxPrw9Q7BTOWzHP10z0zdH8mWDDTd8N7VmM/ako2e1y5bza7smH
         bItA==
X-Forwarded-Encrypted: i=1; AL+hErFjQMqs+QzLJWeH2GTcuH8zrltfsi07wG0eOrnCxV4u5/1VnwOaebomp/Q+5+5/bbtpYpsCHesQaKV5SW0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/P+b/QkTRTa1OwXP/UXEyPBZ+HzJWSNK8OZis2Bar45zmrHUqA
	zrkVcU5nmcU+KvWZLlP9KlNDrwvlZTu6oc5B71CX3QYfuDwmuyYTFJ5djiwPRXIXAf5/1kF9HbR
	KWO86ZCxseFjCKvQfc0Y/ZZzwd7Jp4ajaQ2fBp172Rb0K3jwUaIniMMjdkl0eL7f52Ig=
X-Gm-Gg: AZFdTZcgrucnMAAnbGcS6cdBcJ2flWyDDbRtl6rf8rtKuvw7/8by5HptqpTLMvjg+zk
	47P9I21LfoK0ccoj596NL0vo5U5z4Xs7H84KJj0DT4Q9DxSaw4LaTfxy4CEtvJ3Akfh3InGe+Zf
	R8fsKtrdGMqM0smi4+amdqrazdLx9AXneEveV0T8gBV487+2gRef/pnUpljoQG0Ti01nOO8up1G
	HJssIra5kevK0+NCmHfEUamtEpjH3RSscnX4mOPAkJrXlHOCXlVJpiv+noqd77tjb98BXKl4Z8v
	WRCgKusex4Ff6HC3/nHRuuAXCKPbspVqbKNZj/oy5aNbUmzTLwjKZjGioY6zbC4y610E+l5jyro
	K1E2NJQcTmY3YeQbeY9laJeT+DXOJ5e8eJ32dNc5KuDAUWe/5yvMnYLCa+9Kusc/PXz4cqg==
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27607271e0c.2.1796135344589;
        Tue, 01 Dec 2026 06:29:04 -0800 (PST)
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27607240e0c.2.1796135344103;
        Tue, 01 Dec 2026 06:29:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1262054166b.11.2026.12.01.06.29.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:29:03 -0800 (PST)
Message-ID: <5e5ce92d-c33f-49fe-b6cc-47f789759bef@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:29:01 +0100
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
Subject: Re: [PATCH 6/6] arm64: dts: qcom: qrb2210-arduino-imola: add DP audio
 playback
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Riccardo Mereu <r.mereu@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
 <20261201131212.161224-7-r.mereu.kernel@arduino.cc>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201131212.161224-7-r.mereu.kernel@arduino.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: u7CkWnX1Vl0DpAiYiFPETZPlzS1p4HMp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX6FZdp4842JD4
 lyS7mbnezfuQ/JVMrQRnXREle2qHny4RbTvZ2IP6PQwYF46NyypSvkordVZvDJ2GVNWQHzXce0S
 C6TLZKIrj2hLnCsCrMaMfsdD18sQ3vxxr5dK2s+yVpLTWz+zw2nL/WwQ0pj0RMmWibkfGqAALlJ
 iFr/0IU/fuw+q7kQ7bpCS69BE4S6xssEdSxa5TM7Xat5D8wBvBx7eMLeJI/zZcYn3gLEFDcnwq4
 H+QhedU+aSs8stmrlgsLQ9XuaZXxtmZY1TMZYUomO7SseU+e9a4TWZ9IrBMS7C/Po3Kuf+91PEr
 rdHAn8upfv/17FnBWWlqdiiTOxtAvfUfUmxXbQgizm5N5Mx15sy00ABYC7B3FyzJ67tpKaBDFQr
 1Mr4zopCxrm+59gUcCgpuQhGM6PsBUqOujaiP2gi6q0MC2tdAEGUoCI8tRWdYaS6byIryblXDJy
 hp3xo4hHOtXYd8SLiLw==
X-Proofpoint-ORIG-GUID: u7CkWnX1Vl0DpAiYiFPETZPlzS1p4HMp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX/5G19dImCtTn
 lMCGZ0Vsfedys2ITjdMCpKt3WP7CF18dujR7mskmZrNhen1L+hxIjijeR5sFfb5kuSbWlKeHVP8
 zs7ydcvH29oldMfqSPTBoW37REV0uFs=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ed9b1 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=QRcJuNPln2B67cfwCdsA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010057

On 12/1/26 2:12 PM, Riccardo Mereu wrote:
> From: Riccardo Mereu <r.mereu@arduino.cc>
> 
> The UNO Q drives DisplayPort over its USB-C port through an ANX7625
> bridge. The bridge takes audio on an I2S input wired to the LPASS
> Secondary MI2S interface, data on SD0.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
