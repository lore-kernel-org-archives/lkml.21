Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129147;
	b=4tce0BUA4v+kxxyPyh6W26uyyvQuFaTb2eDIV6tqos6shjMYmWrABHwKdi1/VlNcE5NO
	 P/UxfL1rbsiVlEbtEGIo50gQPqsSNMIBqzIqODSjczrkxtsniS34iN9/RJSxWVSj8DfS7
	 xCJiE+/kdh0lPnDrryZwP6unsaHllfz78XLIUVWWy+2997EeNyjO4Bd82Dqo93sS6KbAm
	 xzonM81QWg2t7/m7pOf/8t4IXIn1Gzx2IqYEVmZMJRqqcPHYZcKu/4a6HlyTgIbKFiTp2
	 L7Fa2tPhN42JUu9rlpyysi3gwTh2R1Car0YwQ1oqnoAeYRlViGWw1aX3mO88zc7qIrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
	b=KvP2HeXV4LePB2IzLi1GG8Up8N7VGw6B3/sJDvzU5PUoHzHiye/KpIr2/t+pGWc5bPoF
	 +XCu6nvk7BpikftWIPnGrfhUBJBBeIm2ltC/zsjMX/N0vksga0rTlMzPwR+3KtmBq7wfD
	 jPb9gyWJRpntPcJALJ2qn0/FsJY7CcePMtBFBGFQ4DUbWqqYG6P0CwWVVUSdFs+j6lwrH
	 cWcGNjQoGzrtmBlJm3yrDHHjNIxLkzaZu3D5arUahlKOkcQq2jn0Sj342WrI0EAizP0CV
	 WHxjTmY9T4uX9esfxx5ctzoKhwbbx1aPD3TB7EMIZcQcb5tw1u3CZq5p8L5p0veOdAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR72rPiw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJAUjqk0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778B3606A6AD
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 778B3606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR72rPiw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJAUjqk0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQRDL959335
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:45:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=; b=gR72rPiwvP0FCT9p
	WnHyNS4/Eiw6VVkGj9KQbfx+ylERA8cJdnNnN32pIGJtY6+8p7jF7fWp0dVeJxYl
	EbIuDsv96k51c6ievpdYw28etOPTPWfo8cc2NhCaeM6h6D8m6vkbbj2a/2YQgitv
	qPbSx/fCREiu4uv2CJ1fSFKoTnuEGgs0s1E3hOAWXTeKwRFnOnsoOx6R1LpIouno
	VGkL00OE3TMuV71mN7C8UNXGQf+XK9s1DSuDb5CwaLQjZ0McdM6PYAj41Wymev8U
	v5m+fCgVKkEQkJxWOEPFfRlgRpw4bysYZLVJEw/UJvtmhR4dSfbVQFKfAmOC9Cdm
	dtIR3g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21f42-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:45:42 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so27297581cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129142; x=1796733942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
        b=RJAUjqk00B1GJ2bQTvUL60d79HtQihHlDCqOJF0RebBtPjuG85V4qLi5DVv8X99os3
         ACOMmytnWZX2WBawPdqKHuAIV8729B4JYiGCKDkcd1TRCV6sfa5HFi3/e+tWt7Ihc70b
         ylYmqN23HaqlhjdcsYjBGN33O4Ls4pKmjAHVz+E8G0wzyQzKyo6pgyeBKkwPb9qI9kNO
         29AnMCQ/yRs0uTWYoaOTnH0KNOjPo/DmEcxPoYpGXEY2Tnuw2PtsYQ3XuNhZQjk6EgnB
         XrC/Jc9KKMTTRqMJl5Lsbs5EHhgj8R8DuXdbn19enks4GiO4R4NuJUu1yHvMIe/6ulZ2
         3Bpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129142; x=1796733942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
        b=ahXvoBpcamVl04qeBn6Mk9CMsuZi8GH3OR4l3zyBDRijJzUx865mec0qYzfS43ib8j
         9+8iUzI1b4YImx/0vZ8w84HHwyLUgY500/LCVvl9Twzs7cFYLequend8DbdqKR83H+Z8
         DQrTlN0RRxwyEeShrkFaOJB7MvksA98+D4WDGW/StPJaALsniy+6zF12WZRFZsjq18fV
         7G8P9yMJofhJHnWx3PMC1UoIWj4qU1JiAa40/6PZ52V2ImDsB010gRufeatFnZEVS5Rx
         0LNhM3VDdQVGVq0L/9gSotQRtM/fJqWgBOaQt3IyBSZM1AA5hR1s+omYYoO1XL360sFv
         oFSA==
