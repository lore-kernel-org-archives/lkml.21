Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967114;
	b=W/l4qnk5Nu3we3daIOiSpde+ZVurO1FGyNMr2IY5PPzjSC2bT5cUjs0Jqtz6XxvnmQVL
	 lagRMu03JuXu2Av/HNYes+icw9ASDkODJ8vy3jSnN2+coiup/hneltqEb5ofjtsPwvPcn
	 eTQoEuzpW7/ufr8BrTHsNcV3ZMbZBsDaxaWvmNqIGhErWchOGIbhgEq0omDinKlhumO5B
	 cCrvKyBg4a0xVYX/Ztf0MnRUew12stsg7UJYFSQofLJhBtymB1ExPSTAK7/5bRDR+F3TR
	 sK2UPuozWeEECNdRoj0tAt4GOS0vnFe59zgZQ/S+LDK45RJNf/KUF+/Wld33TROJZSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5IX8fbOejBxQ8M5BbWY/WKCuEdcwAaJf8m1nRYW5NBI=;
	b=T1Iij3XyMd44Vq1/RqiBTPSJPvRZcTx3AgdtjkzJdFJD7QihuhUinm/Re9rObwjTEW8U
	 4B1euUrtLnu/JCi9MB8PyNNPJHNn3I/UhTbDgPNpznGZbQm+RCfpJM1CLj6oqcJxEMAsE
	 J6ZrHcw7NjlCZkZJEhhkvVNnvv0MCzsA5mJHYZMSuq6BUUjelmrjuAcrkkDhe2Y23SJpM
	 ar3OZgptM2K3DWVuIQ9dUvqWNRfTmDNT5F4daSx23OW0+eCv96TNy0k3+Ts9BddrOYysd
	 nxemahnyOIWGXQC1xvbwKSB7i099TdBnxTcswv9ZlnjcUm+G0ei+HyTy3lzUVMuSFOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=M6r9xiZk;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A840606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A840606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=M6r9xiZk
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso992532a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797967107; x=1798571907; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5IX8fbOejBxQ8M5BbWY/WKCuEdcwAaJf8m1nRYW5NBI=;
        b=M6r9xiZkXmN6gEP7/vXmOnZg2Adp9TrjsG6tJHTpihb5zdMiht75s5IPPdn3CCZMGI
         aRS8KEK4cvZWf4B1NbKjq2oNfXsefxY2sq4LwlLqCMPwO1I2sfxuecD/o5iK8GXA4NN4
         JJE3b7Dh2Y4+BcvkOISGbVGhIKAFu+BnfxCYg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967107; x=1798571907;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5IX8fbOejBxQ8M5BbWY/WKCuEdcwAaJf8m1nRYW5NBI=;
        b=dIxtVLRhdogKqon1HAUNxZJ3wX1ab05TkM+N8UU2NtKLpUl6ICZ6r/UIJD4pnsKRXj
         2TwbMw2QetOQSQy6F1JpUMOHmSgXxmSa4ZIctVPdfgI8a4dsQz7WoPvzoa9OezW/ion/
         g66dOCuPU6XETfwZ0uzpiIuVDuJGQVCRwgNa+pFTcrCW7YqyW26FeNhNQTCWdhHtGx1u
         041dFEOURw+Lg+NLwaNq6nbAFpdTdEpk30LkDM76Dk7lx1qH4gPn7XbgEb/w9yl/PCLm
         L5mqAUMN/uJMhZmSpsL4/ngkPWhiVjzH8uQ75+/EHMbe/xeYF0yF9WO4a2HlMy6bEYKl
         1B/Q==
X-Forwarded-Encrypted: i=1; AL+hErFAhgl0WZCaWVEAGRlLbpvubO1dLLVSkbRhY+3a2zNKORTRvoGVTW2BWl1WC7QFfUasHjULPJ50yTPUIuE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0y24Up3x2xYTj30dhCr9mBwXOaBAVKmXXK/9XGHAGaVtCLlKZ
	Fss1h0NHeTh20e+gN8cbQebJwMGvNCDsb1FuyVGVjljcjI7i1om2+FFDBMEylUFgAEAjB7+GUwL
	nfkihS4c=
