Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797014808;
	b=06dCqqT0pdvd0QPIa849imSIKOPPEdZ2aMdA+P65dtdVQSjaCCx+gKjTHj8s0ji58LbE
	 NFdHo3NKQfXc9AwnE7MZh1lz32v2dWWJeCAkwh8tQQCLx3sp30KFCyDBqn5A0c3klHE7v
	 IFwCH0P0i2pP+P3tJy1jNVCfhTECxRq1GV3HfESfi4H/zUupqm84/TR4NtBG7ZyNJL3M8
	 Kjubwee/weGF4M1GCuR7sb0RGXzaMhXK5fBg9J7sa94bTN58vGTQ7sPsbha6w7DadD0s/
	 8AgkdHjlzxWZckcrxJmvRUVRHmBjjcpK7MadokzPRwFdD4k/SE7oOvLgR1C+pR5K5Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hQ11YGCZXQwv/0b+k2TIfwagHFUlTjlsUbKeP5kJ+NM=;
	b=4EpjV0dkpegZwCpC5OGp9kfdV1FFbG4mF0pqzeLV7Hze/+MOyr4VxdpIER6C6HJFZ8Kk
	 S1F7961ykdcH91wzH9ADp5FMJdRqGgGZxBNkGprnKV1nKJRRkK/BqedYlyrpV2rfsS5dg
	 LVxFzLDjcJ497gHua8Xmkmd939W3qWMrS9jWCDWpUZTQXjOSgcjtfTfhhpEvpz9B9xj2l
	 HIkelT8Kzu27X+Srx4CAxSH+1zvKt0qRn/i2veOn5Z8ctOpdVKP6JnHoc1emrB4A1QBu6
	 BT8FmlufUJ0AyTOhNpaVTi/5v7xOE//rLM74zb3je75GuWMYiY1eqIgJFNNBWGkEJrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pj4hSnPf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBC5606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pj4hSnPf
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so883971f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:46:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797014807; cv=none;
        d=google.com; s=arc-20260327;
        b=EQ64KtRZj/ioxe2R5FW4mp/tTTQ+sfHdZaAh6E2Cbxb0lCXpvGHkA3t0JDtWDSiKGg
         hhe04wFmY0B+SvtgPElKF+/KhwtrQdS7rzdVT/QqCPE9rCpkpbeNDM7cFgGWgwNraMKr
         PLkz1VGA8+4HZuHHafTb5ck1orkuJek1rFGEp2IA1mu59fhh+5tFGUTx0bF1bnP1Lotf
         JpFbLW8pXZhZ20+1cVcsYU5Yrrhtm7WYIy9H3kJI62YjEgQ1/q/vra0iq4WpwIecQB5Y
         2QRMZTEX9nqMQgabIA2IRPRL/lB1JVzGxt5nOzPUOBE/Y0sj83bdF2E8vGvOePnnWK/y
         MuKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hQ11YGCZXQwv/0b+k2TIfwagHFUlTjlsUbKeP5kJ+NM=;
        fh=no1/lYPVtdRKiGLuHxQIplIJKHjKIwIF/D4zxbpw1Ic=;
        b=aeiNhy+1l2xu2zz1OAu7TxtEeKWGyYtoMQ9urUretpXGtB9owjFXOKcrsEYoeBtdDG
         kwm76jzejVsvmmgh2xqs4IgSOgi1XU8ly/t2kXxr3zutX8aNdMyUYQCNfz8wSMN88+Gz
         E7txVksl+Hh8wgKoFu6I3Q+yHSeowyruk3gPVA2xYLBHDpnjETIu6qQ8GPAwJCcqCpTF
         55wDYAVOnQmCJ1xFdfNYXVpDASaL+lCEHMfWoj80lGZy3yvmHJkCo/A7XdWOoiyNnJlZ
         fRzv0cvGy3oHmDTlWddBzklNAjcwNm5hXaVaEXU24I6frbwaHVrulfFSsfiVqPK6SsQ8
         F8BQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014807; x=1797619607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hQ11YGCZXQwv/0b+k2TIfwagHFUlTjlsUbKeP5kJ+NM=;
        b=pj4hSnPflGXFeeBnIRRfxUIk+S/7cCqXMOMt/m2Eutlvu+im9scOYpSoRI3VBAnFJw
         0VJ4Xq/U1cj03j9gTiAkYmPPvKawQQImPVznxsFCsd1w30GCZ1WwkqFCSLNCcS2yk0ex
         X5JARkGlMofFZtqOJ3Gc2qKaH7oxZhyzyu/CMgm8fl23WqC+k780C8A6NzQ/5reOS2es
         WXLYgRDEb03nuKxhM+alGFEsj3VH5c+ZWaO0N+5VB88ixrHLm68g9mZJk47tl0Cil5C3
         SjxzD3kCTnVItr2GKUH1Xcp0mVfXthUFF1pLdGaBpVJbLgUJlTDP9IM6Hft7Dz0B5KDh
         etXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014807; x=1797619607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hQ11YGCZXQwv/0b+k2TIfwagHFUlTjlsUbKeP5kJ+NM=;
        b=I41tIKNEt2WfBx2wwRWNd/eoYD0onVXQKRybKpdvy/RPCCE5cGbn59aMfwdzdVtKHP
         m4y0EtekKCllyyJcl13XbDC2t3Ih+zgZZvGokZPpG+31dO9XI+1F1XSB9L/eWV0tpYTF
         O/V+6UcMboB18Q5dsu5K6VS0qsBRm9Q9HGJSAyxXmg+EzyFmoD57/Hcq6C+mVWAqLjqn
         I4unkuKgq10f0THnQCqvcLr86IrypbMrgV9Hmuw7rQ8aCMWVB7BI6vAUo7b/sWkzdOsF
         8+xbC8O/OBbnTpfcMQr3IKo6czktp0IxSFhGzMK/Rxt6nAQdr48QiC1LYmfUcAQ/knAS
         XNKA==
