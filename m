Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843945;
	b=BTpoeOhWTGrGvOP+tx3SmBd3OlPDNKbEAnz7LH4olrgrt+xwVnyJz5WzWiUGtIZh5Vhi
	 ewoMZRXQWJa1m93cPYinezKvo/bKfXF46retJ9t0feClMxjnXh+QAggBKEDZxSVjeLFLe
	 q96dy1ZZ19S/nSl2NMYY2HUMDNWIsrUCFzIJ9MK8B1RFxfslJUK2qemqU6G0F7aOrMfFD
	 DR2q4rc9aX4KaTWuqkSzYwoEX/DTh4/RIT9asyprrI15Fi1PuDL4J7CPxarHmlWSMwNnr
	 2X34Mi4ykYLmeLUT3BFcAK3ZLjhNNbeD6J+HtMlnRLtJcmbzvE9jPY4YqsRWkL6VHtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=l6uz/IjuB84a5p2cPsc8t01uXIgAEJaswkAj6OXtQHI=;
	b=EQvc9MPGTQCcJuMTr0UWN9G4RltXmibDQuxU9+ZnpDi7AJvhQFjzgpGFwuzwNDXuCSO9
	 ClSrwDtDyWyiaAZESo9VzckRcS0qinV+VqbuoaoADnWwBl5DSwUyzxjz8MJujGU+j1S7x
	 qW8EhLIyXp8gUhuOIR8x2FomraZFjxRaS1M2XdWEPDZLGp7XPa9SXXcHlvEMfGBkQPRTj
	 bT0zh8MVrSONjj3N2Dz2O2hmzlLd2vwnJyI5W5f58TL3F+ONsJEhtsn/7KnVuKxdEOJbD
	 vRss1eNoYBnrcgyf27a9+Q2o4DoJStlOnV3yPto4kKk5gxQBUaleNCNfNn9NmjaZ1SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2SsaJg0;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F185A60A261C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F185A60A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2SsaJg0
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3adef977ad9so12219091fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843943; x=1797448743; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l6uz/IjuB84a5p2cPsc8t01uXIgAEJaswkAj6OXtQHI=;
        b=R2SsaJg0c92RKzxJG9Le1EtWR8tpm1t5KqvapjW+7ZL8j5+Rz7PrnOGMMVe5bEpjW4
         Qmfura+bf6jTOa/DX7TdbstL/LSHQVzFpuwcT9UJDToDv2kXePQxes0XnEHGQfQJ/ZmC
         THLLU5+BQQInlxf9GHmGutCU/wHVLWocW+apblGop1ExGExmaE53/cwgRp3nIQ4qKPZF
         9W5dehJ/4M8zXsh8KQvhtuDzoOc8QZcf4vJ8z0Mp0D2Wg475CNO5K9OylIfZcygTTSlE
         BGs+Z4FFVStl7a0wfsSBq2PKqDyxBdBpGVQcJe9JWGXQ3yEL99ZySuXQi9/bjozVUpmt
         3O0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843943; x=1797448743;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l6uz/IjuB84a5p2cPsc8t01uXIgAEJaswkAj6OXtQHI=;
        b=wVVc1mMNswmJ0ZO1VMO9xaCWp7w7B6zqX6IQ+awm7y2mJBjbe+pMpAjOYiarYJFg0x
         4R7anw5shTBrd3ZBJfgteI3c9KzqmhHFNdcoGdbYVP2aG2Qp187ehEQOJs5G+eOzlG1E
         D0q/QUZ8hCuJtBWeZig/7OFs0pT4scoz4wcPLX8AMCIVs6jpuP0cfBdwfV6u8sDpB6sA
         qCM5W2cnJ+ciQDENtkEOKytO/rbzRbD0RBQ1EVr5YWRD0ydjXjWUIQH7M5fqodiHQOvS
         im4BVdKJgvS45RgquvW1WHs/QjbywmentdmH48gc8AMYnUuDm4ImCr/Wz66WtrAs1tco
         ASaQ==
X-Forwarded-Encrypted: i=1; AL+hErFAmRleeS122KeqQBJ4tfLhv9/PUaxllEUNO4AUMWdbVwUc51fERQg8sV9AniaQLl5dpZMMD9T/ipCae/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUrzu5d0+hOZQGkf+OSZbUmPPwu9+xPMQrz7xXDIGKvfo1oSC4
	ZbFJJGUFszjHngn5VsYrmnBcpM43Twwj4HCpmqwn0671WZ5gQ9fxkG0T
X-Gm-Gg: AZFdTZcEEZxCtOwWsHQyM995aiK0I4zcgNdj4r6/wa0s9VupA3b9vENj1E7oWs5JE1v
	plcDM30JSmJ/Ihk8B+gGVnY/Lr64Tt17TDUppf0f99n9lu5nppNsKkawuuvbGfGdiCH5n2/YV/S
	i7ZTfU/3jvVEY5BQt7InicPWVxnnOtxMHc/aAQra7N37uBQLqGzxjLOHjm/vkAghA1PZYtq3rG8
	iFeH1vE2+F4GdMzvn/Vk/6DopN1041/kDsqQ8Ph1R8PWFfdm1mRf0BlV/qAX286cQDkygRypUar
	KfUuyoIEi0p6awR0r9YPEp2cefNj2z/bjGimjjZZX82T21pLh1XHdKRb4WIHpfbONn7Tv0D5YlJ
	M2e3Y6V6SLXsAGITnNZcXYTBLmNY+7FRD0lPcOomLRwcjq6ziMgxy7kHwTLH/uePnZMYyg/KSXN
	2zs1K3G/A/PrvRxwPVN3bDl2apH1EUAhcfxHnfUehHEAht0LirhKBKhzNKflER3/4yyVvvmNHHf
	zRsEjChklTUXC4TK2Q5vrkmCisVyWdfCaCLncgtnF8+Y7DVmR1La9fyyYfT6y9GHAzsMptzEzj8
	Rvru8+tCdnH4HQgk9CVdaXgqgk8hg+whXZggs7qAEhbCrAkQfvU4e4U=
X-Received: by 2002:a05:6512:3407:b0:5c3:9e64:6e51 with SMTP id 2adb3069b0e04-5c3b49f4f35mr930658e87.2.1796843943102;
        Wed, 09 Dec 2026 11:19:03 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4468e43sm739267e87.9.2026.12.09.11.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:19:02 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v3 3/3] MAINTAINERS: Add Cortina Systems CS7542 TRNG support
Message-ID: <20261209-cs75xx-trng-v3-3-e53888ee6ed0@gmail.com>
In-Reply-To: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
References: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Route changes to the CS7542 random number generator driver and binding
to their subsystem mailing list and the platform maintainer.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8..46d0a5778a38 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,13 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS7542 RANDOM NUMBER GENERATOR
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-crypto@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
+F:	drivers/char/hw_random/cs75xx-trng.c
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>
