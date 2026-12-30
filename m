Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623953;
	b=oFz9pYK86lCFI8RrvrGUit8g6VGPfs/3gUwAoEgn1meQuLaxIjAYFvwysKxT68Z2CI1j
	 qBi/qTUETIXzaryIxxaZo0atOVUjIpGjhkXjajZQ1xEhSTXo1ZzM0GiNFrMk1e+Iqjdjt
	 MequvXJaJB+anvIpZRmz8YGIEue8QBLtWYowCt0dWqS3SK1rFtozUsN+M1/rjvv5yxUJ6
	 B0VOvS5wqrcB0C3EtR7qu1/Nb49whcSx9fuqeJ/emxuagPBvK97fwg+01AYqonsLD06aS
	 S9G0ofXgBpjaTYgCZKqddk3wDOgv/qbAZyTXUpOrGUkKl5S+ZI3tAcN6cbvWcmTZJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9PazINiac9ft4sCwHSibp34EhAU4SKBRxURGAMVNeh4=;
	b=HXA+88dPkD76AvjDbP5Q5ivqtHSYfVX8ftPXQ8SATBCDXBklkQF/sTgzmKllBVxtmWCB
	 tk7YzLnwoIcSSYvhz+VzzOwxpIeTXwvBLBdXMsGjsuNZIzDF1ht/9ySU8rbJiX5cHnKKR
	 3/h5pn0kYwInjgMBuoIOgkDYzFYq2FZuVSzlo6nAIlvCN6/2Axkz5ylrKQ76NwFdVJqNW
	 G1nlbm4KobvhydqJHCLdd0QFyzPxozl3xEApuer6oiIudZ+RtK96q/Ln0rD6t3qF6iUkR
	 VNOAlrrivQsl3AASCaAI6J53s0C2qn650pm1+QcXTB3uwNKrVnGyEBDDeSuH0FDfUaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbePta2r;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A32606A6A8
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A32606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbePta2r
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso4624791b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798623953; x=1799228753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9PazINiac9ft4sCwHSibp34EhAU4SKBRxURGAMVNeh4=;
        b=dbePta2rXQos0zoA/YKnFMLdl0PAfgVNoHDlMsOy0k/2R3EniMCodGuHLmH0P/TW2q
         Ggoe+1++xrVFobipGdk/8TWrMuvjpsG9hOO3BmFCj+rkd5X88gkz3rG8glPK1CUZsDwV
         VkPFczhBT7G6JnDEkr6a/B+gr6TS+Sm2wie8M/MR6EUIWgPOOWwzx6rvhPemd4YbsfGj
         RkEBIqZKJrwz87HkPx00tkHZ0fjpaNNbx6Qk24V6Mv1ptUP/uV/8UPuTt30FkOHZveRw
         +foP4mC+VMyW/cb19HQHaws7+tOQZJEgvP7KOQwwgix8a9ReqMH3URHtLLIpj5+vNt/Q
         UVNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798623953; x=1799228753;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PazINiac9ft4sCwHSibp34EhAU4SKBRxURGAMVNeh4=;
        b=Har709iyrUphhBUEskyTQX3o44WUdj3RGmANzTlZz7cESV6hUus8S7m4u5hH5bW7BF
         lNeKtbuqAH2IuGKgq5PWSRMgn4ytDFf7PMHlY7RHaD1kBLIPHkt0q3esTzYq1000PzeI
         FRVjWN7R34smw1Xh8HICgnSUZQ6uxoDWstEars1Al0bU+lrYRzp+SEmhKqkELRgzu8SI
         /b8X0/66lKTcLzoADfKrtmEUsPFEOMajW1GV+qzZx//N2jrswXPhbHcjAw9h5lm37Jxs
         7MyaLSj/cfiNWXh8il9hHqyA0NQbRtsLY5Sj3uLkgv1yivVSWmAQAVhJuEXsKjM4Unap
         B7DQ==
