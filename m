Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796210823;
	b=tR9Q/CcOwxEJIZ2hpKbUsMdY+WbRv3ei+aUV5zay2feRzTYydAGAIishio0f0kleS6EV
	 37CvDc44WfoIui5CTVOosoJcOvneixqJQtHigG1zZDMT5lySRpOjGGSXM/7hkxNOOOPyW
	 SVQ7YU7J1+FsYrcSWDLgP5fd5l194y+vgSPg23Pq66VtgZRX9l1mYJA4GtpHZkGip3S4p
	 QP7h2BjyhMwUrkESeEdA6bKmwT7K4ZO4kCidGFadnIXIc83FjDRLvD+MiEXkSTEoc0mfj
	 P5ZB240I9/B20TmaEeqOan27DzqiO5WfWM3W2RjjTg5hXlz8rMcYZCXLH/RL6SEsykQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=z2H8vUpaWEhmEeYDg5JIhQeZrMGOerHVf1yF4VLGOpg=;
	b=Q2p0kkn3EVpC1qJ9814rJY2n3N9CPXj2lLkZV+04NDh5A7G9omhfmMpn7W/nOaRWEPIl
	 3FAVLEnOIGQY6UZ0Z0tuiQyHT4BqKV8uRT6aXiE5/HAabxpOhxqepxxpjwV7tE8vNL4b7
	 unb36dEx8xFTkIaPFlElBU201UPoeCJj0O2qxDHJZhUB76ZlZHhS6hgqVEqsJhz7XKCfK
	 WnDZWTpxbwRYx6IvSPmZRDQgF01YpYizabgAleUdc/1Pi3d12NUu+r65g27UTAfJbkDil
	 J4RURZfs48shdSznGRxzdqsiynyBk5iz4Th1vlmFJ4n1SSIbteEb4T8Pr1bvHxUmGYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGnlGfNe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B4B606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5B4B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGnlGfNe
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so818451fa.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:27:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796210821; cv=none;
        d=google.com; s=arc-20260327;
        b=I5WWC+ptmEfjQBiPB8FmdqLpKwXPyGA2fOxaRowOhHaT7B9JbvRbEHN5tmgwQOjnf9
         ixX3w16vOk0rDKyVydk7Mgi2ZOXbbFn93zvNsz30LXFLobT37Xj3XRIm1IiUb4xYVKLh
         HkFQ87Dp7xnGqY7eWfCQ+nsIZYhh5eiD7YN3N+n/WkYRIasR0DasgiZRYg3vL96jAKyf
         Mr4HHXPyL3HmKN+ZK270oCfRaHq1ckakedZXcmm2auADW4SneN7rMGafG5w8KodaFNXa
         7jtrHu7I0om/yzMt4FUsIem8T+oDrj1mNwbseVpwWro3jMm0YQK4NFzmb+Xo4SKa9vXt
         R2zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=z2H8vUpaWEhmEeYDg5JIhQeZrMGOerHVf1yF4VLGOpg=;
        fh=q3F+IEc4OUgNm78tU2qPyR5ef0CDQdJQXT376A7WEjs=;
        b=M0Tp5iRRrHKkPZEJnp85qspOS8MI/1NRXaknWMzixJMw8sot6ngE+okB7B3pn0KQ1k
         cGFpIoN7lh+8y8EhiMeZBtfhMDoEjDrXPc0EdQdHOrJyHWWWIONpZ9WfTBebwpWtp2t7
         LYBV8tlqi5k0G6Y9IsknHzDVh1veIozVpWLZ/IIs5RzcuDfR+0sCqM5spdY/clR0BeWV
         W0uzA/Fm+wmnYj6mhAo7lmCU2qosydkqA82p5G6t2YnfRGAg/gBhNlHWQggEjpXvZXkW
         Ypu66GObI69XqOiRnCLKdZ25xgUnegkD7fv8fYfj4shmGzLgakxoEVRuUzqsjG7/5ErY
         BIJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210821; x=1796815621; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z2H8vUpaWEhmEeYDg5JIhQeZrMGOerHVf1yF4VLGOpg=;
        b=wGnlGfNeE8lxNz6SuraTqj4g1y9KXk/ZPATpGTCkKo5d5t+dKoXPXZB/OOZh1p7j8m
         YDu1bf9b2MJlQjK9AdUgeF5jaIuaA/s3ahd8qBXZGykHQ28ApsqPYIpP7KfKtKhMaqtQ
         GSffWvbZDyeEWP6K7vSgpiu/88wDtl0ROMRJ10yxJYcjDB10ZhQK8hys7x5/9ZU97rUY
         UopIoF3eMxkv8rs7C2vnoOtBhibdloW5CbZL66GRoKhurhgwFu0Cf8Me1WSDT76Wz13D
         +gwHl6l8ShxGHwsGCOJEVCq0WsoEgqiw3ptJn/GovmLfBfID4ftqptkuju0sjPV69MwG
         EZwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210821; x=1796815621;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z2H8vUpaWEhmEeYDg5JIhQeZrMGOerHVf1yF4VLGOpg=;
        b=LPuhgJQNoqDAY1zObDP9c4kkg7OBnY+Nv9A1uhr+0xN6X7/VbGwAdMH7yvmXzPxpVf
         5kmQ56tnWtIeyebKabu3JWlI3LCAa0a3MoVBYuYEyCBgMaRda4Xe827Sinh5pSyuTSiC
         lGDIxTqotJNgfoTIN6LyOuWnG7HasP1Ndrpa98hMOti3qfi2jQZvJPhVaYeEyLZQ+60q
         wyqC4Q87QYixOAQ+NGmVeEbb7ghwELIYSfC5TjJ32gGeBOtmc9xunwf9TXeBQnlPFepg
         8sTlGf4ele0lhbBhtvluamZySr/YtpqRz5lUYcOmG19XXTayKTUmWimELqO1GjO2u58Q
         cZpg==
