Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129005;
	b=E/+56tjMQKz1cK8qzBYAx364q9ZlMpnL4PFm9xho13W6tkm1GAzywTaQYE/v7TWJrx7/
	 auI9F/aVzIJ/BDc3TDd22KjoG283uu/KwATL4htdLuuRVIrxrx/FvNU5le5yK6zG1kGtU
	 KiSzGfijUx5rTuhEY6PHFiIzRUIW7WDoJLZtHbKTy1LnO92i2vp9e9EOu49jH26zyQ44X
	 qtO1Hr3r2nT3LhCGY0JG5hxN9tyGc1djj0dK521+pHRrIfGkP1eRjTTkbHL1mfd5DiTih
	 FA7IkZu+s9LFeROujztn5sEX5FLirDnqKoq2FYAlL2HJGkrhp9ruI3StKA6c4PphXzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
	b=wY7DtSWGBmDoW+qEhgJtxeFNgG0eaRwYbYdK4BIeSDyubNgFiBrarq3VFK8wFa0KQ5FY
	 iH5vJ+GtO4dpSvFjhsfOKGowKjG8f4127//KOCzRwt2CC8sZPRBz/+dYdAVkA1V6RVLcW
	 M4Yox5gh635bRDZlqpx+GSwmAE8KbFxe0m33gzm1mrsuIbLgHgH4UX+uLyZ9mKox6eVY7
	 Kr54EMD5BGBNpm1KNws0+NjYnWaZQhSzyiRt8yu6KlRIrxbX706n6ernUyuJp1Le52eLX
	 jeAKWvdx7KBHZpAVliXfpJQOmWopLl6/A1w+mlkq/jZDFchw+OoDOucjYVB3NL6zY2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IB8SfMW4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqfLXWiT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE106606A681
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE106606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IB8SfMW4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqfLXWiT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ9CJ1099069
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:43:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=; b=IB8SfMW4gIROyceP
	1V4KIQJKrp0fDLlXkfxSeTDOtx0Rv3W4Jh89/UovXXZVD9y/5Rrmtzz39aqcrJot
	QmRPfN8oGqGywX/v/KUpwDitehdbxD8t2SHHniORvbxKpRnaDld9w5eUsW8dCfh6
	bZk+bbTCIceV/lbiUnp2NY9l3wM3sPOJdoDBrp9BjlWxucNop9MASImIgnx/mIve
	WyRsao74y7yK7sEIDx0bKeVey+7E8ieKvv0fjPKIyzc4zCEhbrC2kVUJccVVXU6V
	++ybKNv9QiHSIR9W85m+cCJ5BA3cU9EyLgLSnnt9/RdcDFE47gJK0VeyZtg7HI9o
	N7lYUw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg907k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:43:23 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc0ae52207so410908137.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129003; x=1796733803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
        b=MqfLXWiTu5SscIAcDhAozAPwsA/PZq3CGLJiYxN9wESV/ESFLYed8JJDUMof+TnS0B
         jRRbnu/J7BCYn8WZH5Fk6e/R7EGhpdsHnuic0RwkAA3mfH44pdCV5vynzzKoALNH3Csc
         mi0pivLnjiISO0E0O+RYJxdVVCeS49sLiNLoPz5DNpZPQDeRqwJE2JnyCs/8lCINDsiJ
         1otEWDmy1GUwjjMTVAIHQMQggzhz00lhllxgjQdTN9izHcjlJ+Fj8piPDBM2w7Ysz0AE
         VRhCgQOKWLcGR3AOXkQRb1Knk/JmWWbbcOmjLFZWBIl3GL2KMd2w4HlPCngBxX4zpr9O
         XZ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129003; x=1796733803;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
        b=UXSiFGozCL7dMdeiql0kW55SqyQqv57okUTfPKhYTr4ZbxrWguLi07ImuR0AaYi20y
         o0jB9IzrDQH20HK//9RGWmsvwTMi6GmOoX5a+EQ6ZEkOjckAwAhISVsFt6ToIbOrYSxw
         TiRsRmT5sfigmLo+YPc7Lg4APRVdUOzerlYgXdGtnPF9tVcYg1gPwlFpOXzbBKEWlyZj
         34pc+bNFYaiaBkibXABTWzQtcVVDEogcIJxTnHO1VTdK8++kVM7SDs5LOl0hIX+1HhyK
         QxJ/uJSP8ibTinAHP4QqZgLtN/Z3w66gEUPR08qUuxSxsuUaOjj9v0bHohx1pmfze3//
         S5zQ==