X-Forwarded-Encrypted: i=1; AL+hErFo2iRe1y+3oUgh4sNJSQWoTZIoYWfOtNs8OTIxmA0XDfWNs6eP6Q3IKFecuXI+019Jy8FlT6TX6tTMIbE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9v8yDft22vpqp15zLQzoynmql85oaHT94gvOKtimAm5CS3HXNf
	ScBEUxoejG8IZr0a88xDS+IN/1AiLCp/iQ4Hsqyj7kQO1hAeRXM2kBYKub6LBIJVo2ZGsYfXDSr
	35t1ZG4rPFaW9dn9jHwCn09nubzhxAUCOblK29WZcomf8r7+LqzGyfNQFIs/zuHC1Mr4=
X-Gm-Gg: AZFdTZcRNq1NwrTGiULjhl9+KUtkeFg6bxG/b7ZZb6IWJtJ8ntT7q0MWIcYpEmNZ0Dk
	ccb1Y77LDQIXA8FxW28r4uoqJUMl7UQHoYUudahd1j7tQoks270q/namgfM6WnYUHz8KCcCqUUu
	MPJDQOrRXqr5ic1skKW72izBFZsWqKwI6fzeGXqVtY5RMsmbq38LCHdybLeyNun9u0mrjYx4rzB
	N6I2PG0Am3oL7vmXRrtv2JHr7Aw0f3LSVL621Rzw+FuhZBBPXdzO73y2SuitoxbbXXxnvaovPWF
	oXU1By4siTIpY9IXiI2oCeLcjpDazo5E4Yi5MR/IbfcOJXejeGiOU0MQ+xapuqJcjDyqF8rersQ
	Q5fa9BK/4d5Onelz75NgA5wJY+sG0X1o+DqJmcNbqhRxmj5+AjLxyirbYfRDXae4osPN21g==
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr339809485a.0.1796129141635;
        Tue, 01 Dec 2026 04:45:41 -0800 (PST)
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr339804285a.0.1796129141107;
        Tue, 01 Dec 2026 04:45:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc0d3578c9sm1952762a12.15.2026.12.01.04.45.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:45:40 -0800 (PST)
Message-ID: <3944e781-fe8f-4b1b-8a13-e88b5f7322dc@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:45:37 +0100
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
Subject: Re: [PATCH 5/7] arm64: dts: qcom: eliza-evk: Add AUO G133HAN01 LVDS
 overlay
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-5-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-5-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ec176 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=uD3qRHRxFKUBt5stC0cA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: A7VMzc6i-1VivATs1FQY4AQz3XVpYxSY
X-Proofpoint-ORIG-GUID: A7VMzc6i-1VivATs1FQY4AQz3XVpYxSY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX+4YSMr5Ng6Hm
 H2PVURJip7yYCN/RWpvZk9zqyz8rUEBvTlSw015yEF6XQvoQPaCSES06Opi85J6sw0q6wQcDCjt
 f0KZFpxIiPExIA1GRO5i9Z/lmb0egQQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1wVVDeREqFxJ
 ii2S+WDUgPhoFewHxiMHBpp7CezrMnypkLGTsELlbec9qXQx+5C7l+Boa14qjiOirz8A2ITzlPT
 p+A2n/42qIL48KvwWvFz3nmkc932GexkUhsshn6g4yfDRNrQdY6G8qOwUXNhHTbmAbyQMv9sZGQ
 /mQswLF1oioj9LSb8AGwRMnwSEKb0L6dS5sRCiVvI9TNP/8zvqW0lvNAjZTCkNeu9Or/WhBkF/9
 SU/zfh/my3FmF6WlAXqRS/9URIvbx+JsByGjNHn7AdrQsaqvB2Ox+nzGsWhSU7XEIrLefIZGxf6
 uhVP0KBlU+sr63ZXRZ0ACRb5SyfWvWAXi/+b8X6QLhzDqWFkGFHR/jEz9zOeGG4CwuNYxC77cVJ
 X5zmlFST0tG4QSEkdrcTB9BMVUVvZYbqKzJToklJv6EGpOeSP8vgYjiEXv09+u2HX+dzz1xh+/y
 Ke+DesNxkoIpBndX9OA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Add a DT overlay for Qualcomm Eliza EVK to enable the AUO G133HAN01
> LVDS panel on the DSI0 B2B connector.
> 
> The LVDS daughter card uses an SN65DSI84 DSI-to-LVDS bridge on I2C4 and
> shares the display bias, reset and interrupt lines with the base HDMI
> path, so the overlay disables HDMI and connects DSI0 to the bridge.
> 
> Add the PM7550 PWM node used for the LVDS backlight PWM output.
> 
> The LVDS DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

[...]

> +&{/} {
> +	backlight_lvds: backlight-lvds {
> +		compatible = "pwm-backlight";
> +		pwms = <&pm7550_pwm 3 100000>;
> +		brightness-levels = <0 255>;
> +		num-interpolated-steps = <255>;
> +		default-brightness-level = <153>;
> +		enable-gpios = <&pm7550_gpios 2 GPIO_ACTIVE_HIGH>;
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&lvds_bl_pwm>;

property-n
property-names

in this order, please

Konrad
