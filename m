Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651039;
	b=3ZdRYrVWi3wbyMqYQqvVU7WlOYLw5BSkDocuaTbOi1os+KTLybnqj4yr0c5yy5Ms8RsX
	 xMLi7ZVsA14peDGYfv2smDgE64afQftNgJakExKA23eAwiW3lvDmoVgBo90eZmlWfprmQ
	 mU7txMJAbX1Jpij7ucgSqFnTjUr/ZG30uxBgXUVgnn1JBSuDQJEDx1GQYWD/YJNmcPsI4
	 r1rGpTRWSRRaHyk7/B8HOqxn/2ZAI885wN7xk+BnCiVxq7ePKCZdoFIZmxIvCatDfjQUl
	 oO52j4wtkquBXbhjwsV1rd4Lm/e0o2CNamzb2LWnsn3ODcPST68ignZ9SMxxU+k4EjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651039;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/8PAAYrnov48SG7ihK+5i3bxmCHQjTvRb+Lz7qoAUy8=;
	b=xPHyM6S+EzKeQ3lBLShYHU1m+KW6OcTZSzP8ikSpe1R3klzLI/CDxwF7v+G+sh50asHN
	 npwbyJjbGQjHnXqNwIwYBcbwkY5Ar4OQCQVnOfqtAXHUsXRIq+F0bwz+ZZvNV4yMorkF9
	 XsoPRwwgS0KxaIVs2HHnYUfs2XBoJByYJwr0FUY3HlITF7M9GTKqju5cR6rmonIDt8Eu4
	 GPVdTQMBE+n6kI7jiyP/q64ftk9ByvUvwcYQ8rxHXMWT5S+zxfnzwDH7HuEEu5FO6AQvV
	 fOa99Hw31IOD8BXO27QBCpiB9NWTisglyqn7zBQ2InkqQcBmnilWk0bNZV98isNc3mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="U/CeXGLd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SpfcLyCe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6855D606A688
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6855D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U/CeXGLd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SpfcLyCe
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Arhfe3839619
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 13:43:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/8PAAYrnov48SG7ihK+5i3bxmCHQjTvRb+Lz7qoAUy8=; b=U/CeXGLdUslXW2ct
	UEGFPR17xK7po94jcPwx0k4gd61r87SlsWhyTuHB/f2/xyP5dN8+mpAa3XOlFdXR
	2her/aE7bq2aBZpUEDWrxAZHNwJB4EJjPJr/icuy51nTvAIvOA/oYT3a9vW6NsSj
	UC3tPlhhxalcmeN2+sHDqboYs4XNFjG3E7XQPacTkM2QMQrtmbnFZEsrYk983Zs1
	zHGMBgHDbXxjx3MnNTzersZ2N8tIYVTlxJ5zcmwYHqpxVjvu5qw5EQAbXtM4b2pR
	nY0UdQ9rZ7gbjDjHE4dRggg2/mXV/rhNk/MQE3xKwLuBtVmBWrySFHyGqOpkxtWQ
	ndF+wg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew8k4r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:43:58 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc4149b885so2551023137.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796651038; x=1797255838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/8PAAYrnov48SG7ihK+5i3bxmCHQjTvRb+Lz7qoAUy8=;
        b=SpfcLyCeh/xvUREmvGhQ6xnk32rFiJnyv9rZPXcDJPK+Luuw/n1CkEUfe/2me5Tsua
         T//pJE0OsILAHz/dIoT37tmjWollxGPqfcR4WNUjAOFyzNnvzdfiB6JvHqUm2cipkY6i
         xqvXskF/NPGfoVswbTiZNDT3Iz3zHKx0CnpbxlucqK+rfJXY/wY3cVA1BgKDD4YSY9+4
         XVZPBNYBQiXR1nq9gugPQnAH1e98qmh/vg+pLf8HSkbenHFysZW0l8d7eFb4q9o6Q4fj
         iYE97+ujlVxNck/kepHH1eU/pFfg86YY9EXVy0FCpKU5SFMxmja2AawHK6K+fwiwCTyC
         QmwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651038; x=1797255838;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/8PAAYrnov48SG7ihK+5i3bxmCHQjTvRb+Lz7qoAUy8=;
        b=Cj+uh3coFG9a6rAhHOd96OFFM5EnCaZ3CcpYe30LHUuD2rSuceQyS77vF8LOGfF+nw
         F8z1IXneq/EAeSpohdJdkV25QI90xFklImbBMnKVUdv1eRcHYUrKlG/4znohl22FSt33
         /r7Vdzdg+IpI28g+FKtvBW4S3D66c77dPCdWIFE5OJPun4CKBtR/sbP9tpTEH7C5i5xU
         8L23oxvtFy+ygqdQ5N1g1+wUh3H4cfOEeNVZo7O9WGL2wZ9uR2z4b/RNDlHBqaZfuuI8
         HscB19mhsypporfCVSj3YICdUsFs6UPSLWUtIFXGLS2LgHIH30o6yT+ezIf1h7iVOT9Y
         ct0w==
