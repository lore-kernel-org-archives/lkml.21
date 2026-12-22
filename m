Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930223;
	b=nsrjvgFf18DpsdxaOUM0CEiPaf9l4sKHYOGEnrz3Jj70CedLdia4oDm0kIcxUSWwUcGK
	 0KBNjTAaVnJoB8zO/TJIBdlPRtDa1rbUSZJ8MOEH+Q5tbS+Z2AlI4TTwC6PzX1nauI+LG
	 vD3sCLDkIZ+n0lptyXLrA6hg6+C2MiFzVndj9F0ArdggRUW3tQdsBKaIzS7fwbWuhMbds
	 yZ2EremcVJI2eLhUSdYhHwAoR/Ltq1pkE7dNyl5uLgKDsnS2KAV7/R5J72LR30CAW5/3k
	 bh9knkJpIJ/a0Unrt7vzXYQ7LBdn31RMFmcqbb/fioLCrIcLVgfz4q7E4Lv+zARLX+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J+KKc5mCPdIhG7BJmdRYsIFnPKQrwGg3WyzTFPXwHRs=;
	b=k5qf1RnzkmUBUea3uJDzdreqo7Rj/TrxqUlFGQ5sXzAabaZc+S5x3Vtt0OXUdE8uCZMh
	 1i5yXqib9vFFAHn0xk/3pJFK4sVoIPOWDjkWiLyLesVb6TjDV0YVMy+7vvJr0I9y6ZQvs
	 3Yje4cA17EdmCVeVr5421maK52ze7re+aJZ6fLakInCinwp1PTyKMOD8LCcvtYPidEpbh
	 skkJ9UtloAV5jCSJL8MFoJZFNqfhsVk459m/M8mWiDaOSgJen1omrccZRGIvPz6VFGKjm
	 rAK4DMWsIjYbnyNI4UH0nRpm1PDpQiY096m+2i6svrYjsWHilBHzrUI4ZyJCq/x0rdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QOfvtwUy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJgeQS6S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE018606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE018606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QOfvtwUy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJgeQS6S
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM6XHce3599234
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:03:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J+KKc5mCPdIhG7BJmdRYsIFnPKQrwGg3WyzTFPXwHRs=; b=QOfvtwUyOrP9RQyq
	77jVTymPj1A6FgTckqkv7+P/W0SNA9MqYDeJwa7XhSuHKQwCsr+i7A5SITNtJPDJ
	tb/Irp8vqAlzRg+hhHlvPxijRa2+hnfnpcqEVWblXuGTuC1maMCofljyC6tQH86V
	xe3AgzaYDHfWnH187GkOuxPqwVq/XeCBO1E5Mufd+rdN9RlMMNPfr4oskE/1UYEo
	fkDPLtcoln5xWTHLa+CgAFSK2cajLR3vEEBpJeId0HuSKBJ8KHVy3OgbLRrScJY2
	loxyOqT4CQmgVbEDn+eNaahyCIvsfyJwEE5yliljSt+4VqJv0rxa7mTnWv7lS4qL
	3fyq1g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tgj00-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:03:41 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f51aeea895so9518285ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797930221; x=1798535021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+KKc5mCPdIhG7BJmdRYsIFnPKQrwGg3WyzTFPXwHRs=;
        b=RJgeQS6S/vJxzuqKvcaCFrQ80r+a7XI4+HjIVsqemXUD++0r+j7bSTR92eumBM6utL
         4VGGDhzhFBdby6kg2pr/lwqs0y2DtVK+XlIua3lY58kRaDygzX84rx3zQyYLfLrihDL1
         sOzA3tJy7t75pwfEO6NYQKPInGIggwX+sZazPqs3D6n91WPR7sR6HDGI/Zu3D9TyqFMV
         H/i9eNRHzN0nP/blwxf4VThbHIAHZ7r/JGJHDMGwgcBhabobhXt2Qojjw8n9ReWBRx+2
         Sfkcsjn1+W+HVgE5829uHxbuOM8wekDGq8xL60xITp66qnpzUIiJmTRUMeYr9vsKBZTz
         /law==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930221; x=1798535021;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+KKc5mCPdIhG7BJmdRYsIFnPKQrwGg3WyzTFPXwHRs=;
        b=mMuyuDKWoKEck72qiGYBTwYEioljbIrJEsdpZofhXR0TVmo5TYwq8bfMZFohuhojp0
         OcmocB11Ft2qKYG027uIYvhxsREdKx4cWtWb5vRo69EUUIs+TB88MzVSTjIfshplEXRL
         h4Tic8Z5iRurw1QVGIP5kgACJ8ykFRDIDwwArBKnOv+J/ch7qvUDYNzDBPkQpguq+lCR
         oSRgN7ASk4XF1kF1/bLF3M/jYUNIY5Q7n8VMF8l7diMeEqlox82X0OqaCQMQdjoKq7Rm
         VIcPEkkiH9HBB8AQOaodBmL/eb9KsEKS1DuLEP4YScMbi0JdMXVOVOooOeMk/yD0IoO5
         +2Kg==
X-Forwarded-Encrypted: i=1; AL+hErFoLv6CmUNyeIeuqPnoHpgWM7P0hmByFwvhlPgoJEn1OfkXDGYVyW2z1vEYkT5G5zGlgyFx/RTFshk7dTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1fxdvys8+ldq+IKdF+1c7plrUBOrEZSsNlvysWvK2Vu3+oNTW
	Md5IZ6TX7IDzX8c/8JykZ5yWLSC+0aodmyUL1tcBt5mTbZZluQw+lia20KHOHcnhhtl5kVA3Gi8
	7h7n3mvj5SJtiyyq2Kq7vp39Yjqz+o8YPKq9MmZs8Zpv2Us/RxaZPkjS709Gm+Sbn3Qw=