X-Forwarded-Encrypted: i=1; AL+hErHCy9iSkfdRkQMwVUIITYyybTWR25AK1qUU6e5T8pbImABu6qQ9BMtA+5orsyzGNcRQDiEzD8Eq98w2Xrc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+vrNc0zrnaJuNW3qaHysbk5Lxty1i5dohWxr8ZK5ptBoTtzbM
	S9ThIIVVPHDKRRwOiceQ4TnyDSHHK/d2lzuXfbhF599N6xc1dRW+aFa6V+4LJkEeTOxYEfuBjD1
	g1DuSCXBjbUsF306mvlkTReb497Z/k4A=
X-Gm-Gg: AZFdTZdq4Rc6B0NqR1hp73Sfjk5KdBg31GRxhnTRld1gHMH+3Y3r+IIOQBkBrPz5hTg
	UTqPdjqv2UuH5q5LHuVasyONG/hG5JwsTSQNwNzR0XQjIRYyVHL9XHLyvRUXk81a3oEVxb6FEaK
	cckc2933RTGL7q7IZHtoweA6RswA8j5NSIBGxpPSxWD7B2e0ObPvxY1/iECbZPItDnI0hnyKMBh
	g3+lMS+iTmZpgcxmB/WxWqxFYrzaEEIvBSF9V2+e8rIDIOEQYGXAKWPjzPxbVmUx80zF9RC3kyu
	jyHNbXdl9ULiEVNqUnW5LdcVxf/2erwX5hGcIxPjX0vOek5+9gF/jJWZmWPAb0zcmFg7m9Ljvyx
	WzLSsv1QSARerCYL3wr7ifvHNlqmBhVaLFIGFkYEn0XwdoUz91lrAeec9PldK2uxQC8xJ7yRlnL
	SQQ2FG1e3SCd5q8uoep48w6lYjgGRGofFkpRwD6uoeoe1XpGjWs2ftsNh2fxGxXgMRO++dt3D9j
	+ywzFIxAm1UwnYZmtiGcaw=
X-Received: by 2002:a05:651c:a0ca:20b0:3ac:dda0:efdc with SMTP id
 38308e7fff4ca-3af935b15edmr59186561fa.16.1796210820882; Wed, 02 Dec 2026
 03:27:00 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 05:27:00 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 03:26:21 -0800
In-Reply-To: <17dd8504-fd81-4d8e-bfd8-bdee7039c0b6@openvpn.net>
References: <20261202073822.702-1-luob87709@gmail.com> <17dd8504-fd81-4d8e-bfd8-bdee7039c0b6@openvpn.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 05:27:00 -0600
X-Gm-Features: Aa3M54oChleselL9eHO2X9YPUbwSx6BMgRZbmDyNWX8ldltOT1q7hQYd3W6Agts
Message-ID: <CALa7h7HD8zgemqDqAFvyNbupSaB384LV5tPJqezvGmKoWXGr7Q@mail.gmail.com>
Subject: Re: [PATCH net] ovpn: fix use-after-free in ovpn_peer_release()
To: Antonio Quartulli <antonio@openvpn.net>, 
	"Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>, ralf@mandelbit.com, sd@queasysnail.net
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 02, 2026 at 09:03:49AM +0100, Antonio Quartulli wrote:
> Thanks a lot for your contribution!
> However, we already have the following in our queue fixing exactly the
> same issue (+ some extra comment):
>
> https://patchwork.openvpn.net/project/ovpn/patch/79158eb33d6442ca84b03593596407cee8aaec0c.1795703343.git.ralf@mandelbit.com/

Hi Antonio,

Thanks for letting me know and for the pointer! Glad to see the fix is
already queued.

Best regards,
Bin Luo
