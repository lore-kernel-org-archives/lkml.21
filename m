Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798064409;
	b=jwt1yi/zMEFsnSjtYNsPbKLXHnKGl4lTeCvkjm8FK61cU+xJJNqHwY7ivLioswIr0Ppv
	 k2qJUYK8o9Ef+vQ5VyLA2eFoEdDCgwq5cgKWkRYoktsNxn/KmejOlTYvnAJHaGcyCrvwN
	 sGJaUCj5m7u8S1oURpdxVzhrMX8Qqwnv96hONj3n8/Kb1an94TUVKjE062dDHHw79iH4f
	 xJ45JpDgumuPVoD1d+xJJeXc3WYwhuCZ2Rjuvr2X1l0Kj7B4z7RaQ7HT1Z5VOPO55M169
	 7yb0T+EHqJUk28a52keUxLtuWeaYl6xaZT9yZIolY+0iM6or/OYlKyWPBOYSDOvJBwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=I/8zIaAjBx724lMB9HpG6Dv2jDvMY2aRgs3GOpTGet8=;
	b=vNi4pJGUJF/8uJUQhbF+CqGIroc5KTV6kFlMwBvSUnmYLN2Q38uyXSSZUsQLYmtQNyGq
	 VdAOd6r0mo5BmPwU/segbEOQYRgX6TumBNqV5r02tSbGgDPLnjq/9tAgF/Pdw1+wUkuHe
	 09j4Sr7HI4ZBu6feCWASWtgE+T5Z3NFSe+c0Jyl8YDK1XFqR7gA61E1fWsV2W7bdssyiZ
	 tGywSOL/XXPASwVsBZ8kd4Ab9zPKBG394WpVK2hfQUrVa80VPsprvVoy4/J/eHM/ZYYCU
	 KNMR5W1EHdIxCsnWn1mU9qB90W3EBA9fdgnah/NRwnc8rmSDCOH8WAV6Ej/y5sICVJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N38ceDbW;
	arc=fail smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C26C606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C26C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N38ceDbW
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso1279796b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:20:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798064408; cv=none;
        d=google.com; s=arc-20260327;
        b=B5IdXcXbIAUhIIg5UaWl9xaFAwoi/1JVtux9V73OFBJj8kL2nmuLZcGb9L+2VlrsZl
         v5CMA373nu5Y/fNooQnQjsJiKQZf5GokaACdns6mx01ir+vb1ZglSIewWT62o7ZxMDpE
         JFVIJthGJQDrff8bzPKE+mh2qG+74tkIsWm4ONkmKhRm5e4R8ACuwxg6xAlqTO4gcsRt
         9FR8DNW03JZaBb/Gs4SYJByzS04Ij3uBruzB0D60hlWcuTDw/pE9TKfIyRLqqtSKnXra
         TCWxoNVGlwnmBMHg04xhCBE4m+GQOvZJt4jM98SCxycHR8efIw7WRZkdvKZtAc+mNJ5K
         MXUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=I/8zIaAjBx724lMB9HpG6Dv2jDvMY2aRgs3GOpTGet8=;
        fh=7VtTtRgy1xAfdLAQh1wtdnfnlcYUBMdPCuphkmfnt6o=;
        b=qDniIqM2rOJGhX42odmO4C0VjzLgdBu/xwk2P0YcxzDmurBe3imRAcGHwdMmYxMW4X
         xR3mB9Po8qC367/uCO9BKNekL6x56K++lfOjzpgMNGUF4po0BYTF28B8X+eUNIoEGKAY
         fdzmSSX0LV000OW543gdfJlKgpWrkIWgXBaZrfEl86/9Iclo2gjJG3pWA/8qnFmwX+0J
         8JoS7x4/zVFlrAkarZYbj0orQfv7jfBnHC8u4iqyZvf6XLK013O6X0ki1EPWQUnAhpld
         KMRyaHwlnIXgdXB6HW7Hj18eWcMCUl/N2prvSKYtgLNcrGSAivtc6qwIOXO12LgT3Uau
         EPlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798064408; x=1798669208; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/8zIaAjBx724lMB9HpG6Dv2jDvMY2aRgs3GOpTGet8=;
        b=N38ceDbWJbRn7PCJMD9d9VP0/oY7TDg8TcBvzVmqqA97lYqPDHMjNp2anjnQWwUak8
         K9No8PNLl1dqD/fSnz7FT6KG6YAXBU3U28ObvTcNU74ml0cZxvJ5wvZtwG35A4jQLBHY
         4zabhPijfFkOzA5hAQPYnF4YQrH/4C3UFnlYAvasSLf8H4HbShlZAjuYPfLx8ywqcULQ
         1jwURLmkovFOx79t72gXJw6mxR2yGn4/hlCeIklOMQv2K2pifiPtqOsGOQkHrN3IbV6S
         3YAJXzzzpMdJ215HGzFHZqNkap6IyCeed81yKdlNTYhIC7xJR+NFfBZtz+nLhUk7TKsF
         rooQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064408; x=1798669208;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I/8zIaAjBx724lMB9HpG6Dv2jDvMY2aRgs3GOpTGet8=;
        b=mArToRFzOe2fsCQ9uvTHwbWmTqCVrCysUG1XLnPYCkv5X1BRAVkZiY74N4P6zoWHT4
         ZHLNupiZFP2HdCDQhVvhJr4WQgqKUTOFRZ1zZNeFniliKp9k7/mKtJyJSv0P2IRQs+l4
         pxRoxseMFrhMw3cWuuhpEB0Pdc6Sexb6vGR+OL5/hQf0DZn+UsbXatvtm9nKUknpD0KT
         fYpotHGHw68mNDGzZPFtlRzQjKJcvHphq7wnk45QGcfdz7385USjeU2FMl+W12O4hH+1
         cKnZ+1eYx3GSeuRYIBGAFa2Bt20z0CsFsMnijQmacRbjJ1klXcOnCMiUUcwLOYg7OCA8
         5k9Q==