X-Gm-Gg: AZFdTZfnFxnwwtjQ4UUDDk4afjicQWnh5g73gc2aryCYC9XL1Zi3sOazv9zfM0VFpih
	tEK2lWjNELfVzO+1XFFTSBocxnX47dAqdjBKR3iE1jXX/a776ajEnU0R72sP0bAhQJcfrA0Hq9t
	ANj/xBZkE2OHWTYnyL+wXAf5+mjmTI+aJVqfo9g4qszBDWhAf3kdEWQRTGQPXasCh/tk4QgDi4B
	R8p9bjZbnjm+jiY1tbCZehMyMbDJvPz7jfilOJoyEMuuBD4cbzH5+ztWtKzfdaNcEAwYRphnq7v
	srPpsq5DfxqBR/qBFdYb3hSjiVAiXTc2ZutiMK+spFgwnTgNoou2ORNs3jqpIeh5CcndBITgUtg
	u6Aww431/oc4lUj6f43AVKSYFQgHIOYG0eKtifA0y1zKQ/40uTo/T7jqsbPM2HNEDh4NJJPl3Wr
	CE8xQ+sMgnO2AXl4OOixbKOKwvdQ+yKyN0ZOLs2ClWWy8=
X-Received: by 2002:a17:90b:224c:b0:3bb:97b9:981e with SMTP id 98e67ed59e1d1-3bbbbad0c41mr1298136a91.61.1797930221121;
        Tue, 22 Dec 2026 01:03:41 -0800 (PST)
X-Received: by 2002:a17:90b:224c:b0:3bb:97b9:981e with SMTP id 98e67ed59e1d1-3bbbbad0c41mr1298094a91.61.1797930220591;
        Tue, 22 Dec 2026 01:03:40 -0800 (PST)
Received: from [10.239.97.76] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm16665626a91.0.2026.12.22.01.03.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:03:40 -0800 (PST)
Message-ID: <0a09a2f8-0891-41d4-ac0d-f615d210af0c@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 17:03:34 +0800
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
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
To: Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
 <12b050fe-5b7b-4910-9ccd-1dcfd99ccb5f@oss.qualcomm.com>
 <179789012905.70409.2633453802336073439@oss.qualcomm.com>
Content-Language: en-US
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
In-Reply-To: <179789012905.70409.2633453802336073439@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfXyE+0IR4GY8/x
 s30P6o6t3YY94Op05HhSckuUuGjPzBizqmTdKG3iTxZg+ytB2JfK5Hwnur1MRL9tqPe9IgZvyb0
 AAna7MdlOhFB5s0mOgh9XI2s0e3roNs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX0KiXR+20zNqA
 cXbwCOLRQmXDYxAyMya0dVEZe98agZOXKBpRZRlrJFR9Dmk3JUyTvhpMovRE+PMIY/4PLTXJxXE
 nn8uQfLy4E0Kl9wRFbjLT2veclpjmrlxJWVIEZvt8pxd/05jnFbGSVr5C0lhv913cWmXItBAUxd
 PoyqNaOwyUmQvG7DGmEhR8/ImupP2C48VNobPxSc1dxCcMD6YwfhRryFgJgBYZG1lMIoJ2u5CLz
 ZXZLDc2V2rgWOnufbk7HDgDoVfw0ttF6hoRENde18SjN9D0ZRcIOOV3aH2lISpvXg7YbZmPJiQN
 MS6TWDDC/rit3ZxFkFU6IT+D0Vc8rAzX9d+sim8oO/Z2wZRcxlpB6PwEBi5C8h0re8MgmA7sOQr
 ltgPqwKKEzFaeww3eiXOhymBqIvg2kDfoc9A1f2OQu/5aIPHtg1qFnEn2W0xsHm45Q4T8EeNNTJ
 uOOMxZEdIp7liEAdOrw==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a3ced cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=H_gWmGzT3WZ4HUBGE-gA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: PAnYjKUF8H0u4d4uENXNZSP6AEchF5oE
X-Proofpoint-ORIG-GUID: PAnYjKUF8H0u4d4uENXNZSP6AEchF5oE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220018

On 12/22/2026 5:55 AM, Tyler Baker wrote:
> On Mon, Dec 21, 2026 at 05:25:46PM +0530, Nihal Kumar Gupta wrote:
>> We did not hit the strong-pull issue in our testing. Could you share how
>> you reproduced it?
> 
> It's just a stock Hawi MTP with the sensor on i2c9 at 1 MHz. It probes
> and reads the chip ID fine, then the long register writes at stream on
> start failing and s5kjn5 gives up on the init table [1]. With the
> pinctrl patch and bias-pull-up = <2200> the same setup streams [2].
> 
> Were you running i2c9 at 1 MHz too, or was that on the CCI rework?
> 

Hi Tyler, I saw a similar issue on Kaanapali and Pakala when running QUP 
I2C9 above 100 or 400 kHz.

We also tried to configure a stronger pull-up, similar to bias-pull-up = 
<2200>, but the pinctrl driver didn't support specifying the pull-up 
strength explicitly at that time. Maybe this fixing can be contained in now.

The issue only occurred on QUP, since CCI bus always has external 
pull-up resistors on the board. Thanks for sharing!

---
Best regards,
Hangxiang
