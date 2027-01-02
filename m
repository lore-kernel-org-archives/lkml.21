Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798876033;
	b=vlRugwBUOH/jpCJuNupX80ycXR+I4AS+SuJnmSBvLwwn9hdN8l3IgsvfKImOYtBHJkV9
	 tZRctIZkEuK4JthBs8zypuhssaiWvrKs4pNyA+PgeNfn/6AQjwut4rok77X4Bm+/Lwi21
	 i5XkvHsLE6XLC8g3p05tseLihX1arNHAgYzghFDS2wlc+qtqMNmcM7UV9hs8vZL5HlOcU
	 ztKVQ9XHA0+rYzKIlk7Z/jSJSSfcvmvOZjOCnOKbVgx3UvJZA/2dbWb4kdxGMsRbDQKD2
	 U2wAp+UkwwaZvGS2D7YYXQUW9QojAod9yp8FV8TxUcv2rl/1rleXiq5KiTzdqEKmo5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798876033;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=mSaglmjrZqiIDRZxfD9CE73a44a4crYzdNqSHmbkX9s=;
	b=ITzlwr0QpYw/Mkw7ox96gowi3AtDkYHHA5dNfWWl4Ztv+UuLbwZDUY1WYZdHNSeOqcIO
	 W9kJjnfWW8fgSwOgzFNK8UYCE5EWUsjOtD95cFKTDrgj1xQTc4xZBhTqi3iEIyEZzMGot
	 TU44wGv6/yguAqO4+Yqm8f6sZp8Sl/mcwpL+JFuhYil8IbhAmeSBi88Wn3RV/cSg/jAqD
	 QTI6EByANV1Hor+ZNRHGpAfp2OovAkLsmflMYZ8xeoSYbwNAlKViuBuP07xxvBYHy8i6O
	 V4eHiP7sWnE3IPnfdGnpvTP6ZA6IZO6l6wNbg3gk52c+UJHjhKqCbXydhIEIzENVl4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Gcub36Ak;
	arc=none smtp.remote-ip=62.149.156.72
Received: from smtpcmd0872.aruba.it (smtpcmd0872.aruba.it [62.149.156.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E098606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 07:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E098606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Gcub36Ak
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id jtpOxFiTk83fQjtpOxCnGO; Sat, 02 Jan 2027 08:47:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798876023; bh=FSSOS/Q9ZwuYAOKioTqUzjZzwHc9y3obZ0lezx7kQw8=;
	h=Date:MIME-Version:Subject:To:From:Content-Type;
	b=Gcub36Akq9M0FoL4ewoiZrkdLUdkSBts4rYb9rM9SGb8ZBfn/Vrl9tQzTPHCi56J1
	 np2iIZ2IED0ZK1Tdr6c9YM9ShKB3AG17hNCEOVEWXFUX/DC/8KbSuSMqNCJtYc7Cnk
	 q96Jp2LRUQB5okY5OFpzC5LqGftWEb0Jx6FSpIAlEVFKsoYXGK6/Kyl8pvGVzI6sI8
	 jU3Vb+THdseTw3VR2DZqJWgtIQVJj8pI+RxBvRNUp1sF+YpcXJW8gpBmM0Txywcm6o
	 5v0uCTVXMIDeuWgkMQqJVW/A8OKxvUcbYMoQYcSaPGCkQiCLAQQG3EB4AXxolueVjw
	 LZ6Ss47HULdyw==
Message-ID: <0f1a9ac1-5037-458e-927f-2e26c16b79f9@enneenne.com>
Date: Sat, 2 Jan 2027 08:47:01 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] pps: generators: tio: release tio->lock before
 hrtimer_cancel()
Content-Language: en-US
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: linux-kernel@vger.kernel.org
References: <179788097201.243262.6654558425509082176@whu.edu.cn>
 <73917cd7-e76b-409a-8ec1-231f197b026d@enneenne.com>
 <179879478468.8468.16870772764174956216@whu.edu.cn>
From: Rodolfo Giometti <giometti@enneenne.com>
In-Reply-To: <179879478468.8468.16870772764174956216@whu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfAUXYF3l0aWQUAJeH7IbwjaCIlvPC3WXu8qJJupzqaurtwkcsOTR3cwMyCo+lI+2SkfCvomAj9HD7G4EPDKDNdslJvL53GUSsfHKu1y5ueyep8X+OqGG
 QWjEVCAqqAjGC6zW+B7UjwXhoEjXFjWEKwpD10nAGe8CnaJNDxNvuC1Djl3JaXiBgamLqmxURoBpP3gm7BDl1T2ocojWs+o3raJPMXI/pLwECP56aH+SjK7J
 qNZYfdQFnZrMwVNrpxWeFA==

On 01/01/2027 10:13, Keqin Zhang wrote:
> Hi Rodolfo,

Hi.

> No worries at all!  I took a look at Intel's patch 5/7: calling
> hrtimer_cancel(&tio->timer) before acquiring spin_lock_irqsave(&tio->lock)
> when disabling cleanly resolves the tio->lock vs hrtimer_cancel()
> deadlock I reported.

Good!

> One minor thing to double-check in the surrounding PPS core (in case
> earlier patches in Intel's series haven't already addressed it):
> PPS_GEN_SETENABLE in drivers/pps/generators/pps_gen.c serializes calls
> to pps_gen->info->enable() under pps_gen->info_lock, whereas
> enable_store() in drivers/pps/generators/sysfs.c did not hold
> pps_gen->info_lock on v7.4-rc4.  If enable_store() is serialized by
> info_lock in the series, cancelling before taking tio->lock has no
> concurrent re-enable race; otherwise a concurrent enable=1 between
> hrtimer_cancel() and spin_lock_irqsave() could re-arm the timer before
> pps_tio_disable().

Patch 1/7 should take care of this:

https://lore.kernel.org/all/20261231153637.3736847-2-khai.wen.tan@linux.intel.com/

Does it cover the case you have in mind?

> Either way, Intel's series covers this deadlock well, so I will drop my
> standalone patch in favor of theirs.  Thanks for checking!

Thanks a lot for your time and effort!

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
