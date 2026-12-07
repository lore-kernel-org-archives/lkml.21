Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679518;
	b=m5/tS5zwLt6LNGfQnKb61XmzHA0ZJ17syvCMIt/fhb9d9OCncU7dLMDTNZcc/gP4Jqul
	 tvGetzDIylwppqlZJbm1NFq+gCdLo70Zmrf9Bi9nTngH/2O6arxE6pGnSFU7+3qHrHOF8
	 nHHCXo7CFlUtZxf1MtjU8/neQTtG/7iIvCiwVCKfaqFRmHRIX5mfm32J48FrNVQ+w1eL6
	 t2Myj8oLOMnuPO1NDx5wOmHU2nNdU7adxG5vMsLLDdgUiOH7vDW6sRjvGyROtZUU/OzBQ
	 jB3D+QXl2ilSZgPpowwoihVBOR0+5RdxXS2P8TrkSWaX25Imb/gkwPTn41M+WKcHLqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LauMUM2RoTDk4QlaSBMXxG4wesgBYMLoHB9ACClq6Kc=;
	b=5oulT3IovfNCBAkYu/3JVanaiCNzXB1HwwOxbJwByuaZ0a31LKihFb1Q2zhB7mG2n7a+
	 /KSeuygaw6AObnU2TwkWxBeTrph3DwbCP+8GchknjIxOzRXWlh+NwvSuiWnNRRolgt/Eb
	 fGQCyhI6FdslrWe0sum2iNweP5C+zS5AB+S8BbXNQBa9XMa23+9/9FyNC9BU2uQ3+J2cg
	 jADjNhsmtMdh2R1iPnyhuFOwGO1agH4m25UjY7JnOAHAfkinPsEfa5m/XlDmbs6/az0WW
	 M1fZ9W55/JkqheoP43DalDjD9+M4vctv6k0TEunffpXhwKnoMr5iNjlF0vCoXY82fAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jwd/Jby1";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F49A606A68C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F49A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwd/Jby1
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e09aa5264so2402794f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679517; x=1797284317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LauMUM2RoTDk4QlaSBMXxG4wesgBYMLoHB9ACClq6Kc=;
        b=jwd/Jby1s5VYzItvE1pakjlsXVb296SAyPpwgaF4A/w3ad1mCDHXnM7/X9++DWq3lS
         4o3x9BB178bGyciEOzCaiBrwG2MUmedMUpV+VtwNMZagLLyrfHeOH6061dH7VTcrgzqq
         Pv1vXjidp/T4sATo3eMCRUDF5CdYjpGMOeLJxmtc+0U9JH9QAidNXrrGMQDUtSc4/ILS
         HV9QdIV0e1ApjgkChubHgaA5jOGPOjCTIaSPHbA4hGDnPeCyMvi8TThqrkyzBF/K1kBd
         kVwtu11leaC5JiKGyCSljuKDV8wcEDoOO1/v3x4IfuZ9XL6yZPLEfGwMGBx0pdXi3aYp
         jCdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679517; x=1797284317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LauMUM2RoTDk4QlaSBMXxG4wesgBYMLoHB9ACClq6Kc=;
        b=NdaWOVBaRLA/YHH8CwteuVGOdQY7na0wrd5ihZ5TtlppeUe6MlbNMbrUO1sDbi7GH5
         0EjtKZG79gsF6fYmolviFMXNosa0ra5WHfzhDhBO/nFSBSsTHt2mmvH9amhbqFFD6ky8
         JcAtWr8TMucXqOmAsjpZJ5bVUH2LIdcvAB7IMjpP9Z4pVAt7ji8kChBzJ7LW2Rlb/+MB
         xt81tQ/t1bkagAcdlzcCoFnmJ9X9BehMHCdDGnAwvO1JTnK2UC53wBAujNV4n5rNP53p
         9A1y0UYbz3fiSlAxefZEkXM+gKFlRYaZl4/eCeXHyMmuqNhKgiGJo2cZH/aN19nVfyqL
         +27w==
X-Forwarded-Encrypted: i=1; AL+hErEHVlY5BsUmtRR3v0ppLaAGy90fKApJhbP+XXca4uakCplCx7tdNTqKdHsIlCoDNhdrZiQL7nIqB+R5WiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIRjWIkme25t8vfVWqxwGy8wdjJf30OxKz8MnoXohiLhdRrH5v
	inwPcaHoMWQEC6cnHYJuJXW2KM2CUw41PiafquGX+UBK1Zya11emVfGZ
X-Gm-Gg: AZFdTZfGoCfZT7gC7r888cAww5eoGWjZxn9px0azBkwcaKWi50xu1daFkLeHKyJn8iw
	kq/1YSja7phMgnSrwYa/d3Ffwrma68otmdqXED/Ff7rKxaTeCaYfDZSUqrYFjsy7QmnnscSrpWf
	geOG8fgg6uGeGmW20Pr1Yn1YTfN+1UK1G+2xadUpRqc7fqXS5GUaJ6S0rNB2a3IfKr7jWnU8d8E
	YeeL5nJ2N5gsKYMtUjq5CCMbBZyFwjrDRYgUlVbhRURobmA3cOnDM0+7i63Q0T/0CpEmkk1jCF9
	Hr0O4GVaRe0KlXUEhLBaeHsOOlZDFO0L5MoDOf9s8N4lS0/yTCl6FYGWSCZTDqUZaQmVLvo5HON
	9DqV9FpcxTQK3zg9xIuPSKGNdXHVpQF8msEv9Fxv2ZVN5VbrfK8P/z6o4J05ZRPxdWYc7drWZxy
	YBViLNr2U7BfCWLtUdXbJIsFEo0PrGpSIHRQLMhJZp1e+E4e2dCJ5uV+45+HCVkMuefDHPFBgQb
	i2OAvtp/Mq453gryNpD0U6iDg+cE5dmb1gRDvx7KDKCAhyy9k8xINhD9r6TCkSQ1vHVi2SfXbVI
	kmF4Hc/cPMJd1zN3Y1KVRZ5ocR4v/tO4cjVuHP20UHs4GMDbYvcxwm14KiLPdgn4gLfix0759Q=
	=
X-Received: by 2002:a05:6000:2c04:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4d1ea4b377emr24447341f8f.22.1796679516630;
        Mon, 07 Dec 2026 13:38:36 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm27663040f8f.36.2026.12.07.13.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:38:36 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Lee Jones <lee@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Mon,  7 Dec 2026 22:38:27 +0100
Message-ID: <20261207213829.42977-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-mystified-vagrancy-be5d5e57ec1b@spud>
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-2-wafgo01@gmail.com> <20261207-mystified-vagrancy-be5d5e57ec1b@spud>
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

Hi Conor,

On Mon, Dec 07, 2026 at 08:17:39PM +0000, Conor Dooley wrote:
> If only this device has the reboot, then the schema should conditionally
> only allow it for this device.

I will drop the reboot node in v3. Linus pointed out that the bcm7038
watchdog already does the restart, so the patch will only add the
compatible.

Thanks,
Wadim