X-Forwarded-Encrypted: i=1; AL+hErHNYJdpocVRLqVLy2lSj7Bwg3zKBTUMaUJzOwA1b+VNJRRsj8gIvC7JpuwmYh2m6EUJ6Q3FW8A9shIVgX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS/RoAMcWsO2bLj/KlVngSi7+igF9I8b1h8cX4LS1Ir52XA2yE
	ZHZs1TYoQA8jG5jvWZodIAbqQD62CtWVNfh9O7t8EOfvIJRkWPQUesR/FDHJv00zle78i39d/dr
	FzTunxZImoNKYT+jdXTdHoWW+wPX5zZU=
X-Gm-Gg: AZFdTZfGhd10eAeW7HocVSB5qidcYVuFzZICCmM+CEX4lI6cQredU+jJABxqiKKV0o9
	mM2F3Ute1UWTCA6cF2066Qx9SmYEqEcocfgfiSjiPQKjIB3Zi1Cs3jaE2/w147eGxEIvubT2iOo
	X/JZWiTpUoZvGTHfX/A7MdlrcKw/iBlw6avVY/alnDg//3aVYANKwvdio+4UXBYEGSWWbYk8vnX
	WMlnXOQNx8z8+Yfbl/XX74NAjPu8L6hN8UxhGL2gizy7g1Uh5Ys15iLWuxyw0CyfngOUoz6zVKh
	mzptvu8hJ78Bj6KT+9MZHcOkvLLFtgORhoLKokbY8iAYtmQR+RZpPMD9HyIS0b9RieYkaPgxQKT
	tRY7rElZKyT5LMOVkwTmcoo6j5P7jJ2u/V6I5P55zDjgCAndNHj1ThlG+VcmBlXgAeQ9YLi4G05
	7IcW5sAp3V5J4wSKBGSANSSJlunZf/hn5nJTX606c=
X-Received: by 2002:a17:90b:5291:b0:3bb:f411:b285 with SMTP id
 98e67ed59e1d1-3bbf411b4f5mr2496825a91.39.1798064408529; Wed, 23 Dec 2026
 14:20:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222145312.54636-1-soovwv@gmail.com> <f86abe388df8b1c260e6c9b21f120416bd1735e0.camel@amutable.com>
 <CAHt6fQNAdLg1vewGw5oZ3n1EpS6ZYKN_L5=bFnZ_-J=hdDKxZQ@mail.gmail.com> <cec8279c7ee66173494dbac3829a4ec7c0fe9d1f.camel@amutable.com>
In-Reply-To: <cec8279c7ee66173494dbac3829a4ec7c0fe9d1f.camel@amutable.com>
From: soovwv <soovwv@gmail.com>
Date: Thu, 24 Dec 2026 07:19:57 +0900
X-Gm-Features: Aa3M54rbQ65yljqkIL0M4IIeZ8Nniln5bydDYEeqergFKqiSUphNatOknHpxhqc
Message-ID: <CAHt6fQPnhb989_LW1hRmrfQ3YxSxBivRS633m6wmqOaE_D9uNg@mail.gmail.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
To: Alexander Mikhalitsyn <alex@amutable.com>, bradley.morgan@linux.dev
Cc: Christian Brauner <brauner@kernel.org>, Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks for the explanation and the link.

I sent the patch because the namespace ioctls and pidfd_getfd() return
-EREMOTE when the target is not visible in the caller's pid namespace
(ee8323fdc827 and 0a5864ad213c), and setns() does not. After reading
your comments and Bradley's, I do not see a concrete security argument
for restricting setns() at this point. I also understand the concern
about breaking existing users, so I will drop the patch.

Bradley, thank you for the review as well. I will sign off with my real
name from now on.

Happy holidays!

Best regards,
GeunSoo Son