X-Forwarded-Encrypted: i=1; AL+hErHj4UAtAeC95/Dc2jkFGL6qVGjBB7c/IJKpAV4G3fsUe07fg2pwbl1HOiXHcZsHs4H5LeReKmGsrcQ8p0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qkRICg7YFppQKFUb15XT5cROW5vabh4ueYEYX3Qy9WA2/Jthf
	2wDiktDbB4wc13OcJq6ETSFWR27af/SZWMFIWGAez2Py+wnH2Js0+C2s1wMNxwXkD1mLMqS+vmp
	3RtJBYcWAEOgpAL4XKTzQGDqkg/lg5uUWBIRm4qjKBtOI+ZCwrxuUWPsc5AUEWXZP9Do=
X-Gm-Gg: AZFdTZf34gnAM8vVrhseGpLbQq3nGuLosbjg3qBMO44pgwzbVtuJoSBvpSsVC3UbilH
	Ae53Rf3BAkYdNseQZy/h+m8Jj+wfiqErMVABACWhKs2FbME4JmUYtJy+FezhQDpdEObBRzyNXww
	2hYmbHWBY9cKzWx+l1o3WtB96B3iVtQ8o595pF6cOgeeurqz51YwIp0TT0zz4V5rId44w3q97p5
	ZRR4nonM3KThDB2H7roIhGybKWHkDGMiiQ6V94d1HtqMQ9Kyay0cZPh4M5hFEGteZHd8DoucWWO
	S7Q8onfXSjDXG+zciD6RcMCJWopfqLAh/Rx1+EngWmmFPc2Wxr6P5h4FrYTlqreanUhQaiJx+yV
	QkOq7qADHXoRCDTN3HtADD4D4sh0fZOwkZds6s9XMMQzFiZWkJR+BhDf9uH6Mb5bFVEL7Zw==
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28100433e0c.5.1796129003195;
        Tue, 01 Dec 2026 04:43:23 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28100410e0c.5.1796129002797;
        Tue, 01 Dec 2026 04:43:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef9395sm602135866b.17.2026.12.01.04.43.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:43:22 -0800 (PST)
Message-ID: <1e46938e-a3f6-4708-a74e-3865e53f2276@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:43:19 +0100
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
Subject: Re: [PATCH 2/7] arm64: dts: qcom: eliza-evk: Add DLC0697 DSI0 overlay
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
 <20261127-eliza_disp_all-v1-2-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-2-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: dV7wZZ0kzsWKneDD-XIACBRrY0ESd8Cu
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ec0eb cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=LTjeLOiVVxEq4A0mtWYA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX7j+BOboTne6i
 9XuOeJ8HupInrCiVR40hbNTJ1JPeArVgFUbxTRp5O+3jzDBCwVXOciGMraNbqmBOfEoO5AiqQm0
 pgz3ZZLetHVenq9i5NA+xFgu7CwWS/mBLvNhhPrX5SbNGqPUPfMF1Dx8Aw82SwwHUxECR5dqZGM
 rJiwIcxXlucXEpbMlIOjsatu9xOIFp6YY+c9051ZLDk9AkdSwyadVD5lqAKo6nKXXIrluQlOkVh
 s8KilLQR0jN5nssFKGL/MEIjvhNWdeVG9RE0mgXS8lpBF2bi1lgLm/JFjvJ2tWlYSk8GbRAo88V
 1qglkss0Tyg/nSGpQAojLiWTNv/sBpTV4LeVyooUYWoJZBB48KIubzlyV8YLAkmQ+x5YSFqbaqj
 61/oTRnikYNsPaD+orUgYdXz6IX5yRTs/TEMtpAGEeisAtDpswIzB4/0osygyA/4QWRpjlDAf/a
 wtqHxu1qJlUjnKBfU+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX6kYc4iPjt/rv
 thaxPZP6/bDeGzFlWnhUj7zalgvIux7duntahddKRGLsw9D48JsER1KVHSjyMpsMrK5J/L8AFmk
 kQTPQccuNo/fc4JNIkZz0lDEz87djt4=
X-Proofpoint-GUID: dV7wZZ0kzsWKneDD-XIACBRrY0ESd8Cu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Add a DT overlay for Qualcomm Eliza EVK to enable the DLC0697 panel on
> the DSI0 B2B connector.
> 
> The overlay disables the default HDMI bridge path and connects DSI0 to the
> DLC panel. It also describes the panel reset, TE and backlight GPIOs and
> uses the display bias and VDDIO supplies provided by the base board.
> 
> The DLC0697 DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

Valid sashiko comments

https://sashiko.dev/#/patchset/20261127-eliza_disp_all-v1-0-a18be7f65fd4%40oss.qualcomm.com

Konrad
