Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303337;
	b=fdYJNP4Sk/u4o3z0mIuBMYOpcXT3LI+Sp6Y1pCGqMw/8efdFdoBgCsZjnLraszPVE10x
	 xnuVj+pRLWXyevb7wyciZ3oTaVPlddYLQjr8wB2qxN4mwVpX016TI/qEbA6qFvFuUN9Er
	 rzLmSUoygY/wCwCWuL/bvuREcfHBs4n2KOXzv3KWfRt1BkT+Qp3kOiRHtGFdDWhi8+VC3
	 cWuyciQtAXYMKTPQCSW4rfJz1qy37K5offP2Vyyr0kMYJf87G0YrIwLHGDPqnErhch5KX
	 cz68fxCXtiJfv7gDAYLLtGe6mhpENO3O2IsFlJREpvp87SkOMbCyHmHAdbYB3MxuS4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=nVkxu4J9A3zrTIrjc9Gt/DNeMCBEQlUiSsuncVNrQ54=;
	b=4kNTWgxtoKxMVvt717Newe3t+asLAMY7BBUl+WSGe/AoxBBEERYLchIAF1TnnUCyPmxM
	 W040M8318XGTbjUQwpwmkSSwxT4w6Ce5XVzFpQZD31lE6XkDvtngjHUzBsZ4oUooJeIqY
	 GiOe0iqqa2kKLbvIBOw7O2NL5KWi6C2Lsmd+9OGID7u+bPgV7dgo9ALSRG+eLqlqE96LZ
	 vqDBMa7swssZq4wW6WGAGyiMcdmdojVRzubs6w/RV0kBuS7XOmmDYa0qYkQ3jGOpOMIWs
	 0wcdpeX73i/lGlGbln8LUA7WWkZQf4/An+y6uyYw/jAlZdXt7+8zvLVgqqXoSEBcupQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z59kG+up;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124FC606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z59kG+up
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a2761c69fbso563440c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797303335; x=1797908135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nVkxu4J9A3zrTIrjc9Gt/DNeMCBEQlUiSsuncVNrQ54=;
        b=Z59kG+upUPLu+rYtcmq3rbNhhMf8ZpmP8Tl3rvSOwl7SPJr0l/Tl/+jNkcjZgn/S9c
         EJ0h6uxJENSA6FNRhCm2D1v92yD0oxtg+kpRC1jKzGp7IRCHQQpuWksgD3D5/XY1YfXT
         ZZxFpCQ1IANjSdT440a3VHeytHOLMlsPbKMxX68nibneTXivtA1V5fyZCEuA7jQ6+r7a
         mFeIUUXbardNk6rLTIjgDmsHM//QFF2NpoU66ZAPQAfugQG8w2tcG1uxQriMv7bnJC6c
         Bql+Wzg3I+4MooG/7PkBxMrLHwJ08p0FtfrY5Q2moHKg9seV2+VEHkIV+t01R9fX7U7T
         xHFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303335; x=1797908135;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nVkxu4J9A3zrTIrjc9Gt/DNeMCBEQlUiSsuncVNrQ54=;
        b=iXwciAqrsGaaf+AxEjOuxr3cKV4y7RLguicKCf93ziCQtlReVubyfxc/bfLeSyMf+A
         oKQTL3OdkMvlRuuvxJM8yJmJgmxgcl2To8wq69lkPYh5n6rIorfmVBsm8vyemxXBqpQJ
         GnguQdV/xIlwEE071vOo9z8CGO1QWbci5IAV5bTyCH/dLUSoTZdTwCb6QL2+lqp7fQE1
         BCBGbgn0XKUKXNxk5Mk3SrdIIh0Q0kewbIGTc4LlVg+rK09AK5eXYLJumw+Oz6HkHFYf
         yOXc9ilydzvS3+lr65aCWhHsL7ndrVBo/rHItmFhi7P3fHgFEtAFeVnLUUvrwtiq9wvF
         Z1CA==
