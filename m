Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323915;
	b=rLW4HaQhv9gxXPzggeEe9PFVZDG7DpKmBRpj0OyMzLkoSxf/Q5MpJMGPIvP/M06s9zMm
	 NGk74W0n/brUQGmynIeaE9ji6ktMzmuKvHr2iMdo+bnN2d4sWHsRYdgL1kPqevfpqa6Dz
	 mrDW07E3Xwzge4eTgREtJmvn5gfC2I5BzM02T3gIvlOosdwAbhC69eKg8+Gjs3X0WBNRn
	 MgVr94NZz75JO1nPCzYlIhWJWTnDY39BKPpkbPEbMZ9NHUfmCMddM/5QK32jb9G+87bHD
	 f/wqvQgobYLePBqycABUL4sKG2CmAFgHmrbaYEkstZvZ+2G9RjZFbzdU5zseckEJC/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=uQ7al8Ia4MHliPOc09dmR7z/fJTsNPtRRaVB7ggudoM=;
	b=M5pH11IJU3HnK64wmI5K7Ya+WR8TrHeRCesBrkizK7HdhbmjGnSvOGiJpaZv+asZ5kzN
	 +pwnWhU5hpXYR5vzXM2dHTYCSPmVfvtYu5NPhU9BVliD/tmhDiAcz2WBqrThBrxTAuzGp
	 IUf3eQke25dxcyEnovO0siAOVq363XG1OwRo/DRu7TDc4g+efyq/DWahKE/M6uKs4v5dV
	 L3juCGqblXT/zPtAhJSt//sNNx759osh72TE1MD1/Z/QvqIcUQWkV0CE+ArLEm6t1O4Bw
	 Ff/R/8EnbXbMqkePEI31TrD+HD2CkAlVaAcu/y15yfVCpOrvcfXrMF37r7dbI1MscXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QuR/vh6h";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC359606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC359606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuR/vh6h
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so5144314eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:25:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798323914; x=1798928714; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQ7al8Ia4MHliPOc09dmR7z/fJTsNPtRRaVB7ggudoM=;
        b=QuR/vh6hb3gpis4bw7IMtAAu5x/gdu4MTloCgPyUtfmGujAlMoqHo+CI+3iYAGdbqM
         IgfCA6cZmqiTW0/vqgcMZf3rPeCEMgvPx2zaR9fWhsP+6iB9b43sKBf3J1p1y3WDoVlY
         A9jUWkHHJX4994+13rlbn1/0CdxADjmh1esuuIjCtXIKWuh7P6qwP9Z+6u74fm4CPU/L
         1kQA/lDr3kLt7vMy/hNq2oSsK9ICLBZ0H59wcoQvUgWblIyHPu0PwjY4rg2UGT1Zfiy7
         NbEO3Z0g9soMRRjV20C0Ahkf7FiXnGXyQf+zl1p7J7CwbedYUjfHVGk/GmWfXgeYmUxH
         hkQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798323914; x=1798928714;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uQ7al8Ia4MHliPOc09dmR7z/fJTsNPtRRaVB7ggudoM=;
        b=rbMlBXdxz1OCi+0DLqdzJpqo5XdYaIFelvh3ErsANOwHKZGoRW249KnY8aqxje7fFj
         S+cMF78XAl5zXsIrtiCrQ3tP/4x1VPK2YWLIDJVeGAd54k2K6ZC4ov5WDcB1e+223opF
         9EbPq5ZZULAD8PCUbBC1ntSMllEZj6ff2dQfCl6IFnCWmBpEzBVsvJg7siJOzuu7qZKj
         rUdY4ulic5eB+PQnfJyNWlxYMTmMpSaRmbIYUK61dp5yfcmWVeespHych89tjiwqbSaB
         /6SmDDNmKUviBe6s3Cuf54HD0pNQq1o3EW+UD7j9gTWG28D0yc4gh0nFpApKXulc3dYu
         7+gw==
