Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621361;
	b=2Vy2H3N+kLaUpz83t/ew2rCqMVSEiOEFYWPJSgTxMnnweDzSiSmDLNJPQvhzMQFl3/SL
	 toz+ciFHbZF/O2gnKTpi1uAhSraq4xkRcJtw4/qY8iwadM03NxMoIaLVvqV5mTmtH4e0B
	 0XAlsX9b+Kw0EOJYwVsSGkXG8uvVq0bdmOwI/XvlVG8kyyYnBxLJRShTFjTSsbK2Z8ylk
	 h548poGtxlSUPqZiJH7bIv0Z/+6pm7/YG1S5hoIgacK35oto7F9peUHoK2rYJzm+mphGt
	 nbYrWYLelYk3jckjcZJo8b3jpQhb+4M87XXWNn3vmLro+ARmBqc5w+wD7Ln+N56InWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
	b=x3dW2whCyQcBgCjUa7roKMnCtHf1QVkOsjfM+fXJsmXiAMrYQZRWQOEpXTTKGLcVZT/8
	 0q4GgdOInLCNU8K4Mr1i8LUMYVMeuZCeuTnUq/ibjyKKp8XpStmsevrOP3unPf/kqqWmQ
	 ixyzglqi4oKnICruQ6mR11Do+Et0lmnngTPCXpd3z6tT8OCi3nbM7O9oRuNpQb1EDtKT9
	 WZCXf4gY6ZVSN9YX0+bNBK0eEiNgsV9ttoa1HbLi7vT+GY8gsg3SEljDEsmvEDJXnwX+/
	 B8VgMPxm2EXzgXA8TpdrujnTZU8o73MpduBbPiGBEsUelxXHt/B5RDNL0MYgvKO35HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LxPvU6fh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725D1606A6AB
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725D1606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LxPvU6fh
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5361e313e63so23521851cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:16:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621360; cv=none;
        d=google.com; s=arc-20260327;
        b=DOTx358ZOLNViOKSgvE0Q5rucl02dLKbqKj3sDpJi8JULvFTqU9LrWa+2wznqKygBD
         fm/Vx4JHGTdATooFnvE+3Bk+ccgg1VeBjL7rbMsiXtfZ3NGhwfNGGGLw0xopZNP3tSc6
         RB43fjFyBTjvBYn4B4JpayBdN/tdG3w7dFpfGTnZFJKZ4oUmLm+uVHbYg6MNhiUaexDt
         G7h7NDpNKUmmij5yI2ViFxOH6DU3rzHzTC/RsKpTRWnWHN2OQT7blvLaENtvgpATD/SU
         SIqRyfVxCxjDaguXMwzxlHRbPLqNUjj3b7G7XlRyP8yKsaEdX8oCw5YPFRvdRgNH3uQV
         /8CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
        fh=yhYSWHu3gabiUEQt2i1m1IQes/5y6AreVuOmRIrTiko=;
        b=FbJHoTKdLKUFk7GTZqbh08u7ylWH4k80BoSLbmnC0PG+dmClyFlmHo6tGEWf7TgHli
         yIqgqJHnhUur/aNgebughvT6bAeXtE1ACY3PilFdB+p6uLwcbXeh4aofAjop5IvTI0CP
         CmPIiU8/gLEFVEG4GThVlCIDc3qwiMkgHM/c86NlkHxsinFzoGW5zI8zlW8j+6FrxEfy
         5uc4BCE1otVjfej/jUbB6AJp91QiMvWqg9PEOhVs2R1xWBxle9vQlTzhObQ1mOV3nIv6
         KZbcRO2685UrZz7U8+gZ/qjlih7qWVClV2TnCt4C3VzoBdj3wiv0cSQbtsFrxPzypzEt
         J0Bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621360; x=1798226160; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
        b=LxPvU6fh+IPGZ27mXxn6YyJs+YQ8hwsfxCV7ZhtYyyv2hkLMyQthbtwmdCOr2nTORe
         7HGAjCCO+Hnt1GQQI771gr3/ZQrDVE+w9V6vtmGvhK1232+6M2nmpx1yPBN3aHvGIyFy
         BxPs4E2MZFhOpIxBgONJ+Jy1fKLZxRroggpyt1dLV5Wp6reaKEkkWf8m+VN0w+08xX0S
         eGe0KsEu6BuWZERA1zLPBMsnA9joeD1kkR/g9NbTV3bn3lpmI6DWIvNRNLj2+MpGGMp5
         Uta1r53m1OzlKckvj7t1CSkyI+Go5Sdew32xe1LyGUFMMBmmuuGuGyO+EC3zKLQqH8KT
         qjEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621360; x=1798226160;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
        b=XdhLgPsdFxGkdWfas6Ir0K7BLJheb50w9dZpCNDNnWgr/6cz3Or5cxACUVe/nB2fJ+
         hcP5NOSZVz+CIuwyumxgl11MGbcAJXR62vkIt9iUkuD7EfeiwdDuPHGlEV3BkMQMR/En
         bljgk49lxjvCfZvuFvlkVKW4KL47FGWlNY/pPY4GiegiRd2rK29q20nAHYXPbgsO+VIX
         5mymH3zld5q+OQvs4DLCgmaXOJB2LntDD0fH3R9cNh7UA7FfurOfdTlV1m1RegcjtdmK
         O2OKXwR42bLvkv5gn7W+tocHzwYMZJPOALJd7Alp/5fNr3IlSwto/QAoeI3fcQ92iEi4
         KlDQ==