X-Forwarded-Encrypted: i=1; AL+hErEtvsxLAMRABRTvd3loLKBCTpmrnB3Y8TVExu9mQB+bGuLjeuO3+eALxWddr8JMzn/T4/EnoaUhJGF4xJo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5Bfsbgrmotnp0t2rTWILgSCZxdp6Md0x8Onqp0fyveMVmsXZf
	BaUmgoyF+wp0eOoHTCgjpaHv51BOGZ8SFgEWTiADGN5dNG/EWC1plV4pEDXY9uUgisY=
X-Gm-Gg: AZFdTZeOwZnXxYZbox/k99K5SCCGsexYLMM/x+6tWGUY5Dwre/f5MaWeNXh9FGUsuQj
	VUNT5TAGa/DO2LVtlc8RNGYIr6uVeEJ7EW6rQezbcuoAZD7pAcagyXU3l1VzvOBwbPFTyqzPj/G
	1n0DIiRd5WbQrCba7gyE/nC1YUgRhF9uBsp7cOOrGd2bk/nYy1aY9gYCJKWLvs570CCjTCa7bbo
	y7PpxHn2Oi/oQheu6nRVztoRn3FIVQfU8HZ8+o9PmCaiJHl2EltuDpCv0lRQ5Tofemot+oiHtf3
	MN4LUcNqruvK8iCoA3XhKEvFefznHPDhtmSnEXJsY1Kr+uP+OpBCXwYyVTlr/luzXDtj8dKtF4W
	42K4E134wb18scsUz9q3DN/JzkYehaaPC9GKn2dI2j2YA4Gtc97jrI+I6Tq1I7Zbb3Te3pGyALq
	tp92gbZHbhEdH/FR89YxIeElrJ/EQKtmEVDxD8SBjf3hhbDBnSnwB6E8Av7lfg6tuPOfVCAozpV
	WZh+9JP54SZ6ePofVd8co9FInLzS+0ntuiQQvTW9YtCi5cl8xkbmGpvNuJfiyuuSh0YK+1AxULy
	bqeJg+sMdkZ5KZOedwiKmFLhR8u1fhUysAOhFLQ6EnXPGiDl+XFcHMNQ8TR2C577Kw+l74+PXcE
	U1yXrwxMyEyWTYcxsPAF8Ue90d0aUNQm8/6Ab968qj0giZQi8Ag==
X-Received: by 2002:a05:7023:c9da:20b0:1b5:f8d2:d2bc with SMTP id a92af1059eb24-1b783bedf3bmr577110c88.12.1797303334959;
        Mon, 14 Dec 2026 18:55:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm1117803c88.13.2026.12.14.18.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:55:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Josef Bacik <josef@bacik.io>, Bin Luo <luob87709@gmail.com>
Cc: Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
 nbd@other.debian.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261214033353.481-1-luob87709@gmail.com>
References: <20261214033353.481-1-luob87709@gmail.com>
Subject: Re: [PATCH v2] nbd: serialize nbd_start_device() across
 config_lock unlock
Message-Id: <179730333396.1232817.13123703758951029034.b4-ty@b4>
Date: Mon, 14 Dec 2026 19:55:33 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Mon, 14 Dec 2026 11:33:53 +0800, Bin Luo wrote:
> Commit 8b428f42f3ed ("nbd: fix lockdep deadlock warning") started
> releasing nbd->config_lock around blk_mq_update_nr_hw_queues() inside
> nbd_start_device() to avoid a lockdep dependency with disk->open_mutex.
> However, none of the preconditions validated before dropping config_lock
> are protected or re-checked once config_lock is re-acquired:
> 
> 1. Two concurrent NBD_DO_IT ioctls both observe nbd->pid == 0 before
>    dropping config_lock.  After the first caller sets nbd->pid, creates
>    the sysfs pid attribute, and spawns recv_work, the second caller
>    re-acquires config_lock, overwrites nbd->pid with its own PID, and
>    calls device_create_file(&pid_attr), triggering a sysfs_warn_dup()
>    warning ("sysfs: cannot create duplicate filename '.../nbd0/pid'")
>    and returning -EEXIST with nbd->pid corrupted (or spawning duplicate
>    recv_work workers when CONFIG_SYSFS=n).
> 
> [...]

Applied, thanks!

[1/1] nbd: serialize nbd_start_device() across config_lock unlock
      commit: 8f4b79df86d9bd336a3cb20d33ef506a16cfa704

Best regards,
-- 
Jens Axboe



