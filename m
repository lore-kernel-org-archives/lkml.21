Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459807;
	b=U/5fXC9IKy+3m8ppELP3bT9VktiVwk2mSYS+dP8LvpwV+yLsohBZm0jnfnhoWd9HazKP
	 UnO9G3aQjSGgUShg0gcm9EdkBt3vQLh2wh7t4L0aeyu+SwmeZjawwSfMn9ZvyugWrv8Cd
	 Lz78ZSPUcpe7ySpWmMSchX29ASGKt8nM1mDRcoSXXqyA2JQf6bIL746Ua9S61E3qgEScN
	 xeLIgNPLHMBq65xT/8EC09NjhRDy55b2H4LXjIRtXJGizARXDwhtBZJiHhcNsMk1dbyL7
	 XGDMUg/XL0ZsRNbBh8OUdgKg/0sEWO0frJeZZU02vtUptynqIup18BKjUWefK67nMVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=mobexQYcwgfPkY5dxXn/ER4EpssWvUxZ0Rfw4ykBpwQ=;
	b=EA4BP2bF/gDkMiPBKlie21qxFpfxIUxdqaEV4CZ/S9eY5WXnwtLXZrhqq5PXyQ3JrMLI
	 KeNKc9/ZEE1PQEYwfdwZQomZkD+Fx90iAmOPGOboUK7Q5/OHsTKmJ1uX3HalVV2fspuID
	 HlVlzxpsyPq+eivKFraGuEZmesxxdAR9FKVvOSTf4wuYk2FRI79WoYtkv+FN24u/5zLFw
	 Q7dTxj9/XCxPIkbPAaU9c8BrWHwGta1dZQXo26szSp67L3yAA5d00Cv3rRKcLIHRL2N63
	 asXhc4gLm0QvhWTruQ5MVzTzAV3C/wrpctU59eOU7J2r63FySuuuICXdA8vT5ztiS3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=SYSbmijS;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CDE606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7CDE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=SYSbmijS
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so1191255e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797459805; x=1798064605; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mobexQYcwgfPkY5dxXn/ER4EpssWvUxZ0Rfw4ykBpwQ=;
        b=SYSbmijSjxbTQSPIZrpiSJNOw/uRmkqLeQqUFU9dYBGzlSPmd6+AgB4BQ8YThe8EAC
         bw0FaF0CdiZY1+fOtPjVofuSrPTi/5rRaDZQ2ScNoybhO0ElCYieoG+qdukKWO5PBgp/
         MqvKf7QjgCCXMaN+VuQoHr/OwQvdcXAk9MW4e994F6NcKu5UA1rktrL288r7WfpSmUou
         tb7tVHpQf7/+3DLj/h2YuUKM9c1EGmmGFSTsG+SVc6dBCSbzRNW6/2pII5e9Tn+9YvIU
         XQQxBqRoEv/aX/WVFyTNFm63DE5Kv6MHt2e07b/UV4mCcMmQoX+DgGR6NGaZPcjfEHxU
         0FLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459805; x=1798064605;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mobexQYcwgfPkY5dxXn/ER4EpssWvUxZ0Rfw4ykBpwQ=;
        b=m5YQPNSaldmSM4rIf641Tq76E9YNKsluEHMy47IviIJD8YtvW2Cfiy6U6SNFhojz3a
         KgTmKnlbH9ZXIEMoBNyNO7rK3gcuAAALap9yOsyBI2KAWYVgrkIviubEhacHw1iMCg4E
         a/WaEoHIlRd2PslxQIW8fe3DQZrwjuUSxpLYBze+JtKev7h+2LCiVbEZmo40279Jb0Py
         AWO67HUzZOebybw2vSxCErbBW+2pcyTScyrBMaM/PGAXsKo4fRpRUfA06csXv+YNrrLG
         gzNSXE9ac1E1sI73OQRuUItrKLUQPmybXXdiy7RrlY87ZN5aXfnj6sS4PN1W5QdyGZj8
         f5Vg==
