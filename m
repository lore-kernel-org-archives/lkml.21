Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630547;
	b=IZtXtYiCc8m4Mok3ZAiwIY+h2tgapI/k6Ah5gGUZ5VlIyGP7s9GOMFKXTfFQ0fuPwZbV
	 vCii0UaUUOFYn1eNspUAfdyloaytYVtBS5pHm7XQwXplMYsf9dc/cQMTsdq5oKpRxshtY
	 QLY02YvzmSS52H8bZKrxi75eb+tgXUjI4f55wNxb/PXVGWRaXAl4AsUDwEBTFezP+QD8m
	 E10Zfa6u6iIzaZg+21oDG90+NO97tB8hEwsupCpwcjCm4vIhuaSD0XEpvCPavGiX3TkNH
	 dPuzyc78atV0tmVPM3YtwMo/xVDL83HUkNWCoCPCmFJ3rqu/qAbajsb5fdNX1i3aZxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KYV9xXWG61Co6pS6erfy2rfmDAtqmlqYfc0CvW/ezSA=;
	b=nlO2fDAjbgnYK3qB6YpwmSLu4j2ASr2SQcSvHl7qTsS0M6vGPtYD0Aazc0MhyV1FliuB
	 ZypnsjP4/wSr9xfFMK+nBG1+acGN/HJv4k13PeShpOmXOYfDYsCg/fAFSqk0qcnVMCqyf
	 MBamSCCoMQi1FmJO2Tu0TG3w+23myLc/t417LavNG1RN1C3dSUYNyOfp4PbSXvgLyvNVk
	 qxpJpWYNysxqOSFJlZVfQpAV+LnFpBvE62TlPnisWhXzYmnjCfb/n0UniwmUd0EpxeMwP
	 5odoJGQxxOL5FHvdb1Z8O53s20kl4thIb4ZmOUbhs2BwDS1qOFbRUXOYUKYsi4n+U8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZp+sEBV;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2562606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2562606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZp+sEBV
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0464dd6b6so18330115ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630546; x=1797235346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYV9xXWG61Co6pS6erfy2rfmDAtqmlqYfc0CvW/ezSA=;
        b=YZp+sEBVx6tz2VxNYtGZY/MeAQQhrLMxS6pUKeg0XSIxzrTy4WfjjLEDXnOQwjWk4e
         VnB6YzZ/gSwbDbuuWwsQZuHMIjwNdNZ8VdSLnDK54UxU50wXPDobBFP7sEqrXx5BnWZa
         ffgi4qAYVW4x+z0A5A4Q4HWVvuf6vzHgsGOgksYHoGx6MzAw3PhGjGmcJIrKaVWFC20I
         jtSXftj684bro1WgXnJiBC7I0yb1MKBflx+X/M6eUN8UbqQymH1coFdxuT379v5nRi6e
         VcDRdR3WDdnRURgMYzVP5sPkWzY+MIqKfsQtYLKsdfYTc6KD6uisBtWXrUuBJJ8NS+3v
         tCFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630546; x=1797235346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KYV9xXWG61Co6pS6erfy2rfmDAtqmlqYfc0CvW/ezSA=;
        b=PkVCZK0/nizJ/PusTpzqfXg+sz82Tkjl5vIhZgGPnJoSfbQR5id67AxG/YdmJS52QM
         w3wQhSjeg7EJSJZv8pbvLxZWpHhHXTGIudakogAxTT9hyK1uxUWTUyB+wboUUV78X+gF
         jV3ClxSNVEBkHbkLhDSW6chRhXI5mG7rh5FXhVj6mSAIX/wplRRYxj6OoKYVv8wOznX8
         2isw64s6Zl4zSLdeEry4cdXU6q2LIYYy6PdCnP9JKBEFN/3+aEi3m/yLTeMe29lcJ8nw
         S/VU86HCgtPybERR/yM72JKEZj3ZNefzlMVaoHMnqf2pdICB4Nv7YpdbPCBhTBsBEtAB
         iKiA==
X-Forwarded-Encrypted: i=1; AL+hErElqihTZResXYIlrB0z7z/KyDCc4UBucbLOUvHhLiVg8x9SmA+GF4G9gL0/M+g9tmADRejg3obwsMapzzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKaGRmD9lU1qGodgp6WTl56qeeU7+q1glj4W9b0a33alx0cKMW
	WZ+vKMkGIkKhs7Sn0CqrjChFMSBGLo4mt0tHsEBvOft0ZnfBYcQWz+do
X-Gm-Gg: AZFdTZc9o3YVshuS9r7Nitng3xfvkC7KNS9RlZ+NGM4a1EUT95WDfz2yyoZWcAJPSKc
	9vMPCAEfilKgfLorKjD82ON0qf6eYlkDCE4jWWDhToAsNp0X2txM7ru/JRt1kwCPL7iavrycfLJ
	M1JcSUlKBgG2y+t/CPuyl+R97mDzaKR3XjY21+LQ93xFCczepzrT+NiH4xyfBQJwgfTui2B6bhG
	bp71XZl46ccPcGomXfSHQfiX9Tg4fDP2aunArfO9rGFQ0BMCg+pNAZ+S+yTafudCRhf7a7t/zfJ
	y+9qSBQr2cGS5DNEQZ1NpLWhNckDX5imrV7rSjq9dsQ4Qrm+GlzZbxoCDb5oFwcO5QZwzc8ioNI
	/Ukn3es5I4FkkHqUvE6lm5+4NEybhPMdD7fmSzKyYiDdUpCpf+kchCUgSjCKW1G3Aj9e5xW+w+2
	JWfwhmgWn1lekriqdgFdKe0n9ckzkBrgJKdSVVU8jNjQpZ7BR1/FgM0xRe+VDmAFNEIN1bJeH2D
	sRLo+Kq3LS2J4YL8c/XDbYqDD3BtBRjY5r7dNg8d1h20T59bMbjkJpqfgX9u1DIwYgmNJaCfImA
	+WHAM5p52eTnw9wfhYytOv+gTJGbeUqpR0Z//oNfyPqX
X-Received: by 2002:a17:903:37ce:b0:2ed:38c0:332d with SMTP id d9443c01a7336-2f1ba159d31mr89220885ad.23.1796630546100;
        Mon, 07 Dec 2026 00:02:26 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e065sm44858105ad.7.2026.12.07.00.02.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 00:02:25 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Harry Bit <idleassetsd@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Daniel Drake <drake@endlessm.com>,
	Katsuhiro Suzuki <katsuhiro@katsuster.net>,
	Matteo Martelli <matteomartelli3@gmail.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	devicetree@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: dt-bindings: everest,es8316: add everest,es8336 compatible
Date: Mon,  7 Dec 2026 16:01:50 +0800
Message-ID: <20261207080218.22705-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128034219.746038-1-idleassetsd@gmail.com>
References: <20261128034219.746038-1-idleassetsd@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi all,

Friendly ping on this binding patch.

Best regards,
Harry Bit
