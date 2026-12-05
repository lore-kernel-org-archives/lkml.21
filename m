Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796462236;
	b=Rj40RW6mEB1qQ1wUgF9ywqpAyKRYDwc3JpYUZBNg9W6daT8tbofCkBnqWqf2Vv5tGLYN
	 Xyl1WXTg3S6CuQjwscrgyhouvi8mL5f2WdPWbl7iLBK37AipntER4XGbHyOrII9M6qf6f
	 bQPHhIO8XO0arQ+GeQuW6RtZU6j+qD6kXgCzaZCxs47TsnrvHwR+pgxCPJ5aGPNrl4QUv
	 uFIsNgH+sTfYAemSgQMYbbTs2yLWH9c3+5GnW1HGHRwZoxAitUH4rL3gLn87Btyfr30yn
	 WJllQFLB5w9olfy7YspxS4kqTnAOwBDRn537Cs0vsFFaq5gMrJDYx9n1nlUytz95nPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=WT9rTrIp7A5FegvYILv7u6I6NFPV7lNxB2qeUBu2DOg=;
	b=0cnsZaCR8e5DUJo8TyNSUXWJT4zPDAV75Qo/SVvwKnvOAb9KgKxhy616InDgrNzo3er4
	 WVeCF9hGPEdFpNyEcaJ3JhV1M6epg5BKydYgJid06LSBBoDfb2NLBAmE/JAZT4lgNmQix
	 Cr7tcmJ9zw8NAxNwecl7pgpIWutxuaDmWGQNDaoV5SVExhX55zEkchE0ufH6Bq5n8g9XQ
	 uDutVxI2cpK3jhjfph8rx826dQdrEr8y9XcicfVkYxlpq2BN3Tk7oOKP7BEOcq9NuJpJW
	 nGCdf+c7arTtA8b9W4iZ6OerV0k5YlTE5FPGPkXr51vmAXClqtTlRfmdrdzoENQa8Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rF2SxJte;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B59606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 09:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B59606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rF2SxJte
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a06e79e152so851844b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 01:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796462235; cv=none;
        d=google.com; s=arc-20260327;
        b=gZCrTxpspCFxlRrVAaK6a1ZkmXSD7mvjTcXgYCTv5EOCTT07UNGu9knexJAVWOUUVw
         +2Ph3nqkW81dQSo5SF8RO5W0pyL5RVA29smWb3RnjTdWcf4XS7fKtRYrAWPs3LNHB2ZY
         tHkhKc1ZX2oAUeEkIjADUZWPaICXuEANa4MimfcQ9SomiXIBy43Khl6Xw4MxVH6W7rsB
         6exDwkkPVkIj3c6dxPLxTWGBSJ6DVs7n3RlH7f5mcr+d72P/DYgaEGVNCeRloOA8uVu6
         fWtbsuw0k8zZR1lRAmzVO1i8/WPVglii4DfG+Eyare8IxCfXH0/m5c79bMN4+Yll/XX4
         olKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WT9rTrIp7A5FegvYILv7u6I6NFPV7lNxB2qeUBu2DOg=;
        fh=KG+Sh5qQvTUz/6wj9kwAHgE8UgVNySfPPImcnhfZrV4=;
        b=CjIrpNAbvomFDtdYF160kvTJPEqPrDUP1bOYuFu+RKIdloSg8e+TSlvZg+ecgnobEx
         nUah2v+JfF/ZoGL1wf5Ytu0KmimUIaMgy4FouhjG1FyxrzBhf7YZgQJFDBXD4z2ircxU
         csZ2L1ajWiHaa89aTYPc6yWf5bac2FqH653isSAZS6Rg5/4AWba0+qQjTp/Akg/ThwKn
         g+6zmc+mvQ1wz79tF6tIWdUL/cshbwhV12fXPGrpzvdXh3wq33rCVUtgfqQXVmPMpy1i
         /nm70MFvEdO9kiCNpo6U/E0q4Ut//B6Z/2bbjm4CyVxeONgr8Pr46v9c3cuoc0u7E4EB
         Gx9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462235; x=1797067035; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WT9rTrIp7A5FegvYILv7u6I6NFPV7lNxB2qeUBu2DOg=;
        b=rF2SxJte3jyyh8VpKmZYmjtOzTEO1W8VX11hKBjWPHbYl23OSBUEqP04BPbezAzcQY
         or1MoKpieolS80PS2aTm3qqclKU0+oeVHuh507qUU5IKKEWLmmGM2djiX2Dheq2r5cno
         l7k8cnH+axMQtQbt4jFp7lwaxmxuQJ2TIJhQTdmFYjxYgcWLNTpNBXH+a68VvVBpVOQl
         ofk709BYYbfWvufsX8aw2gKavOokZ5g5XSLT0MTocu0+9VNvjhxSVAibVR9NcKG6N+K+
         i9of+ivUJ5xh3ZhyDvUR89YXIP4Bs/aNGKfjPn+fUhUep8KQ5pD8cRUNbscwUcJv2UOo
         ltqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462235; x=1797067035;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WT9rTrIp7A5FegvYILv7u6I6NFPV7lNxB2qeUBu2DOg=;
        b=yLXr3Ec3ci+7MXRuKb4QYLKYTYeDtgbvCzQpQPkGdNOwQ9MtphNsgQIhdJw94o12Hu
         W/dg10IT7QqB2wwTwt1A78s2TkLI6BXUwUd01pr+Eny8rHf5njc+OPZUgz+rDaeB+6fm
         YabKKLrxc1I/wEc8A9YsRxhYJogoM2keBskIHP1pm4ckSAGCstSyJSDLUkD4aDTvN+E7
         su5We7phkYZiFqFO4Cz3yd6T1hhbLW8mciHcitgxa9x3FnTdJUw/H48/Eex/LHxPH1V1
         PqCRZbivewk23c/tPxJY3pgiqtO3ll2J6z2TaECgwdNUGhdiBLG5XijIY6xvOHS3TJQe
         r1ng==
