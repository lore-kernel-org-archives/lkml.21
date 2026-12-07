Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610629;
	b=cpBhFEAQ9CwxsNQoeFnMXnMYHNSwr30wnWBr/qLxD8vqFBqf2yOKdH3ObER+RLXbm4Us
	 34ctIPYt3ZFsU3bOg9OfJ7rd2MqhSW+APj7lmVzTw0fmvYSyOWy/1wtfhSJ6ABgEox79i
	 1rs+MSgAB5lO44KxLJhh5Aj68WJkeqSU9ND1P31P/CMBjE3zjFGwUZOOrgeXuPFfMJskL
	 km50G5rkomwHOC5EwyHPb9frMsmOzRC0Dva2EPXaM06i6WmTDhrIV86FRhU7gBX2J2bpO
	 SvM75GnvopdDWcHECgKSBSyNzCsb21MgaEvMLIUxpQXxnqu5L6piVmZoyKO2u+Kie8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+kDD/eJIBgJNJeZSuuswv98vqISq1XdsvCxiolVexbY=;
	b=dccEyVoV9uQs3N0c+vZoqJueWhRvOYm10ExOUx9L5R/AAXyDMeVcrxTqL5PFNyMdp+aW
	 /ljdmlcHvFd5/Fu+cwVUEBQ+xr6nD3mvyRZhASynFzFyECaw2C8NWA9jetGgS9Xk68aKV
	 PS0EEmC+aBHqsNSY4SNIw1OYgEeMcjG4bYk29qnT+h05qefLIhxhEl9Pcufv+ay+2EV5o
	 2wuiB1i66jn7y6LDSwY4OA+9/A1tXinqHOh8A3LvsTmo9xtpfbCp94wo5zUshyL04RZvW
	 O8rUP+VplQIBTmEwCq+TQr3vj0SUFTlLu6o05cVIfLgTP30CjMvMfGElzlDoSIjnTKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUJWvqoS;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B284606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B284606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUJWvqoS
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1496880a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610629; x=1797215429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+kDD/eJIBgJNJeZSuuswv98vqISq1XdsvCxiolVexbY=;
        b=QUJWvqoSZZ/J3/V54qBtZ4BKvwOPEeKRSf/RNYAEbV65t6sA53DAUYEaUMZWcD3B4G
         jn6h4eDTC8IpPA6JpWSYbpnvbRIKoH7rfKBbQcDpNbXPpMtuqZl0FxLjVVOwB8RajfT4
         8wlixryiBEridVCaGNPf5SWP9Sv3jnDgrPbV88BOYZNN3nXH/zClp4NIfKfB/ON8HI6h
         N2jSSPFTzP7uyZEA2QK9xmy4RAXMzSVy5sd/6ku79jiCjHdzT1+Jt0INWbvOvPHOqqWX
         JRwghJ8kXOSaq4wcP2L/pWSbLAEC86SwIW7VszbmqKVVTXCiNpoDTVuOIinEQFA3Arn5
         TlOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610629; x=1797215429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+kDD/eJIBgJNJeZSuuswv98vqISq1XdsvCxiolVexbY=;
        b=BdkYOABROuWRuBVHeNeVQJjLH1x4fJclAYDlKOfGfAKJc2oR/76Nsi4Tp/DC2bFyKi
         S6B1kGY0+159SKk1y69dmp36iAlOPxxSGDhX+Q6rjaYFaJF4qheadpC2yWAi19A66jAn
         7RFGSDm/tjRweywniXWQpfSnM/sSkWH9tDKHPYnxPRHUB3SQMZSMEpP8ppERMo6H3dzS
         3UM+bZPrBpGet64wstV7IWKzDutuudqWwix2Xgy9VGbcCLdSVnTqSi9brAhNSbwNlrT8
         fA8zs+h+qPN5pvHMRugBaMrOwxx2ZoowK9d/TQ7JEuY2hG74OIZXfBLu7fmJTR/6eDLy
         ZkaQ==
X-Forwarded-Encrypted: i=1; AL+hErGwA3efmSXZCnIeuDMkebWw7S9mt45Vrka/jS4nf1kqjYmpZDszw6cThEcZo2CQMM7b50amfWrJjxAJEuw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d6HifF/ShGUDJpaPxZpjCy1DIlmVJhlKMDmQFLKz1lu/y8YLF
	HNEhaADvS/NNM7a3GC0PB7N7rD46D4GZYvlHKXMzN/zBGsrYgECKmACF
X-Gm-Gg: AZFdTZffCZEk6dpm1Vwu8XKpnGvCZkIdLCY59L1OoYeOy589M/MefDXv1uvcLMu5Ds8
	st6yfn1NfHuAUQAH8fnIncsvHhnJkyfbeFG4CxPOzt9awgrRH1PPamx9KtdrcNW3NNeIeBo6Zll
	PLDkto0x7XojP/HfgR647gAZp7X3mA4CDEWf1FDS/YtjRulDpu15gLXsI7Li5IMvxAYBUPzx73H
	be9dwRHkHiMnTO12xO7q4j0WTO40+RxoV1k5TVA4hdndlzw0uMlFjCf7w4pZyvCLQCgfqVzcn9S
	f4kcmXu+Wo9NE6+FTNHGdhLxc3L/o8PpPsbFBVrwBvzgXHE3hN8VuPJogTkD0kVGjPfRhGn4s9Q
	/u+yRTAGe8ZahWzp27VFgWn+noZexamjrb2WrjYkAGbvxpVA2qfB6U9gAhrPf79YnBm1pmazk0N
	s7FNDcgqoKqY9GDM3UvJwtLo7dhzDUbBTd8lyeekUnXlaCkK0NiKrkA63HWA2T82nN2Tk86E6g3
	Cs3cLzRb4rUwdWMH5PtJih7TInOTxuADieumBOxPsavsNtnBW/En3h4wT47uIE5gCUpWaCQTKw1
	QT0lYYRqDl4wOHR9PAObSnw=
X-Received: by 2002:a05:6a20:e607:b0:3f8:f792:2373 with SMTP id adf61e73a8af0-41561e2efa0mr9195876637.48.1796610628675;
        Sun, 06 Dec 2026 18:30:28 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce156d381basm180279a12.11.2026.12.06.18.30.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:30:28 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: soc@kernel.org,
	Olof Johansson <olof@lixom.net>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Mon,  7 Dec 2026 10:30:19 +0800
Message-ID: <20261207023019.29732-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com> <20261204155938.29156-1-idleassetsd@gmail.com> <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com>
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

Hi Arnd,

On Fri, Dec 4, 2026, at 11:46, Arnd Bergmann wrote:
> Yes, that is probably a good idea. I see that they have been contributing
> to the kernel in various places, but those patches seem to be mainly
> for the server chips and I don't know what their plans are for embedded.

Just a quick update on coordinating with Phytium: over the weekend I met
a low-level CPU engineer from Phytium (Ms. Zhang) who came to give a
technical talk at the embedded development competition.

She confirmed that Phytium's embedded kernel tree is currently still on
Linux 6.6, and welcomed the effort to upstream PE2204 support to mainline.
She also mentioned that she plans to speak with her manager on Monday
about coordinating and bringing this work to Phytium's open-source
platform as well.

If I get in touch with the relevant Phytium kernel maintainers, I will CC
them on future series.

Best regards,
Harry Bit