X-Forwarded-Encrypted: i=1; AL+hErF+CDukxaTAKng3mrQG17kntlSukiiFMqrJhRtsy0+zU9FUG7bMlvIH/r7RuMQCycd7aBlJpzIosKf2WEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhzxo5xdbZdiuBy3IQ78V8V9zJ6TE1S4ZCUKp/yyMVBI3cQNCH
	t16a5tTsa8ii25SfClXxcB8rDNf7L1G/KWOKZGGdIgdW+ADRtD1RtT5jOdeFow==
X-Gm-Gg: AZFdTZf9p2U9M2CN7hagB5Z2M8GOsYYShnn5ZcBK4wq3tx3a6qHNnBygNVV1GfvTlX4
	GcevWd7vi6dqiM20yAAo3kZVL8mJL/JtqykSxhWdgLl/WJl6dbetGZEPAngpsHEnunB9P0oayvn
	5BnESXhDn35c7Lue98pfWkfOe0u3oz+3RPswoC8qnEITQ4RO+y+bcdooMXtlmM43vpfzc9jFVHv
	WwEUw1J59StTx2PGKN18nFscQvpSbtWzAxXhOZK3mhVlA0qs4xLJR6wmesVFdvlUZBWS1+abEH1
	ycZeBtuyynKPb8TiyQ9wlw2/ZSaAJo5+F9QMlDm1BySqXF6HM6rUx2SRpNfIWBn79lGHxLxskVk
	CmEaWjhQd8WCYnf1yfA8OiMwBhoZzHe73087L5lPkydRYiPAWKwFeGrTdDKZmUO5YS0Mbu9QnDT
	w5fo6HwPFxmTZPidptePGv4+KXi7m1cM9DHnmAInkk2xsXJyAwacn918Gmymmqm0I73NrLg7oeN
	aS9gy/4lSDItQO7SLPu+4f/6jLVS7TsrqRKBIYiuc0F9RyYU3LpzUcx79e0oLZsyjDclXjm4d36
	qucCn/FG8TOyI5zTXc1+A3as+cLlX1xgP/w=
X-Received: by 2002:a17:90b:2d47:b0:3bc:95c6:af4d with SMTP id 98e67ed59e1d1-3bc95c6afabmr6037491a91.42.1798623952699;
        Wed, 30 Dec 2026 01:45:52 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm29904640a91.3.2026.12.30.01.45.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:45:52 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Joshua Crofts <crofts@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 2/2] iio: trigger: loop: fix use-after-free on configfs removal
Date: Wed, 30 Dec 2026 17:45:46 +0800
Message-ID: <20261230094546.1519645-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <347d97d3-6658-4c67-9b33-d7072307d9e9@kernel.org>
References: <20261230062749.1388607-1-0xbeac@gmail.com> <20261230062749.1388607-3-0xbeac@gmail.com> <347d97d3-6658-4c67-9b33-d7072307d9e9@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 09:13:18AM +0100, Joshua Crofts wrote:
> On 30-Dec-26 7:27, Yuansheng Yang wrote:
> >  static int iio_loop_trigger_set_state(struct iio_trigger *trig, bool state)
> >  {
> > -	struct iio_loop_info *loop_trig = iio_trigger_get_drvdata(trig);
> > +	struct iio_loop_info *loop_trig;
> > +	struct task_struct *task;
> > +
> > +	guard(mutex)(&iio_loop_lock);
> >
> > +	loop_trig = iio_trigger_get_drvdata(trig);
> >  	if (state) {
> > -		loop_trig->task = kthread_run(iio_loop_thread,
> > -					      trig, trig->name);
> > -		if (IS_ERR(loop_trig->task)) {
> > +		if (!loop_trig)
> > +			return -ENODEV;
>
> -ENODATA is better.

Thanks for the review. I used -ENODEV because a NULL drvdata here only
means the loop trigger has already been removed via configfs, which
matches how the IIO core reports access after unregistration
(indio_dev->info == NULL -> -ENODEV), whereas -ENODATA is usually for
missing match data or unavailable readings. I'm happy to switch if
Jonathan prefers -ENODATA, either in v5 or when applying.

Thanks,
Yuansheng
