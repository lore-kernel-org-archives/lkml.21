Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040853;
	b=P0Wmxctej0nvsATL2vpc90qfakpr3pR6OqBd/0CapLgf6LxpnvuocQmanI8v3a5OI+bV
	 dqGYdqV17JdLQpQ4YiyLmKgValu/TmQaB+weVzY9CIPxT6/HpkXXKYcYFOAIETeBpRrqa
	 jMzgyUuBcG2j3Lpvo4Wz6vaZ4i5RwdrLcROhdllyLO/aE2dWI7kNFRhX0YNLifBlwzFsx
	 ZrMhzUwWWSTJXiAEHsnIYY+OaUQQieziseStrVrCE7ayWP6qD7iZJ/f6O69+agKwC0OsI
	 U9cBjrbJqFA28/MH+o8Nwv/sXNv/3o7UiH/DZL88cWjkiPy4f4h+2vtnHaexKbLkEDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z9SXU0k7rJYyzrAVj/dj9g62YQFxIz28yY9123VrLzg=;
	b=mpfkO3EFkXqsf5ygTzhn4GoJHyDrDR8L+lu0fvaF6AYpRQEjh70O4ihCqwFkaH2j6ZSB
	 OLrEtnjTN387QEGNxNP9OhUpi3ZP8BP89+9rVMrBHQMNSJrXplqbpeLlzpQCxtrdEM/ET
	 +KPnZUQE8NrGALHLoCZbHIZ1f/hWByxvLRdLNxfVhBgtq/A0hqMq7/xUrgYdhoWmHgPsh
	 jR3QbxG0r8z0z37EQ32xBfr7b5AR1yFFao2vIVQAxZqRVDl9mfwk+Es93gV28nenBeibi
	 SbA1p8LF1bBqDgdq2QBvNUyckwClgqmMhjj7c7qpRWy/m6/meP0B0Bg6X5p3GoRWYgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DubQsx8/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4HO42Lc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63F8606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63F8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DubQsx8/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4HO42Lc
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Un8X2283337
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:14:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z9SXU0k7rJYyzrAVj/dj9g62YQFxIz28yY9123VrLzg=; b=DubQsx8/6MpTTGmA
	RfQOAuzalMmnLxxjDSkgJUKjNkmhvOHVd4x1Uu17MFe49Ipm+sNJlNPKSLvIS20g
	X9w5ptlXFH5fCNXrtMiEdZCEurAGeijzyvMPf/Z4onjcMa5qR11+Am4ghylDZh4J
	LNyixh9Xc/jEfjeLy8sQh8MJMBP9afyxd1mOiZl8h5YqBdOTrz8S7GAlUdQI4/+T
	qKy8bOAoYZREanPC3xcoKayE7YGoAothb3LlnU3RJwBHE8OltU92ynK5zvmI8U8o
	sdY2Ft3v6hrxyhUUsNEhu91QDvn+Y6qZmwV2lvoSAvqS5xbeMOXDSmSaQX0T91/b
	5VLwAA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrwpq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:14:12 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ecf0967947so447527e0c.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040851; x=1796645651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z9SXU0k7rJYyzrAVj/dj9g62YQFxIz28yY9123VrLzg=;
        b=W4HO42LcDSTx1RRYb6szuYpmck5H9TB1MCLDEvxBsHdx8S6n87nO0190J8UcJlc8qw
         hWnXz7ayV+EtRbA+Woj46wCgCSl7HM2eztDXD1nEQ7RF4NNrZgPpv0f1zyqpyHxKZE22
         pprqQ3C4xWcju1HDk41TSSQ2CGexrHXws2Us36X4tX7BntD623FiunQj+JV2InmkHDvi
         8J5o0cYs4oVk2GdjVP7J6HWNWmpWiO7oO2qN7T3Shwx1kupIYPkId0BbGsHIzuSBbIxr
         GhOVUWEx9hLcJusEuqGztgl+kEtJ0WX1oYyoLMc9pEXhu7PD10/kDOTHti12TICdEJVg
         pY6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040851; x=1796645651;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z9SXU0k7rJYyzrAVj/dj9g62YQFxIz28yY9123VrLzg=;
        b=E/nEA7+AU3/3+TTwkbTE+IHe7w/lqN8cC2KDpY5zQYD8aEK3Nur8kP1A0dKg7XvdGQ
         rEOkVNzdhYEDWuTIb/qze8byLCDgS6mbrxWeiLEOGJ3WOolhY+hQZkbayQ97C0Xb0NUz
         DcZpqCo2wPde1QvHIj48W0l/zE3tvhyaEI1G6yWAtWZyGHh0dWYjRP5Q4TKvU2WfkOK5
         Ia+A7yoHwjsLxjy0ngWWBpzy+l9XThmG7I4Iaf2n6SKI4ByoxAewlxd240cJ6y5yV28b
         aHB67BsreaTk+DVwkZUV3VbYD34P7gLabjqSXhx76yYKSZ0IvN1WVyZNdU3SC8UWMajZ
         74Rw==
X-Forwarded-Encrypted: i=1; AL+hErGHxQ3Fj8Glh9D8BRjH+15I5O6y3PS4ccZKzi72YAPRToA7NFJcwtyPDdalRGhGnpibZgCFBS8fxI769EI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zo38IHKQQ7ZAobEK2F6TgyRVMLMUMFh9bl9JXgjZItX8Ckohd
	KySZZqSTonQFnBWUxjMh5//LmzRAzsZi7BVkET0kRLtu5Wyw0IKPb81+McjGWyprk+kyBMznB71
	gWbDOJtpOqF+I2pwOW9nRGvHcKCA/e7f0l2qwZTGcEEht1+qek75nAEcNM9X9DbfK2/E=
