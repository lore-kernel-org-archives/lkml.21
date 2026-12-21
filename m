Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797829621;
	b=JMJ/yoI4XahQWgbOKCWLGa6NDDw8nXr7PSMjIA/AxY1OO0IVvua1flZ6dA/HzWgABiLK
	 UFxEishaOAt9pF3QLwKfmqqYLr3aLhOZMwJoc1Z/NSl1iuVa9pxChqHeODdCWkbIJDP0y
	 UXykTgo3V2FqwP6VjxuFaFEwgWOQj++WtSQ1Kj8gXK/arJQ6U9SbNGi7hR26Az8yzxWJ8
	 2Nrymh2ZTRz8I5EAHmnuoi0fgyNVXSKYOWjyMYi+U3RgOrSm44gXXMIJo+S6F3wFYYlmI
	 CJyHwBtrvMDQpb8rIwfLFgF5AnjsDQie0rlt2scA0BSV313wHBuOg37d52Sx/mezF3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
	b=PglCQqr5SpoNlXiZjxEQZqAhqNMdtveUzk2DyEm2cJLcsMggYu8PFaan0aNuwjrCZ3hR
	 2bh2n1T6gq0a2FFKLcfukURnMX7kkHVYJEADr+RbWdXRO758MUFYLnxDLdzw51M4HR9b2
	 tOeg1PixftKDXMZV1AA35X2W/eqtOjlN7GPALV6eaqAB35oVBET6sHutfvU1sa85NrAlC
	 JSJjo858V8DsK3NAulhm6pRq7tiqpySlYQT49ELEINRKGm58iaEfScr0+w51QEuKIbAHB
	 my08PeD1CvVbxleT+xcwIAeBAgMuu+VVoZkPOeWvS+GVxkXgGSNB0827JeY7G/ppt7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V++xSQ5A;
	arc=fail smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3F1606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA3F1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V++xSQ5A
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1963245a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797829620; cv=none;
        d=google.com; s=arc-20260327;
        b=NHHFhbE2OM4L/ZUXOSHZHEOU0o5LMIH4pbbe8+50PVXQNob+Iq+HV77eluZGF+bNC7
         JVMDQx8c3pCkMOaxL6zS0zoZN4A59w+Kp19GEtqCrojkHfjyNAi5YuhRG5CbowWkOHG3
         JgKDixpLubvBoffoF8458wgR9gbL86kD114mY5N59uBsM61L+K407+HgvhjRrr0MdJTV
         0LGk5xzxB0GMF1+8fjjlZ8NIPeTRSmdDQ1m7B5qfTNxVXVW63FKVt9MJLsLZmRr1fseG
         rwg3yGEKMRVSDToI3t08BJpIbM/qIBXgdGyK2Srxe0cueRsg4ofFvKwc2PnzPtBrDxFW
         eGXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        fh=lvyqhNGQlLvlTGVhG6eWwqzSVEVyXhozbFiz71m5P1g=;
        b=YG/r7QKG68pWV/UU+XuLXH6ek4CjQKwGHKTdUBLbB9kQO5NseTkCim2URpfyqBrKLN
         uFHVz39VvbwFK4NlX7Ier/YaIfC4PIwtEzCpu1zm8SrBf9RcGD+wb3Zc7jNNlg5PHFCv
         vK2RsNB/DZXjAtpKFJv6zu915P0HQZPvqc38UfOipYykbUvPonx9i/GnA6Wkx/TQfDPA
         iufWvEw/agBCx/iSwnQKNxEXxAQBv613YfD/P/18TRwupK1pOT8Nw1XNoD7lw3BOGPmi
         5cLK2xmhKQHL7RGs5r1Pw4SqXR3Xtv3CDSp0H2bz7DX7T5KFwBHukHLm7fRh3zKR+n60
         WXcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829620; x=1798434420; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        b=V++xSQ5AOUOnRtDX9cebad593MSM9HpalSr9NT+IbUFNj7sL09lqkOK6nEOieP/XVn
         QqxpRHsuRUfhXTL/xmX/+qAyscCl+WIQIcLLAM4QZXvoRdobFIsQVl16OBKXalEVqyhv
         3W5LqnV6lED7LGljj8EI3w8jEIYnx7Aelel5GTNjw8sqncWrscEoyc9pajjolpenNyUh
         +DhgMi75RCt9SrRHhaJO5q3i9ivbBolosK3qSt+QYeZYxxbOPmZfRW7TU/toDQHqvh1M
         Gwnt71bTaraCvIALni8DY3P3IT38ejmt0JNwLt+MC/JCUik1vcYxRAZElE9Ql1OF4VC7
         xbOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829620; x=1798434420;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        b=PQk6/+cvZwwdZbYmwQnlX9anlH5/0QzdhQz6lonpGAYQk+Oro0q59t7zdIEtB4zuZG
         8z4tHlb4deGxTtshm7/owSEL+IzTtKR2y7F2Txc3ygQD3+NMvBzcd6q4QEDEL/zf3YX2
         8yUtd3S9a+g5LV1uiCydlYdvW94ctLaUZkB+Cvim3iXRmMCllP7xl7BOzjDOSk4lDfIX
         4DdB9xH0g6GJE0SrXkR6Fh7VkNPEbSVdUQE5KyCeIldSv8LEeADLYPMJdvMw5zY6CTEg
         SKCty3p26dd+tj/74FTGeIshWtCIJk95On5NCaFBe1xTNfe9ks98g+lKGW3JqpgW9Fph
         0XVw==
