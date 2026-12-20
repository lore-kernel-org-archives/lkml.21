Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797731132;
	b=lLDYiaBGwlbILMq1z02FQfn+8DIBl3/QMCQgbh7ZuiivzgFa6zQzPsfGkH206wBefePe
	 IYf2e/RYhrUdjeLO3WbH5mP7H5CDA4nALYNl/jrI+odqwcfBP0t4Za14I7Xw1ME7E7mqg
	 BJprFGP6sOlSOKjP0CLKscmd100qJ7uO8ZYNe7qEo+GlOkMj/oYio9FxIT5M6emr5Zz+i
	 31LegEv+689y00TYW+C/1moWEirzzszFpR8OnVk3ynEzQAaO65Rw0+6xydrDUea+8magy
	 bhw+Lu6usGEX/bU0VqxjpMqRoEYdppkGFJLgHp85c9V1WS/YtAWPnnrn85DwPVzvwrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MzFugvXwL4KzJsm+iCUzmaXnnZs0QjSnwkBZUOzLxEc=;
	b=3+9zDboq/U6jZzyvgwjtZYnf9ZsaHSF/e2jJnRn4q90J2jFtNdDJrkmdP0kJCDz/dt8X
	 Nczlbh/V/Nwo8pI6CaqF7UzxGrVD1A5WBijUDjFlOXEcuVkCy2sHZFe9XIT9LImsTY1vx
	 4Qn2O406WwQNtJgNEKsbkahvWqettbwePjCA5kOgHhhRKgoi+23pR3z2WujRDl1dqcont
	 OPbGOBLzL2jsM0ZawAPKkQwLXV5lddoQddm4v1m17xhUozgF2am5fB8/LfNNjY4B2K5zx
	 seB4yhHObjZq5UA4dD+CEM8IDsaw1lZvezFA5pluk7zU+W4tJaq3zx6hJbZQ2GS4W4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwSZY6Hs;
	arc=fail smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C9A7606A334
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C9A7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwSZY6Hs
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681dae74a85so343651d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:45:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797731131; cv=none;
        d=google.com; s=arc-20260327;
        b=Xa66twf+yHuvJg/R/vDJdyX0L9l+p/oDq1cTj4YeTNa4BFJ4SS+JzRsnDTl1HxFXU0
         lusjtAeEKfVttWC9LEZUN7PSb0tj8i2l2pC7UafQJfsCCljk7j4UWN6taDx10fLSTfQc
         9aVgw2fFE76KUx8aQRAOMEviHJEq+dUN1T631Ehn9XX0bWI1lovEUI/4pBVDWRGU+w4c
         BgMUBLX1Bd4n/mM774fYThCDPsbTNWpc5LL3u2ukPvHkzqeTkg4f9OKwk3G9V+dwDQrf
         9rPeditGAOKTEBcxq81z2GttR4Krn8T6Ya+ARvFLOsnxCplQ1AGpazcdJUGTDslu91gx
         3kKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MzFugvXwL4KzJsm+iCUzmaXnnZs0QjSnwkBZUOzLxEc=;
        fh=Cqvw52EZZwTxf0zrTxl2427FXyIwj3cu8bAeALaiuzc=;
        b=Oph4Y/mqO9NgVMrBl2ssXf02/GzM00a6sUt0NAMdw8xVjIfl6leiW4CSn18yFbmEB8
         g2LkGwotbHK5hQqhKUN0v7zcr1J7sJv7Bv3npKzQFGGA4vSgv1Ds3AjVeWZa/Y0E9EEo
         xPwR+ZSh03pRDtSqMMHlpC26jWxHtCgfhk5s4BzUSJWmimfNvKSwH1dg5TsZadcvH8Fn
         IW9WzO0i5lkhyKST3N2fgE3rbluKVVozGoynyCfNwhMFha7AXhMDnv8H4neDmKp3aPQ5
         hLKx1Xjc5CAtQ3IOZBacWFxdWu7Xcm7gehY+iclsypYnWmNwnDAwcyXrVM00wNE4MAXO
         Ww6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797731131; x=1798335931; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MzFugvXwL4KzJsm+iCUzmaXnnZs0QjSnwkBZUOzLxEc=;
        b=OwSZY6HsH98YTiEGJgI5Vgfbb1y82i5AMu9NC3dnlQRVARiJrZjvhkNDt0LiNW1bwE
         KbdM5K40oH/PCJ2tXJQFg67wKegvItdqHq4jd8CoFcD5EAywseBHvOvjnrvo8sfUVo+2
         Q97gN7CEHpiyZmLrjUnkZYVPSWtHEL3iVfc7Em5j+XfzMBtji5zZV6yASl/eUPWpC0tt
         OuJrW5nEtDlTAo8zelH2J4/SN8/rgy3gKX1KjKrZxOVpCbaFEp3Ygd40T4gIyiAW0OTr
         nrmNMdmRrrSKVVeMLWk8Q8lUMEUmbpfL2z9hoy071yp2umf8tzFj//0V5z0qMOxyT/cu
         MnDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731131; x=1798335931;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MzFugvXwL4KzJsm+iCUzmaXnnZs0QjSnwkBZUOzLxEc=;
        b=gM9e4Rm3A/P5uaheYcHwW4TMGJoJsgZOSuVWlaZJyGRDfUptbaoQoh7gmiPfu6dBj2
         JUutSzIg35xLPWMJRINyDbnUDfmag6QEERIkPF6kY5DK4t+tBPxdf4rPfwCA3ic6fI5k
         2/T06HwTx73QKjTyn3qr6EQhZrqkAgWRlfqmOhe8X0816y1vY5iULFMF3MKy8IrkdpSU
         i+lh10WKoVio6ew5lzn2UaPDE+hkLIsTJIijqqJmc38gKWxpCu6gQstLoLek/uHiZrxF
         Xtu1M7veXVo+aq0m3RLlVSEgAKSuJmg5S5eXT/yaQlMWiCxFwG5bT2av4JKoz9ipPEyq
         /QUg==
