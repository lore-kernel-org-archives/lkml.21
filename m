Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272321;
	b=4lHlyQJIuVlnVrztCF0Wi0UZWwHebPZigfNs4JpiuQXzZIEz7O2QyfHmQgW25lvb3cMX
	 6hQ+rQJL7PeZjpSOBOOrjXMf0kGxv7hxg3cwXlHPFAowSOV0sXYVdAbqcAmMFV+6WgwdP
	 2wyqz+8JCnjGQwW0uq5uAaH1wgBq/x9Sa0cbQYRIYOrlZCru+SBp1gUzctfjJFh6WNnPD
	 ourMkIZbGW1L140x1umEhV76K+j7Lc+K9n6hVsa2ilI1dMIC4Fe8NSLpURq0HqZtxRyyS
	 3CiDZ6R2WSJY10/i/VDpOrfqSbvpIjBJgD5tkYje7sQTC+9dVQj1s68HBdTw1aiR2ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=INGzRWdTwuLRa6jpMsBeo9Z/b3T45rIUgweJPrJGBf8=;
	b=rkdkyOAzxv3dcP2LrJ56Zuyp4/BnA6J8GcTqj7PeRU7DCg+4IHw9sqBQ2l9l64N8yq05
	 t7B4Cdc4CABUDz/jA6OSB2SUeJMGf58a/kM/RPM26LPjM2SXXuR+9JQPwWgOcvPKtD8DU
	 zyCv7HoyQVGRIKSlqADkwb6dDrBNw5wD2LuOXFrHj2lunZyVv4oouRLevQclbaDrPJwfr
	 o8y8HEW79rOP1ogeYWD8BiFYFtbCzuzYrje/buzEqgmq5eQDP6RIC/MvUEySfzbbL49w2
	 kNs6PUZzCYvhG1iwOP+iiIHCJX7QYzp5tLP38xJTTpjUE6Lwtq5qZcCmyNhLltJdVeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUPcSRcQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE1A606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE1A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUPcSRcQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so28233175e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272319; x=1798877119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=INGzRWdTwuLRa6jpMsBeo9Z/b3T45rIUgweJPrJGBf8=;
        b=jUPcSRcQc3DTkO8aQVFnwjidztGS1j+cl08e7Bui3c3pBpxomLbizS+1LfyQE559DW
         Vb79rQ81UgZiK70qsOGU4Q2I+eC4icYTJWNlFVYgT2YTEFmx5FpEhbeulqaVANahb8d5
         mPLPwmfZN053e8cHZkiYra2mk40DTXYEAVrv36Pfk2pqbVI8z06TBKye1sKSNr6hjK1N
         1CX+rAC7WUqcAwyfJsiHKIrW1MwF4dRUFAE8B7F2xCkmNOpJj4f4HK8cLOE7hmgSlQW3
         v/CnftB5qb9wRs7YONhmY72WGDSfsjCXu9FvBI853J++BlNS2qh2ULcQRSTJJrm8kMCr
         ADhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272319; x=1798877119;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INGzRWdTwuLRa6jpMsBeo9Z/b3T45rIUgweJPrJGBf8=;
        b=KsrSqByPZVXzZybacpWvnAC1K6DiSVbg+Pw81opw5K1Rx1XkzDQlquGVWQ9VGy1l/0
         9eVygXwWaZ3I7pHO/uUGMXHRhKF1henpn+LvZzol/380ltpq0MRgDlb3QAWU4EF7kuw9
         jiE4l5oRwnoRWEsTbtZPJYlrZ5OWrlHTmEoHV7kscqRZ04YlgNSORLk8jlJIVJCaWGvV
         odZRBMPZ7+W68zcUZDpUxlfA+bzGNKfr1PjGA5VMuNt4/8f0hTmmhJLLunFcbhRAlJqI
         QCuBPnI5Qa4S4kTFf6Qug7qGXjStfOK0c5LFfxQo4kDL0zgroEmvfpVCvKyV8uuvSWY+
         1Tsg==
X-Forwarded-Encrypted: i=1; AL+hErFyREvetfq9x/gDhUnBaqXXk6HAYh1GELY3zBEW8PVcYLBqUm/skRXtuK4muCYK8xDoTjTkBZG6HBEb6So=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRhrpVlwyFrONJFRBIrwUeRBehR3LcPklpaqVMHEmgwgxo0tGQ
	roZ+ug288BDLsCZEPrqPOP9yEu5jmi2cg1IM8qN4Xfib6lE48Rm4c9c=
