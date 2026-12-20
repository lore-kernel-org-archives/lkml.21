Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782858;
	b=URh6PW/NdTiUyLW/y6/PUYdkUZ84w5zLneQh0I/aDbiY1/Npng1fVGtSomj8dQAKmS/W
	 2hy0ar66d6k+0xyi1L5IEizw1d1aFpCF0A9ik0IcKj3k9Yzh/AgaL0yGbsw4IWli2I5oz
	 BqZUcIbweC/2bo2ArQZYwSpNRlE71EhU1jWr3eJWq9EwB8toz9yztHymdtKogxJ4ybw8G
	 XSuLGQTPyItgB9nbZ9k2Wq5GJWOeVNcnrzNXKZDsizngEr6Ne8/+k//5Vr4W/9jXdZ9rx
	 IruHWSkpGJ6RXrYzuhXC5EMOcKPAs7YP8S/hRkp2WB9nWXQQSt+Yrl7JMxFZDtOGi/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YvfXX5XG6VG3rYy20QH2TumAZvqKQFyrjU4wut7mvvY=;
	b=RI/He9fz4rQwkQJWcZlggR50HcQtvhaaOGx/QkH3VIKgSAx/K4APK/AGM1dyTB9B2g1x
	 Ij4CaN027XFPP7Tr7WJCdo+LpZW9x8JzDg1YJlOPcwMWfPmXLY65mO09NlFC2H58bXj5P
	 /i5Zm5Mjg8WpZc+UpEZGTPvqWkKjNhjvMQUeuFn8v5Uy/yIOMXIkev8SFSLN9DgqQNg1p
	 n871z3HGjHFXSiDE5su6licj8oAcVG2dq5DSaAY3a2hslB372qHL/GVLsP/b21ceULNJw
	 5I6rNcV36Io+N5dGTT4WGOesu5B4Cf7aeJ5fPD5yrx283Seb7aJAdxX+HRxRVg7wuIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQHExIke;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B65606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B65606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQHExIke
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so4891505e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782857; x=1798387657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YvfXX5XG6VG3rYy20QH2TumAZvqKQFyrjU4wut7mvvY=;
        b=sQHExIkefIr/8AONFcSNLjAIyBsREO1ax+V2VAbBFA0L5HAtHJqTHppEsJyTw3XQYk
         0l33EhI2CeH83lOnljOrqhMkOvgm2dZAnAJcVL+5HCA+9NJ9kfgxqvjx1dHvGDd4vsWd
         ANMjQekHY0pKLPI/1MgA7dMygKy3xdKP3xaDJbD5pBbv5GDSXBmJL6l0NyupklnHphLl
         twxPL1mXCWMimokUb1+XVHN/wAFbsC4Vr8ixAt5T3QQQiRFOUGMrsO94dK9J8B5OM0b9
         XSc6N/1eIZx5dRM/ui96L73NqxMx+wOybs3lKe/K8XwDD8Vc0bgAtPZe4VpTb8PG7S/A
         U+uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782857; x=1798387657;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YvfXX5XG6VG3rYy20QH2TumAZvqKQFyrjU4wut7mvvY=;
        b=dj0q+R1iK8ugxJSvEM1KmzP4fpNTBsJJD1KITX9wSHiY2DSYw+D3bdUpKymnW4L1y7
         CmBxuVmhK7VFG0XO5GXrHrEIXyZije+UWB9qsasdovsoG64j7raP8jGjthb0f85syajM
         qGQRMiBu7Hf2dZV7Sf3aqSANVzm3/7hM6f5bAGcA/j2LIMyGCuARiL3KoSRYK/VhWTKO
         Pzt7Yzz6jLb2UbGVwyO86vc0mANf63bf4w1u8WnAAqfPimlASU5gDkA1xcs5vCR0PziO
         hKlFK2kYXs6PB7hnPOVNKFmwXcsNDV+lY5xkPOvEZqilBkrQclDsVNLmIAPexhiemwP2
         aMQQ==
X-Forwarded-Encrypted: i=1; AL+hErGIcgd554YWYwBmny1Irc/BhIbKW9g5oZKj9QdRoi53t4fwY67GSwW204a8pgFF6J0XnaQUPjMAi+mZXEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwOkJWOSFhHEVe8xUwnVdfV0oLdrNMTwu7iCeBl1t715w5D6NY
	H0Td7VvsESayHHm0AIlhRTtfhxkXCWVCWwbFJok7VXX17LtdqsmB0eCQ
X-Gm-Gg: AZFdTZdcpjC00mvuQ6W/0Br2yvrkh2pyvpefZtjMjP4yQe/9q+RixQpq75wvl9Oo/BW
	7sOoJzHGBn61Zf8kHLRjXJZxRhGPfRToWHyZr29vpIUWCjM/1Q3WWAz4RWu84SCE41V5q2DCdJ9
	B/T+aw+hhM6IXs+TV8kD1wtmzu1dCM5DRu0MwiUA5Ed2PrlFyoRBNV395srchXQuDmFxs9PadQv
	cbhsRqaAKShhaw84UhgcCdvtQx/IFBKBaLdA/Ob8l4q4jrlVKHaZihMVWiVoFnlt7wupr0Cj/pw
	/XAZZa2BWrVvd+yzrq7efqrnf+xU3q+cosccGjqvX8JqpU23U5XcuOXCQnWBI9vyzAsns2yBJ77
	UnWqdHh06k/4yttVDrcB8yi0jrhGQ7kjI6wJWPzD89j/1jwDCiYXBmC/trf1CWIGvCengkhzpEo
	Nl0wwkqNye/6EQdG8eTEJOToVTDPyseSOdaclk/4dyQbQfuYFtxdXsA7M0c+14fsiof4Je3y9Ts
	pRg6b8SG3ptBTomAdvioYZhciwUTzYkYKYiS04Mq6rXbscB6tiQqct5CwwXQ/TBIZ5YoxJgAWgH
	MnGO0WvReldite4nrLY2YZYZk6rDY908nmJGwnWbQSj8uPIVDpCIPi2KoJxG5jfYGCqjC/ve0jN
	jFv7745CHLu+PaN6RzvrADAPS62Sd9+E+aN0=
X-Received: by 2002:a05:600c:4e92:b0:4bd:9efd:c3a4 with SMTP id 5b1f17b1804b1-4bdb247b66dmr78282285e9.0.1797782856506;
        Sun, 20 Dec 2026 08:07:36 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12590361f8f.15.2026.12.20.08.07.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:07:35 -0800 (PST)
Message-ID: <4b0ebbbd-7417-41f7-bc83-cdfd227b5da2@gmail.com>
Date: Sun, 20 Dec 2026 18:07:33 +0200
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
Subject: Re: [PATCH v4 0/2] pinctrl: qcom: Add Camano TLMM support
To: Aditya Choudhury <mail@inferno0230.in>,
 Konrad Dybcio <konradybcio@kernel.org>, Bartosz Golaszewski
 <brgl@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): camano-tlmm probes and the
phone boots to userspace from UFS with it. I did not exercise individual
pin functions.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
