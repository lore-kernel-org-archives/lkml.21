Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632629;
	b=uae1l3VK04U1e2Ou0droHCFCVUhIWlWO0qjTKQ0Ylbe+DpMOJtul1kdg/WubEP3P8CNp
	 7o00Lm/HeK5t7Gxl0673wHU5N92I0fB4+PlJMS8Hm5n0XwaXFxQemoR8faCbhtPaZkxkW
	 vDbyYctmOWr/TAc4K7nv40tCdu2yLqRYt3VwnGfejubf9ZM3b5mfafNSJYSVq/0UE927D
	 W3h9zI28NkmFA2i5OPbK5SWPFi+9KbYooU99fdxxHyI0gxudP4QzsmUq21Jb5r4QCs/dd
	 tWug6PZJP4OnkAZ669hC0rbDq7KzcR2upxIqNcOaUKUMLDk1nSsovfIS7BVJUVbfDmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
	b=A2rBotsxA6S4Z1aaSIWI0FkAbEOKQjxJTkJXUAGpsKkRgUueKMOGy//k+O5P+Bwc2Iqy
	 iza9cpoXBzI+CFnr8Zxq5TkTZvA0F8z/ZXHp5D+PNGocnHh6ukQBUzcqFTICE63nhKsC4
	 C8LCrIfrrDsPOkCHisVCMx/QW604wjRwLWzJgnUSQmD11RlL0vyXA4Ip9GCMo5BTkzsQj
	 X7nuiuG02GLnQasnFJjUxrFqPbHI8Ik139B45c5vS0veTDahO/CwLOfoD1QRhWRfq8LJx
	 KSJWIlopvt4QRkqsYymqNjiEGJPAcBNzQfilQHfCh6Pf3n1SaYaRC5IIj9GsJ1cxQVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIancjhG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65467606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65467606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIancjhG
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-5844739439dso73564b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:23:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632628; cv=none;
        d=google.com; s=arc-20260327;
        b=nbKQPcHts//jEOVOHmxPWvCOfTlp7TYw465/QDVNTQdeBLytj88+BmCVCTaqMjpW+R
         KTCf66C7fSqJtx6wfP8e90ZtJ6x3GfWfmDPCYUJA1XbbVDvCrEcitX0kMbxO3Wnaan/G
         cSga3EstO2JoxkmrehjOr3kP/h6XNr2IhjXfYM7awdPoQBJDwToNDEFyA9COBDXJYB2y
         bjF73M9n36zkgL/53D0Y+qqRrZovrV/IzgHcgigoZ7knf8BWANr8+HabENCKj7rY8L4F
         pP1BWVdt9wPqMJHccGBDlZO76532YTnRskk6fFv+XOHzHoViZDCfyDWq0XRe482ZWt02
         yRhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
        fh=8f28Dvll60ypi5GxMjgQpJ3LRAnOUUTpCYStTaUh3LY=;
        b=roR3QjebXqXOKtQEvRMCLd1/B7jcFHDTRC8VbehLPhmRqSiJkfNP7+YgtOyuKun335
         bFsNLIF/0RDM0uqObA2FiKF3oi22ymCJFNnrt8hbyiKYkO0zoXVtt9JSjB2qn2yiE7wj
         /Hk5u9zoWcH0bAXi/n5PmnbEohDWZjcvjK9qM21PkGvtvDiZiFVfb0jWOV24HU3XqK9a
         xIjc2ecbJ8VA91bF7NFDhrxvhtz+Y1sqplIL0HnyTZ4iUcE/hf4AEmx6voEbDPHprJB0
         OYbpXYTywc7K/CVkvQrWYlfGuM7bLh/j7CvNd9nGG2/v6J9hfDoMhC+yI7uKPhdbPOef
         w+NQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632628; x=1798237428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
        b=EIancjhGuMknDa1AtPwtpNJs6IIHPvN+TyIqIqc6X1ab3PGajPj8au5ZBEPmA6Y//p
         U7rY1iIDxMIaGQooxEeWePAYtR4R6B35b2nbpC5OG7txk6uRWHvl9yyEgfxub0TNiI4q
         Yds06f0zcuO6W4JYoYe6da4FUvn4DWP52w9eOc4G+B/cTtqOH9YkgCpjBi9Ka45//NF+
         lUHO3ELjwsZQtYpT2LQ0fm+xgmqxCGL5Cj3VAS7mbpfDgZALt0mB5gYnFrfkeBF5C9FC
         0CY2nm7NsnDZ4PoNK/l0U6I77/3O2oDCi0iofgBuhwjE5JSSVlHlyKsTM5Nwrqq39Nml
         an7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632628; x=1798237428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
        b=JQJbQz2NY0BEQoe9hjKPp8lY35U9G2fxhQyygJ/P4YAe4nRZcphaDPFXqxcoFfjQ3y
         0POm6tj3FrwjLSmQviu2bwexPAqCfippV3MLWZV2bd+bPty6GdPglI6fY0oCZ3xQQpiF
         rCVJyBfI2k3jzG+D7Z5VYy9DkAQ09O9bvZNbq9d8ZkFTKgX5gIq0owsdzBdVygXxZva8
         nHrbrPm+BQz7e/yTcsD13fuiKTZlXeccLgRSKE1/+RyDfePvupyNUbIcWbctotDfn1+T
         ChPZT/b2iMgt0rb7swnA9RRSujOys7U4tDHlLj3zp9OYqqZNmsk8jIkXYjn04l2SyWB2
         DFMw==