X-Forwarded-Encrypted: i=1; AL+hErGRtdd5w2k9+lwB6AjL99nGZ1NwkjhmWXy0fkX1Nejip21tSVVqEl5gX800mO+qaJZrKrWCm1wyFCy0czo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AA4Fl5Td9WfhlgO4t9b1nNQt38fv8bqjEv8xrMlFJEeZJ6Q3l
	M1Nkh+pEMwAwQ5klkdYq8Fzm92XHUiVUGcWJruWwDxBWnCURQ5LRx02S8Edy9P2XPEdqw1WnqmX
	2EWvvU0ZrQOJEEeU8Ig0ycEY5t+RXdgg=
X-Gm-Gg: AZFdTZe3nI7YMtAsiJcpbxJ9GzKrKJVRnwQ064rKXH7iU/xnWm6cf0wtTZ/8Pu7mCqv
	LP0ixHzObQGZmlMehN/FkfLwaPYZp5WKmwq423S6Au0DohBGYfPsCOm6CS49kiI66OzokgU5La9
	K7OWZDBttKtwY7FXSt18ycfsZZw7fji+vYA9jI4wdVfLOMpWT9q27NBdVoW/NVB90zsFg3bboPq
	MOC7XjyiudkI/XBBIYzcK3mFepVo47GqBzx9qR4aB2QwK3B4tVme1350jaGUitGA2khaGdHCMmP
	VpMcPNS5IynRTRSyWPHb88UAO8WXvAPeL1MB48jNVcNEqakPhVZa8R4midgJHic6kUL/juca7Rx
	OwXK1TNz2p6B4k2tPDN/vHMEPDFouFcYcjXQdNB3cJwNV8Rln7X8dvHxSRbd70QVG14Mr+fHi0Q
	RGQ9F2iKzJNcrOTSczpyo0X5qfC9yqsEndt0a4Ds8xieDArsVx+KI=
X-Received: by 2002:a05:6a00:2392:b0:89f:c441:580a with SMTP id
 d2e1a72fcca58-8de2e3dfaa4mr3564141b3a.36.1796462235195; Sat, 05 Dec 2026
 01:17:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204112220.63695-1-phucduc.bui@gmail.com> <20261204112220.63695-2-phucduc.bui@gmail.com>
 <axKwzFUq_OFmx7L8@orome>
In-Reply-To: <axKwzFUq_OFmx7L8@orome>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Sat, 5 Dec 2026 16:17:04 +0700
X-Gm-Features: Aa3M54qCO2oZSHK9riKGCW3OmMt7_RXw9SoCkUcZ5S0yGDHyOIJCKO8gANNqbTA
Message-ID: <CAABR9nE+OwRaRgq7-jyR4ecfFR+1z35OQfm0yfBQb3X4u2-Y9w@mail.gmail.com>
Subject: Re: [PATCH 01/11] ASoC: tegra: asrc: Use devm_pm_runtime_enable()
To: Thierry Reding <thierry.reding@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Sheetal <sheetal@nvidia.com>, Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
	Takashi Sakamoto <o-takashi@sakamocchi.jp>, Kees Cook <kees+treewide@kernel.org>, 
	u.kleine-koenig@baylibre.com, Danilo Krummrich <dakr@kernel.org>, 
	Rosen Penev <rosenp@gmail.com>, Piyush Patle <piyushpatle228@gmail.com>, 
	Chen Ni <nichen@iscas.ac.cn>, HyeongJun An <sammiee5311@gmail.com>, 
	Anupama Kunkulagunta <akunkulagunt@nvidia.com>, Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-tegra@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Thierry,

Thank you for your review.

>
> Is there a specific reason why devm_pm_runtime_enable() was moved before
> the devm_snd_soc_register_component(). It doesn't sound like it makes
> much of a difference, and it may actually be better this way because it
> avoids registering the component and having to unregister it if
> devm_pm_runtime_enable() failed, but it'd be better to document that
> change.
>

Yes, it was intentional, sorry for not documenting it.
The ordering varies between drivers, but enabling runtime PM before
registering the component is the pattern I've seen most commonly, and as
you pointed out, it also avoids registering the component only to
unregister it again if devm_pm_runtime_enable() fails.

> Other than that, this series honestly could've been a single patch. None
> of the above are really worth a new revision, though.
>

Noted on the single patch, thanks!

Best regards,
Phuc
