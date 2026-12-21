Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797824302;
	b=2F8SuW5xECmgof4+j4Ho704XWY+v83N+b7kGh5J1BoTdZTWn2MVAJOpbulyjQ5rShhJX
	 nqcHDzB+HloLb1xD72F0SMwft1xAZeiCy+PccSjoQIiSbKaZL0OK3if6UvB1R3sOFt1sV
	 dkECxQXl+zifqem5U+mwegjFhRoExi7TfOZymRrF547sB2XqlHix/B5LGRVEuspEvEi4s
	 ne3d9I9bqLb3vonvgnunV6Tj9xONfzKQ9P4DTuZFAfmKGHZsLnPf67KN0xnFzDHY5r9gx
	 LwBAFMr+Bps0iMTDOywHt0Qpt3Qiuh42wHynL29uBVqUFgCcb8v+tfWXC5dWaJ4CuMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=O98aPLIM+cI2TFNCk3aALWUuVzqoFGHGr1Cv2z0Ho5o=;
	b=mqUKYUuCNcMQ6AZ6UZNTWvKSoXx97qnlWB4s3t5s+LTbhtOoxqPWqeMtb0atjPRE4jkP
	 alr1x0Cc89GAzXJ/ofXKtHv1MECudo+PBp5LmVgVgJBTegqX45yqHfufQG42qX8U1cl+C
	 8uFliYFknQDsm/ro+m/VsgytH7gDdq3f/EGHU5l3y7SDcjL2MweWFAN4NYBCupB09YCN4
	 lhsAN7JTlizz2MpNqe9B4bmHfsYLjGSrxNQXcJWoObHh1Ze6q4csq7yNlTBvejLam9+GU
	 DjHKNrlSTolZzY0Hc3b/VdqTH4BdRnJqGT4gH6FzP5nk53M54EneamLSxY+QafZl4Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QxTqlrcc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5038B606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5038B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QxTqlrcc
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c567aacc198so653143566b.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:38:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797824301; cv=none;
        d=google.com; s=arc-20260327;
        b=f60Vi9itnFDSBF4mzaKz/Vy0AICJwJqB986FoEO7m5+ZHa4XAGI0ni4BRX2MS0LUei
         hDL/0Cdu5a/VDeIo9zJZY6wg2KsSs00T7VoO+pEGYvVCr1VDOFuQORoDyiSIFK+QlWjl
         HY1UHt1LmKfaeZtCgWmy29BV4YE41s5nZnSgQXNtSDctXGUUlWk7T8YCGXW8pcUFdgSb
         aeUNk0zSoH9HYKz0K5TndoKG6Gtl4T40cdH05DxhCV3H0X4WJsVy2VwbHVZfUOB1PcT7
         TQsD1RwBylVeWavK2zXsi9OTKoJkd/BpMAfrFcvsM5dCoSPR6mf3/T7kiH4CWT2+kbha
         O2BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=O98aPLIM+cI2TFNCk3aALWUuVzqoFGHGr1Cv2z0Ho5o=;
        fh=p7g1U1y4Fztx798y2h4aduLeO4ogKFfOWgepiNq+j7E=;
        b=mcaPvlT2VOZnLm/7X+mXocNkoEWZvEVPeTLhaqGcTKYvr02q8d1EpiVl1v/S1l4Rnw
         LJ5Q8auuFHghsg+7pjV80Hv5uv5v0Oiwpr+0wNz1xSpZZMqInNI0yLwex3AUYre7SjYx
         aVcELglwv4Q7ZbHIG1DMys3p7/+3unVNCYG8ypxbsaWUQhEIbnuBjuajjlQaF+xZnLHD
         mlY6zYkcgvhheZvm5Fbi0id/kTOi3zI52tD8wueZXR5KvYH1Vm9tfGwLpklpA4bLAzQ0
         tiVEQamSN5as1gLZevKTVC5tKGxC8vXYjim7Deg/4PIBMlAHfFWl2v4lOmU0G6/7J9t7
         AGZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797824301; x=1798429101; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O98aPLIM+cI2TFNCk3aALWUuVzqoFGHGr1Cv2z0Ho5o=;
        b=QxTqlrcc7dKnsPSOv1HoC9GC/aUvzqoJ9T+PJhwfuhpMOqIoINVKmdIT3ZYLus52kD
         VqqAxrPL/LzzLod91e0i6Cfg+CNW5nraCh3f1BNezrhEeVwrGgNf2/pQXW48Oh5IMV1K
         QQiMJ8UxDMSpusHxjeP86lG1AJM+cDizKZQ+Lap0s39Q87jQZ54vByQyAzfQeYpT6nG3
         zn0ffVzA5cI+wphJyttTwTq5k7bhxkT9rx6QnoLptczg2nGccdGEk4P/DbCuWJj5GyNo
         yhOP1ktJJuZzbUPNrP32shK4z9L8ehsztadGJMf+LewHIEDa8V0nqCQK+qRpdPtrTA0H
         uNIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797824301; x=1798429101;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O98aPLIM+cI2TFNCk3aALWUuVzqoFGHGr1Cv2z0Ho5o=;
        b=1CpXIeKYieFva/n/WcHK5suZarBTEOIexj1i2Vikmeo6zW0TAMXmUgc5I6KO7I4B5B
         y4VdtFzBHVHdEe+XcP8qAuXYc5oNLEjVrDtkUcrEAG6vgV8FedJB1rH8TdBpVF9MiCea
         3MVXk3OGUaL01Enzeu5OBpw6rljsdsevhxA4u0MdzucX0ak5Pa2ohW3+v6s5iIGaowQ+
         ItSqbHc/buU7eRPlLyv5saPvLZlXxFInheh0jYb1di/uMbMEH7WVMslbVNYypejF2qF8
         t1HeCL6XOcaN91FnjaRj6d8u/KXVbZugmu3qFPmSx0kv2oMTZybLoGcsEwEFO1KO7kcv
         aftg==
