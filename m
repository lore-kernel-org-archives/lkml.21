Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143895;
	b=TFWYzmhMKFqreYPOQlNHWJtd5gpHkYF5J/FrLpzzxRlSRrnXJ5ykrIC7Y2vuwvTNo03J
	 1rsNT1TeWujIGDu9oU5LTn3/D5dX0EGwaWcSiEHVmb2GMXkqU16ttxK3ncLlsQlC24jQH
	 G2eIo+omrgOkkqUwb3B1HGO2AEXgyT+tu3w9ISSRCS2M/uEoZqg8e+4yYapOfhFFzzTuE
	 vqozUW2urP23McNn+CdaDPZMjekbwa8VF0w13wbPsOBwWep+V9BnIfDYRcGmBo504u6aC
	 YYi8QWb6VYmhVtY82Q2NZnK0NX1pXw4aAjuG9ITIa1jf7FLt3yxEq90beIFs4XxYNFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=O38W4dRnYHRPi0ujWzwL8J+pqhX3MnGA87UC3EQwX4Q=;
	b=P3euva+kSHWa8MUm4WeG4EUG51JEF8z8WaFCT0+CVvgvwf7Tj12XofqhSc7yFkddKDsB
	 ngzZOWEqaa1cEDboo1JVihTeFSsDd+MEev8R2wPMuAnEIOBH0eTw/YR4XerPBeYVMFZq5
	 310sANnTAcg9ar8MlcVpCdkxVHiyCLmjt/ksJalWKonrOR20TYvLd66gJXpz9YiwLmnkH
	 u0fQtS5jsms9TkIPWE+3IqjPRtWGuRMea7B3dwBL+c1uK9OfyaW4NNvDteZEGe5ZvdSSx
	 8GyDWTm59yLRO86KWDjiSrNalfLenKVs1m1j8MoO8jJO1DlBvnUkDx2GTstnP9qM2Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xokE1ZBv;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AB7606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xokE1ZBv
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so3454835eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143894; x=1797748694; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O38W4dRnYHRPi0ujWzwL8J+pqhX3MnGA87UC3EQwX4Q=;
        b=xokE1ZBvcJLcqnPiR30sBvxNhoN9H8Tzf9vnkZpR23HNswaZoyGOUZp5++grZwHpT3
         Un7/VFvvbi9KzcP2Oto7pXCDP6TgPu8pi5utqRMsJMnSsjx17Dv9EqjML94jeme0NOfc
         0xxzy4XLAGmxj/j1w7BTAaqfVsc/wN0usyhXAm2jq5TlfmPYYAxe2A1UcO5gxWer2JeQ
         t7NkZySPmCEXWnal2lcI1hr5TYJk4T2psvBNsTwY8+bg8TCDgEkzIlv6fO85TIiHdC3p
         QfJHxsSqZyaRWQn88bBSsvYuKjhoDWeDcPoDV/Ap3dUpf05caWokTd6PXxgr47c6Gu9X
         9voQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143894; x=1797748694;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O38W4dRnYHRPi0ujWzwL8J+pqhX3MnGA87UC3EQwX4Q=;
        b=IOD4rUltJRxl+Qg4n277G89KxTN53ZnbIdvbyFCuU+SM4DzCZBuEeKWNjbd32GbQ/V
         pvoSJVE+AJiTJJY5RAn/tJABprjTNgtOHqmkof73zW4S+Dcf6QWjWy8urELmcjgnmC2i
         hfcPPQpfKPovnVeICDynvSQ5+kbS0Uxetn+4Z2XcbH7i8mMMYcbpaXbYdjOTP969EqI9
         XGinh7qamUyazFkS4a+ztOeimq43yIpxoRzSHbiv+5DtQxfCgsUip38SbMnv826TCHic
         34TG8HG2R/De/VoXlsQ5Gx7NpMifs+BsSSTSHDqqXeKwdpymBGTO4VaqI0gS1INXHPny
         evrA==
X-Forwarded-Encrypted: i=1; AL+hErE/fbApK/u0MWyS8WxArJQcXbP5uYW8QtSLtYXBpuTEcKLdryMGABbocppnePdRG9VQyTj7EI26SJbzD7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmfXtrc9Njp1GJ7UHkEulV8ro7rHF5GUKrGVvaT+ogWgOIR7vk
	+Apk3FQ5IN3XTv/Yd8gD3jzjYpdrnbMGMJtq0CpHMucgrf5SNaw5l2/T
