Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252155;
	b=e5Iu/EtkZqThDKzF3y/EpBkL+YKtdW5qSXsHUkCz8Ghw01QwrtC+aN4mxe/KjKsyMTtG
	 iR9bG8D2SjRfkbx9HWXhZEz0Mvo1zrYxEpEUUKvTLLETWopRCv04xyo9dnCt7zkX0o6cG
	 qC1PVJa6R18s+IwZXhK8YryC3l2SeFOSLPAslArGTrPHevDDZ5zEjBAQcfoNE3kj76Mo1
	 Bz3tvXyYOCk2sWLkn206a+4HzC24A3jDSpoSCJn1/6KFaLPCQJdUvqrlncXbiyJ1VKtAH
	 4slrTSvdnI53LrfzaIorN5mtsh9CG/X0l/Bv97/S8iI7EoWsoydASuvcjbQXWNA/WJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=qCaUOkG7EARkg206x3tNcDebPh1SxC4f2aIduAgX6kI=;
	b=K27wQf5Y5XMyYY3/5GgbpFk9l8s77KSaomm4tlPFDVoFvr8ryNI4AyDhNm1YB0Wxm6fB
	 RfvPT8Pt3E/JyOBw86G7tD6185XHAz3l0JNduYXyz2/GeVrNl8qUPZiC4i+dti9oAr3cJ
	 ovoDGLztOSmhAV3ix1j9mwlFuLtJd8Qecpc0iGfLn8ftChWP0mHbO2fPiCGrsCjRIYHYh
	 q+OZrrxRw2XQWMSHQ3vqAKpBb7TlMQIHMeH163y76KOefeOn+dK95k3Cm99nXPvMuUmCs
	 9qvPf45VWzFVi7jcsofa8hJEah7EMKpFNHSma1T+sqxnyAG2uoLcKbXTEH1TQTAHnPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmucwJMH;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 93BC8606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmucwJMH
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa42d64daso6264004eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798252154; x=1798856954; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCaUOkG7EARkg206x3tNcDebPh1SxC4f2aIduAgX6kI=;
        b=ZmucwJMHxo8z46U6ABN0SWIO51kKddQlm6z45zka3RkWN1dnlVWv5vCNG1o79ABYOD
         cjxX1petiMvcOlPEz+lyPM1652GS7ebAeYcbzBF+A5WzBZCfmDYOWVlT2ZE15EUQVk2T
         BucxB3GGEHBmFbWO2ok3mtBoRJlNJ4o4NZGq72orEIUnnpKjyFDigTLB+aTqWB1e+Est
         1b4Y0ivv6ZWg381HWyR11p8f2d7PvOy8KXarj5+c9OHCGC0q934+t2wpTpyGfOqZBx/1
         6MibgmbOMeCM27m2g2dmMvf5J2KV61BY8JP4RhSimFDqlVGNvgPWniP6dxzWJ84C+dEs
         R0og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798252154; x=1798856954;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qCaUOkG7EARkg206x3tNcDebPh1SxC4f2aIduAgX6kI=;
        b=G3cI6QGv0AMOhi7ua+ZA+DD6rE6jE38BK7MSBiyyiNgk1vDgcuBTUaaQ6wOWODA3N/
         Dhd+ridvGnwkjlOJeaq0tRVF1qfW7kGJix998ldQ9roMY0TtmtZAgdiGhuI4ApLFa71A
         GHYvN/nGCzVfMz3VPp+XJD0s5wlLKsPRwwRjwmXkiFKOdLm8VQBt6lAxHtcp0jTAtotf
         IovbXl+rR/hqpx2yXdRc9HfD388maAPXCmEpdr2aWm0NXIAxhWpbCOWdM+nFwLWcCCTB
         rFpvknGXDmwiTVWwBQA04Fuoe43zXFhlBkrTh43J6FmGBqKASu3vSXSTt4vAYGgdQQVk
         JbPg==
X-Forwarded-Encrypted: i=1; AL+hErHj766xKXKtVSYBVFaG4t9Tor3vmatkRFOLFtj5l8e5ZmtRvnFobX2LvoU9MnWOHsnm30bW7PRZoEDJKgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZt45lCVISRezoL+82fd/3H1hbY8MQfPhjRAl/fq7vNa0eB9pW
	kmbqDnmJjB4PkgZR6YuCDELuCFUQ313GJ9KmLfS2qs9MTL42XX78Bagi
