Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914271;
	b=LqKBauaIS/Ar9wzApOqKJU5O8bu9iGMkBaUI6TMHYJOGfZIbx+cMdf53dc0iXKU4JiaO
	 7VkOqLsEJbD5n3a2yh3ESwl500rjSBZX7AYbhYKw9C975MICRdNnwqo9ThvnxRNmxFPMj
	 PRFjHrsK7ncAcZbLwcRhcd+TR+RpsgurbinlXm6/0iJ7jkUcQaPxbxWgvYC8btkmRD2pw
	 a9jJcpCpDN6hOxSL94JTU06DfFwwZMi5hERPCcxVuSq4Xug6m3Y+GmVuQtc7jctZotAIA
	 56NyIELLN9wvJH9aLnb52ERZVsIwOwCN2o+tz9eA8eruXyLC5zed5woMdTMEbrS9xjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KY2aZBd5kQy7UjiSj9bX1L6vWNhAn6kAYNAL8QZcqpI=;
	b=3dJqHYtOqhYIAuizD4yswY0unIqTtwLe3pTdh5YDYL3OWZ5BQe+Vp+pQ7Xr2+aZZe2NV
	 HD+O6nuOYf6NYKGfu3D7fCp+NdY4PjtV4Sf03ffQh2SnFXTan6TdsRHo5SaCEK7Iowiwa
	 n1oGt9ohOeILi6hlZdBj4QYBAm+jWsnSOlRBd+8mmZ3XTTL61GJI2LzCF6FVYFfodtV/z
	 fpTLJLa9vrNH1IWoVUgH1b9n5IpG2LfGcz+JRLaWKqwbXWu6R/nx6Vtn481v/Xs8bdg3L
	 C5It50YTdNTbtfba74JEZFkau5Xfu22Ox4eZXOyR/K0jj3QzLBGt/ECp75bO003WVnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="RwDc/9pr";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rn8JTtxY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F490606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F490606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RwDc/9pr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rn8JTtxY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJIkd2667656
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:51:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KY2aZBd5kQy7UjiSj9bX1L6vWNhAn6kAYNAL8QZcqpI=; b=RwDc/9pr13daLhUX
	ORy8qvAXVCv4zFGJqer0dBX7yxKTumle31osr64W+40ufCUHDlHd62v5NEf6rWsk
	Wlv00U8AULFVVWraceGfCM6HeXrs/RUEiSfWnqjLMUze84kGqWBbfMgcRcOg3s39
	4HT6yaAFkBQ61uflIkQvtI2sEGgvYr/ZYO6j0TGG8zcxopt1WoAchjYusDI0mHRD
	9SyhphlVeboZRU9A3dapsr2iJu8HSwXr04Vca8Q1DbZTnUQE2xoBezbQqXxxDRTq
	z0FWGHbQp1XIiUrJE9Sod1huPilIfYxieGItrLNUf2G6AhYgv3AMtYsTxWU0YZbH
	mZSIQA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s0yuq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:51:10 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99edaa71f8fso45059241.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914270; x=1797519070; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KY2aZBd5kQy7UjiSj9bX1L6vWNhAn6kAYNAL8QZcqpI=;
        b=Rn8JTtxYNcrmP4inyPhPSa/Xtd4nQCHujnG9RHkNhG7q7fucUz47lCJsUWFIfTs5lO
         Q0ZqPUXjxB2hkyV8ZQ4QdSXqUXY2jDt6/f2oTgjRL8abaDwcBFd83DKh6wsFFEQV+Mh8
         mXuiYCblFjk74dUDZ+/oTA4BhVHwQbtUf+dpx5+9VdrWc6DHevc3gshQDoiaMeijZrLY
         w5UTs5eYaDqy746Bls2cKWVFkJnVhfHMc/Zw1d8W7Z8hk8YlEVM9Rz7Nj2vRb1fbWZ+f
         tq/DxoKfmf6De4H9Oo5V57Mr6dmcxZynS70Pj2p8z9lzrZcTyxIrQCSSXwdwJOylgkVC
         CISA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914270; x=1797519070;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KY2aZBd5kQy7UjiSj9bX1L6vWNhAn6kAYNAL8QZcqpI=;
        b=F8cV8pnvE1n3gXwKOcP2FlDHRL0qXZmpnjrjfriosD1V8hWltclZIaMc03sI1M3MMZ
         1Rj7baWnFnoZCVnSGVpQN5sjCc/u87KQT1FlH/3BteVyvs6gj1U6wpxasj2FSa5g1OSz
         AFU4uTf4sIluOC5SwM0ceJZYSB/EiuJQ9fo/aH6Yu4yyn82WSutvQPI5PBgje491cIgt
         /bD4dOVCRQvM5yZc7dGpaOtnTJOvyNIWTtUCv7wvBgf2I2b9AunFNtpEQ5g3jEfbFjHa
         hlsZVv7jN+ffWAikcy2LGc8TOj59PsSA8Xh3eInK3jma23mRLw1VGWFXXAyUtmas7x6w
         vrHg==
