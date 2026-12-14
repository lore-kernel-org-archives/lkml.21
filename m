Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255199;
	b=b1yaNBKhN2uqRyR+lc2hf9MLPGeRcxkEoJXaq8dJDJ6ZK5vXLcIBtfgpLbwdirTqxTjt
	 54KuGeMO6kw4cyIKRz1poypg3ZxQxQKjk20EhJQGdromtvJ3N6HvQnlI6WS+seZJRye27
	 dEFPJhkcfuIHxo+wsB6wMWA2kiSfW8ZSpu+hrtts+/qznYFXvMYrMa3a/Uy3BXk5jVgeb
	 NYbb0SFxgsijiX/ik80sC+wp1siTjiJmbJGt/TENFLd2IG01PfIeu5Sojn2yvd6ZEDeN3
	 c520zoMKdd2ZfHsvCCxaadULW+kuhaOAbooqJ2LfiqKKU9Qw/WC8mTY6/qAPp1zYT6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=NSGh+iatdPW3gXgvlXFDTXQYa25Ffd6ZOWKo2YI/XZI=;
	b=zF5QAdHQB39jIHzKtgZ/UjKerEgVBHkjBq90Ls+q8ahZlFn+G9jFZ+t5BWjl3wwv57ex
	 KC4iuNIQXcCP9oL93ctuYUJLwJXUA6AgBp21BBjj8YYxPYDEigKO8v/b2sC8UzV6B8/Tx
	 ycBk3Irs+1f7o9oq05tHIgTr+i5m14ur3u3k/TaMLVYK3E9FgDhA1143IrI4e6Z1RC4KO
	 UxKWbouLWFCs76pP917QR58nuX91aSMkW2DhtLHKS+zofHbvLWUs/k+FbYHxF8v+cZjgU
	 e3txOO0FvuYfWVZvtzRDX8PmJ0nB6Psp2g6LYuuW0oPbjyVtxw/fSbTO64VtmLXvnxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kG8EdTeg;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD9F606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD9F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kG8EdTeg
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso5891506c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797255198; x=1797859998; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NSGh+iatdPW3gXgvlXFDTXQYa25Ffd6ZOWKo2YI/XZI=;
        b=kG8EdTegYAcM6k8dBt9Sje6C7keaQFLPJX7DiuNrICJ9+t+VFC2m7XKdD2TxzDTiAi
         thduJxY3IWZU/9B6O4Ce6Hzkw6VUNWZckxohwa3QOC+zZvWb2BQ7iBk0mTWR3QLsX6PK
         6wZ7fro04J+C2lZt+lJoyxjlwQm+uyMFb1/+cIfgj5dcUY1pIPV6NGCuHyA0hAJpSztI
         ULp1TL4a35Y0hg+8ZHYzfg9+VSiF3vchSQikiqMbRa7ZyGC4ZYLrT/jdiAca+VS3dFUX
         ENU9W6ASB+2ogDTVLEutZmTQwu11efAbtdXkk71jAVv/L5qdkRn11GnPd/gqokY5QBtz
         ZgZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255198; x=1797859998;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSGh+iatdPW3gXgvlXFDTXQYa25Ffd6ZOWKo2YI/XZI=;
        b=tzwce7IW5CSIIqERqnuvtfyfnxj+XiTWXD6IDCXjQmB8p2VnPdGaErjrPyLmNnmz3D
         celzbPmpzw2gn9DbnR0MfRigDlNADocYxmUEYn+Rsa0SbsaJ7PFjesNIxDiO3mY4ucHm
         QuD4SC2CBn+mtdk+zWm2qyOK49p7yFeLBtj0B7U5l/HEgPmi2zPKSWQ8kHs9DginW90K
         ktOs0T9jc0iL2K/vcCTZA4JUaI5mO+1s3hCSUYH1eC8SY01+Jc0vj7vZ/kC0Vp12/U/6
         wW6Ifa3wmw/Sqf4/lJd8eJGJ4zbWU1ttxYyiWMRAgcezIYlSFBOa646gBvvkAJAw9wJQ
         B/Cg==
