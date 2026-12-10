Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925295;
	b=bbVzG4o6f/mT4sh/uMXcmmcw4B/9h/UJDeHsSaM5T5o1BAVaK9mWjm9LUZOXotiV5Ylc
	 uPNCfLs4oDB1q57MY9rSfPr82+NgRWXcWYh3QUSnzShb7YxuxxKpPW3tk/GOiW97N/MI3
	 xqTgFHclJhZtxK58JwCULa3VH1dVNaob/nFWPByNocBaolV4i611m1LEMgAXQ4f7A9WeG
	 /XM7XYndMB6Te9xZ4EJCS3q05jdG7aoDrXdQtYJEwcxnEro9RcCNm5trO4jvkCO29qktT
	 AgaqPKXkgomrpwD1XYHwVJyBaN/Hz4BfMfyi5RPYmRnJKkDaziwjzM3GJxaBKuaTAUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6AgGrJSjVzZ5RSxx3acVOKrZDDESDE93n3XPsLlglxk=;
	b=5q15yC/sN9+mCma8g10Arutav+F4em0ld832P0/ZxGjUVG0ixVK30+5mjBpFRJmSlNsn
	 KarnDIJ0t95D8M3HUBewdjcaQT0CMRCvJjR9Q58t73vcGYtgX+tSjavAYg2jIRWfmM/UM
	 ULJmDhZsjh3lDuFxUjqw4T8TOnX670WmOojJPQsMzZLcdu4kqyy39BNyjsIvsy+bF67NU
	 pbLTHJG1OXx4OyqbzVlSQQ3kCcN27rfFsjUkUQUNjw0RJ5pdiwONrFkwDSk5ep9OVIRLy
	 S5+XYfqH0+MjsIhybO7wjIkqGKCiVtBBrKOySpY/RSJlSDnfjm5XjnQ/jil8tK/kHpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oagt2GWm;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6921606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6921606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oagt2GWm
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so28856f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796925293; x=1797530093; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6AgGrJSjVzZ5RSxx3acVOKrZDDESDE93n3XPsLlglxk=;
        b=oagt2GWm+UpZ5sg7KBkxSP6W49GBCNEm5COHKS0i8rqrfy5y5aRUasWSl8JKHJLHQW
         p0xP2q9uwb4kG/+GPNX2NQ5Msvtb2uVYaxh87+/jHpIQL2yskpxCWTJ9vyZTxibjMW+j
         7COppYQ0fimtFdPxNYZ1cOYGLApGoY7osS9xbCZVIZgGmNVm8xCNunIgZIO+qYZWubFU
         SYamcCHbmWDcpS/Uht4I2W7jqvYAPRk95mDEvd5XF6OaowyvK9OYV7ku5MkZ6Ln+7Kpq
         UkT/NKmsBz2Z2sIDQUvdmvvejtIcQwMsi2/nDz3dwo5vlxXRmaH8fNn5TTwcHh77G7uS
         yPyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925293; x=1797530093;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6AgGrJSjVzZ5RSxx3acVOKrZDDESDE93n3XPsLlglxk=;
        b=gOE/UY4qDgSmXlPthNy1yy6+QnicZ4Tb7vRaiEBoVwgkitlSVzz6m48MKJ0IspZ+Sj
         2kmvjGGaKMw8OXMCpcy3R/2KAn0u4QTCRS41Q6nFYWWOCsY1Xcb3k+VD9qYrT2yUwtxK
         vvTqtaZrZ9P2UboMXxZ4Y+DNxYH8C4F8F41u1SEhMes1AvfGES1wuQ00eUyVzLcg22CG
         ETBNX1XmHs3ia2aryrNuZZx1QG911v81yfsBG+thQMF5zezkaq7E7H3xp0cqnHXnltzj
         Ue1bcabbQCZVaK79Wzrwyizriyp/01E0QtUnwruqpV6fuB92WQxJlIgPh9PoIk5pMi7K
         z/Dg==
X-Forwarded-Encrypted: i=1; AL+hErEXe1zj52PIeFW5nZAgYB/6U6dIGfonM258WecXuVpfiKUO7N9HdRk0Yc54RKf3wgAb3AkZj/mXNTvpt6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMX8lU18J3KCr6vOA3VRfHoB3oivkO12ah4agVXxdJtfPLONZB
	rCLLql8uj8nlWfCtHVDJR6LvJktgML00DSd9w0udHCUA1YBZcRQh5mqJiURVzu3nuZw=