X-Gm-Gg: AZFdTZcomb1wjUFWGgYbW2E4FPhxtQ89nsO4Re3dkb51XQm7a8+DTCjtGYX5uJZE+JF
	o82Ye8unPZB2D6lmgxGNaGoylwauSMEc699VdPmI6fz9wcT55oxmyMEItH9Ca4DlqwxAca7QdiA
	i3K34Fs33hxv9I+opyMMj/c56mPwiiKVcc7atWeT6Y4kt4WQOFYZNef4DtUVnM0JyVg7WpvhJp+
	1KJdwL4h1xv+byUiO9yn5Bf152jiIwlwwN5V0Yi/A7tO0XAU53I82hP1PBw6WhN6VoC0vyFB2sS
	gyJQ6pg+saZlk0vzmaSXV6F8gc3nqVuN1LMpOx78o6VUQCvwwHZcyso+dkz9I+BFwTgjC08Bf8q
	YWn59BitoUYEkofXrnrT3w2Y6Kl9Ond2CtCuXAMiazX0K6r6yHOF784HWeJw1VKwENm69zCE=
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr22217362e0c.2.1796040850986;
        Mon, 30 Nov 2026 04:14:10 -0800 (PST)
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr22217294e0c.2.1796040850459;
        Mon, 30 Nov 2026 04:14:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6841asm1162584466b.24.2026.11.30.04.14.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:14:09 -0800 (PST)
Message-ID: <01b99f4a-9629-4ae4-8b07-43ef7dd36e66@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:14:06 +0100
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
Subject: Re: [PATCH v3 3/5] arm64: dts: qcom: nord-embedded: Raise i2c18 pad
 drive strength
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261111073121.3707030-1-shengchao.guo@oss.qualcomm.com>
 <20261111073121.3707030-4-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111073121.3707030-4-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d6894 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=EM5pv7IvHfzd1M2C1YcA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: fpmXsyrFXoefWFVAToUHtWeayILBX3YO
X-Proofpoint-ORIG-GUID: fpmXsyrFXoefWFVAToUHtWeayILBX3YO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX5/E1jqLWOnji
 6nhWsAYT6ZlSWqP100HFooGpPOrMoK63EhPXtcflJ73QgNEGasjTt9yMFRQN6vwIktm8gx7OIoN
 LRZoiLYYEaNKorL5cFiHMELfDWcHH70=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX7Wt2VAqYgJvx
 k+FnMs4KlyBvkdiL+urlgIOl0AcYJwmna4u70kW23wVajCs8sg4Qn1h5IdopzU3FIMBdD4afvYc
 rJw6Lqz9Uz+N0JEa8fdeWzNVgEKjj+j5Oi3iMdF8vhiTtwp78SE2NgCxs0KW+sm8UxQgUfSRrlu
 Bl3DmS2eh/KtYF0I0EDxcwuVYZGx0WvFYioUPlcvJpT1XEIhUvecHog5wW9tDELeytEcSbe36U6
 QixtXouEi5eu9Sc+GMJBwhzKKl61dh5ZHYceBk/d3PyP3aH3xbt6j81HIdU6d7kXx+Nj+BxXD03
 0ierZ+gJLwPOLjxp4n+XeKJkxKd5j2HHDXc6Y/qYj25TwqbnzJLv7HpVDjzzQjElas+2haQfjRK
 TDLCtTr/LF5drDY78HC0Kail8Jnn0X0KVdmeEB2wY1FWx2UtSxlsudHVgQyNPfrTX7Sjy7muIRB
 SmEIs7hAsTvNkws/TRw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300048

On 11/11/26 8:31 AM, Shawn Guo wrote:
> The i2c18 pins (gpio154/155) are configured for 2 mA. That is not
> enough on nord-ride-embedded, where i2c18 is the audio control bus
> carrying the TCA6408 expander, ADAU1979 ADC and PCM1681 DAC behind
> TXS0102 level shifters. Transfers intermittently fail with arbitration
> loss and unexpected start/stop conditions:
> 
>   geni_i2c 890000.i2c: Bus arbitration lost, clock line undriveable
>   geni_i2c 890000.i2c: Bus proto err, noisy/unexpected start/stop
>   adau1977 0-0031: probe with driver adau1977 failed with error -11
>   reg-fixed-voltage regulator-5p0-dac: setup of GPIO (default) failed: -11
> 
> The failure became much more frequent with commit 8cb5c17be3a2
> ("i2c: qcom-geni: Restore the source-clock selection policy"), which
> moves the i2c18 serial engine clock from 32 MHz to 19.2 MHz. That
> commit only changes how often the marginal signalling shows up:
> reverting it, or lowering the bus to 100 kHz, still leaves occasional
> failures in a codec unbind/bind loop. With 4 mA the loop passes
> reliably at either source clock rate.
> 
> nord-rrd uses the same level shifters and has not shown the failure
> at 2 mA, but that appears to be margin rather than a guarantee. Since
> this audio I2C arrangement is the reference design that customer
> boards will likely follow, raise the default in the shared dtsi
> instead of overriding it per board.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
