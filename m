Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515257;
	b=0V6aRpaf9jRGSTETzZgDItd+l6MOMLCfiqRbWwQfJWAdPhlh68WIp3Su+CZrppks2XTv
	 er8MWBSDtz9J7fiCj9E2IunxL7KSqq4kxtb465711urFUev2Izj1xGqImQdWI+iuPFoIa
	 YMdJtVvct8BFfjfzMRwybluE+SGEvpfGmTNDJ/VTHA+Xpr6cSoHHsgjNIYYE+HzbB1Axj
	 UJQ2ZsPr+/a5uZ+JUV/JFPDbyJ/+wxrMtSv1M1uvico84Ia1Was4m7AV8+rCYYjOg7yEp
	 Q0gP+YVOu/pM8hba1jc9gEVA5jzmsIrf0HIcFiS71Mhw0SyXtvhe7vhMhnCWXqgpkHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=;
	b=DqNBcqXmbJKl9qJ9xdN5Hu7UMgUmdWihTGdsdFJpib66RdsUlbOFOCen/5hr/0Bf7dtR
	 XCIAFxG3bx0EC51HWZX7k/jyEWZlncK37IFbE09Li2gGxXca9VuSOTcsYT0G0yLemjizC
	 TIUW+JIohbKHinij8TqmFOxb1+exJJNCRJhlcg5BN2yLRQ24jvU/81QrmCBwVpscj91Z4
	 GuR1C3A2wBC92PnIpS2MTsKdjZhfDEXWY+BOO5CXC1qmjvWk2yxp+fEs5SphUu/QCAuLa
	 3UHO2GKvU5vt8vC4m+kTMviLg+Zh/wW7EXhdLGySRq3wzzbNSaQMU23eh5XW271JoiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jC2wZSmO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdNFIcnn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B95606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jC2wZSmO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdNFIcnn
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQTjb2375864
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:47:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=; b=jC2wZSmOLPB8Uqy6
	9EqF+4jRVh20F9ma1zx4QYds5kFHUhEAZGEPmq9uy918MTweXr2TTrHTzmx4OS0B
	HQW/K/EsSI5IVK9p5fGLzjyTj2gFwZY+zS1+eSLv/J+cvB4CQUJ8J3K2xK37fCtr
	D9gkZQBTWABPrKtBby9xU8z0wpyeHHFpFMujEnR9Xd+k1vlz3tPMcQh3KdRcDtFN
	iX7zaabxAx3kyeLhWizEKRmDxsavi0wLA5bmjnmTWl4xC1+455L/4UBWXFB+A3Tx
	fHVUPkj6SiijVO8KLY6hfuKpFb6gUhhlkUYxn0fAnjdSwNm0FuI4fkNrHmsVl4fh
	n0Rhog==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjvn2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:47:36 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0717e54b0so6972425ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515255; x=1798120055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=;
        b=hdNFIcnnimKiWlBmdZXg7wOdbMTqGDM19aRCcd4zEZU17p6VetNIPH89hsyaxQTqQl
         022elamqvWGo1o+e6+lx2RK7vBjZ0YvHII7/rtlsonnumpZ1QVBAfQhxWZV2TXJKcvHF
         J3FyBYx23RAAyewp+tUfKkzBUs66lp13SGpOQUCtvzk48G11fTaynCTfl/vBfN5faJgz
         l+c/mzpxG7Vax0QBxqz45Xy+Up691awzANRLRSfGxxdu0dVwa9vGtbb1+7hmOt+Fuey/
         RgWuA2WDkyyziKnc+U0umHpwzD/7bL2ZkzH0q4+GZx8cLIq4ldv1rd0S7TiFVv3xVvpZ
         ICeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515255; x=1798120055;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=;
        b=ldQlj/4726g+6/k17jJLju7DXa+mlEIXV19m/ie/qTguUmUbJ4d7wLZIB6t5gP/XrL
         shkLGsX8ScMa//Rh8TPUy88I7tm7mWUXEn5RmfZBvxBdpFOa9TQkxq3/Z/fSS8Y0JF49
         SFzrx3YlV2t/HqsjwVg6Jh89Dq7wlGdMrqqUtALHtkT4wNMIV7mc1HfghXw7st4zjwE4
         iowNe4AhRvEUfUg11HQeZW+PFMI87VYzjWP4dvK9K4Z102cFMLXiyVnPLlfcr2OH9yYD
         jukjjBVqL+t+8mAKU8UqJM8NNtwygduJDMeSWqsneec0oGZoItxNYGN6IqXaLkKZdcWP
         lj+A==
X-Forwarded-Encrypted: i=1; AL+hErFCTJ53BloDc2wjLlWSYpAjlSN7EkEoYh/RXy5gYi/WuciZLXS9Bj6PkAh37PSHxKaoMALvYtDyOC1g9n4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVFhnWiwc4BBhntMrPjo+eOaLqXLN7eQz3UPDOZh44q/QLVP2q
	wmN6VasI6agwV8XL8QBNHo43eL11iSXYyg61uDvVaMnxjPxip5yQHGK7Ab6avO7f84urmJzVPC9
	TiuDqs2YWOvhxeLao1OcAGM/oSb8WRKDRw8O0UjJjpEmG+LUL1Lb1id5ggxNxwS8RiLw=