X-Gm-Gg: AZFdTZcL/m+v0VHopQHDfGW1NT/xa1fUjqHcq89OnRPeEycn/XATzRvnnc38tLC6fJO
	UuFmD+tdSUOkjKgKvmvriX/u3XnAq4HKHKkIhguJkfiEuEHMljxBiWG3NpGuNO+FOW4J/+p//Eu
	ZJXjYvLQ/BD227wKIfSiawAwIYZtzicek6ZTltbCPgmphBuak38v0rNGkevSzr7aNYqa5nQts/t
	7cEAPfbyt/SjzSl9iD+CdGDdGMzICFpAxteq8ZQc7JgOdjLWW2yebPSuMMKVD7fXu3K1jD3+6GK
	pdzuHMe3oQTuk4IOK09xGbjhb264SA/itt0dK9oapMxI1FhzJqrWtaJhDTVI6/6PNHBqdj2XsnH
	2eaV53Rb3ErPZm8ybWYq2Kc0mDBkIluDB3iwi5tREBQoYfaePlDUrZQfaC3mRRPHeZN+emmGS31
	B5KNv39qJvjPAI5QO9Qhg9Kb3Nd9dcTbCGq4loOO6ELnWg6j486HbjTe+jlZjGiXrTvupyWD8ly
	lgS3Et9p4zeuZt0xiq1hDgcC9lhilqKhLEpwP70d1IL3V1gQZaXGwSx9EVWfeiH7Y1r9VFUkOuL
	BZMRhrW7xDAMwCIHnkNXShn4fSxH8V8OUxwr+wafvA2O6iVgf0+yd4Ygp9kPQZQGWYcgUmLDVZq
	IyfSWaYqUSACveFNtdGWzuy1D61sIsw==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr218045555e9.26.1798272319020;
        Sat, 26 Dec 2026 00:05:19 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm374582695e9.10.2026.12.26.00.05.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:05:17 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: =?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>
Cc: Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kernel@pengutronix.de,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Michael Tretter <m.tretter@pengutronix.de>,
	Guangshuo Li <lgs201920130244@gmail.com>
Subject: Re: [PATCH v2 14/17] media: rockchip: rga: move video device to the master
Date: Sat, 26 Dec 2026 09:05:07 +0100
Message-ID: <20261226080509.60007-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20260916-spu-rga3multicore-v2-14-23aa2cb74e61@pengutronix.de>
References: <20260916-spu-rga3multicore-v2-0-23aa2cb74e61@pengutronix.de> <20260916-spu-rga3multicore-v2-14-23aa2cb74e61@pengutronix.de>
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

Hi Sven,

On 2026-09-16, Sven Püschel wrote:
> +	v4l2_m2m_release(rga->m2m_dev);
> +	video_unregister_device(rga->vfd);

By this point the cores are unbound and m2m_dev is freed, but a job may
still be running and files may still be open. rga_remove() in 7.4 has
the same kind of problem, and there I could reproduce it.

On a ROCK 5B+ (RK3588), unbinding the driver during a 4K stream
leaves the program in D state in v4l2_m2m_cancel_job(), because the
interrupt is freed before the job ends. The log also has

  rockchip-pm-domain fd8d8000.power-management:power-controller: failed to set idle on domain 'vdpu', val=0

and a few minutes later disk writes were blocked too.

I first tried the small fix, v4l2_m2m_suspend() under rga->mutex before
freeing the interrupt. The hang is gone, but it isn't enough: with
init_on_free=1 the board froze. The console log I have starts later and
only shows RCU stalls. One CPU stopped answering during the test, a
second one about two minutes after it. It doesn't say where they were
stuck.

From reading the code, when the running job ends, the context is queued
again if it has more buffers. Then m2m_dev and rga are freed, and closing
the file takes job_spinlock and does a list_del() in freed memory.

So I think the driver has to wait for the running job, and m2m_dev and
rga have to stay allocated until the last file is closed, for example by
freeing them in v4l2_device.release.

I have only read v2, not run it. I can test a new version on RK3588.

I worked on this with the help of an LLM (Claude), which also ran the
tests on my board.

Regards,
Francesco