X-Gm-Gg: AZFdTZc7ioP++Kol0J19wS7zj2RWB+d8Z0fawq9O8nNbfgvexsexC+kkBqCVgyLksVL
	dgTp5R9A694TkLdGjPoBdQceFML87dJItSD8sZNwchujvIzPh89ApTgq195pVVrZuesSuzbVRj0
	Av2QXCKc/ugaOozVwrEWkpeBgN5L7amkWH4TOmbnhwOgxnIijsY+A6CLi+NMaBeklYkG1veVeqJ
	Edqpkb7MBxuaSfqfXQs21QRbU7ylfeDx9K/FpZp8mPIeAYZxeh3qDx11wK5qM7PF8AQO7mWp/tQ
	gh+TNfJDKGmdLOAQd8Jcf4OL6ZPbsbsV71JSuhT+EGCxWts7JSDhm+Xrjx2CckoVdnVdLGiTzap
	iLsqx9XK5rmnFy9HGiMNmu8xnAlfDTyTO6w0/cWRBqJh4werTi44FFfNORn+3TEdbBkBMm+a934
	bfws2s69p8Ce4qdBC1ulGIWEqoUgqEMMf8OcZrbiBNcxFiVZYMyHpp3W1D8PgC1R53nsghdaf8y
	zgRQpOYSWYbXEU26YjBzlkJe4oSwdLtaZRQXY7ZaJN5bXl2Ha0ug2zlAqs6IrtgyrExqh/BD0qb
	KDXznjars+WtQhqAufUtsuUb68U23FBWj6XDjVCvnNdVZZFprDfurS97zvSQ0tOFelZjMej2CJu
	KK4VMB6CDygvSGQ==
X-Received: by 2002:a05:7300:434b:b0:387:717a:9086 with SMTP id 5a478bee46e88-38b277ec23emr18538453eec.21.1798252153619;
        Fri, 25 Dec 2026 18:29:13 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm768432eec.17.2026.12.25.18.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:29:13 -0800 (PST)
Date: Fri, 25 Dec 2026 18:29:12 -0800
Message-ID: <77ad1660f19497c79ed85a71baf08e6f@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Uwe Kleine-König <u.kleine-koenig@baylibre.com>,
	Oleh Kuzhylnyi <kuzhylol@gmail.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/5] Input: hynitron-cst816x: time out gesture key release
In-Reply-To: <d73d26d8c9d75fa230e3dd64058acb65f45da64d.1791233147.git.daniel@makrotopia.org>
References: <cover.1791233147.git.daniel@makrotopia.org> <d73d26d8c9d75fa230e3dd64058acb65f45da64d.1791233147.git.daniel@makrotopia.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Mon, Oct 05, 2026 at 10:12:14PM +0100, Daniel Golle wrote:
> The controller reports a gesture code once and can then stay quiet
> until the next touch, which leaves the gesture key pressed for as long
> as the panel is left alone. Release the gesture keys 40 ms after the
> last report that carried a gesture code, so that the release comes
> from whichever happens first, the timeout or a report without a
> gesture code. The 40 ms matches TSC200X_PENUP_TIME_MS, chosen there
> for the same want of a lift event from the controller, and has to stay
> above the interval between consecutive reports of a held gesture.
>
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Does the controller actually emit repeated gesture reports while a long
press is held, or are all gestures one-shot events reported once?

If gestures are one-shot (which is what the cover letter and the trace
on v2 suggest), we do not need a timer or spinlock at all: you can
simply report the key press, call input_sync(), and immediately report
the key release and sync, similar to
drivers/input/touchscreen/iqs7211.c:iqs7211_report().

...
> +static void cst816x_release_timeout(struct timer_list *t)
> +{
> +	struct cst816x_priv *priv = timer_container_of(priv, t, release_timer);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&priv->lock, flags);
> +
> +	/* a re-arm while this waited for the lock supersedes the timeout */
> +	if (!timer_pending(&priv->release_timer) && cst816x_release_keys(priv))
> +		input_sync(priv->input);
> +
> +	spin_unlock_irqrestore(&priv->lock, flags);
> +}

If we do end up keeping the timer, please use
guard(spinlock_irqsave)(&priv->lock) here and in cst816x_irq_cb(). Also,
input_sync() already drops empty frames, so cst816x_release_keys() does
not need to return a bool.

Thanks.

-- 
Dmitry