X-Gm-Gg: AZFdTZcdPvIJ6sWhwfvOsp0kjYyiZQjhODC8T32VXm9J4VC8x8Q55+n92jJ1FlxCfFQ
	6IFLfb1eapixJXXcUY4daRlmulG9B3lcGRa+tPUAOlHRQiP8ahWPGNVWCWxlklvOZFc/C6XUUMx
	e2rFRoYVsmfoPic3lUN56C+AfKbw9lSzXQAA/sK7O4dLZK3mhvUvccZtKIB8RxFQi0nWZzD0bLW
	ugCxTlUNtF8GA5LS3C0eSjOljVdX3VzX0XWGX/B1Px+eGU2Ahuafd5QWIH/GihrRwFwP54E8kKH
	vxhwJnEA9TXoiAyP1SNJvq1piIjEI6YyektRRIi7xzh/ktZJ15CvTzOCwvyvdUxp43Qd+ew00JC
	QOyo078nODZpTsZChMLpxFTuhYf5englxHqO6jgJw69G0B1x2RIDsVx3087OVolgrzs60vdkS7U
	YeXa+YD+eEkRU4
X-Received: by 2002:a17:902:f687:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f548eb9538mr17620955ad.14.1797515255339;
        Thu, 17 Dec 2026 05:47:35 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f548eb9538mr17620745ad.14.1797515254844;
        Thu, 17 Dec 2026 05:47:34 -0800 (PST)
Received: from [192.168.71.28] ([114.86.41.194])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm75258565ad.64.2026.12.17.05.47.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:47:34 -0800 (PST)
Message-ID: <65d768ea-6bbe-485c-a90a-6a6700770c11@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:47:27 +0800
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
Subject: Re: [PATCH v4 4/4] leds: rgb: leds-qcom-lpg: Add PWM frequency mode
 support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
 <416a4b5b-a2ea-4354-b34f-d48a4d31c4a5@oss.qualcomm.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <416a4b5b-a2ea-4354-b34f-d48a4d31c4a5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX/tyFppXbXF2A
 GRo938nX2YIj+gyUFfOeVxR1yQrrQrJDNDJw6J04quCtfesfRIDpecBFsn4VMbkn10NuIZ0+iql
 3KbnEPNyJhdkAcbYmnIvFfvW+iXhaUA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX+z+TMMkfUBua
 Za+NmDYWMSalSk4o58vsQ8P4rpe64RT5cctGELli4bARKwY60MxExw/yBPbUOeLRgXdopDOXe5K
 jIxbkPAw1CubClj01rSgX1up+zUbdDGEgX5Msflm+87p3Zhl+XJw5DSOwLj/cYoNoyGRj/pSfzu
 NpQVn5zxgvihTOWkIbmgRaQXHMaIuiobhnWoWjiek8fLuOjImatXZgyX/H+XJyMaTn8eyPJuVvj
 Y+NUJbOIWRujpj2yWzpcEAUU/4hqrXQ+rgHs9hTwisF/tMTxonAllcWHMCIstkckO+hH+jh1z3R
 LhPpo0AIFVYRMzxOca/+8nLx6yWDKRrwL1/TwKH3d19j/09S6sdgdqkUpLliRWScgPULGFruGCk
 E9ZEUYY0/XArnpvYimcCiKZFPdPQHuPrD58hkGYVC59zps+1j6wh2L4YdTHdr3OrtQeZfGHtQ8x
 j73uq40Kl+9BwGcENAg==
X-Proofpoint-ORIG-GUID: cFmYuYOWXWsR2FO3BnvH93fiMDfRSOkO
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23e7f8 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=14Z+uvjUFvAVHm3tEJatig==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=i9ofsdO374xpHJJDMUAA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: cFmYuYOWXWsR2FO3BnvH93fiMDfRSOkO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054



On 12/11/2026 7:53 PM, Konrad Dybcio wrote:
> On 12/11/26 7:34 AM, Fenglin Wu wrote:
>> Certain PWM channels on a PMIC (e.g. PM8350C PWM4) support a Frequency
>> Mode (FM) that can generate waveforms with more frequency points than
>> the standard LPG PWM mode. The trade-off is that the duty cycle can
>> only be fixed at 50%. Add the FM support and try to use it when the
>> PWM channel is requested to set a duty cycle to exactly 50%.
> 
> Sashiko warns about issues that CONFIG_PWM_DEBUG may surface
> 
> Konrad

Thanks for the review and mentioning the Sashiko warnings.

I will drop this PWM frequency mode (FM) patch from this series, as I
don't have a good approach to fix these concerns.

So selecting FM by comparing its timing accuracy against the standard
PWM mode has some negative effects which couldn't be addressed.

1. The period is no longer a monotonic function of the requested duty
cycle. Lowering the duty cycle below half of the FM period at a fixed
period might fall back to the standard mode which has a shorter period.
And the output duty ratio maybe not monotonic either.

2. Any request with a duty cycle at or above half of the FM period, up
to 100%, would be rounded to 50% when FM offers a longer period than the
standard mode, so a "fully on" request may produce only 50%.

3. Switching between FM and the standard mode would disable the output,
and caused the signal glitches.

I will drop this patch and merge the other LED fixes. I will revisit
this and see if there is a better approach, maybe only selecting to use
FM according to a devicetree setting when it is used for a fixed 50%
duty cycle and frequency-controlled consumers, which is the original use
case when the Frequency-Mode being designed in the HW.

Thanks
Fenglin