X-Gm-Gg: AZFdTZdEkEl9va5B/sD2SmChoD77/0NG2cBf0bB9PviR+7oTtseLvRYvTdL9rEsXc9p
	i70PlIEGpBo2Ju+/2OpmGHTZFs5rvXS6YACAreX6Yz8pzEWkpvQQU4BsZZ5xizvtlTRrTi8JcQX
	HuUSMzq3TOVQVmMkXnhOf72XXfrQj2ZHNnncKcRrPKwTQoAF1IprjjorTwLsHXdEyzzSSa2yNiH
	gKN+Slk4koJnBHjzQNzaa8+YOLl6pYXgRBLVrX7xj04jqgFvdKvLNPAPX81mu+vil/71VfVdGqJ
	W/BVu1LVJdK8yxCHzwLnzLty1bkYpwamAIQlK75ekDyDCMmQmSTma7R456mzZhazddLVxKfkXat
	piyYsO8p+BARkkaWbrp4q7gShUJjPJpBiRViXTdTV6Kbkqs7gEZ8l5dl9O2zArmXv8+15/8tYTx
	k+uvQhy5zDvsdNzkDlWrXriDJmH4fFRzJWtjkkXoXdWsUUcod4vNFGGLxQujRqe2Z/NDoGpD89g
	9V2RKDjD1Ts8ub0eKXhCFWpaaDDfMxNyZ21ZN5P2pjAe9E0lzip0788JZ7eZl9v+rSohJTm62DN
	+uBTC6IUUfxgL3Yn1GlbXHrwbC4eW0mrWt+0tFinlVO2lvaYt1OsSTf+OzamysNCBDtARwLp4ss
	6h3HyZrASuSiPkWP4/fSanO9h
X-Received: by 2002:a05:6402:4594:b0:6d3:641d:c2a7 with SMTP id 4fb4d7f45d1cf-6d3641dc3e2mr1643626a12.5.1797967107061;
        Tue, 22 Dec 2026 11:18:27 -0800 (PST)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com. [209.85.218.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm1950745a12.16.2026.12.22.11.18.26
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:18:26 -0800 (PST)
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c598f0c533fso171769066b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:18:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFTsrvwomOttCwwQxrPtluHQDHThXzLgTK18ycZ5oC8EjyD1tEYJ+zzI6ej5s6JHCDLqf4Xpj0N43zGBzg=@vger.kernel.org
X-Received: by 2002:a17:907:7b8f:b0:c55:6402:4565 with SMTP id
 a640c23a62f3a-c59ea93a1a2mr211016166b.42.1797967105991; Tue, 22 Dec 2026
 11:18:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DNPQCJPWK31P.3AZO40T4IEDG7@kernel.org>
In-Reply-To: <DNPQCJPWK31P.3AZO40T4IEDG7@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 11:18:09 -0800
X-Gmail-Original-Message-ID: <CAHk-=whwNAMN6XumJB2iovH7rtK-xSnTb2pOdw3SJ7u1M8cioA@mail.gmail.com>
X-Gm-Features: Aa3M54pxBlAMX3lRYYQTL95qVA1uCXPFkJeH66cEZUHW9GUlItorEm-Qf1Uf4mg
Message-ID: <CAHk-=whwNAMN6XumJB2iovH7rtK-xSnTb2pOdw3SJ7u1M8cioA@mail.gmail.com>
Subject: Re: [GIT PULL] Driver core changes for 7.5-rc1
To: Danilo Krummrich <dakr@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, driver-core@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 20 Dec 2026 at 09:18, Danilo Krummrich <dakr@kernel.org> wrote:
>
>   - Preserve untainted overrides for VFIO drivers, four UIO drivers,
>     PCI stub drivers, spidev, rpmsg control and name service, s390 I/O
>     subchannels, i.MX SCU clocks, Qualcomm SLIMbus NGD and Samsung I2S

I asked my trusty automated side-kick, and it said that there are a
few documented use cases that seem to possibly be broken by this:

 - vhost_vdpa and virtio_vdpa:
Documentation/ABI/testing/sysfs-bus-vdpa describes using
driver_override to choose between them

 - gpio-aggregator: Documentation/admin-guide/gpio/gpio-aggregator.rst
gives the exact commands

 - simple-pm-bus: its probe function has a special case for being bound that way

 - SPI new_device: it sets driver_override from the given name, so it
now only works for spidev

Those other cases may all be very intentionally left alone, but since
I checked, I thought I'd mention what my checker said.

Me, I'm just a monkey on crack, and have no idea how people actually
use the driver_override in special cases. I've merged it all because
clearly we do want to not have all those bogus reports, so this is
just me sending out a random note as part of me desperately trying to
merge up things before I shut my office down.

          Linus
