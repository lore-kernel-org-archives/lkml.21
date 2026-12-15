Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320704;
	b=mXBgiwY/GlxhoLCOLVkP+wqlR3t/r0VapLDA0TNcHPoZ2/ju8tQ/iUHJaYHEAjLkL7IZ
	 xFjQoBlFcdJ/chvjjQB9vJTkKQA25mZa3tYLdEF1LkxDLmg4y5ejXL1z8dzhZCLbshcci
	 /6qftOTwaasMLDCxqJmcXrYpVIx92bvFkNGI66EZ52hwObYSmFlQxFI1msxzC8tRMaumb
	 iyQFg3dCJU95CyCC9pe+Qg1Ak0gi+vfTGXwFjICI3xEADsNOHw8sKftaptdjN50zTYjzv
	 9ATxqirqbjkjuw5XsgDGOSnoprdpy4wy95bdVm7u+t2xM6Ni5in0IicsO5uOf3AnAOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kSog66rP1rEhvX0gVKhMFzndzJt75jrJ8MqZxHZxMZ8=;
	b=rj+qIoq+Oi9CovyhYmRCY0f14QLFHXBlY+EDJrZPrGfe6gSM5QqDMbyK7xpyhrRhZjaj
	 sd1aJeslsrS+ha2ABNejSzEKl5NF9aq4YIinHPwpz0mQQ9sVhLQTA3vqPuHqk98MXoYdG
	 s38b8O1v6vrJ1piz56p8rEcPLzoMo8m+OtkSVNH5L4h4wnIPBZiEs6ZiPaj+jmtvn+aE0
	 6ZHWnOORqWJsxiaIiaaL/m2vPlwhQ3zy0c8LJx2PWdwHm7+HZdhSj+IhHwodcvI6c+LLF
	 V5L/ky2SsjSBO1lnArTLNN/2lrTOb3lIJc6I4ZADdVFot2QSO5JrB3OP7TWD/AAAicg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RwJYlqfC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="L9l/DpWz";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1AC606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1AC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RwJYlqfC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L9l/DpWz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GHE22763032
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:45:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kSog66rP1rEhvX0gVKhMFzndzJt75jrJ8MqZxHZxMZ8=; b=RwJYlqfChyd7Kymv
	U0508z5itxV4fsvuHELuDgLNHGZ3HTaR2YJ1I2LzTuwqxU49/vikAcC0Dzc2yM94
	VUJiVMeeU5Aj5w3QTRokRJwGLAFZBieUmcPk/PaGrJsdbdu7+oeTiZkY1P4pKugI
	nbTj/v4RCkLKNoYR7MsTu7P+ys8D6Lf+xGAczOKsxctzSH6jdNgttc6fidadqF01
	lq/DUwMkviuvBThE1exP6cJu6NvmpgmCG+N2IvhkdnR0SL0WYDofF9yBnVBKkh1t
	Vzr5SqQw2OPzCxMb14mQziPpg7HcsEgkY8bQUEN0/RXYkfugn8uQX5kn0LnNAGY/
	K/wUVg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sa09x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:45:01 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd65070d3feso270181a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:45:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320701; x=1797925501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kSog66rP1rEhvX0gVKhMFzndzJt75jrJ8MqZxHZxMZ8=;
        b=L9l/DpWzMFz2S4OkJJRf8OfMabGBfabtmEiwfgJ1Ce7yWf0VHxrf32o46HDTFvE9hD
         Ng6hsjom8xahAtOnLproThLivTAhTvwTvBDM9ffL4Es+kl2W7CDufwY+WHt2h1H6A/lL
         jOYSFZhLHcdytXZHG1bI54bEDtbNTCvIK0WnQMbRy4VKVkK4KF8QHy5p2MCCR0rdDvhV
         94QWt0zvEwHA2Xbu2Iooxpq4OhZVnGSFA5UOw3CaNX9hoCmLkmIhh5MfsKobAEm7RB/d
         QCiKkrgB18WjDMmXhJCOzar2NGiOzSGLWjMMr3ribq0oEf2WKjshmUg6VHA36+03vcdm
         9xxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320701; x=1797925501;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kSog66rP1rEhvX0gVKhMFzndzJt75jrJ8MqZxHZxMZ8=;
        b=yja1PTrBtY/Gib5CDEwi8yzfj1Yk5Xpa4NyedyHthWf8pjPfBOtw/3S6z5dU+MBiB4
         i4C0yCvu+0tPl1lSneMi4048nkZqek1gxG4U+J23tyHDV/kCnivpaOdUtQMwahDwMg4p
         MzVEr28xOSd9q+MqPX4+Jsorzc/eFpqcguzfi3wMG45/N25jx3AXrJQ4OpAWzGloSS7m
         9QwvgexpTHKKIYSbETNylfUYAZq9V+SBUSmMREmYPK+2L/Ca6NZMKiRlJI3SXvDE/z7n
         VtfTDXpZ9df1FCjhFldzPo5z9/IfDdkGkbEihVFn127sfV1gOKbPC+QZoZLGi3TwKKFg
         rCEQ==