X-Forwarded-Encrypted: i=1; AL+hErFLfDmqSA7I3nmrS0yyDHoPsM+pARMOgkzhQEWzyLbmafE0oavVvaxxQM5P58pwA+QM6B4MEXk3nTyyc7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGp9zPZdjzSt3MRkRXfIEQ9c5mJx+IGz4XsIZNm0PRw/dS7s2HP
	JXRWa8oUDdAXCqR86wL8PIlcNRijHHbXI/AC/fqSrUly2s9U4AglJ+EQBlusKhYKEkurr4sjOTk
	AxYlsOVu/loKu0X0aM3F6x826TQv6rsauceFoixOi3RanHcIOYGSpW9cuBRizbPxuL+yd9bfweo
	0=
X-Gm-Gg: AZFdTZe+2yYgPrX1GHt7EkZbnbtwRBTHzXncDnA85+we4B08rsjJ3ZBO6AS3n6DF3Bf
	1mSwGJbL5vKs5lx2B4ift1QwmfV8g9DreaVi1SBD9EPeCeW6/EVlK4XwACtFT4gCkHoUfYbhX0+
	9LttUfelQUIlmDspidsJnIMbGglp/2Aemf3Y6StwKZUfQ69kTejI7dsOWwC1kl70tY94gDIh//P
	n5/vwEdzAu8/Pl9Tec2spOXec9wnHByvKJGKqAbqY4P9arUPyevqJJe2CD8ZyIK17LCj8Iii3yk
	e+pJc+bwGdwLV3tYZ1zgjm5Hr6HHIOcWhWN9wZwFpWo5M3lpkIJ5iwYmD2JTDtJjBOYfVhA9bhX
	ec+TH9UeXfb+tZt/rfeqzEbdNfOqSFzYTbSFrVhciHzsFcTst7kCydxboCT2fTlmVw6jo56o=
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3378812137.0.1796914269517;
        Thu, 10 Dec 2026 06:51:09 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3378793137.0.1796914269098;
        Thu, 10 Dec 2026 06:51:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662ee13sm1726829a12.10.2026.12.10.06.51.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:51:07 -0800 (PST)
Message-ID: <0b6625c4-87dc-4311-9b6a-cd8579e3d740@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:51:05 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Add
 touchscreen support
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261210-mahua-t14s-gen7-touchscreen-v2-1-74714a7813af@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-mahua-t14s-gen7-touchscreen-v2-1-74714a7813af@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfXwvrHLdu+UBXu
 ldvTeqVsG4WjoClrsF/ZOLhUUSddlBPTzPT+7mxz7So/dRNG9BhfHt2AQIkHhTr16nXadWILuMF
 G+egoxGIwNp/ixAncnk2mXTruqO3gQxLJvO/eX8zq4ob63cicNbouumi0EMr/AiIQDF8B5d5gfO
 WfxPNsUjEbVwcOKKIfNBM+5IbZokDAe+9rYfuQbZAH59c2N96/z1c7k8bY/2rM0oEL1WOKW1cQ3
 Fbbfa4fuwZ33Z16EWacXcOzwaRDOFU1+IYRncGkLHBRtoHZdwVsSrh05R5yD9GgfZpM69v//qAf
 nrPF7iAOhzpUB2jGitZxN2xznE/jMmuZEWiOVbD+jP34D+B0LzMkExqP83/Zunc04o/f3s8tNN6
 bCYjAgLSK+TxU8yFzmmtMsU4whJdB4Peau9Z2E5+sIjMohqUl8i7jRXr9Elue4d40dJqa4r2ykh
 B4DBAaDKTBKYa1gKxMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfXyMvItwN9Pkc2
 LWjCcHtD+ndlwyqb8OPS1reajY8Tbw3EcwJiNeVV0XRCou+sgE2YaQLB31a9p5FVCHUpaTkNXPj
 3IV89Wx+F89DGlBBLd+wa/i1cjt0lWw=
X-Proofpoint-ORIG-GUID: ik5zNt4E7dRc3qngQFzH1PpyCreyWwz7
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1abc5e cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Wk1CQfNGwlM1LFcHN2kA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: ik5zNt4E7dRc3qngQFzH1PpyCreyWwz7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

On 12/10/26 3:29 PM, Abel Vesa wrote:
> The touch SKU of the ThinkPad T14s Gen 7 has a Parade TC3408 I2C-HID
> touchscreen at address 0x24 on QUP i2c8. Its interrupt is GPIO 51
> (level, active low) and GPIO 48 is the active-low reset line. It is
> supplied by the misc 3.3V rail and by the 1.8V L15B rail.
> 
> Describe it so the touchscreen works.
> 
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
