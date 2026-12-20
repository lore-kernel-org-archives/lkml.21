Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730226;
	b=AK9Qa6L6MJ8l+1n8wa+4uhqMdZwz4MYK+Qb45XL+B05bD8OXodOjAFZ9jLocxLOmqfC/
	 1AS2Mxr69/b+WnPVNqx5HQn9eWoT1LEQ7XbJbbaah7Y2Ke4OihyDQOxUheiQUEsLH69Wo
	 4sjLVwxxVcYqHjdkyMRf5qsGlYCPe8zeqS+CnbdfzZQVCa5hm+zYJGyFg/Jp88wr3KZe3
	 4bQXZf9zD3i7kmiGOaFhBBSpxOU6Chc64OQKHgbCKs9AVSWr8lZf3K/CLg1sm4tPUn78d
	 B+dwl8MaTGAYVR3/VAswnsrXp9tIIq/kWAss/mhE4WjXQFCIy/mgEO0Nn4Bpje137Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wI5HsuOD4QyCHqwYu9VJTXGfI45M/ps/LT54B5bQ66A=;
	b=kuEA64u+8cKexzSA5OAAx7ttPjvKg2yHsUJ9nmBG+87Pjk2JuN9JkhDMh7xMxIpL6MZA
	 K2N7sgO8YHma9SLVeJfdDelH08h1ZmgPy6OP8zApY9YnFb4Plz3mQzRPgGtHnxoW3w2OL
	 A1m+h10I/uWNwT/Z95p5cgtBHzjro9HppFmXa6zMvuUFXM5ekj423TRmz47yI3RdOphba
	 Uhlj2sFh6eKnVaCjhKRMRmR9DADKxiROhjWUsRMFi7jWc94ON/w48NKh4klT7vcOA+v4j
	 p1qPkpYgolM0WNCSri8FTH3aFaPhxBlX+5dCZP0+ogdYFCZuWHph7u8WWGm1ecm/F4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EreJKwiG;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDA3606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DDA3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EreJKwiG
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1ded16011so1826976a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730225; x=1798335025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wI5HsuOD4QyCHqwYu9VJTXGfI45M/ps/LT54B5bQ66A=;
        b=EreJKwiGN7FQZxbtMJ7m8eA2jvLzt5a7UiME8vfCMLvEChNl/+74SbvA8JqPJ/998s
         uw8p8lHFRSQwGfX/oXELYEkT/iMv+9ZN3stGu6Jr+0V5zIR7iPI125BXpA5QfEDqd8i4
         EIqC4WDwGhLkAG8J1bc0g/XhOWvLNz/v8FuJ+9+P/oq+sAMkgtrEtUfVGEIasf5NMmgh
         QcSwof3ETvKiQV3XWJzbdSC2ACBW5SVu8x4p0O0JYznDPFBzVDUEW3tMtj92i71Ysz8q
         RGqmuuEgdNoreZcVUYAHZxxry9HYrPBgeAeqZQZ6d1C7IhjqhkdC26jqxZxY36flPmVR
         wjkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730225; x=1798335025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wI5HsuOD4QyCHqwYu9VJTXGfI45M/ps/LT54B5bQ66A=;
        b=Xpeiq2ab5r6C1Yf74v/g1LKWHMU5KKWsTKjWyBRe6LLwAcDk2dvmb0Ha8ixhIHQllH
         qTC3iveoZk5qwsyNuSlU9Rm7ubSj1CyEhQSGTvILPehsY7pyafMSOevxOcB9M77381Oo
         zhWtY0sbDd5ZnMlMMuWME1H08Tp1HXKlmV1LvLpXMbgRZPxlN/XHbWrEb8WdCEyakCkq
         VASFzC6tfBOPBAzyf5t6Ld3w/6tlC6MSVcvEnwJiG8PN3cFV2uqoDmp0tX47ADnwzEJg
         ODWVfGm8l+LrVAfou49+V488fzFTZNLF1OSBn6Yhw0yoUe3afMH0FtenDpTWXARZ/Elx
         SiVg==
X-Forwarded-Encrypted: i=1; AL+hErEooFKdbTcVIcXoi6QQrz32xU6Pusjnnc4h/VOrCnrFtbR0KUAovat0JwnVPw8MxbMS+cYkeVonOctvey4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHReCsdR9wTy8VlBW8BRo6pVb3TZbV86HAtwISMuBbJEqZmIu1c
	crUdQD6YdS/6cWkqhQpc/N5o+RoXk0T7wwuVD/Rl54tc29iyQR5IpGDL