X-Forwarded-Encrypted: i=1; AL+hErEuPdtsIyhQdnMlYaL2KKhsDKkZ6hn+Ro6e9ngh+tnAHBqf55Vt+ZsPhe03UBAwCWj/FimnkTg/lCdS/aQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG82MZGTNBKEEO85cLIXBQV1RvReS/KyGuw/5bS68vriNePvM3O
	203A2dC7QUi16+e/wiaOrPU1NHlOnNPezVS1Ef+Bx3olbB1kggEsBmlD176y1Y3+8RlERFwNs2v
	20e82oCNdS1b93UN4utZBmp3h/Ui2QY2rFJY1bas5m/QUdBKTcC5QXn+TjQWY+/j2FCqWQW+R0W
	w=
X-Gm-Gg: AZFdTZf7OkH0tuNKsvTBz5WJtUEQH05FnIy4mpnwhoCr+KEHVCQOM60swU9l88/Shzm
	uGZ+sgeM3DFpLqVMTYX+WZS+WiGv3TwAy+HhUZ5e6Bw4o5o82GKQOlETCfP8odT/ksUVMf9ewj8
	zJGp0GRPC1jpVCUUaWjwU1jEJZk9dlTsvJhXmHPzAwIczuQ3IRCiEhyACkrFQkN7OvC0Z8Uow3w
	FJufdNHnb2gDN0nGGhQ/vbfrhV0dzEwF9bBHosjyXWbjQwDzaDxQs7TZUr/OfapWWwy1HuAddwi
	BddwTUfh31tDrdL+0qDnDR5NHw9QF5fkaBJwn4cKIg3eHzMdSdKWc5dhruOBKGbweYBP11ogBh9
	oH7tVeC3BS3Ms/8H8HPUq4W44auK/FK1aBiPZErxTK8VD5lqbf71MKuPfx77ncTsRPrn3glz8oM
	ekX2ZeKCJ2ue64
X-Received: by 2002:a05:6a00:1d9c:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8ef3d33fdfbmr899161b3a.30.1797320700889;
        Mon, 14 Dec 2026 23:45:00 -0800 (PST)
X-Received: by 2002:a05:6a00:1d9c:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8ef3d33fdfbmr899143b3a.30.1797320700335;
        Mon, 14 Dec 2026 23:45:00 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm1084688b3a.50.2026.12.14.23.44.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:45:00 -0800 (PST)
Message-ID: <8c08a23a-1d59-41b4-8551-f2363ec3eb36@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:14:55 +0530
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
Subject: Re: [PATCH 05/14] arm64: dts: qcom: kaanapali: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-6-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-6-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX1cPPz5x5CuSW
 eHh2NvvDNY83jadDmZf7uJQvqPcD1keyAUT4B9qOPW37mriNXQoJ9AiQai7XswmMJibjimrqDfB
 LiizS0IpYJ0tHUwp+CaJ6RH7FAY7JQI=
X-Proofpoint-GUID: h5nuKs1hu8_edcFKMZBQbTXXxDmOgfo5
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20effd cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: h5nuKs1hu8_edcFKMZBQbTXXxDmOgfo5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX8cJtZFc5Vv0z
 9ldBEgWTTPxr3JSrUG66NRSYyG0tSClYsDktjADX3HJm1I2+7hTBrJcEfnNYyTtMoOy9F8YO9wV
 YFlVC2Mjt0sZA7TYydWzE+zWAAn/rGr2W4PBHt5h/OJzXjiY+tvMXVhYI4+zE9CWaxCOIKQVGHe
 G2xZ0bLI0d0SVZ8poNKSuDa1tHc24Hf6RBJV1CR0jRKdkSkB2zbYitIWQWTcAU2SacxRtA6HoS6
 lwQtShLl/vq69t92bGsGBtXD9+i+VqD9eKh7Es00HwOPO4qxZ+eLCBGqwcIVKJm6JWnYp7pU8fv
 PgLx+m6qKdVh1txA95MtH8Q93McLmej8bj2yU/EA29AF5oVfmoznUiyqqeshDeknCBwNB4Y+oj+
 IzWDhoZesvXXLkdFqsRsJNL1gPWSQIONkzi9fq5Z9AxB4uETcMxWOescLsc+RxG+4/JB+2X5lqD
 zNBq1rc9/gzuThp75Ew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: bc7b4b4ab2f0 ("arm64: dts: qcom: kaanapali: Add ADSP and CDSP for Kaanapali SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