X-Forwarded-Encrypted: i=1; AL+hErGIIEtWKasa3hPtj0lQ0G4h05OpJ1eKY4m2g6eBgJ9AdT1nScpeCOAXa02RMbUzpcq8cZHugbVkP3FMLmM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/a9lZH4Exj7fmDXsE6FF+oVx+zJRLsf7Zi8L22H7IB71/KBiB6
	dUoiK5bMCwv+VRK1GPWI1bpIQWL29H00uFBAPrJeVIAfRDPfykCFViA=
X-Gm-Gg: AZFdTZfD9L43PYAkBWPmHnt9dKE9rTah6MuE2p3v7kN3kY0KKq8EIHMK45mOz1WFXEI
	lX2HwaeJIfm28wdz66bI4bn24ekYoUk59PBPPBntB13WrXN0MdQoVyggF+fli6WmD5BR1hXpf/9
	6cUAgxon10ALL7lmS3c4ynvfnfrxOJk9qGdNFb6KY7W9cuI0ATQvDEKxGBWo9JYwr6u4GkrJy5p
	eeugSkGvo2bZ725TUVwPgyf3lEKslWXIMHgDnfVwp0On2bDcKTHwg7nXyEpJBRTQOSBmgzqG0k/
	FfwH+JApX/XrI2yRSEXa9aFZEaEqUxWgmasYITiGRXeS6ar+54ndma8L1LhDSz6xkM1IbdFJ98T
	xEtgN1J2e7UrLw4xpJ+XkTk2H4H5nqQ06DWJyLJT9Ydb9sySM53omZv4wJMQLElsZv36Ui+7oqu
	ar0AHAZfOkiqPhoJ1VeR1JcJIcb5ZY2EdBWOSXMlTRw1qeyArlF7jH1q7sdyxP9N0d4n2JHIeb0
	GF9hxOiXY8VHCX+ZMT0zsx/A143JcsxM7lqVnZItqekBLNYCtbTyvuyztn7urtcMRYDhVTTICFG
	uc5yYNVLE7b7sOFKyvFsrCMLFjn4R2+Qg39I37LSTQ8cpQ+2i0FwSU9TI9+pEfGJGce7d3I+PLv
	hmhk94POcncIwFMMAhMK5Ab+S
X-Received: by 2002:a05:7300:6c20:b0:389:b0dd:7f8e with SMTP id 5a478bee46e88-389f63d1b92mr9380916eec.32.1797255198073;
        Mon, 14 Dec 2026 05:33:18 -0800 (PST)
Received: from localhost ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm28508277eec.3.2026.12.14.05.33.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:33:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 10:33:12 -0300
Message-Id: <DNKHSL5QGQ0O.1UBB076SGFSOY@gmail.com>
From: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>
To: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>
Cc: "Brigham Campbell" <me@brighamcampbell.com>, "Christophe JAILLET"
 <christophe.jaillet@wanadoo.fr>, "Javier Martinez Canillas"
 <javierm@redhat.com>, "Jori Koolstra" <jkoolstra@xs4all.nl>, "Shuah Khan"
 <skhan@linuxfoundation.org>, <devicetree@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v7 0/2] Add support for CH1115 Controller
X-Mailer: aerc 0.20.0
References: <cover.1795008752.git.nico.antinori.7@gmail.com>
In-Reply-To: <cover.1795008752.git.nico.antinori.7@gmail.com>

On Wed Nov 18, 2026 at 10:48 AM -03, Nicol=C3=A1s Antinori wrote:
> This series add support for the CH1115 Controller [1].
> It is a monochrome dot matrix OLED controller that supports several
> interfaces such as SPI and I2C.

Hello!

Following up on this patch. Please let me know if you have any feedback.

The issue found by Sashiko in patch 2 is the same as before dismissed in
the cover letter because is a false positive.

Regards,
Nicol=C3=A1s