X-Forwarded-Encrypted: i=1; AL+hErHL6wF3X60BhZDgSj9Pu5l6tk2fPQ46phA7jQNCPs2gSpjlrluDxTQUlaH6enFUVaIDK4XvQxrTQF0e8Lw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjOzZiQnMlwPn7ggM/JFMBoGjDyMRUvsszWepPglGTFZBOZbzG
	K7w41NEEGMVanwNbZkGTDQsLihUQR9RvLI8SAzM6WRr2HixSa1Im9vtPcFrwzZT3ZEuXSIwAcOA
	HAR3romuRAmBagjTRuDNlJy9koYNlRMo=
X-Gm-Gg: AZFdTZei7EU93vh1fkzp9JODbjALCQ/1Sy/s56jWkgo+xSOLpmmxtQiB/CzAMKFga00
	HtMOLNrizZnMLB6+DkUDASDtNjoM0UDGiuaKN5a6NT6XfpPHgSXczCiJipPZv4ASmzAye5YxxXp
	CSH4kkjBBqqQC8B7Yg7DehfTgLmAbrK1mxab1QqOa6YCRTo918EHRAiDnSNMhpXiwPA2Vp3dH62
	R90X93Fv7ttqWSkmB+lhSS8dFnPnGgME1EsvaF3ALskcv0Bp9YUv5jLpVcvli0f7wABHOf2xzbi
	hsy2FgcoJBQmUlRibYEOe9VpJCI2SCZVz9bQGKyK4RkQFYtX181pApfHUop/M6Y/dye3nrFmr1V
	5ZdQGJ5K35iFqewloOUT1aEtNZSmto7eQV7HYQreK8VfyalKW9BElnqn0Bwo=
X-Received: by 2002:a05:690e:13c9:b0:681:ec90:3574 with SMTP id
 956f58d0204a3-681ec903cfemr154289d50.104.1797731130949; Sat, 19 Dec 2026
 17:45:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219132150.2175111-1-l1za0.sec@gmail.com> <2026121928-frying-sway-3d84@gregkh>
 <efe495b0-2d97-4661-af92-a938316e1afc@kernel.dk>
In-Reply-To: <efe495b0-2d97-4661-af92-a938316e1afc@kernel.dk>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 09:45:20 +0800
X-Gm-Features: Aa3M54qiGFxS3gbegNV8k8aPgRJelF0Hxdc9Uk4kQ--ZkYjkcc0oxRHM7boR0ak
Message-ID: <CAAwbnpeo0e6yGw5jtSDh_KyEosek=jUTx7+YERaVNmfE2QrLNw@mail.gmail.com>
Subject: Re: [PATCH] block: count integrity segments across all cloned bios
To: Jens Axboe <axboe@kernel.dk>
Cc: Greg KH <gregkh@linuxfoundation.org>, cachen@purestorage.com, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 9:38=E2=80=AFPM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/19/26 6:30 AM, Greg KH wrote:
> > On Sat, Dec 19, 2026 at 09:21:50PM +0800, l1za0.sec@gmail.com wrote:
> >> From: Haocheng Yu <l1za0.sec@gmail.com>
> >>
> >> The integrity scatterlist mapper traverses all bios in the request.
> >> Counting only the first bio underestimates the required entries and ca=
n
> >> trigger the segment-count assertion. Sum each bio against the lower
> >> queue limits and check the full count before storing it.
> >>
> >> This issue was identified by a tool developed by our research group,
> >> which combines static analysis with LLM-based analysis to identify
> >> potential bugs in the Linux kernel.
> >>
> >> The issue was identified through analysis only and has not been
> >> triggered or reproduced at runtime. The described failure scenario
> >> and impact are theoretical; we have no observed runtime symptoms or
> >> corresponding kernel logs to report.
> >
> > You have done this for a LOT of patches right now.  Please slow down,
> > reproduce the issue with a real test, and then consider sending the
> > patch.  Otherwise maintainers are just going to delete all of these as
> > you are are just throwing them at us with no feedback at all.
>
> This patch is also garbage, so yes very close to just blocking this
> sender.
>
> --
> Jens Axboe
>

Sorry for the noise. We will make sure to carefully verify the issues and
reproduce them with a working PoC before submitting patches in the future.

Thanks for the feedback.

Best regards,
Haocheng, Yihe
