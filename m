Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479242;
	b=S/UWP5WXwZe6oiZc72fV7zXxdb4o7iXA7AA8HXQ1hUG95UXZZ3wm7V4Vik6ab9Ag4AWg
	 4VEJY4yBxwo8Bzpny436V28CCWAoSUtIiWVLBOYSCuJYOh1GOsIYV7w784ZE3KZGgmzrO
	 1aREQNifsjI9CAbKNQWdCrmUvQspPY+nYjOstjWz0r3E0g1B3cTlcirAfI0+rMl2qSeCe
	 G1jbiO9xcRCqoHl5fNvtnVJkJ8NFzW0jcHN0Qp3+SRCYemD1hTSk5tnCQdtg1Pq6PJdDf
	 eAJfSP3pTxK6huBob7MYOlOPi5XmnJ38kWrf3A3aZEtxugUigFtt3RFRrbuREB76xRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
	b=WC7AD4N9Znq14/erfNqh0PagLjFiUrl9k5+C57a4nLGDyE/LXBNsuTptcMZZJFxTUkNZ
	 lcwFLnvARFzPw9ET49sjD5n91lRtpqC0y6kdS2UsuoBflXnAQmNeCwBQFHNIbMgl/XGMH
	 vQ8qdH6EDH1ilgKq7cDVQu9Zt9yJZ5CmehKUGMl1kqLNvSRvkuizVdmG+RzFn4Eg1gkLa
	 fkt692xph7J+ieaJvGarVcV8BmNQEntARDhlRodZ6GjvyKu0gfOJvGw49ox45JoHdSneC
	 NkRozQKJ1s2O3JLoYpJj31F9lwd9jTBzIgJY21eCNvkuWpXhSkyjfdYO8rECq7FDucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Il/r9SOt";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08C8606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08C8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il/r9SOt
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so49545695e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479240; x=1799084040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
        b=Il/r9SOtFEkPFGSlewQUdAK0yggQdgZu35L5HKU7gYZwBJvjsjjsbyAd/A4xG/mvIt
         jDWpgA6t4BHckZTutc+JlBFMnGAZHsxrj6+qbLItHC3Bj1wJvrp5pR3iQu1rTuBMU0et
         bOKBpVbir5QPMKjvDOOvVZSUXlt3Js9nmvGEQ09l3ZUuN0IUZO8wOcVOBmWQMh4XUdQr
         hLTPOJf5Awa/NIyBkR4xcmV0NfasARuPjmYMOrTw9xOzeyZkvCeA1JlW2poeAyUc6FM/
         xridKW9R96zt/Ea0kPnBsie8erbeavHM3DL3JfUy1W6cdPaMSo5qYAyqVJ0J6BUMMq+t
         aVfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479240; x=1799084040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
        b=C2dd+f5pkQj406PvvwRmJWuF8sluBJU6nHw906Ti2DN3phcljWG8wFUCbvkd1Yk/q1
         POoEqIkdgZOdqi7CJ+1mEDXyTT5eB9wtXROVMcLbXsYz6qor9WDbuYYRynSwPZaeWOtX
         u+7ZYO7kEhvU6it69kG9yHnzqfdc9IxGeEBmFFa1JjHEXP720OIjLczgriardgbQzGSa
         lfudp2uzjS3fSDTdaDyOmLHdb8AwL7OrPOh4yRLoA2WytB1kfjpoHx4Uw7kFu49/rS1/
         bsgAfjxC1W/TsCa6VgbNfUL5a8UCPitDxO2pAqW2UrGD+1SA27Knm4Ilm/ADG8Cb2DqE
         y5Bg==
X-Forwarded-Encrypted: i=1; AL+hErGOxGp9HYdTearXjWbF1DLeES4DTlwzLsiOfTfGYfVHdTPFDsbVYbGIl5g3vAGodxjKMTtDaXe92Baert8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3qIlP3npvIx28uR+Owqb43DC13O/jtcnM0+fzuAFhes3WZhWA
	9VH87HFWbhjNwdReGWgbrMolAbFJruBHXZmHKkwGH2wxlxj1cII5mdz4