X-Forwarded-Encrypted: i=1; AL+hErGEO4E0/mqissj1Ftw9vyTiIFcEsdefw+aZkPWgWCAMmR9UH2TNey9+km32off/QY1Hrl1maoYT/X6FMWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFW7axCRphpjqx+5mN2zEFrqGl9DuKPX89kTMrRrO0YJfGn4AmN
	xyAfsyQAhTtQW61HrahbZwsyL0eq73PbFcyJmubmtAkj6orUwCgBmsBU
X-Gm-Gg: AZFdTZe8+ma18F8GdBlY3DF9Dl2r5pkM6Xk9O5ERHKpnB933NcC2youOROndAzj32pf
	W2LIhXhvjc9QLMhw59F5BF1kF88L99DjYMPY7qdZXj9GKsuy4PzgNMhDIabbZDHeDAdCZRH3JcF
	rm9DIMmJnJJUcbHxejrUV7kq9ahRlKwE/hl24/GWKM1TeR3VKoFB5lLyOJ9NPeFeHueTtIMzpvQ
	BaVKwinbdH6NySrsaGlKd5LtFvzNwoRlsn3nbqaosHksPxzSD8ulFTudSNjOEgU2PojjU+GwAu1
	hsjRM1iQVRCoRF1wRSE6O/NhA84JYSDmWa+hDHlAItYZQOLaFzWFFU0BJrd3m47m04rx94sVz/R
	9BO618RSTDCMwiqKc3LlANap4GTR5Vl357ERQsEztEgg39e5hl2lMnnizFkTiJyqJ5EzXH72N6T
	FUwVaVRXzOLxJfBknHjmWBvXDx7YGSLaBQdcx7GbAB9nTaUVjte5oU/vBS2bIXotb4tH/ulXblC
	+kJOSJqWXJLEETKe156+kCaJ7vic1bjAm3snkuyLoNpQggXnXlMUdJbPS3uXpqueHUDiULvwie9
	rRqPkW67NjUSxxKUZ4An5GdIdnOXldXSPCWo5HK0pFYW4/VwW8xuDsV4LTp127Hml4DJOlyj+/t
	slpOC+fJzwJU6ew==
X-Received: by 2002:a05:7300:80d0:b0:38d:9b2:6eb4 with SMTP id 5a478bee46e88-38d09b2715fmr18068685eec.1.1798323913863;
        Sat, 26 Dec 2026 14:25:13 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm42631994eec.1.2026.12.26.14.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:25:13 -0800 (PST)
Date: Sat, 26 Dec 2026 14:25:12 -0800
Message-ID: <aae33d9b86ed44c6147cc178167e2459@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: hansg@kernel.org,
	mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	linux-input@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 0/3] platform/x86: Yoga Book headset detection and haptics
In-Reply-To: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Maurizio,

On Fri, Dec 25, 2026 at 12:29:32AM +0100, Maurizio Casciano wrote:
> The Windows Yoga Book YB1-X91F/L needs a TS3A227E headset detector
> and actuator properties for two DRV2604 devices enumerated by ACPI.
> The companion ASoC series uses the headset detector.

On patch 1, adding optional_gpio_irq with implicit IRQ-trigger side
effects to work around x86-android-tablets not supporting -EPROBE_DEFER
looks like the wrong layer. x86-android-tablets already relies on
dev_info->modules to preload required providers, and if real probe
deferral is needed it should be converted away from
platform_create_bundle() and __init annotations instead of adding
per-client opt-out flags.

On patch 3, I agree with Rong that adding a new built-in arch_initcall
driver with an I2C bus notifier and an XArray just for one Yoga Book
model is too much. Unless the DRV2604 ACPI nodes define _PS0/_PS3
methods or power resources needed to power the chips, we can suppress
their ACPI enumeration on YB1-X91 in drivers/acpi/x86/utils.c and
instantiate both clients declaratively in x86-android-tablets/lenovo.c
using the Cherryview GPIO software nodes. Otherwise, attaching the
properties from x86-android-tablets/lenovo.c or lenovo/yogabook.c and
calling device_reprobe() would still keep this modular without a new
built-in driver.

Please wait for Hans or Ilpo to weigh in on where they want this to
live before sending another revision.

Thanks.

-- 
Dmitry
