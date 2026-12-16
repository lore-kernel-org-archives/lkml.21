Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464950;
	b=ESOZ8y/v+27NubPR8ZBP9Mo8eK7GWNtD/87amgV0+qQyBDvqFyEbPUkhH1jfoDMc7iX3
	 DN25cFjaQbAoQXCGRjQfXS1oONfnDfUGk+30J3R3QwPUmYXXjzeGMbtCzPvx+THCowoGM
	 owZarum57SrsHJFQKps1CRnNz0DOtrkCNUtnADexPwrKeMbc+amXak9GA7bk0pymW9U+m
	 AmiH50NTQKNgB47THxp594cNuff/Ok6YYmmDBWdm7H5cXGpmxpBVeiTIZ6Hu/6pOmXF55
	 W62HiGJa5vRkm+kpGWWM+NXsJkoV6MLv3k6jG0wOxqBzOw1B6kD4Z7sJ1BUU1cq16Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lm/sWiO0sUx5LdGSFMdkPmodjJQe5tCRQjnKp1ZgNEM=;
	b=EjdSwIUrJk344iZLNXajht+nZRfrSB/PMmtJm/8k0RbwtxadrAm2xhWDvQyHNMhALKYt
	 o116Ilr6ubSlqwurGDWeaByL76TtnujpLZ/CwMuzyTSCU7RMXUdlWdJnwPyhQ1gFhSeiM
	 6z1rzerYji4eUTyjdRh9Tqtv+RG/sbDlPgoMWGl/knSKMhJ5zPcHhfWSSuRkbkau4TXaV
	 i46n+dfcNxYUgAJsP/+8kuGOwhueN9LocdDzqV7AvgdXUQ/AmEDFIjmhjkC+BhRC3DqNh
	 IdDZucJYUKyv6PSGEWEBCKIUm+3yS6Gy24tIEMwvUZDOEsYCQtoZVq6X3E7gbfzEP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQK9fjTK;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BFB606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4BFB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQK9fjTK
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b962fcc344so56335a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797464949; x=1798069749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lm/sWiO0sUx5LdGSFMdkPmodjJQe5tCRQjnKp1ZgNEM=;
        b=IQK9fjTKt9HQSRbSgHdPTEWUPaTHeeDG0iBelbsRov2l/Ke1Pl80mxHshnyj0H7spl
         YkMpmIbhIqH05QCayQDN5V47xGSECuWH6gnRZiTicHUP8xsXwWzMJ5PrfUKLOCcxXXpd
         sVeHxXMbDl8641L6HrRj0CSW5r1iyVnLC1ruSZCLFXTGJtcBmk182drn6X/dyOKMpXlr
         O4SfmMF5VLetUY4QVaqxy3Dii8KrqnlwepOD6OWdm2kMT8OGaUEEqWpg+snYAJ+L4bnw
         LcJ2ONkpFsHM3AWqtlk+nTfWfjo7GB4fVbWVNpEvQ9jK4xIpSJYNfB5KG4QorEgUx3yo
         +ohQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464949; x=1798069749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lm/sWiO0sUx5LdGSFMdkPmodjJQe5tCRQjnKp1ZgNEM=;
        b=f4KyTtGhoIkwlt7qcj+s7pXEs04c2BmeqOSQlmrs3X9h4ZlRpOQ5MCQ7oV8fY010g3
         ml29tsXekXcHlCABokELJ6BJoBqcw3wRoHrDvd+8vGj8nbonnTpM2BxyzmwP6ZTwHDUu
         Q5hyCz7TELlrqoA9Jxb7W9pS2DcrbTKIBbo+BzyV0tVLIta4ZrixjAkCkH4WJCHHpodT
         Bzokzsc+VI65/wLglPXFCh2ixDSTullNFGV8y+3GDxsn7JWmPeXFxr0EN9lH/ldA8Ank
         4/pOExyw2/FEQVJEveW9YyJHziynHY3YsaWBVeIm3hIe6CVyM4L9IFTDyTvlyKzAesyZ
         OeTg==
X-Forwarded-Encrypted: i=1; AL+hErFfhSjA4PAw/f1s6wuwG/0v+EDChe/m+/WF8KKFmMtMUI6N69z0ZocprAAem4EHJ5GiP5N+EWd6Sjrrwsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4iiQycTnAr+AO1mNtPIcI9vehNsZRbm+RxihOz7qmFXqNT4T3
	tcOovAneKWFZu1mgfiOUBbSqiwwd3QGntA/Lri2IgBX827A6ajuSWeRE