X-Gm-Gg: AZFdTZcQxbQcBmCJaermoeffHuxN7tR/zK9IRpCYL0DGUHw/g9qIlmpdzShnXvD5qHM
	A6a+4yu2m6b+bHlEfVuYQTCf+tgPWjavDiHM8p7ytlbWDhP9EAfLIUCRqV4deRanJYpo/xWQZqL
	xbWXW2ovMuAaB9wltjZcdvH55IkVsesnXHjDpYyfUrTK9pYSFEzr0y3XrV8MtZ78voQ/oshHbiD
	aVvzHlJ6xetsFpaIWU5MQZHFVFpRzltEadhgNat904A6q7r8U+C1N2iXQufu45F4OoSMJGdQtBq
	GmMCYv221FeFG9kLC0FPEm9gW1n+J2W0WXybhGrcQGAgq33YFr8arFuo9ho0rYW9NOCzEj3ZrsG
	EJJAANu6lc+ridLQvIrMwwLhaDyRtK9h8mkzrx/Hy650rfS8YCxnk8+a+fICdmt6NRM7iSG07fz
	mfbl4MtT92EP8fOU9/2d0cWPNsnesC8Z5Non9kEJVyrx9SyhYzFpaegrZf8blgGhY971d22IQ6V
	zHDpFbx4ZkKzE7MB+EXc8UTt/XSbj8LDGL32+VIQL0XwhQUoOMaHOHD7b4DCquXhfkthTg4wi83
	Es2hphBmtcIAerW2Wc7FX/hFdFTgEpQyYBdQP3YQbBuiI8F5eJTg+SXdbQ48DC/Y0sq/JrCb+rZ
	RlxOndcNrSaUsWmooYQheZLCw8ja7d828IK9pFdzF3vRcGxToCKxekvfcJodmJvZmJzEOpfQJWN
	2bIVP7doNo2G2kWECrOEwjSsYu
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bdcf85c5cdmr328887835e9.4.1798479239928;
        Mon, 28 Dec 2026 09:33:59 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm524457655e9.10.2026.12.28.09.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:59 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: andreas@kemnade.info,
	Lee Jones <lee@kernel.org>
Cc: Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Helge Deller <deller@gmx.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	junjie.cao@linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Date: Mon, 28 Dec 2026 18:33:55 +0100
Message-ID: <20261228173355.56119-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216153239.4107a2ef@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info> <20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info> <179681574315.43862.5332645907446183833@kernel.org> <20261216153239.4107a2ef@kemnade.info>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026 15:32:39 +0100, Andreas Kemnade wrote:
> hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
> end mess up with the parallel submission of two drivers for the same chip?
>
> In general before doing anything else, do your review comments indicate that
> you are fine with having two separate drivers for AW99703/6? Looking at the
> diffstat for adding AW99703 support to the AW99706 deos not look like much
> similarity.

Some context for Lee, since the two series were never linked on this
thread: I posted a separate AW99703 driver in October [1], and Daniel
asked for it to be folded into aw99706 instead [2]. The result is v2 of
"backlight: aw99706: Add Awinic AW99703 support" [3], which Andreas
tested on the Kobo Clara 2e and gave his Tested-by for. Both series add
the same compatible and the same awinic,aw99703.yaml.

Andreas is right that the register maps indeed have little in common, which is
why most of the AW99703 part is per-chip data. What the two chips share
is the rest: probe, HWEN and supply handling, DT parsing, the brightness
write and the enable logic, and the fixes that go with them (the chip ID
read before HWEN, the initial state fix Andreas sent).

Lee, Daniel: please tell which way  you want it, and Andreas and I will settle on one series.

[1] https://lore.kernel.org/all/20261016162912.64581-1-lukapanio@gmail.com/
[2] https://lore.kernel.org/all/atX2Sf4GJNFYq2ZY@aspen.lan/
[3] https://lore.kernel.org/all/20261205005118.884885-1-lukapanio@gmail.com/

Thanks,
Luka
