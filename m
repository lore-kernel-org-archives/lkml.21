Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035684;
	b=zxq2Vjbaq7DRElWtwl6Vr7UFCZkkyISXaqiqartyDOaCF/BAHbPBl104S1t7OJtZciDK
	 6kSSzOubz8DFawhcfzgSyuGu7nSOYib2IqywPq8jr40dQS5zTKIIY7/8fpg4Xa6sqzZsz
	 wnqqiekRvPXCfc+A2cedSRv4rA8iwqT0x3PY98133atTsQjFfPFox8guUmB9+aEIt96tf
	 wgoIOJtraXtn2cyU3onuHn8h+GOHEt4HpLtDHumveZiZq0slxpzeuvx1MxV3I2RllYIeW
	 cNzZzaZCC8ZgSUyZpIOFWzUyng7cEbzknpa1cbJjl/Gb8Kc/c5p05hOWs9+JRdveFOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rPYIm8/KgLABqeqkjOCNYFtoNML/svIPYWypMGbwkNg=;
	b=q5CzTIqE6IwuCUc+kYIFSINc7k910JblbRREXACcXJQdIKUMaYys9GX6eBR4LnxNNXGX
	 1mtOmOfRKxS212ohsfj7ioWvRqFmudRcNGm02n+KnRbF7qwjN4ophq94x+N6sziQEOuZ/
	 cQ/TnNFrebQI/O09f67H9r6q3J970zcy9JNpDbPfN185WLvSVA+lE54ejEjyumhIyZcb8
	 yEzelXCesgioiGMvtjK91AesiIMIh1oQKzNbcfz7r715ZjoE/Txbk5veWK0m2d/aw2Sj6
	 oznZvafh6pr9dvPntP8WQSbwFF194VFCPFF+oaDFoy7spHRhvodFT85UPE3N/3QuGxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmgopsla;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9559606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9559606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmgopsla
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67da62357acso13243270d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:48:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035683; cv=none;
        d=google.com; s=arc-20260327;
        b=DFjYZ4OMZF9W2Fv9i8Y/iOqsIeO2fbjdKYjmyeKGCMRqyDl7NGwEQKvaCtDS6wa1MK
         DR7J+NQEqfiAPN1Aohl+8Uwko/uqEAxB9gNynMhqAUxPS5kHONpIlZMn20EOCrUDgNYs
         XLR61yd5nCuu+yU77K+8PanGmIirhnrEDRV46nQvqkKRPSbyqrGVMdZ3iPf+Y3HIhms8
         omHBa2vRIHtdibgaxf4mH4d3KGGuag9Q1GpB64ffzYe+Ccm6bUdQqrgWzxinxFhDtriz
         rXDVgdSR65PsTMMZZYY7WoQxLxZq3yXy1Xkf8XTMA6bqyDlE9tn9SnfaUUiL84VM72BN
         dPlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rPYIm8/KgLABqeqkjOCNYFtoNML/svIPYWypMGbwkNg=;
        fh=32bZbBbQ3NYTFMKphZrcfLuoOH+poA7MhHYEilNdnss=;
        b=EC55/DaKFuLcGBmoKbT9QwbmPmkI+TGxV/KP94sUyL6xRjUdA92jPhcnMmk+Jy5nXR
         xhjEwUExrRNm2eaPKuk9PohQ2fvq6ECRBMsnJ80lVdrWadBydeMKyBQGZCb1EOMENqgc
         Wymexnu1C4prrGwzKiLs49dZyHIHafkyMTBa+O39ljTZOf+NV7rD6DjgfDAT1X3ZfEuJ
         3PTRFzYF19gC+CX9fdjzwEkRIicZlEO+XzXuyPBkZ8Dz6mWnOxATkmGuNc4ANdEKFmM/
         sFVyor2Z5vMNupWq0nJ8ebEG7qHoUZAGlPhn9ApN8adaOeGF2jotjg8pSIKiRNh4WRVL
         KNYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035683; x=1796640483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rPYIm8/KgLABqeqkjOCNYFtoNML/svIPYWypMGbwkNg=;
        b=Qmgopslam/w3Mu0pauEu8B5fkH+ef2oUzNyQPODAYRhtuh1JwxIo2uKoOcqHRecQ87
         /AimeLGlQDo0ZzkixAI7xecv2yTvFyLankfQ9ukye5QpPoe2/hfnqVuUCyeHyihAymSo
         0Wy0ahjJdnRt/wUlxGNXWDRY5Rm3CgzhV5tSNJ/bXQeVe6BrleZbUGhRWhXtr2+serCN
         gmAzqsNrhnytkRSWihsjQ8raj1VMC+mU5xEBwkmLyHCSacI0ZfNM9Gi5yq8IJq1Iki9U
         QXghgzX1t3LEv4p7++BIOgL/itk9MkHhCk3W9BdysQEuh62JAGRmewUPENLq2V9oLdPr
         rRJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035683; x=1796640483;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rPYIm8/KgLABqeqkjOCNYFtoNML/svIPYWypMGbwkNg=;
        b=YkMXvyIzu6oKuGhUVdBR6+mbcJE7km2DJjvaNHzVQpNr9PmKy/cEMDsFkBwPIvpSnb
         ShOPpUaxVJ2/aP9fpNvNbki7Bi5ELrHc2Qr6QI4Yh+LYWvQfGRPCAA2sj78+ZWJbKdQ0
         ZBjf5XeGCkFDUz7c2njMYJi/BKWsM/IWMnN10TTdotoPj93ZfRu6JF0XDWBerTgGt4fL
         7Msj5aqwnMQWT5S/Iq0wucdlLnFF5oWAM2WMb0DGkIdKA9THbveJqiWBq5944uQPwBOS
         NsvRQ3b5mtiv1iyJ/CmtHV3+16f5dpvV9ExE86juI2ySrHwTZ3XBIanY5cF9sgC0XZ51
         TINA==
