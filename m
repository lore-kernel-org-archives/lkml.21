Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797557444;
	b=E8RTcWnFjh2LRkE5kMC8wx+h93nrQSylBZQZ5PPB2bI3PtrOZQ+d1egOrYjwDWcjksnx
	 iob4EUJZ8TEq3OxfV2X36ypv5jzu5xq/kHJEdtAPJbjP6okpqwOsPUVuQ4jqA22ubP2cK
	 kRXbRQQnbzmEaHs/4yd6XCF0lz4JwbtMzp+vuPxDoJP2BI6nECnVyKzaskDF+I1lkOHUQ
	 MRoymLlLgKg4jQIknEbfmjZvTWEqHwQafUS8rX1hT2+hTb/gL9hJt5icIBEe8mHhXKNmD
	 c5tXVErwPvAim6YGj86aHqU/P489Es2wKuqjJ05STAe4FyIjVE91Ytdm+jYgTC+fR9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BbKlCioDG+g7Om7PI9OmEeNVUSRKyDcmyHYlGBXnK8k=;
	b=q3uIeGA3NoTYsJUXBp//AvRUBE2nji0n119x5Kmndg9SAlbt3b9v0ShPTCq6Ql2z8z1w
	 AyUbAR33mG1FNnmPxpaTI3siomIq3woibFoazkRHHtnR99T2GvpNlhM/EDvciwXsUVTem
	 ECsed+jQ8Y7EeC0tDMYcFcwYN5MziPUiIn5hnW+V4T0NNzHuGYurDEUl1V91W43ERICkk
	 1dfi5avukyl61MPajEhSLF6NDp9uAMk0rIBPfoqnpxhGyB+1JjnNwpTKCXpYdI6vVVxA1
	 YryZOHT7RzWiXH+RIYac91CCeK27mWzTkAtPbMHyt3rbPJcLET67IYrDBoXcCxjy1Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fC0hyyYG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD31C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD31C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fC0hyyYG
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86621a2b4b8so473924a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:30:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797557443; cv=none;
        d=google.com; s=arc-20260327;
        b=AXw2FENySHSpAOp54mpfO4ot1dDA0z3CSj+NcsHURvNDUUmlN9jZXp8Mf1+b1y3CCD
         BbkKqL31WdoyN0A55U5DGaRsH1lPzHlITLJraaZhTSBZ9aTJmi2eon/j5Ke3pZs/R1l2
         jCY/W5r9QPhJZmEhxzQb/2o3J8pK/uNrtcoJ9JIGnFyajcCaphQaG1QMdzd0/YTSQMZJ
         OCnoOu9s6/EWoB33F1+BxgzcsXrvPxi7kJvpbTVaLGoOOA6JD+dT5+CehXB34XzBmfoC
         64jDD9QM7cK9fmukOgF8fkF2wXwX3XyjqOgbVxoSUDwR+X0EJoA7xTvrXFwC7+CVhZIe
         IDBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BbKlCioDG+g7Om7PI9OmEeNVUSRKyDcmyHYlGBXnK8k=;
        fh=R3lHWXXQJtv+94u9UMi/u8irYSIxbZQXBPWcn2g7FPY=;
        b=r+j5RmvbTR0kJ0rvJsXY3EkgaU77Br7gl23L1bQUpY4oEApgAlVNRdlKzfh5LyfipM
         W+KcohFJvOzRtW2NAP21xM1mZtFck5A02c2bWB7PMhdn1xq7d9ij5RU/YTOV4wLn9RyA
         a/7wxyWBT+9Spq9ZnRY+W4jTOvpNNt8A+es1ZSfCsB/8MUhyp5RnSkHdyUIwSuz4kQRy
         6t40qJldQstpm4MlZOfnM5JCiSNrXVCwLP6E3gV6d80lwL7su0QLh7j0BwtNPMYDAAqj
         BW8pcvh7qnHT94urKJHeefo9/Sj6Ly6NYok6Fvc11px+BBkd/403WnJF+fQxwCleCHhi
         qF9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797557443; x=1798162243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BbKlCioDG+g7Om7PI9OmEeNVUSRKyDcmyHYlGBXnK8k=;
        b=fC0hyyYGypI0q6L3b16cf/BeWbbvR4eUoI5lFMXhz36huj9WO20pfNSfBA3C3msaMA
         qlsK86G4z+7PhODubons7jZ499z4bSu84jwIINB7GRwO2ev2btru85PPhFinppFKijQM
         ioJMwVumekhTB0UrsgUi75gqSrNV5ylIgnexd/ZFoJLvfqPzTRo69ZjngMf4/DbToL8j
         S8A2t0DIBXqJa/k2bWUx/WczBqSGuh8ebyuk0vHBRqm5Kb/1zM4FzgaSY/42rAqaiNti
         mhnsg1ko3atLjUJJisnrD5M0qGsUPMed6FTeqsN8BnJZ8TZJH2gnUyfDzraIyhlXkiBL
         UvTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797557443; x=1798162243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BbKlCioDG+g7Om7PI9OmEeNVUSRKyDcmyHYlGBXnK8k=;
        b=FEBhZUabmx2iIT3I6MxTtTZkXXWiKN5ciO7gXcC6E/f/WvrhtlesWQt9BCrln/c0Ms
         NrLNr9iwfZYMJImgc3dd7yppNoPwsVj/2kw089XrB7YpcFNUkIWSLXbbvtNpf/5Fw8CS
         BF/YeWszHoaOhJRiG68VhJyaVVeOSSTkSeTJcFLPGECuoUWbBlrIG/LiSrxicqxx7RTV
         Revx2LyolGXPiUoIQhV8smtRrwdoJ+89AlO1nN5JpS2G1hdEQe0FeoroN2HtgEcMDZhF
         JnsctFc9K64h3SzxwHWwJR8OHFYba34hkuoGD4jZSKR6j9vImllMYKKl/BtAGCYbhnW9
         6/gA==
