Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829013;
	b=0+pLwXm1SwAHFJaAiKo/bYvdlEvmawuLVA+wsciU1jDa1VI5nfqA1VJXBtye9awKzjbL
	 w0UXy3jIEtO73DzL3TD6B4mffzsa0AhE5+KfvoAxvJDAzPSMkrmgWaVCKx8/Qabg1yI9D
	 IkMlVU7/cg+RML3FyNCcJzEIrk8rVz/Gr9+ryxDOePHfulhbFpmjnd1ibghEuv8kHHH1V
	 0tWIg5N6PLmd2u2cCajaqmuyBB7ZCJCB81zjBvevhIX3RMCG/6hCOV33tCoINLL6x2tdp
	 eCE9q5U/vcgfC8ZFlVjHGfKZxKWBDZ4rnAZ7NAeL+Pl4qJfQh5NRZsWAOk3OJjcqxOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HmtuPQ0Pb+dcmA4AJBdwFkIZ0Xp1NzvxMK98GQyzecg=;
	b=su4R736QAfTlUhvJWc37dCby/hea97jNwQh5+DMjGoEi3aQ/l0od6XlqKrFm2+FfOO16
	 XotERaCozfavMjNeBQocpmbjVw0TLG5kPp9lvZqwBXupGvCWc+y9LUTlJZRz2ZWHkVeH/
	 QIsZJr78H0DPUC1Psw1ZzpvGE+KWXG/3j9mMWpE7ijcO1Pl0A1CXzXHyMAHG5mgeX5fZ/
	 wxoWJufkTnzYRTLZABc1SjBylhyHgD+Uy+Z5X9HPO/LYtVE3We3zJ+kjEDXhjcxwQml57
	 gMV2hfYQ8qLdDsEpSnUiklpnWVutQFjeJVRMXBSYeGOib6ZfulWPexXc0nCGe1zlU9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yo+Zl1vD;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E68D606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E68D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yo+Zl1vD
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ffcf160dso783893c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796829012; x=1797433812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmtuPQ0Pb+dcmA4AJBdwFkIZ0Xp1NzvxMK98GQyzecg=;
        b=yo+Zl1vDaTk/JEEYwBzXCvrC9DZ8+2LQgMjGT+dhD72w3Apt3DiTSgRF02K2MPTbRn
         9zNQ2+wwkUO61jrMM6KssIsyCOSl9DCosFkZjtnAMqGcyLCJE4YtJ8EyMnJH/Gi9gyTq
         FwMbEQA7Pco/XZjnGFFRFRTtG8fERvi/C2hHddQ6vODvBmSZYuTNQDw1QCAhqsCWiCWT
         tR00V/ygyFwZIedz2+Bl0A7Cf6jDz4meeh8XGBaDaspGjMuj5I1Igbu8KXr0zUYIFzUk
         j8f3GGcFBjVwY4FeQyJzPs720cxQGg0UAI8zo3QrmD7SF2BE6J4V4LXcn170PF/kXcU0
         p2SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829012; x=1797433812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HmtuPQ0Pb+dcmA4AJBdwFkIZ0Xp1NzvxMK98GQyzecg=;
        b=Wq7WUCYuwVS/fdoej7L1C/oGWWRPz6+gljTiA/ZVfmYx8DCHmHL7rjgX6DhJzW3QgJ
         8kqxp1DZk1IheIewYllsVYvfeESRKkKlPwhDwViLZbCf+ku+0lkrsyRPfrZxwcMVTwM6
         7eYiTJx2IwKyuAynzioc2ffclq7hk0fjykQvChz+jKEbwKbFfENfruz7Ju4WZ6Vuq5Ve
         YkHLc2SeFTQPYNKI5N5YR7nRZD3pyc67OOkvB5mCvIrHKMGPaUU1AWkD7AT6VwqIadmZ
         LkqUTOphxolZE7AXdk5XCKeRJGk1MkZj21pnKYQCZj2s+dX8hDqqP38oQfEAhVJe+/FD
         gbCg==
X-Forwarded-Encrypted: i=1; AL+hErE+aXWWgno5oqgKNItxUhsD7ZbVNkRtscYOYN38M7Srox4toDioX1x0HBI6rQE1rCmafdo0TZroFuBUiKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHk6BLUk5vjSZLk+Yy3GDMI3MPHf4QnzGFV5ZBgih2Z+KlIf7Z
	c6EQX5tbqHIwjm/m52v66bOT4o0wM0xfQ82WGl7Szh7Z9cYP9i6Tbhv2
X-Gm-Gg: AZFdTZdnb++1umZHaTYRSH6W/hJwoB4VmNrDrMrQG3gAy8J+qlhqHMgcPmlp/ODE1r+
	WLc4QfHdT4N2mwOGcP2e6KVmO8QssB+1kIvn7ZyjhSQrO4bIe9/vWAU8Dhz3dBaKk/X5LlhjOnK
	0pFGl5YIqlcwycjDhhVqsfjpZFCCwwfyZJBHO5XvElZagzMOO3vzlHCnxB5uZCYhPm2rVuqHCmH
	Oj7qAuGVRRfMR3doeeCbJs1wgy+1SYLR48pdtsRCLt9kOT2zWw0s2zLBgi35M6i2J2SqefrE9ZN
	ra9miHMgRDnKyrEZLiym//4UL56otB4UUXIOJQwDcNYk53n05OZDBhm9DTY8428vbcKSvkcqizN
	W/BVkJct+Y2p/dIzgyqI7KoO5Y9JL91YE7sSqvj+jg1wyuN4cDQ4USEUvRMUBCyrOcBTfXlVpeb
	blFEAU1QIrppMUwXA1pJU8hVcV2q+t4mA7k25t/F/fRrwQ4RXL2WiuzIaOz+Oazn62Z7hBJOPYZ
	Dg4ktem5tWP2rGOkw5a4UmsQzfDkIGwBYm3e7ZCtcyOi0uS98BWltnZ6kcLqcf3tAkP5lPZwYzV
	Jt+l6fi2XgamifEpDkLy66xUHqy0
X-Received: by 2002:a05:693c:88d5:20b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-389bc3deab7mr2775375eec.34.1796829011846;
        Wed, 09 Dec 2026 07:10:11 -0800 (PST)
Received: from operator.. ([36.255.89.1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm10318161eec.13.2026.12.09.07.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:10:11 -0800 (PST)
From: Ashutosh Yadav <yadavxashutosh@gmail.com>
To: nikhilgtr@gmail.com
Cc: andy@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dlechner@baylibre.com,
	jic23@kernel.org,
	krzk+dt@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	nuno.sa@analog.com,
	robh@kernel.org,
	u.kleine-koenig@baylibre.com
Subject: Re: [PATCH v4 0/2] iio: magnetometer: add support for Melexis MLX90393
Date: Wed,  9 Dec 2026 20:39:58 +0530
Message-ID: <20261209150958.21237-1-yadavxashutosh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260627095519.8377-1-nikhilgtr@gmail.com>
References: <20260627095519.8377-1-nikhilgtr@gmail.com>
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

Hi Nikhil,

I am interested in working on support for the MLX90393. Could you please
share the current status of this series? Is a newer revision planned, or
has it already been queued for merging?

If you are no longer working on it, I would be happy to continue the
series and address the remaining review comments. After the core and I2C
support are settled, I am also interested in adding SPI support as a
separate follow-up series.

Thanks,
Ashutosh Yadav
