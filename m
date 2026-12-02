Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796253867;
	b=5gqsJYl92wE4NvhKZQMIFhEH5MsQWSWquJxOG7IMxc5ee5fwPIOOJ2YWPRRR5zXRvStV
	 XwHe4CMHpYo3eroROt5QaeNS86wcHbjbnb0loNlKYnc3m2BZ+JsGLzKYAJLm05IL0Lzqf
	 nttR6BpZUJsIlzHaHqMb6MfE6nssW8zlIarYyAoYjEEQIXQsbiT+ZI9CSI8fpRb/8r+2n
	 dBnHIqdhDUmo5+EEzDUyjrx7C4SFnz985kj2CH2WjcpW8UJ7ouTa2RNnsK9+c0S7rqK6p
	 tnpU0OwobwiT3wEgLha2J6Vl3n3y4kOVEP+xfnsI9Iv5mNjbF4+sht8gqnLKqdhJvKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=kNr2mPSCQfeUHbUI6A1b6Bq2UUlTIfVmnE/xWCchA4o=;
	b=0nHs5aKQIrPxCBqaUuhfPfS1PmfX+ToCLdA4WwIjesEMtWw2Ldx17F5QtVu+RVMpq8yY
	 qsoYpjc0QVqv0nzlFIjf03u10d1DLtKrAesxD3XwDhKafk0G3BQhQjQoCsfb528pdhbM+
	 pvpK4DHUkCXv7d9gaP6j5u5rAW3CFn7VERm6XZUMZrvmc9W0zRdnZABaDHvqtbG89y7AD
	 w1YMOPAsyYwyTouGRpJwqNGP450mj42wqD/PuX8z24B8dvdZS62TuDqJO63RGVooOGO8Y
	 bYwywOU1+E1iHicLZO5Jb1XrPPK6b5rNK1VzEzZlbt1eyd54uYx2rFpCIan6bkGDVpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BkEtaV8m;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC481606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC481606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BkEtaV8m
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0458cc9easo106129725ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796253866; x=1796858666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNr2mPSCQfeUHbUI6A1b6Bq2UUlTIfVmnE/xWCchA4o=;
        b=BkEtaV8mnGN7Nsa8Pkhb72SUxki0RhrBdOB1NGi8Canu5uV7t+FQXaJpa9cMCYk6EB
         SqQwcgJdBEZ0idVRwUjJ4YEghewXxLBiseQ3c5o2kUbBH3pkqnwCmu7snwW+CBDGLkhL
         cKjhiHvDyKs3sTpetjZb6IBcVnbnq/u5b7FrReebNp7+48FYNN1WP3bL/HwG2GRWGRiP
         bFhsXSXqXwfnh9OaxCALb3mzkBT0dJcttOJAtE7OYxfYj84Ux+ZZjD1wQ01SkAfOkBHS
         v7onh6u+mZmYKmDeSyZzNwGtrYSKxE2UmRIDNoxAzWmmI5oC35aBf0xgcby1uxG8H/gn
         CkOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796253866; x=1796858666;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNr2mPSCQfeUHbUI6A1b6Bq2UUlTIfVmnE/xWCchA4o=;
        b=kO3I5YGXpHLPRFQ3FOtW9cf7ygAnOzfO3Q0WXW8H41BTMDgcYCJS8YC8gvvEqYbBYv
         U+WBE3R7R9CkktjbNo1DzwmwnKWHiBBUAPos/aIkd8lkNx1NXUlMCLXJPwtjri+CeDfD
         fuH8jh0Y7jxP9G0gXmKbuCki8x5SMHD1X/AExqUXcsyAFP95cdIdCnfk3UGUg6/dtRKM
         zv/fF2eu4QbgdKduEd56j0Ekt4aIQjpbsY5j0PIRImxWH/gI0YdhyQGeHdhuBPsVmMsg
         GO9xo05TZROX+M1eI/mVA3/YYY5LqSM+1X93M4eqJQxLMO32b5J/49AD6AmZbbsJTTse
         Jyuw==