X-Gm-Gg: AZFdTZcqHUZuOAXHsaffk0dWP9tEbqL3O2vkIpqQy14eNB2DnLd1x43y44yK0dbOuxl
	e8qYwSuqWk8nMbtIBSNRC7RdgtHDZ7a47fzu/QBpzhmioAcOFFFsEqulftoz+kEspymwRX/F+VL
	QswDoolXU+MnLw3PO2kzJv+Ur2HbfDkt+B4cCyyOVN5BPDkNP0mmwDGFBZ8P2isa7LkjWNA9TC9
	ou17k9wzoTewcTHvqeVPXvl7J3UNogg6wMwF9HhjTcRL+yBdZBbQfrBNWXcHrM8EiKvF6Izjfwz
	/wugRL0kUl7MjFHWZ4nMpzccGDAB1totuuumY7DVzonhMQZntLHxWfQaDuhgbAKYQPAUxnXv7TV
	5f+2Uh/L7sErUGUrd6gs9HJEaO38CcS/n8NXm5sGskooaXZiH3epneRVBJH9YmWgvLMBht2gQja
	gLJKnDqBI8+hXB2/kkc43RB6Gq1lczILWO/MlH3drsrvNHiLeUIDFQ0JoCfrr7ekr9iX/gK9Zq1
	yUA87qVslvhG8kZY1iI5XKfNesNSD7v1CVDmMgDMKsRYr5whmbxk5yT24v0NYkj1p166Zl82L1h
	Z0ogEytkaQgwxdZrQJgcCpUpicN/xl7PhmLLHXNTQiWLxrq08LvHK4AqR4v2p/UdgFXNMt/s2PD
	dq2mUOyMwtuJj2HTKcTOyMzn/nNlDjtY9tAEEM60E+BGexW5IWaIDk0n3whGlTWfvNpVxel4U+G
	jNSulX6SUlOwIwqGvfxhL/AQ+hw4iw
X-Received: by 2002:a17:90b:55c7:b0:3b8:b7c8:a857 with SMTP id 98e67ed59e1d1-3b9691fc614mr364792a91.1.1797464949153;
        Wed, 16 Dec 2026 15:49:09 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm12857219a91.2.2026.12.16.15.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:49:08 -0800 (PST)
From: Eren <manbing3@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	dledford@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	jgg@ziepe.ca,
	kuba@kernel.org,
	leon@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	manbing3@gmail.com,
	matanb@mellanox.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Subject: Re: [PATCH net] net: annotate data-races around dev->flags
Date: Thu, 17 Dec 2026 07:48:54 +0800
Message-Id: <20261216234854.1789976-1-manbing3@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179743519427.3136.2634335705668958258@kernel.org>
References: <179743519427.3136.2634335705668958258@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Sashiko AI review wrote:
> [Severity: High]
> Should netif_is_bond_slave() get the same READ_ONCE()? It still does a
> plain load of the same word:

Yes. netif_is_bond_slave() reads the same word from the same RoCE GID
work, so v2 annotates it as well.

> There is also a plain read of IFF_UP under rcu_read_lock() in
> cma_ib_id_from_event() in drivers/infiniband/core/cma.c:
[...]
> Should this read be annotated as part of this change too?

I'd prefer to keep this net patch to net/core and the netdevice.h
helpers. cma.c is in the RDMA tree and syzbot has not reported that
pair, so I'll send the READ_ONCE() for it separately to linux-rdma.

> [Severity: Medium]
[...]
> Should the bonding writers also be converted to WRITE_ONCE()? If not,
> could the commit message say that only the net/core stores are covered?

v2 keeps the change limited to net/core and says so in the commit
message. It names bond_master_upper_dev_link(), bond_upper_dev_unlink(),
bond_setup_by_slave() and bond_ether_setup() as still using plain
read-modify-writes. I plan to convert those in a separate patch for the
bonding driver.

> Separately, this isn't something introduced by this patch, but
> bond_ether_setup() briefly clears IFF_MASTER on a live bond between
> ether_setup() and the |=.

Agreed. WRITE_ONCE() alone would not hide that intermediate state, so
I left it out of scope here. I'll keep it in mind for the bonding
follow-up.

> [Severity: Low]
> A few statements in the commit message don't match the current tree.

Thanks, all three are fixed in v2. The message now describes the
writer locking in terms of netdev_lock_ops_compat() (RTNL, or dev->lock
for ops-locked devices), refers to netif_set_allmulti(), and states
that only net/core stores are converted.

v2: https://lore.kernel.org/all/20261216232740.1787637-1-manbing3@gmail.com/

Thanks,
Eren

pw-bot: cr
