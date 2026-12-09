Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796792787;
	b=LT3OYQzF7tFoS0BpsV1NbMjuAV6viz0eFnIMo9PPUr3LcuRdzsAwYvO1TvXlnMvnUzhX
	 8XUoybWM7+MBtgHkXdpVuC+An9iqrb5rJ/90SX8bhbROzdWIPc4OY/4hTNMJvHW2RrF68
	 mF7FalOjbh86Pyk5ZCQYZ0ltwUTdrEQAvhm3N0grjJN6Q+E6i5T9250tYV3e+rPSOBiyL
	 MeECQYIE0GVTQXGUWaausAPxnAcz/G18IqISIxp5+Pg2Np7zYLPc/FMxxngmhcxVxGNQl
	 8oDbSb0godoZqTVCrz1pbL1NRW3Ddlwy4F/ciEcJly1u6/KvAkTP5AuUvh3W3nZXAZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aQwnliTfv9qUkQlITGSSrTmXOzNbJeyeKW8SBumZinw=;
	b=THCqUM0E4MChlXQtWMQSDn5t5x1VgFyYDgV9+g1DChjFL2ZJ+96zRpsMsOw3ab0S4NS8
	 BJDFWWcCz/3Uj5B5M0yFQVtNmtbbrQdYNq3dq6WvQm78W2O9vmMs01nNHvTgWeag8p3Gf
	 TLP6eFerVtwnVp3yKtgKXiTh8AgGkW9reb+wyak29dkMNE0yFNLeJGhQk4Dmfihx/Ie7V
	 t4812Oi/FZ8bVQjcONkUJB7lg/W0TIdvm9ryCGsvoSf5ejajYmmFfQmMDSLiYpPBShROU
	 zfnjFOLemXUkWpvb+TYXq0sscYkVPE/d4tiCd91pXw0yoMPlKkjhTRamX01prlbh7aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwxJZXn6;
	arc=fail smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A63B606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A63B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwxJZXn6
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f402a5e13bso2203085ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 21:06:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796792787; cv=none;
        d=google.com; s=arc-20260327;
        b=V+oo9kpdATtkm4bBD3QrqtW/vd59pSSALZ/kVqs2vrPD6DYGg9gwqTEajz1+fsfF4l
         B8KvhOkJZbZaITAsRp2czI71Kqw3WVha1yrT6vH0sh+lYg/3HpilbVA4VE9+9n/6852m
         4gZAPvAR8TF082faT0z9KhbJN85Cc3RO1Hx33RhB0a3QK8Hv55DPd9SAEM4DMdETfv3t
         8D0HqE1MKc8CF9h1UBLbdyktvg/SmW3ls0YPkULQDzsZNp8B/ZG2iXKaWuXPSkak6tu6
         o9jbfz4UjOuXrymfVtPhqSJkym+xFbZZAT620dYqJOvE9egK7gLaRT7gOptr4fzohkQV
         1yXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aQwnliTfv9qUkQlITGSSrTmXOzNbJeyeKW8SBumZinw=;
        fh=+DwyIlvRKfgshQIKfAhd7XUgRFVplHb2HdweTkdnwUM=;
        b=lS84zjTvtsyTkWlUEpKx94SDdtxWV0kGsaEIfO6k5k2IombeAixNa72/HQf3mrqt/3
         32bNKHCy/5Q2DsiyGFy5rcP7IaSRdEoUCia11EgSfHL/6OJJlVkphpORck9jHXL3WrMn
         nx4zTyX9ETv5FBL9kpDTVsG/fr6cbR0I6i7YFPFAOxPYTfC6pNpOQ0uvRDivfV1iIqLZ
         v6ccJ9fH1XQE51ckb2Nf9xiGybD3ZLRWmg3nU4DKqMY3ATob4UTj0kwqxr33RQNj7jBY
         ftnhNVv7Fe+3n/f082+6kXzN5ZIiQdiTel9TyaJjnaZUp4zsvKDa8Ev9rUbJCVk7wHZR
         3yGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796792787; x=1797397587; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQwnliTfv9qUkQlITGSSrTmXOzNbJeyeKW8SBumZinw=;
        b=TwxJZXn6Rzx0/YblDMnvmXYVDmxD/i5BKp0VMZKyRnCUZoBv/+KEUYfEvi+8fTNe1V
         JDIsyowzmE7d4BmYAXC7WR43icMUPic+Y2oLUqj5DHJM6UlckrNf6RJQSg2cAwY8Ycfd
         B/lzY9/ZP7czCCNFgWM8T13s+J9CJKiSOB9ysN5D5cYDRkDSNa3quzmExYehum3JCig2
         yZDnnw1FvXWoOuHAsqDhiQSzLRNzU8EDaZsve21Cbq1Wd4NJ1ZDAqIqNZ96XF4L8vPdp
         BA9aninHoa0fYBriiMWsTv6h0JAwrnezRiGJYr+wddH5BKtBkZ3NLoFcD/Vk+oEeliCM
         OYuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792787; x=1797397587;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aQwnliTfv9qUkQlITGSSrTmXOzNbJeyeKW8SBumZinw=;
        b=XjSZKM2QHdSJQNQCYtYajIUZUABASXkXDf1fFnC40pecOWHYalru4rdX3/3SiKTaNt
         D6GNy67ROFUaAcv+CeEZuztza7M50KfnMLybRwATHpBJY4pcmDDBRpIU7CZrmrjVgLpt
         CC+2XdcUtP0SFfu58AhXsdlaYwgccqwFatULE+IlCZZpyiFDye1AN9hx6ftvOH/7YiYo
         J63GTUm/QrZXwHfcjPmppK7v5KSmldni2jTWz+2mamJmzICDRSmBP/vz9cYJsyEu7QlO
         yaLm9XKAgSqP54duFQX/rWmRt4d4WI/fcMpymzr04v0zS0qt1jJOlq2adFfUf1EEZ2jV
         6YVQ==
