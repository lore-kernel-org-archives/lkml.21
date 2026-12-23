Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996567;
	b=mK6fjo/+ZM2S5BCbCxy0H6I3sfuDT9X8SShWGrn7yglaxaIN2+b/hOKUZ5+ou8sARewO
	 ap2Gek4Oej1WwNRWcOghplCS+73es/PqpJyBOJCygeX2aIFqQ+3grHNOB5hmbyYWHU9Y6
	 RR9kJHtkKN3cSXlyOIDB/B6ApHcrQuCDSRFd4h36vXr0ExCf1YKxbjpERgtrfUUIdOXGP
	 K5IyJ0bZW05jzmZWTkGyrD9mnffr502dqsrST9F8FXVZhZ/g7r7qIpDafPgIWsn1a+uFr
	 PlW8oZzZfqPdFxCTQQxqC0AS7KdDQd2tV8O2ysAZu6XOiXZi9L1rg6HVYiJ6Dz5NZ7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wm7m1edO931fcudOfg7V1OzEpEE4S/T4/7P8F7Dqk/s=;
	b=eOSyEPnmdpby86MdQm3nqmg+C0usX+dWuFAJl2S+i4aAe8q3KLDPcLpiIc6lTFhfigPb
	 L3PypIVdP8XNgMRKBnWiYhZurahl/jbvI9v/YRCu4z1gfR1lq3yrRZ6mIuOLUjJLxIIuZ
	 iCPBKZDcSHjAoVtxKYXJ+nXakb7gcLRaVHTlMbMmKkNtWn+qvfK9t8OT30woLKwA1BrkX
	 4AVMARkH7hUTCsyLZAakXfkmxiqWWlaL53Gmwe18lUTUfH4erK8GPSTGKTg5bLTloc8u/
	 IH8T5CMJliYugRHu7+5UA2zc75pnqqTu9xq+ukH/DBzJ+UF2JftyfMaue5kv2CoMBQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S728TNmn;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB9B606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB9B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S728TNmn
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-7324cbf4783so960553eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996565; x=1798601365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wm7m1edO931fcudOfg7V1OzEpEE4S/T4/7P8F7Dqk/s=;
        b=S728TNmn/v1UP/lOfrc199iChNkzXW5D0cm1q5cAUyENhUOYvQppixmS8HwiBEgFvv
         RONdUkW4ZEBlHg0gcgTCOn3y0R2oje2lRVZGA2up2Z3TZwSgChCB+0J9LEIfM4Ue/9Vl
         hk4rhJZhXht5Xmg+VIWRwzTnIJKdk/oWZm9tyMg9sgQgce/1yu9LpLy6F/2umvpLrSnA
         5TBOWce+skoey3Xz2wbpK/cjhNzoF57rlw1Mf/qG/a6/GjyjsHl8G4PcyypCeV16rNRn
         Qm/YDTjXwD/sOeZANxHyTqVMB0ubBSWoTqoHF+6L6cb/unm97K8L9ZEUaEqkeg9bRFdC
         s0oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996565; x=1798601365;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wm7m1edO931fcudOfg7V1OzEpEE4S/T4/7P8F7Dqk/s=;
        b=B4mGyxVgj0OG7epKvHUp9USYXaqxxyMWAamY4XxEOHAANsYqHEc097WFszqkUsB0a+
         80DEC/EH/2O6WnB0UTo08KtDeZVr4R01zQdpsxvKKjysFYjfvA1Il1ctXzfve799W5JZ
         xd4keLBHDVwz3DfATvvZVS5TaU3G1Q00EfYaiLIIm+ZyEOtbRVSzMBhd4dsThPHIT1rY
         DqwRcFytoWdvNXakQfPjy+xdOTULesm1dMpdHganAmw6aY/8f2b6XsFVm0VKlo4ZlJWc
         6Kuji1aG+P0C9+UZlPefdBURzIYivL71jKL4kxzkPNRl3mYqLcC3lhjTxc+dcQIY5M4D
         xkpw==