X-Forwarded-Encrypted: i=1; AL+hErHcyBN8eKQy/Hl8ZLCIYdcbMNLc8qlxOH8OS3F0wc1ycTg33AKHD6s7QwZDRru3zWIZM51dXfL55BzeAXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEI7spuhjfKdX1vIl0VVBK5ypwOuAZJyT0Zp/VMe+pLpy7o9BDd
	+D5M0eGlHPVZnBrV48ztQItIMcm9a/W4wbO+Y4bRG1IrCrei/319F07OGVlfqMpueHXVTP2r3kp
	3sOTCdco=
X-Gm-Gg: AZFdTZekV6Oc92OOTvuyuwjv1AL2QsNNxjMzVSCdTYk+DFxddwBLcmOvFjBvOv3LHXL
	Di+PGvIwFg8IBz7KItItN7FnPGL4hrbHTzJkUqeS5RkhauALsIuDCeExGrPjVO0RvaoUaQUhO14
	a1RvVePYoYd9Ft9RY2cgxSgGKAoeyqjf3xBHbROGm8kvTN14/tySNMO5kevGDo3F181sPQLPpMl
	h1qY/U1BtXCBpRSr0uSqrmLuIh2FrpPZxllVEQx5+PK6DhujNd0Hhsyv5s7YA3pvR8SQfKTy7YU
	C25n65EHzJ2d7xV8Yomzzq22nBXY0NwI8uAfbGF7etVaPllqy+ucYkOevsEJUZ2iyGndNqjaDbW
	DGkwbU/slQPPJ8VbBa7R5Qg5tL8qVXTyCx7b0UHKZuyZOkRil3y6r4X73VUXVEm19nfNWzxa+Oy
	KwCsUdNK3t4+lZzxv4GOqKr99MZCSQLP4QvoZkNU3AofyDNbp+jIojBeq2JHBaz8nLqy1C6CAu5
	RZNcesvuROsw1jrF75LTl213/9ZVBakNHUBfWos0A5ceYTv+fxofAoam0Myeg57n1ZM7YZqrTRe
	3gTpBbPGzLzRA7jWGQjxKNiXTJQrof+dlSpcENiStjrjFs/rCVqercBb8IIcxmTlOa/JdzaP6Is
	QlpYGPrPb6Y6ts9YwOA==
X-Received: by 2002:a05:600d:6510:10b0:4bd:99b2:3629 with SMTP id 5b1f17b1804b1-4bd99b236fcmr15796655e9.20.1797459805279;
        Wed, 16 Dec 2026 14:23:25 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286ea0fsm38596315e9.1.2026.12.16.14.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:23:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 23:23:22 +0100
Message-Id: <DNMIBLXD904I.U8A1UQQ92SQU@linbit.com>
To: "Yuyan Dang" <dangyuyan0427@gmail.com>,
 <christoph.boehmwalder@linbit.com>, <philipp.reisner@linbit.com>,
 <lars.ellenberg@linbit.com>, <axboe@kernel.dk>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH next v2] drbd: fix peer_device conf and rs_plan_s memory
 leak in drbd_create_device()
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
X-Mailer: aerc 0.22.0
References: <20261216061803.397-1-dangyuyan0427@gmail.com>
In-Reply-To: <20261216061803.397-1-dangyuyan0427@gmail.com>

On Wed Dec 16, 2026 at 7:18 AM CET, Yuyan Dang wrote:
> In drbd_create_device(), create_peer_device() allocates a default
> peer_device->conf (32 bytes) and peer_device->rs_plan_s (128 bytes via
> adjust_resync_fifo()) inside drbd_create_peer_device_default_config().
>
> Tested on linux-next (next-20261211), corresponding to the DRBD 9 rework
> series ("[PATCH v6 15/21] drbd: rework module core for DRBD 9 transport
> and multi-peer", Message-ID:
> 20261211175147.688458-16-christoph.boehmwalder@linbit.com).
>
> Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>

Thanks for the patch. This should really have a "Fixes" tag for the
mentioned commit (and also the netlink commit, since it fixes something
there too).

Fixes: 0375d719bbc3 ("drbd: rework module core for DRBD 9 transport and mul=
ti-peer")
Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")

Otherwise, the fix looks correct.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>

Thanks,
Christoph
