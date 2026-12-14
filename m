Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284970;
	b=fZnNwsumoLELFZARvbhKos7xW8D1ZFG16v+KQsegOeEjnFz6l0es3Ot11dUrLYDc723A
	 dAc0htB0Int43MCGmFqRX0KOgOnll4d1c3bMt5ITDJCEUK0+Zf4EkvKmO6eU7cE2ybvtm
	 1TfVcedUATV9SEk/JD7rmFaU3lCNEGFURSHcQnNbljDcuVMc3FJtX9SYAt/qiLkZarAj9
	 PEhlN+eScXccycHT1TsrFskEDI/yGD/d/cUvfCB5rUSVSKADTnKqRB9AYasSTYjScnNkI
	 kBh/YKQBkCWBB3g5uxC8HaGjUPkSlbXwcHwNwRa/CopVhIpp2VjqTeJafsYxryNzA+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5skhEbeO88C4UtzIfzSXd3FaAjBi3OpMIZlJH59e2Yc=;
	b=0ILn6JXmwV//v8K95Y0MTe7nw5DpUzi7QSAaA0slbePXkcijM1Z7C4XBg9XFBjjFhK8Y
	 bv7zx4+V3+rGvzYQ1oGK3+1s232cdyOU7BmFV9EkFSmX2KciMg7jphjayr+gEU75kG/tW
	 FAsVa046U3rlwmpT+671rEBv+ENjU8S6YjCEMehzdW/w5wMJDEhSpvb+8NCy+1Q6gV2pW
	 kd2E6/UQK4Im4Q6lLqjIqRXXwDuBcz8KfsgfU54lNks2O9g+eXQXANvZS+IjO5esQaVoR
	 CEmXEOhS7hSLh7tMzK15WqubXzJfKbtguISXXcc1ySpn1PpNHZYsKB1xKMk/EpwsB4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z9OfKwv8;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7F8606A337
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF7F8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z9OfKwv8
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b608b74904so103481c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797284969; x=1797889769; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5skhEbeO88C4UtzIfzSXd3FaAjBi3OpMIZlJH59e2Yc=;
        b=Z9OfKwv8Vh4cA0vnO+0YASY6VHU+P7Z6SalscpDdKQdPsD/lFsFaeK6zZHp8IkwqnW
         lLPFAdRqRWFcQZHxvkKeLYeV1xPe6MSebk07X8QCuKJsjUGfUzh1T0+WBFOGyXPZlGcG
         z9rTFW08oz/1AtWT/8b9rstzkS5qZZWkEHEY7KnGsD8UvXa9mCNmxx1huQGhZjz4a/BU
         AV3UwsIflYm0OJClRcAlF7yZQbFVGWlk23CHhXhjwSu9YAjZVcF05KEN+9RdoqbyaB9t
         lzQqHn6Ae6sYOg66tJ2kh9w/MgpU1OcdDajhaEx56FzhumyA7uB/uZh0fxWDWKXxra1Q
         XPTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284969; x=1797889769;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5skhEbeO88C4UtzIfzSXd3FaAjBi3OpMIZlJH59e2Yc=;
        b=zIsfOradbNmri9yH5VS1BkALi6EGxG+cOSiryIxdWTHWIckDC5DbCfwEh1bCcIEAE4
         RVUcaTNQgXqrWTQ4JSo6xI1qksQdHpWT7KRnO6e/dphET0kXzdL4k9RcXNOOfBdO5mYo
         Yzq06Ld3VwaeJ7fHN6Eke2EcFZ8b/G7jvHwBVPSbpehI44uipSNdxiO9nahUWoYDq0Bi
         UBSLhNAYGHsR6S0cG10shyojgxAcRs6irSYuTUQ8f1lxbwpvcwiCu9q164G16V3+19+v
         EbgglujAtDk0gj0RtHxfOk822Q1uVeL9df99QwEl5/IddFmolaVBQjs6mrXqPRreiwBg
         9V8g==
X-Forwarded-Encrypted: i=1; AL+hErGMHFV6zcW04vQxBjYCx891VSZtbPmOva2VW3I7kQFYMPZ5phSu2DcPo8SsoyCTrfPvrHld7vnpiRwIMwU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UpSmfEVDp22kb66VEnc+aEE7D4+MjGn9/tgvv2vaClb1d7+wy
	G0vArC7I7ZrR0Q7naqfyUnwP92DYFag0HBRE3h3u9w67/helg11MzI+zn+nAhEhoYMIkq+qaqwM
	v4/dLqn74qQV0tm7s53fi/XbZl8FWsA==
X-Received: from dleb18-n1.prod.google.com ([2002:a05:701b:4252:10b0:1b2:4da6:71c1])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:4188:10b0:1b5:9c35:13e with SMTP id a92af1059eb24-1b6252db6b8mr5349720c88.33.1797284968528;
 Mon, 14 Dec 2026 13:49:28 -0800 (PST)
Date: Mon, 14 Dec 2026 21:49:26 +0000
In-Reply-To: <72c5cb3c00c0970eb6c82f22dbaab540659bc1e8.camel@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208002704.2542659-1-samagazaryan@google.com> <72c5cb3c00c0970eb6c82f22dbaab540659bc1e8.camel@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214214926.2222005-1-samagazaryan@google.com>
Subject: Re: [PATCH v6 0/4] i3c: add i3cdev module to expose i3c dev in /dev
From: Sam Agazaryan <samagazaryan@google.com>
To: Vitor Soares <ivitro@gmail.com>
Cc: Sam Agazaryan <samagazaryan@google.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org, 
	Frank Li <Frank.Li@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
	Asutosh Pathak <asutosh.pathak@linux.intel.com>, Vitor Soares <vitor.soares@toradex.com>, 
	Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>, 
	Bart Van Assche <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Jorge Marques <jorge.marques@analog.com>, 
	"=?UTF-8?q?Przemys=C5=82aw=20Gaj?=" <pgaj@cadence.com>, Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, netdev@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 2026-12-13 at 23:04 +0000, Vitor Soares wrote:
> Hi Sam,
>
> Thanks for picking this up and carrying it this far.

Thanks for writing it in the first place.

> Sure, for patch 4:
>
> Signed-off-by: Vitor Soares <vitor.soares at toradex.com>

Thanks. v7 will add it to the i3ctransfer patch, together with a
Co-developed-by, since the tool is based on your i3c-tools version.

> On patch 2: v6 is a rework of what I posted in 2020 (new binding model,
> new UAPI, most of the code), and I have not reviewed this version. I
> think it should go out under your authorship (From:). Keeping my
> Co-developed-by and Signed-off-by is fine with me.

Will do. In v7 the i3cdev patch goes out under my authorship, keeping
your Co-developed-by and Signed-off-by as well as Oleksandr's.

Thanks,
Sam