X-Forwarded-Encrypted: i=1; AL+hErGvsznR342rCoC8MS2MRrvlocbQYnYl6AIRXOtEVzxBTLunrX/FSLziQq1Dc81Bv4MHpc1Uo2NS2QaSKac=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs9MJiyhkfyWFjLZODkfpRY3rit5k9ISipg5caYwNhgQEgK5cG
	Pd86p24G/+g8A5uAChYCjn56Px89pCGQT36HZ7SgIjO/++N4g9vR/YJPr6YAfDlX
X-Gm-Gg: AZFdTZdB8P70XnTnrzGuS74a2Q4V6zOtfAZMJqn0jAbBeR78nw7c3p4RX0UIN01uvnU
	Br2kmJMgTEbCvfztcVWD/7+fPEKCx7AsS7FkE1ECj5T+tEw0s6VRAJw57RMGVRJkwF9Wi1Y0Jjv
	q7np+KEwqrhOxctTgUl/LZ2klIKptcuUsnbj5hWVfKn5g8oDlAQAj4WLuqpjdvHFlwV3ytj26PV
	UHbrN0XLvtUz0Zi0c27psNureBzMcr7zER4zsalURcogCXEJq3D0QdFSTfngOxjdZMLIx5u1XgF
	Xz6EyMu6WLMdCgknVOIF+NrA20wdxd6ajx98JN3ym6XAIrjsNC75BeDfTPD2qRFgs3od97kQPSh
	NmSP6xo4QmUEf7ZnkxEuLSXPrC8SK6i+naZ/mdf/Z/TDZgQQMJ1g0YZKmmOPnzta6o2r5pF4fR9
	F6FynUenitELHhu6BvRQirk+35RDpB2TRe5QTfWwI4gm/wApxaoZiiuADTUNvCI5MbvqDbFl4nw
	gkIaLLc4UjKChYHhRDwptlKHmQobB5oHm1TWnYVb+GRs2XzZBnOWwmiJ+8F93mLa8yB1jXZFsjk
	ZOcJ8/+Djh1n/N7GZkWu4paeilnTVl77nT5q0mHi1LKhzQba7JoSVw1Pk+z/wWtVZ5DZX0ckJ89
	SvChn0i4X2R8Cccrl1FM0VGgvOxBuELq6jgrfHpI=
X-Received: by 2002:a05:6820:3513:20b0:72f:9ddf:ec12 with SMTP id 006d021491bc7-73ac40f83a7mr2620320eaf.30.1797996565489;
        Tue, 22 Dec 2026 19:29:25 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm12030755a34.23.2026.12.22.19.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:29:25 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: mv88e6xxx: free IRQs when g2 watchdog setup fails
Date: Wed, 23 Dec 2026 03:29:12 +0000
Message-ID: <20261223032912.2922012-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <3f837e25-9158-45bc-a305-53d65550bd38@lunn.ch>
References: <20261222215135.2691026-1-bailuyao1997@gmail.com> <3f837e25-9158-45bc-a305-53d65550bd38@lunn.ch>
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

On Tue, Dec 22, 2026 at 11:00:54PM +0100, Andrew Lunn wrote:
> If a register write fails, you are lost, the hardware is dead.
> [...]
> With this in mind, should we care?

The switch is dead in that case, but the machine is not, and the
interrupt that stays requested points into freed driver memory: reading
/proc/interrupts oopsed in 2 of my 3 runs. Commit 66f35533024f ("net:
dsa: mv88e6xxx: Free irq if checker setup fails") was applied this
month for the same sequence in the PCS code: an irq is requested, a
register access after it fails, and the irq is not freed.

The same return is also reached with a working switch, when
request_threaded_irq() for the watchdog interrupt fails. I ran that as
well (emulated switch, allocation failures injected into the probe):
each such probe leaves the "-g2" irq thread and the 16 irq descriptors
of the G2 domain behind, and with the patch it leaves nothing.

For the polling setup leak you asked for net-next and no Fixes: tag
[1]. Two questions:

1. Can this one go the same way after January 4, with the changelog
   rewritten around the second case?

2. Is that the rule for all fixes of this kind in this driver,
   including those after a failed register access, or do you not want
   those at all?

> You must be board if you are modelling dead hardware. Please find some
> other way to entertain yourself and don't waste our time.

I would like the review to stay on the patch.

[1] https://lore.kernel.org/all/04937d75-4fdc-47d7-8717-58963833e998@lunn.ch/

Luyao