X-Forwarded-Encrypted: i=1; AL+hErFq9GahFALfJyo0GxvCWoWlQvrI7kJ60Svo69Y/M82ibsN21V7yzWaF8yvpXCU72fiV/0zH4h8M4RIND8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnRoOeyucKIKq0n9XcG2tHFFfpsOirvIZN1wP7H93Bceq9PRb5
	Fzu/AClO/1PLSdiplvYnhFTzuZtTH4tdr8BFTleYkqP0tv7+cQ28xqDXSiuoPecr+Y8ig/Hqjpa
	pR5CMOoiJwFeNhU4jVZ1Q/KdCYujWz0ZL3voUDT0M
X-Gm-Gg: AZFdTZcE/m03z8cro+rZEnZa5rWkewDl2Z/T2P0uum4N/b9FANgHRehi8u8yDzycbtG
	1n1KbkoQd60WLwksQAfTzDmOrqYDnmAm1FfmnThcY62kc/4AxVnMenGpxvCmMEnmeAZnvB/y/M7
	l9RlM85OmBLU94cpdTKNk1XCkywCjCabNvGy3cl3WTdujHI4J5em6ELNckM1MrsMZgR2FbGd721
	ZLNzmyWKxPFi7caBzPBy69eadgLlwyD6Rfmh4zOhM7GqtaE2Rk1OejFZhghK+/uSeFjoMHuemjr
	BEhC6yDx3fnU33J0Yr2htxCdBvuHPS1ybo5JJzNnCjFg2pqqigm+BYsZijZQ/2lYyPK7pRdP1cK
	9Y0Z9eYvs7mpiGGVA3axbGcAdlmygYtdQLKx+W/f7HlTUn7jPjdTK+ee/b+zkZhIMiuizO8NuOI
	m7PRkxk+kBWjjOVE5Izz3LZ5TsWpDbSsxLr04CC3ZZcwIW6o1l4l1pdKDTQ4JxJ3KzUBE4CgKAq
	QE+rE8YCUjcgKNEolZNsYku2Z5Z4EsWjkYQuU0OsYvvgPxDXGRZEiq+xU0=
X-Received: by 2002:a17:907:2d27:b0:c50:4b6e:329 with SMTP id
 a640c23a62f3a-c599c543772mr363195266b.15.1797824300392; Sun, 20 Dec 2026
 19:38:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116223301.1706170-1-sarthakkukreti@google.com> <20261216201143.GF2008@quark>
In-Reply-To: <20261216201143.GF2008@quark>
From: Sarthak Kukreti <sarthakkukreti@google.com>
Date: Sun, 20 Dec 2026 19:38:08 -0800
X-Gm-Features: Aa3M54o920VViUJISZjvw_Rjudi9g7mO7HyJGAufWRqors8yEPhJUp1mO6aVUyw
Message-ID: <CADR0QSKk7zwpDhe9XoWPQyYivBmh8Diofgj8_d0DD4Z+sUu37Q@mail.gmail.com>
Subject: Re: [PATCH] dm-verity: export verify_wq to sysfs
To: Eric Biggers <ebiggers@kernel.org>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, 
	Brian Geffon <bgeffon@google.com>, David Stevens <stevensd@chromium.org>, dm-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 12:11 PM Eric Biggers <ebiggers@kernel.org> wrote:
>
> On Mon, Nov 16, 2026 at 02:33:01PM -0800, Sarthak Kukreti wrote:
> > Under heavy concurrent read bursts, dm-verity workers blocking on
> > dm-bufio reads or locks can cause workqueue concurrency management to
> > spawn hundreds of per-CPU kverityd threads across the system.
> >
> > Export verify_wq to sysfs via WQ_SYSFS so userspace can inspect and
> > configure workqueue attributes (such as max_active) per dm-verity
> > device under /sys/bus/workqueue/devices/kverityd-<dev>-<id>/.
> >
> > Co-developed-by: Brian Geffon <bgeffon@google.com>
> > Signed-off-by: Brian Geffon <bgeffon@google.com>
> > Co-developed-by: David Stevens <stevensd@chromium.org>
> > Signed-off-by: David Stevens <stevensd@chromium.org>
> > Signed-off-by: Sarthak Kukreti <sarthakkukreti@google.com>
>
> How is this planned to be used?
>

The intent is to let ChromiumOS cap max_active on heavy-read devices
and evaluate tighter concurrency bounds across lower-end platforms.

On an 8-core system, we hit 400+ per-CPU highpri kworker threads
serving verify_wq during heavy concurrent read bursts after commit
c25da5b7baf1 ("dm verity: stop using WQ_UNBOUND for verify_wq")
switched max_active from num_online_cpus() to 0.

> I wish people would focus on having the kernel set good defaults.  These
> tunable knobs keep appearing, and they tend to be tied to implementation
> details that change later (try_verify_in_tasklet, use_bh_bytes, etc.).
> Also, many users of dm-verity do not touch the knobs and do not get the
> benefit.
>

That's fair. I had tested out several variants of this:
- Switching back to WQ_UNBOUND regressed tail latency for devices.
- Switching the default max_active back to num_online_cpus() was close
to the current default in our tests, with minor latency differences.

The current max_active is still a good default for most systems;
standard WQ_SYSFS just lets users fine-tune it on lower-end platforms
without adding a custom dm-verity knob, similar to dm-crypt.

- Sarthak