X-Gm-Gg: AZFdTZchnC8YHUAiIvFVhFAb5Hu+SwnUU34HQDw9x1b2Lg4q8Nf1qorJKZW++DGXAGY
	NByDvbZnX3jtPIDglKQNyBuRDr8L7LMHinwD+nJXRs/3GndoDeThlfSaHm9heP9G6F6TJkDSR9W
	A95v8PZh414EuWzl3Qe6dJnwmmFhDKF7rcUkjbVzW51rwQdLnnsHpv/NHEQe4PLWw8vR72e5U/B
	ZdH6YNj8gefynrofBSNJS8GEKCd0EaSCUG8BFRA4oRGYzfLLL1voJcAogxx/A7gU7wxBBRcknrT
	h3EZ9DLKfV2F3Q8JBytSXIAjuhXGNAmCD6xQ0rhLAFNG7NO4mNlaXRbPi4jyoZUFf366EeFwNp+
	CxYCA3bYevM+GoXZrm7dli4MOajllqTLCrU5/2Ju4Y1ERb2QE+KKGNhyAPva/OK6qp+I0HJjfc2
	RylDLBm+vodMY6iWS3OS9qIkWmp70rkf2Lrve2ktx6+1UJnXWYS/BChkH2xyg0J95S3ccAp22V8
	B0Hlc1xiy7d2Qe0ft7tZxaglRauomIvgaoNxCuwf8QfOUlZO+W6p7V75fcrTOfMbXu3JREB2C9K
	O+dyABh/pQrXAdRfrtfa1MUg6i2+qI3qpo/QwKhwquMSd8Q+7jmhrSIoQ93OAUjWdzWF3jmA4D9
	DejasiECJ0u4LB24m60o9+O5OInPL33NgUlq0aeordk8omO/0ddgnb+SuqUm5tVD1Tuj7Z29QQA
	ZoxOWYrn/XIiz1yomAtoSFDQ0R6fWQSO6Z6CpxY25eJLtvpMp/RO6dqh9xtRcdPC36m+1mE2vBo
	wwurzFdIg==
X-Received: by 2002:a17:90b:2fc8:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3b9b6915d41mr2196298a91.28.1797730224756;
        Sat, 19 Dec 2026 17:30:24 -0800 (PST)
Received: from localhost (c-76-105-152-216.hsd1.or.comcast.net. [76.105.152.216])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm2368839a12.1.2026.12.19.17.30.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:30:24 -0800 (PST)
From: Bruce Robertson <brucer42@gmail.com>
To: Patrick Fischer <admin@tsv-stahl-riesa.de>
Cc: Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	Dmitry Osipenko <digetx@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	=?UTF-8?q?Martin=20J=C3=BCcker?= <martin.juecker@gmail.com>,
	Mithil Bavishi <bavishimithil@gmail.com>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] power: supply: smb347: Set the USB input current limit from APSD
Date: Sat, 19 Dec 2026 17:30:21 -0800
Message-ID: <20261220013021.59268-1-brucer42@gmail.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261121-upstream-smb347-apsd-v1-0-ca46b92bfd44@tsv-stahl-riesa.de>
References: <20261121-upstream-smb347-apsd-v1-0-ca46b92bfd44@tsv-stahl-riesa.de>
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

On Sat, Nov 21, 2026 at 10:30:19 +0100, Patrick Fischer wrote:
> Bruce Robertson posted an RFC for a Rust SMB347 driver [2], which does
> not handle interrupts or USB OTG yet. This series is for the existing C
> driver; I am happy to test the Rust driver on the Nexus 7 as well.

Yes, please, and thank you for offering. Sorry for the slow answer.
Everything I have run so far is against i2c-stub, so a real SMB347 on
a real adapter is exactly what is missing.

Where it stands: the driver is still small. It binds, registers
"smb347-mains" and reports status, online and charge type; no
interrupts, no OTG, and it does not write the configuration. So the
useful test on the Nexus 7 is modest: does it probe on Tegra 3, and do
those three properties agree with what the C driver reports for the
same cable. It binds the same compatible, so it is one driver or the
other per boot.

The current code is here, with the patches under
patches-v7.4-rc4-smbus-io/:

  https://github.com/brucer42/rust-smb347

It sits on v7.4-rc4 plus the first two patches of the I2C SMBus
I/O-backend series [3], which it now uses for register access. I
built the July version for ARMv7 but not this one yet. Let me redo
that build first so I am not handing you something untested on your
architecture; I will reply here when it is done.

> Is someone able to check the meaning of the remaining STAT_D values
> on SMB345/SMB358?

I wrote the original driver from the SMB347 datasheet and am looking
for my copy. If I find it I will check your STAT_D and APSD bits
against it for the SMB347. I never had the SMB345 or SMB358
documents, so I cannot help with those.

Bruce

[3] https://lore.kernel.org/all/20261201165508.39336-1-muchamadcoirulanwar@gmail.com/