X-Gm-Gg: AZFdTZfYZRL46/6bvso+s0RWL48qy9xd6t1dgCE4WmKFkI0/P/TYsuMLkfSo/Sb2fKa
	qMQFDsTKt/FvcEBl2kAbYj3ilKROvhqUDt8Gs3MeOR+j7dfgua/tqIFsIL5c4cN0/s7L6T5XDPv
	T2YVY3+TWdVhoRCTF1gCSC5VXYuDmx0ObluBpDva+NgSFitPEXEn6cYN8/+zDcIDTNMZdqYEnZI
	uNEtSKrAnIbaPuQDimD1hjayz8pOvsfYoW/ck9bg/oNCCl8Cc5mY/jkvU8RJWzPyNgQNSSyRCxD
	VHB0D2qGEHsBh7rRfPIZwJmGLxc6wBW9DjX9hiyL9tMAdtSZBQPULROGaetRAPN1dTFLvoVUDlg
	vLECwrnEVyg0pBCIUQX/h7D/bHKEe+/JRDOZs0fxrcRx18SnsermFRioQm6DzjU+p1rfqij4/G5
	qiBAaoTNztPG0ck+a6dIGcg5yrP/T0XakHDg0Y0tdo/fv9rnBBZzWo1Y20UrdPHX+y75gwyi5l8
	ri8m2q/Wsntq3i18o1AwQYrMxEczyxV71/tRsLNUTJ62hWdzC+6llLLLW31Uw7ZU04O3QM5Nmzn
	S3sPpKFOGBmgyZ/FMrugOVB5ztSmCnC6s6YA8iJ74KDhXygzjk82ySBr9PDbrfaaab+MNYc=
X-Received: by 2002:a05:7300:f694:b0:386:bc40:1508 with SMTP id 5a478bee46e88-389fc9394b1mr3064920eec.14.1797143893971;
        Sat, 12 Dec 2026 22:38:13 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm14527783eec.5.2026.12.12.22.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:38:13 -0800 (PST)
Date: Sat, 12 Dec 2026 22:38:10 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Hossein Naghdbishi <hossein@naghdbishi.com>
Cc: Linus Walleij <linusw@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
	Alistair Francis <alistair@alistair23.me>, =?utf-8?Q?Myl=C3=A8ne?= Josserand <mylene.josserand@bootlin.com>, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] Input: cyttsp5 - use devm_regulator_bulk_get_enable()
Message-ID: <ax49TsM1zfyOhCz7@google.com>
References: <20261209220605.24283-1-hossein@naghdbishi.com>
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
Content-Disposition: inline
In-Reply-To: <20261209220605.24283-1-hossein@naghdbishi.com>

On Wed, Dec 09, 2026 at 11:06:05PM +0100, Hossein Naghdbishi wrote:
> cyttsp5_probe() registers cyttsp5_cleanup() with devm_add_action_or_reset()
> before calling regulator_bulk_enable(). This causes unbalanced regulator
> disables on two error paths:
> 
> 1. If devm_add_action_or_reset() fails (e.g. -ENOMEM), the _or_reset
>    helper invokes cyttsp5_cleanup() immediately even though the supplies
>    were never enabled.
> 2. If regulator_bulk_enable() fails, the regulator core unwinds any
>    partially enabled supplies before returning an error, and devres
>    teardown then invokes cyttsp5_cleanup() a second time.
> 
> Since ts->supplies is only used during probe and cleanup, switch to
> devm_regulator_bulk_get_enable() and drop cyttsp5_cleanup() and
> ts->supplies. The helper enables the supplies before registering its
> devm disable action and unwinds partial enables on failure.
> 
> Compile-tested for arm64 (W=1); error paths verified by code inspection.
> This issue was initially spotted and the commit message drafted with AI
> assistance; the fix, kernel call paths, and build were verified manually.
> 
> Fixes: 5b0c03e24a06 ("Input: Add driver for Cypress Generation 5 touchscreen")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hossein Naghdbishi <hossein@naghdbishi.com>

Applied, thank you.

-- 
Dmitry