X-Forwarded-Encrypted: i=1; AL+hErFTMaJjV5ofmeb9JegzHAvxmSXGckmiugfhsEvuOR0pb9foPpwm4Fk2+uvx4WPV65OuzFpvldgXhuJTYfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuyi5v0x4pfHKnjSjhXKkpsxC7mj1via4vnd71MczHYRxjY+FM
	GpJvVGLJ6OYpCaiz8JHPMXtCeOu4+1Zl1fsiBhCjZ36Ejg6auNWEllKcQaoTqh3+yEdrCBCWQsT
	s6DHEDII4MudvzruksrBKMqC4t09pPr8=
X-Gm-Gg: AZFdTZfOiS969Byakb3cUgc3G19d3QWfvb7F/LmAn4SUNeJ6QtwJ1+ZY+wvTtZqqN1k
	Q4PWm+bbQ6RcTwpJXm9P8t4KVfOUF/8t1ylZIEjk8yR/VyNtuG5+vkGgwKzMFqQg2lK2d44TmS9
	VkUy7xDVu9uPfqZj1mR/OcR2wy+KN7vCq7igRoSPSWyTrllXWKf44dLwbtORp3bEkyPpVC+Sq8z
	mdz8tGBq9BLuH0F+ldztzEYv5fRdeFyofvBb3KYwZVwPQPT2ECot4iANLD4PwWOMzdZ4YLoJlNG
	Pw9H78r6bzutV15wsgioeCIorR+hRfmRO5Rrt7x0oOZnugt8l7fVXEAGWDhJM806I0fRB5DZ7+T
	pDNkVpsA3aZ4Pgan45ffLVZJ1TBfkTN/CuBDwg9olRe5TKcHMjWPmry0XjRbT43i1ZGp3uhv+rg
	==
X-Received: by 2002:a05:6808:150f:b0:572:f9ab:c2c5 with SMTP id
 5614622812f47-585420ac9cemr160806b6e.4.1797632628266; Fri, 18 Dec 2026
 14:23:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
In-Reply-To: <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:23:36 -0300
X-Gm-Features: Aa3M54romznDVAcA7ckhk6EzVvoM86uPJimPuYBOLCfn4CkNI9n1JCY1xiezc4k
Message-ID: <CAGSyskUPcTCFvw4KbCNC75pgopoR1X2FfmgjMvsON0Wzm=WXPQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 2/4] netconsole: show the console of a target
 in configfs
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> The console of a target is called netcons_<index>. One needs to know the
> index to find the target in /proc/consoles, or to set the loglevel of
> its console once the per-console loglevel series [0] gives each console
> a directory in /sys/class/console.
>
> Let's a read-only console_name attribute to each target, which shows the
> name as /proc/consoles does:
>
>     # cat /sys/kernel/config/netconsole/target_beta/console_name
>     netcons_1
>
> The name is chosen when the target is created and stays the same for
> as long as the target exists, so it can be read before the target is
> enabled.
>
> Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.=
1764272407.git.chris@chrisdown.name [0]
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