X-Gm-Gg: AZFdTZei2knYNA179OjLdULKFqjPt5lvKWIwoCHx585zTuIWxizrOGVSj3J7NmfWgUn
	2NzfiOi8I61gj10HM+/DG1fJNSZwu6Ackb3J7w7hfot0YD3i2eY7VwAzXVEv99B7k4cELa00g2t
	I77Oh5mmP9a3MEy6V6cYUYarvlpKSex/cC1MsxMC2+h4jRyOT00Phzh2oEbgtiXgtJSSoWk3ReB
	ijfVIrNVFjjO4SLj+3BX0EaDoe4XdR1Slbv4Rr7gMELYidtGsjx6er7ScHz0PZivXtFdwD2lDH4
	XqwCyYDx2w4CmJjmd6m2NuTbLT6xZO1SDLdXCK9+UW6ppxunEsCzofB8J7CUw5to9su4JlyRGA6
	hO8QrXPcp3zvInqq9uO/ar561ieiTyeGgpZLRBSz9clEk9STD8yggRCs3bvQ1dfjfh5x1t4kOvO
	Kk1LKXzVriE9oigI62FApUCEHFkQxczTL0hl83HfK4wOIoQsUtH+A1SzYCp0FCLztbUryC4MH5l
	eFuX5S0OIT1J243T3Mlhc3tofCLCOJx5TT+WMwpusz1noL87EtzuPHndKp6ncf86oamYNyEo5Bi
	OZUlzHzNxnw7HZBjkVev1YosC/Nra7i7PkHYDr1klyHYnnDOuAxNYr0zJ6PRCD3nFBBnWrRBw/y
	Vnx90kcg5zFvepGaLZcWPIk2KFAkA4BjN0h51HQ==
X-Received: by 2002:a05:6000:144c:b0:4ab:7c3:101 with SMTP id ffacd0b85a97d-4e0496ec265mr10899286f8f.22.1796925293053;
        Thu, 10 Dec 2026 09:54:53 -0800 (PST)
Received: from localhost (p200300f65f125a08aaf95971aa3b7ddb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:aaf9:5971:aa3b:7ddb])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e027be5af2sm11725784f8f.18.2026.12.10.09.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:54:52 -0800 (PST)
Date: Thu, 10 Dec 2026 18:54:51 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: =?utf-8?Q?Beno=C3=AEt?= Monin <benoit.monin@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jun Chang <jun.chang@metanoia-comm.com>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Randolph Sheng-Kai =?utf-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] clk: metanoia: add MT2824 PLL driver
Message-ID: <axrnIUZ-_x0VtfMG@monoceros>
References: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
 <20261210-mt2824-clk-v1-3-3b9858947189@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="tvo34poxgfxcuzb5"
Content-Disposition: inline
In-Reply-To: <20261210-mt2824-clk-v1-3-3b9858947189@bootlin.com>


--tvo34poxgfxcuzb5
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 3/4] clk: metanoia: add MT2824 PLL driver
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 11:57:34AM +0100, Beno=EEt Monin wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides struct of_device_id with less
overhead than <linux/mod_devicetable.h>. So please drop
<linux/mod_devicetable.h>.

Similar for patch 4/4.

Best regards
Uwe

--tvo34poxgfxcuzb5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsa52kACgkQj4D7WH0S
/k5cNgf/XWMTnK5VHnqYW3R3nzdxZhwSL3SnLi9ayb5WDp6jnF9T4t1Cui6t8xYA
+0zxHe9KEHU7fWnvzbOrfywRgFHnDF9o8XoJsJ3bUvinURMzyWLEP9ZbHOdtumsD
MYS/rE0WN2JG8D9b/xHRUFMnRQLo7E4eyKgzu4inLTJ0Ayi1/UOs29jzLVB7VEuJ
QTl3uUtgq4M8IQQBkPN9qr6K2Fk9E473xL3c7CWo7RlA3Nd07rHHg0gPwj37yS45
+/qe1gl6Cy/jBxiY2MUKVOKoPGMrn1jtv8KpVAO9CtJNpUdWYFnjKrqKOx96Scm+
NKzrCik8IgXoMe85Kv1JR/g87W+e7w==
=qm0B
-----END PGP SIGNATURE-----

--tvo34poxgfxcuzb5--