X-Forwarded-Encrypted: i=1; AL+hErG6RLdI3Tww18wafShdYmqtYt39V3Ug7wUcailC0jMuyzccOwGrBZfERL+3MOkrr+mdlHZJXKCc0WbaSgQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sM13Nxx/ULELAZArwGFP9d1BO/6FBX/uq50xIosVDFO5aSGw4
	w93MuLXyOt/I82LCZn2wS1tE0iIPIPPJbNnfCgqnd9ZVk2L4AHmEbdudj8+ylNQtmQ4=
X-Gm-Gg: AZFdTZdMK9uwHhed5bKcBn3Mze5Q+wpnI8PbxHPb18XwCqkBJ7PTwhMOxw/6+I/mqWg
	mnO9HGKdQgoGDJuDGh44EirFy2wQOHdtum6goYljSGa2PVnSHI7SjECrZ6I11mLqopjzFvt4vFy
	JowvJymXX8S7+NBJmn0IxW62M2B3dTysab13NTCl/0mkrN6kCShNefYLgckwDhks2O1SQyfx/Wz
	HRUX+z0Q+6zqghbAF/OdOtJxoWAveE7b6R5sJN5vnIEo4xUTeQ0HLJnHEyCbWZQdgI97Aah5DgC
	AtApn/zVSJ/sQAJsOAMuyYpqLF7ckwWoH8AVzD6+2SjZDi/sAKC76FE0eF9mNNuwcuUZYPYAuLh
	opPhCEzA3BblO9pLu0Yiqe3gyniTRwHdJQ35UQk9shnXLEb2Xdz6pQ4xRNsRDAWo5n/YH7Of+fT
	ZZh1fQjwTqGk2AkNdNRzsmiztKuFFPv3htUD090tBRfVe0HOEOtlgrHNCreZUe+iCR5ZQH1yLXq
	7fSxjEDM6bYAT5sP5hmN7j1fsotCOVrX2raM7BRpE3VFpuYAuZ68rjvUdC58YwClEdPoqZ0q4kd
	jyiCfyIyWbIYR6fcXW6zq0QtMw==
X-Received: by 2002:a17:90a:ec88:b0:3b3:b0f4:1bed with SMTP id 98e67ed59e1d1-3b41c8d4855mr39816587a91.19.1796253866069;
        Wed, 02 Dec 2026 15:24:26 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c78561fesm1294394a91.8.2026.12.02.15.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:24:25 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Paul Walmsley <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>, 
 Andreas Kemnade <andreas@kemnade.info>
Cc: Sicelo <absicsz@gmail.com>, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
Subject: Re: (subset) [PATCH v2 0/3] ARM: OMAP2+: Convert OMAP3 I2C to
 ti-sysc
Message-Id: <179625386502.703815.14219477543642588260.b4-ty@b4>
Date: Wed, 02 Dec 2026 15:24:25 -0800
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Tue, 10 Nov 2026 21:56:02 +0100, Andreas Kemnade wrote:
> During suspend on OMAP3, I2C suspend oopses. This is a longer standing issue,
> in the past I mostly tested runtime suspendidle behaviour on that platform
> (including uart autosuspend). A change in the I2C driver fixes some corner
> cases in pm for ti-sysc based systems, but breaks systems using the deprecated
> ti,hwmods property.
> To avoid that maintainance overhead, convert the i2c definition
> First fix the I2C quirk needed for these older chips. OMAP2 stuff
> is not touched due to its planned removal.
> After OMAP2 is removed, arch/arm/mach-omap2/i2c.c can be removed, too.
> I may try to check again if there is some safe fix in omap_device.c
> but changing things there has a very high chance of unexpected side
> effects.
> 
> [...]

Applied, thanks!

[2/3] ARM: dts: ti/omap: describe omap3 i2c via ti-sysc
      commit: efcd493d813c3eefa7a769382b3406b658636a89
[3/3] ARM: OMAP2+: remove i2c from OMAP3 hwmods list
      (no commit info)

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