X-Forwarded-Encrypted: i=1; AL+hErFdUpDoTMF/nbZ2qCDfWv3bF0qO+odfc33itzt6WLTdx8AkCkmrQ38JNQXgdUvVhLkg5Cel5bYa6PrA2Z4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj+xij/KNRcpOa3WsaCmsUyEH6WMpg452LlKR7xYsJGoUrzBKH
	rhUdTegxrGUHgtLKmUb/7zN7GPyFtojL2INnXdSDtY0hGnPrM0N9c2WmepJcCSHrgDZQQqWlkX5
	6DuNyvDhJ57qYDPbR56Cm40FCiZG/4Fs=
X-Gm-Gg: AZFdTZf1Nh3uIFXnhc/lB9gHsRMlGHA14jbVUxWivXEmLrEEORT4J+WRtj+BZgJ0bxY
	sgYTEsiAVBxw3i8C2zl+aDoxxkON8C+8wukavpQKarbtHtyYRZhwF2noKKiFi6BmuZBDf1U3/qB
	3E8CiU+0Q0QoEucmPMiOTXheHIYjHv134L0QEg+o4M9j+S7lm0mX1atIltZt2jDoaigcz+DeizG
	dumRcWbzJHiEVueFkHXoR9kmeHoEKuRW+JilFuTncDUPfMS8VYoNqYscihwKOSBVhDX7oYq2fxW
	Iiup7N1ysRzNBt9zT0PYMewhrSIZ8IFx3ePwdwDmv+X6kuvNGhSSPPilWTfEg/rxzRj3spzp5Tr
	y6WoSfn7QJjat0Ymkxo7cKJmt/CPXVySdm6NqMusN6VUh+6LX6jxosqJ/sHjAmO8Kvn5pOlJLPw
	h7eZxpipqH5kyg+dP7zgouRZbPqLmyZcHYY7tRf+iL+G+696L28Q==
X-Received: by 2002:a05:6830:681c:b0:861:5b84:4fab with SMTP id
 46e09a7af769-866304ac26fmr2861524a34.27.1797557442472; Thu, 17 Dec 2026
 17:30:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208085104.2881023-1-wirsbf@gmail.com> <20261208095633.2973963-1-wirsbf@gmail.com>
 <179748699816.117346.71334272489562196@gmail.com>
In-Reply-To: <179748699816.117346.71334272489562196@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Fri, 18 Dec 2026 09:30:31 +0800
X-Gm-Features: Aa3M54pjamvgIvN3_x78mvXhqeS4bqEQQ4Usbn-DsyT9460bY9Uu5kq54YoNO-g
Message-ID: <CAKGbVbtf_g7oH0BETtcRSArcBDAxFuX-0iS9NiH1vf5kL4dw_Q@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] drm/lima: fix crashes and overflow in error task dump
To: Li Sheng <wirsbf@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry, I didn't receive the patch 2. Could you resend it or this serial?

On Thu, Dec 17, 2026 at 1:56=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> Hi Qiang,
>
> Gentle ping on this v2 series. Please let me know if any changes or
> further testing are needed.
>
> Thanks,
> Li Sheng