X-Forwarded-Encrypted: i=1; AL+hErEzySMbnYzLrSWoN0GkClVMNdn22KUZolvr0kyIj16daAceQSxR5i1QEA5mz1rsUrw9oMKcO3XMTKfrRCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvkZVh/pXbFE1NYKRlC4gFZjkegtocJetHxGNvlzJ9DF6ah2yJ
	zrOtp5SCg8LRId/YWxZxPkN/6SOsg9WT9VbIdEGgD+uKrMK4jFLR4dS6nmr6AGQYaDEvE32PyA4
	Jy+8pLxDhJ5kkWX4jD8AfMKJ1d41r/d1cZBDSkuafiL/6H5rrvR5GGg1gczhKAtGeREc=
X-Gm-Gg: AZFdTZcFU8Y7GmI0mjik+Xw/TE87x5gdM/cIHjURErow8FYw6RxhagEbA0V1vX/aiTZ
	m3poGQz/Lz0Tc7vJtRtJWoAwIdpVjp+y5ZQftmE23jP21veEB/1TQT4S/Lg9JxNSCXYPIlEVdu+
	e8RhgiLIjxgFkX+KswrWU6bLr5xEjRAZ7AR94O9D70DO7hl8oGAcR7A9NusN5j/eB1/lGK4gt93
	/dy80M43bQdcdMmV2o+D/cEOk3tCYC9ES/mI+CXC+ScQLh4rgvBJU3YqUOI7bjfQtO2VY37R3UU
	ZK+q5f8hjWNqiOVaOZBK7VGK+Egx4H3V25RsgirzKnmP7vmKWlwv7beAw36STB4zzgJaQMCjiJm
	t7L30ryOqWagrvtFC2AkQxqE0XZAweWoUKQxc4aXnvnf4FJcLlDxFGcNkqkfyw80FkRBolnvRTi
	Vp+o48IJU8qSbALRdN2ED59f/EfS5YQLrAXYHyAIQ+LSj2hEzjspL9+GYLMdyqeA==
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a95 with SMTP id ada2fe7eead31-7daec74ca6emr8828731137.13.1796651037598;
        Mon, 07 Dec 2026 05:43:57 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a95 with SMTP id ada2fe7eead31-7daec74ca6emr8828703137.13.1796651037122;
        Mon, 07 Dec 2026 05:43:57 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426821asm24509880f8f.45.2026.12.07.05.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:43:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Zhendong Liu <yzddmr6@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Melody Olvera <melody.olvera@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pinctrl: qcom: sm8750: add the I2C strong pull-up bit
Date: Mon,  7 Dec 2026 14:43:54 +0100
Message-ID: <179665103192.68059.15452818632117681422.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com>
References: <20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfX7huSUlUD1RcA
 nI22wEF14ZfLQC7gUhX02xMQzR1QTBrzoLGWptUfloqRedNeLycmUqganSUaAyy6AY1YEfZq2Cn
 MA2zadHF5MfX5PWR0qy/0VNWt3tZumHXyffnl1+DG17x8YuATPq5qwwtHvQSGBjSgYwwhEKlEZL
 AdSWQpIL0UrIUGTV9NWJT5MmqHLacPdanRXs6uAEKsMSsmyaCWOp20FXw69g9jUnll5PUL5R6Lm
 GZQQzP5Y4JpHM2+L60mv0EGX2X7MM9adMdcKN0u6InVnxangb7Z4VBnuotgcWe6mwk/+khxkwZI
 HiER7sh1Yov152lUvkWGkD16CGLoWLr2Xc9IhD0Qerus23lihqmBNoiwu4dDQjWhyoyoZeksXDQ
 q++tvm9WkqD6RFT4OQ/v0mhGgZz5jc9aUigW0a09yQZX4cEY45n3p1ymg26ipKZEkX0tC1jg6Sm
 pqIHcPAfLdSZp6zn5XQ==
X-Proofpoint-ORIG-GUID: _PB6SKalCZZKF9xO-LL5ZQUuhAvvOYgK
X-Proofpoint-GUID: _PB6SKalCZZKF9xO-LL5ZQUuhAvvOYgK
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16b81e cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=tqHlmtHY2VAmLO1RjfMA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfX63wm3QKC4YVB
 fzj/IKvTGekZ9jGa2lxQMO/FCvoTQh2pJlHQXmaF6b3mYEQm7H0RRvQBBIZ8k11DTeoBmFTyrCr
 cTiapUI7XFCDdoqwkHCXW/h3Ya/3b5Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070044


On Sat, 05 Dec 2026 18:56:16 +0800, Zhendong Liu wrote:
> The SM8750 TLMM has the I2C strong pull-up control in bit 13 of the pin
> config register, like SM8550, SM8650, X1E80100, Milos and Kaanapali,
> but the driver does not describe it, so "bias-pull-up = <2200>" silently
> falls back to the normal pull-up. sm8750-mtp.dts already asks for it on
> the QUP1 SE3 pins (gpio44/45).
> 
> The downstream SM8750 kernel writes the same bit for its "qcom,i2c_pull"
> pin property, and sets it on the SDA/SCL pins of the I2C-capable serial
> engines, gpio44/45 included.
> 
> [...]

Applied, thanks!

[1/1] pinctrl: qcom: sm8750: add the I2C strong pull-up bit
      https://git.kernel.org/brgl/c/88518457ca9a2d306ecc71135b1789833b02e0aa

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
