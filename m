Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112226;
	b=zo2SPYrCXIrYspUGRZGS/rvzsFMLWGE0lB1eQbkoBhVpcKNW4vHgJjuBW2nOnTBYkxDD
	 lOBmGBShIQ68TWII2aUfNMa4jvoooq2gtCFqsn2aW+6WRlkRh1lNpYVo3EnXVYQkXTGAe
	 cEE2dn4a9beXR6DtWcDR88va6iQGHv8wuU6g0xKCkwyQnUZjLL/LYjoalYNtS2NFOK7cf
	 RR/2JYGufxsz8poUzbNlzuGDyP49lMBv3Z7K+tKfjMIG2Opy8gw1KZ/IgH2AOIxHt5rft
	 chlsJZnsmAvndPl9XrhM5p5RZyztzBXaRJJ2xMM/Nh/LhFrRnqJLc2164R7MM/LWeGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OTPgVGbyo65+k6QhiJRqwcHoQS2PVit2yLd9+GxEbEY=;
	b=V8BdH/Qn7N6oVyl8kbWFrlH8hksfSnFRzu8xwIVKHwVEBJ+lES5R+AmapcJ0KGtXAM5G
	 lIln8q+L03rrHX5KG2BXSILJE/VflDLe6a7/PODousxkUF30z+a6t3aHCV7gTXxv/ZRy+
	 1QbrkB96fNeAcUDDTlMCRJXrj8lBuN79PG7aUKGPOHwPC0yPRAV+QcIMrLyrN0dTE+AAw
	 LJNaIYf4DIdC2XSMgm2/NOG6HxyNWMd/8NO9/BpYWb3G6yl/4AA5LZAIj3RgUpOinL2L7
	 OKkRp7bH4yYqD+yghu0OUI1rPgWynm56bJQo/plnOMejTOM/K3rG3kg7AlBw46ynkGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uw3CcCy+;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE627606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE627606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uw3CcCy+
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5198302d38so1129804366b.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112224; x=1796717024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OTPgVGbyo65+k6QhiJRqwcHoQS2PVit2yLd9+GxEbEY=;
        b=Uw3CcCy+uPUoGD1o3AunRO7AEiL2a+lc/NwvN3yzTQpZdHMHtNxquL44C+L/wss/SI
         A8YpXOPQt9hjFxTVCGxWLDLBnmz6b4PUpyAMKo5CW33oYZWPEI0ZHuRTJA9/tGNK6dPt
         s8A/7vCP7H2s6sAsNaJU/+Nx0iw7wOYCiOTh/S8e/B7D4AidNHTydlDAThFAmvItbkxW
         DmMUCqzl5w8ctwvUAXyzrdNYWoJhLRlz4lEQoEyz0SoG0SrtVfAZRaF03Q851dixEV61
         59twq0ELQ2wTG8qKLv1DWzWtYquDman1psiNzNIRiQSktTtn7XPWqE35pSUkt/g9pfqr
         llWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112224; x=1796717024;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTPgVGbyo65+k6QhiJRqwcHoQS2PVit2yLd9+GxEbEY=;
        b=MB/BoLSc75oI11n+RDINxaOwiU3tQbAmURaxbPtp19wAUplprTKH2GUQ8yQHyLkwVc
         7hkxHGxmAvf77Ya1lMw8mh9pLMxyA8FGdkcmHA7Z80h03OtQjqaeI6VGHGuZNFgg37OR
         Ri8Sg2YI2gc70MLOeWz4LdB/fkS3OBNNX1v18MN7ZqAufFnuCQsQPu1WsNYwvXa4bdeU
         FayHjsyXAUs5WnpINOA/kc8uqxFyhPG3dCZbkZh+LCbjWW+RZ713VupBuZ+oqw1KSikZ
         EYkpCvj3xqvSWjUCDzKM3+bfLlWDGhBR4OUCoDayBIbJY3JFcAzIQFYuQ8brWq4aZrwX
         aSGA==
X-Forwarded-Encrypted: i=1; AL+hErGtEKQZ080wYasATS0qKRn5k2Wkosg3MJExk5ZS2KzG6c77rAM8sjC2RR792bSIOKI827M5MDZ7llgSfxI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oz1T7iRgRrNiqfUH7dT5q0yG3m2yMixqQvTHfFIhVe1tuwRtq
	YCCfhZHehUAEa1g9QVjxe5JP9qIsjMBtxJoEatzHEt5u7TilGauQ0fjBvzROqK4Z
X-Gm-Gg: AZFdTZcnydJSpVaFZuuaYrGQWIQnJ3ENjO53vhGehzqB79+yd/jb2tT85bjNPwURqtI
	XJMxNOCvj2d5nKEFMo3aIaSPUoQJ99NKsvZzCxsCJEou72l2NUbPh1P1F8pdngEo54UM6NuhkQ/
	h1641sn1Yy188gp6lcLd05+oofvWvy0tQTrQD5nNCZGXpJhLoMGiCwnNIyfqaZWz+V06KURAos1
	uHSlJI07f8vyuMp7qc2w76sFU82rlQWA5ZAuxf8YphIzsnDxmuB5aKr5NJW7i08z+khH69FEGdw
	R+AcwBqo6o+T1C8BhurZFFrz94qw0nBo3hWE3nYyd6cDi6VNeSNTKemu8gk1lW1Pfi/QdyWcT70
	3QCnLYQxjuiEY/fOeet9yPUSwA5stkbNN9yN1rNa72KYIklGutXNJmewCLF4otvTeYPqLFb3Oe7
	48k+VEcS1+G69nAZT/uvezyFmag4zeF9Y1qFRnqWzGnH0JaHHNvji0zp1UTB45tEOX2CcoVoVDB
	udF25OwGVcbOhIK1RCldHUgR5K+vQ2lK5cr0N5jpP3eAN7Fk+FxAlruCZm6bC+W81n4cpgLBNl0
	hIWL4ikacBhk23wTmYTP7LkEN0PyAU36AmJS
X-Received: by 2002:a17:907:9283:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c51b3bf1f93mr1531402266b.39.1796112224076;
        Tue, 01 Dec 2026 00:03:44 -0800 (PST)
Received: from [10.38.18.54] ([213.255.186.37])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae688f8sm1264613166b.25.2026.12.01.00.03.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:03:43 -0800 (PST)
Message-ID: <91a23265-b2ae-4ed0-9593-d31d19a62b72@gmail.com>
Date: Tue, 1 Dec 2026 10:03:42 +0200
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
Subject: Re: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in
 watchdog_ops
To: Ian Rogers <irogers@google.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
 Lee Jones <lee@kernel.org>
References: <20261130225410.98349-1-irogers@google.com>
 <20261130225410.98349-3-irogers@google.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261130225410.98349-3-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/12/2026 00:54, Ian Rogers wrote:
> watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
> watchdog driver module from being unloaded while /dev/watchdog is open,
> and watchdog_release() calls module_put(wdd->ops->owner). Because
> try_module_get(NULL) succeeds without incrementing any module reference
> count, omitting .owner = THIS_MODULE allows the module to be unloaded
> while the watchdog character device is open.
> 
> Set .owner = THIS_MODULE in bd96801_wdt_ops, found with Clang's
> require_explicit_initialization attribute.
> 
> Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>

Thanks a lot!

This made me wonder, would it be possible to do some macro-magic so the 
.owner was automatically set upon driver registration to wdg-core, when 
driver is built as a module?

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