X-Forwarded-Encrypted: i=1; AL+hErHe9fpkC31WasoDi4RMJJuyyb6RBrh0mqPpVoK2BowLhR1TFhj0P1/SHzbFZbpDftY9Yr9uqr6fp/TYWcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yW13JNrpe2csPBHTXggD3DVCw65NSp7nmHU6yMbUGQXT5dcLp
	qxnn6Q01eBBpJ+ynXe3Hc1i669/bshToEVLS7D5ZSgIn8LZUTy0o3YYYswqF85vD7eDEc04NN6F
	ux2D9oK00we8cz8AMC68hU6CD5QTBORg=
X-Gm-Gg: AZFdTZetjO3MUSLcJsu7AS4eo7Tm7+XpGxDZHMfT5yw/enDiu5YQnO6wp93955bbMWS
	9+Ebq8oLFA5KN3j7LcYeNZ7ESUtEkx5h7ewe7Pprx4DxP1raRXxr99xwXBWGOTLFvDqrp6bTyn1
	49huJ7TWCbG3qniLlSb9nuMvxwS09EmvfsyzKAVi4vhhWbK6vQYiykBh2B8TJM0ZlO3BHFRUl/k
	ZrzOig7R78a03wXa38JbIyIIjg8OzJfZ4jASRcrwEDfKnBLshC9WPR6UoOt7A3lW7tBQ/7XweiB
	xvLVR1g47HaSylLT2y8C/WNnBZU9L2Dx/OfKUsoxhhKKaMH3SdRqf6EwYYzOh2ThgVPlT9U/EKh
	bl8sJTMOpPE8JEFCxktx3iKRPV4vk7xCvFjwTyGGVg3NMl10KCFOapOg4LY1Adk12qdK/HKJe4z
	b/hMUVy3XsOXN9OHH6ZSvpZ5gL4jh32x+ZB9MmpEXyzH6og6MM0ywo/PR00qHiVIc0iY3LuBZok
	yF7cla+NnCPXjPcSmFNr7+C6eh2KpSYqdsAvIq3kJlflOjnHQeJ57Y+sWu2NKwMdjWYGPISFrbb
	UQCrZkVX
X-Received: by 2002:a05:690e:419c:b0:679:f97f:fdf6 with SMTP id
 956f58d0204a3-67df448c769mr11535840d50.66.1796035682939; Mon, 30 Nov 2026
 02:48:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128160716.8753-1-antonio.arias@gmail.com>
In-Reply-To: <20261128160716.8753-1-antonio.arias@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 30 Nov 2026 12:47:25 +0200
X-Gm-Features: Aa3M54pbgKSh7gAHi1qKv85CywWXAAYH8zG_lsHcjEhb8MSuT8Q_-GwH64Dlxj8
Message-ID: <CAHp75VcrWc+vZswb9zn=HHd8i5s6R7r3fkjqyuobYA0AYviEvg@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: Fix trailing statement.
To: Antonio Arias <antonio.arias@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 6:08=E2=80=AFPM Antonio Arias <antonio.arias@gmail.=
com> wrote:
>
> Fix checkpatch error "ERROR: trailing statements should be on next line"
> in ia_css_anr.host.c:35.
>
> Signed-off-by: Antonio Arias <antonio.arias@gmail.com>
> ---
> Hey, this is my first patch, I appreciate any feedback, thanks!

Nice and welcome! But please, study the linux-media@ mailing list
archive to understand what's going on with this driver and why your
patch is at lowest possible priority if ever accepted.

--=20
With Best Regards,
Andy Shevchenko