X-Forwarded-Encrypted: i=1; AL+hErH4yiysafMzRAmTtm1ns0LmjxYofbCj8+dsitgWGBBswRwXVT/1YFwt4n5e/AFv+fizMOgIziZ0Ve6reyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFind5YUAhvnamsCueUW152boaooKAY2xlEtTb+GdkATk0cx/Gf
	rwYcDo/qti+aKtiOyOE1M6OwjDEb9YN8K9LxtwGisjH9gukI75Q/k/aRR/ySoOD7K9IXiqIGTfE
	aHRWzQFexltNkuUmAgZwlgRy6GxiBYpM=
X-Gm-Gg: AZFdTZeYVH56C9V83VmT3+RSvmKCqrJGQWqYlzRQ9Y5OpI47LU1TANkoafZq0RSJ9dS
	GWC/9lkWCwJyaWmA6Mhj+XmB/3hizcEpvb1E9tiFlT9duICAQ0IddiOycGscS0Yd/8x9OjI0j3g
	ph3aaclJoKRinQIyGl3RuiMHRYJO1vXQj8YIGKQ9vVWjFMnK8zsaQFFb5y7ubdwuvI1xYLxHGho
	Fioc96wGcWnz/FjqQGhCQuf9Xr0cQ0KnhIQRiRxEUb/m88DfZ42GW6ICzRqN3+PdV/BSi55aw2J
	Q2K5kzHsAN4y3iu8vA/j2WgZu/IUb6kQb9g8Uphy4Z9ft3yi7BFF3saolswCXnzgc5WILNstwLs
	LnMMgYXb/x3Y/0QBLETQB4nTnmhgaKXiYXK52eVjBaRq4cILxXgh9BpWyyI9b69uoBUQ15juKwV
	W/7TIz0CCIauUwwro=
X-Received: by 2002:a05:6000:2c13:b0:4a7:518f:bebc with SMTP id
 ffacd0b85a97d-4e33f8dbc2cmr7007609f8f.25.1797014806679; Fri, 11 Dec 2026
 10:46:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-pwm-v2-1-fe761df4f272@gmail.com> <axw4N9dR4CE2KnI7@monoceros>
In-Reply-To: <axw4N9dR4CE2KnI7@monoceros>
From: Wong Steve <shyckless@gmail.com>
Date: Sat, 12 Dec 2026 02:46:33 +0800
X-Gm-Features: Aa3M54pqekcCeXyvH7Zh-ldrPXCMp4T7DJWH9LzaxQlr8zJJGdcoxI1DVqHXXcI
Message-ID: <CA+X8Sdg8ChOTT+7sS1gApv07zZdomRs29gkVwzDGEBRZoU7+kA@mail.gmail.com>
Subject: Re: [PATCH v2] pwm: Drop the module reference before the chip in __pwm_put()
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>
Cc: m.wilczynski@samsung.com, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Uwe,

  On Fri, Dec 11, 2026, Uwe Kleine-K=C3=B6nig wrote:
  > I suspect that using /dev/pwmchipX takes another reference.

  Yes. The cdev is added with cdev_device_add() and has chip->dev as its
  parent, so an open /dev/pwmchipX keeps chip->dev alive until after
  pwm_cdev_release() has returned.

  An ordinary DT consumer won't show it on unbind either:
  pwm_device_link_add() creates a managed link, so the consumer is
  unbound and puts the PWM before the provider drops its reference. My
  commit message describes that case, and it is wrong there, sorry.

  The case where it does happen is a failed provider probe. If a
  consumer gets the PWM while the provider is still probing (the driver
  core allows that, see device_link_init_status()), and the provider's
  probe then fails after devm_pwmchip_add(), devres removes the chip and
  drops the base reference, but device_links_no_driver() only makes the
  link dormant and the consumer stays bound. When the consumer is
  unbound later, its pwm_put() drops the last reference.

  I reproduced this in QEMU with KASAN on next-20261208, using a small
  test driver that forces that order: the provider adds the chip,
  registers a consumer that gets the PWM through a pwm_lookup table, and
  then fails its probe. Unregistering the consumer gives:

    BUG: KASAN: slab-use-after-free in __pwm_put+0x21c/0x260
    Read of size 8 at addr ff11000004b85530 by task swapper/0/1
     __pwm_put+0x21c/0x260
     devm_pwm_release+0x23/0x40
     release_nodes+0x9b/0x110
     devres_release_all+0x104/0x170
     device_unbind_cleanup+0x71/0x260
    ...
    Freed by task 1:
     ...
     __pwm_put+0x8e/0x260
     devm_pwm_release+0x23/0x40

  With this patch applied there is no report. I can send the test driver
  if you want to try it.

  In the tree, aspeed-g6-pwm-tach and mc33xs2410 can fail probe after
  devm_pwmchip_add(). The consumer has to get the PWM in that window,
  which needs a lookup table, or fw_devlink=3Dpermissive/off on DT. So it's
  a narrow race.

  If you want, I'll send a v3 with the commit message describing this
  case instead.

  Suyuan