X-Forwarded-Encrypted: i=1; AL+hErHY98srnBcdXrAIonbOwufuhx6JXx1pgedraXdIE+ic9wm4qGxIG6dqPz7dync/AlW2NXpHr2tACv3MXR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI7XDnFnU6NChSmyaAZAJTf9QxkZ2Ne61lOmQjHt5+Z7vlT/I4
	0N2BWQ8gQ7meNtNE8CX/VYHHGp7orQ7FweKFDuVWSPFHk/Sngs2YzkKsJaN1K2scrA0PvrigXS1
	GbVe+bNKe4PA089+s5BJhHfmssmpS8mYo3/s5vP7w
X-Gm-Gg: AZFdTZfgnqrXPH0Irvcvflg4cvSOhv8HhI/RExPDBbxRXyrSBJhwipRODiEIHEGkVWT
	W0/i8VStczg3ztOcEYbPi2PuonaaR9SzMQAEVltNkIc/wgp/SXl6c0H8QZGh+/YlnmpiFHjPX7M
	Mj5sRgFPlD/v0dZlQKILNJYb/H8TkA8XmIfp3hW0M5quFgnbnAQU24DlQSXsI1pNjX/ZRviLamN
	Gg0LaKyy5uvrqcM3PIfP2ozqbqswrqaZftNkZBxLRF1OL7lD2vD7OLVSG8w7Cq9EzioxAaBar36
	b4tt9T9bdb9u0TaCB++sDCFC6PGHnMHNL1fx7GLY/bQOs6Dkb1dG/FfNLO8l1lR9rMvhaZJ8lmI
	wOYPGQFiUTH7hkfuBphmZgQ5Un1TabNjo1KGvD+60u9ggQ7JlMtdc+jkUc0TUBEEs8lUimrLSBa
	y17Rf312WGoA==
X-Received: by 2002:a05:622a:1ba4:b0:560:2a21:b90c with SMTP id
 d75a77b69052e-5605d04e382mr54971561cf.68.1797621359717; Fri, 18 Dec 2026
 11:15:59 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:58 -0800
In-Reply-To: <20261218-vkms-all-config-v8-6-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-6-009c1c59b71a@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:15:58 -0800
X-Gm-Features: Aa3M54olAubw1skv_JHzq9w65hOGo_KUdKCvtSfQGjHS0CiUchRNS1uPKbvxr6I
Message-ID: <CAC0gqY6ND0nk4gDRNWwAaFtoFxP=5_wVkE9SRBM36QLYYoRc5g@mail.gmail.com>
Subject: Re: [PATCH v8 06/42] drm/color-mgmt: Expose drm_get_color_encoding_name
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:55 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> drm_get_color_encoding_name can be useful to display debug information
> outside drm core. Export it so it could be used for VKMS

Looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