X-Forwarded-Encrypted: i=1; AL+hErGbrVl5ey3+TvYCrUCiPvkVX36fhm38GnkFLYWOBSKSUuNvFi30zbZQjg0CXq/QECeAWzfoXy6UxgKxx18=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnOM+TnBvkncF4HMmKfEzOyblz67TehWvLH39/j1n9FByorHYx
	z5M2A//mgSWf93XCDrp6vFnz/G63L1i8/kh0TH8Hw6LYIgbsSQt+AWxpmswgse1Iie6HJyQB5Rc
	t9FvKwSoPY/6BFodbUErdoxU3jeGdmLw=
X-Gm-Gg: AZFdTZfNTyRXHbM4to/waKhUJqUYh4GImhVVbVj+EG03Y4acw89iT5ULjoUwlHin3uy
	oCf4a7UgURkU9nfE1MN7+2uypnAcr8jMEpcc6c2O6PMoikSoYkGeeUY99u+dKBZFQoX5W1Tyo2j
	Oof2KdFCWOttXbpD99CPhwOShW8u1skPBvoqBqIK8RIGpM2x1iYI/4TmYJP2RJUCJgPpyCE0oml
	EWep5k5iZHz/Mju2cGIlaTu5uelx/fbnqy6m5EoknhN7b24a3TqG4JhVeMr2FwOSuEroEucGafy
	ZnJnAxaBphoCt4S/IHNs3C6XlhJ76Et47vLrC3hdUh+ZFUZD40cQq9061N0513ta36uzs4QDfCz
	YYA6lAtG/Q07M4KJPXmwYwN8G7YrC//viKQTHp5ziQyCgvLCx8iBTMK1Lzb4NsDtjIrHPtd4FZV
	qK74mr1g0YD6bImms4w1vo12LOh+C1evmIdu+UPKG3pau2nUBH
X-Received: by 2002:a17:903:38c4:b0:2ed:cab:e973 with SMTP id
 d9443c01a7336-2f42c3ebac3mr16427455ad.13.1796792786845; Tue, 08 Dec 2026
 21:06:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208111315.58981-1-phucduc.bui@gmail.com> <20261208111315.58981-4-phucduc.bui@gmail.com>
 <179673440060.6344.15255639697635349480.b4-review@b4>
In-Reply-To: <179673440060.6344.15255639697635349480.b4-review@b4>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 9 Dec 2026 12:06:15 +0700
X-Gm-Features: Aa3M54rMx6x3y1-9juRPO72XREggPLHzB0lostDk-ToeQZCzZPR6ixLk0dE3q78
Message-ID: <CAABR9nFgx8_pAj=wfsuDh7ZuSUn8_6Kzw2wuZ+g3LfHJfCS0=A@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
To: Mark Brown <broonie@kernel.org>
Cc: Oder Chiou <oder_chiou@realtek.com>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Support Opensource <support.opensource@diasemi.com>, Linus Walleij <linusw@kernel.org>, 
	Cezary Rojewski <cezary.rojewski@intel.com>, Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	u.kleine-koenig@baylibre.com, Arnd Bergmann <arnd@arndb.de>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, amade@asmblr.net, 
	Hemanth Selam <hemanth.selam@gmail.com>, Chancel Liu <chancel.liu@nxp.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, Myeonghun Pak <mhun512@gmail.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Wentao Liang <vulab@iscas.ac.cn>, Tristan Madani <tristan@talencesecurity.com>, 
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark,

Thank you for your review.

> > -     ret = devm_add_action_or_reset(&i2c->dev, da7213_power_off, da7213);
> > +     pm_runtime_set_active(&i2c->dev);
>
> It looks like this has issues with leaving regulators enabled like the
> wm8962 did.
>

Unlike wm8962, there's no IRQ path here, so checking the return value
of pm_runtime_set_active() and disabling the supplies on failure looks
sufficient to avoid leaking the regulators.

Does that sound reasonable to you for v3?

Best regards,
Phuc