X-Forwarded-Encrypted: i=1; AL+hErGjqFVjKpXi8lq9khychYQWNyaOWocEj5LG48BS6zernbcOP/ELLkbyMU4jhq9ulXpPy6nkhF6ZRpWmTvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1fli/ua5nujvww1rZDrAkQo3uDgEc6ifchyph2B2wbCPm+wVE
	cLT4Rnqy0FFlT9g3yUPnXnXhhHEq45w6ulKH9177yTqPm7LmesgSOzRDPxRmgHz0neprwzNv7sL
	Up3Yos1bF1iY6ALeg4hJxOhzk7UHefhQ=
X-Gm-Gg: AZFdTZetnzcI9fU7x3Lz4d7HSP0FkTMkLgHsoMGOBM6RS2Ygy0LwBnurJy9wPfUI7DJ
	tJ9x6rK+PdsO951TZDoBdCXyxKjnMg56QGu5kE2q3WS3vDvF4ZgWtaUGW7268/u25UXXUR3Fw7e
	F/ZSM3ER1w15CNaBToO8CWHUyHmVSgnxGzMyWgAyqvyKbz8x9Qy87r47bPo8dheDfM9hMUAaZOB
	t6QGTDlnc6wJzGlujV8Od340K74MvDfF25OaFZIzOh2CZjDxoCd9+y+veVpzBx26RGsKaLPBRlH
	UAUZffpqSx0s6kNmQBr7qUrHWJ+P3P7yjH1UokDbsLGRmcvx8umpYt+1EVbDE0iNxeLGGjCKXSo
	XyWUJGT1qdCkBeuRis2gia4N8U3x9G2NUdnqR+xVhr0vyOXFIvLGbSkgkgW5DME9i1vo3A8GR1+
	k1KVfCbB1rHq0v1V26VzUetNMXSBaZq9QU9qx7OsL0pX0q2Qw5TKIPmP3w8T93ziL66JpUcw==
X-Received: by 2002:a05:6a20:10e1:b0:426:56f3:90a with SMTP id
 adf61e73a8af0-42cb399a957mr4945480637.2.1797829619950; Sun, 20 Dec 2026
 21:06:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com> <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
 <20261218130249.1221076-1-venkat.yadlapati@yahoo.com>
In-Reply-To: <20261218130249.1221076-1-venkat.yadlapati@yahoo.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Mon, 21 Dec 2026 12:06:48 +0700
X-Gm-Features: Aa3M54r8ioGfjmdSd6dcQH1b4qys2k_QjP9hTMuxtMdeopIchIlmUscqmfpusrA
Message-ID: <CAABR9nF6EEUwfVK62T5nqZy42Dvur9u23bFYq1Mo+gQjmVJJqQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"

Hi Venkat,

>
> For v4 I can catch a typo where it actually is, in pinctrl-names: at
> init, dev_warn() for every entry that is neither a known audio state nor
> "default". Would that work for you?
>

Sounds good, please go ahead with v4. I'll review it after Sashiko
has had a look.

Best regards,
Phuc
