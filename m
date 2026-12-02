Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223768;
	b=y9YpJj0fapVTfLGiqa4Cn0REtsRC79n7tIyt1oqgJBHiQpk/fgFbyubRfKkOayCv5/aJ
	 4M13nvq3VvGd1uCPwfbtnoQMpWUTmJ4WlQgdZx12yDQIsLNF90DDOhdvatZS1M2TvGbLc
	 DYf0UymivYDJf4pNKH5h2FmE7QbSLn5L3cCd/S1IPzPBZnu8HDWHrrBi02gDJHhCk4e8c
	 GFkZQbYenC8+1VzhX1Jy8YxEQmO6ngRbWRbx8Sx76bKwIvXEFjqkZfK5IxnYYRhZfpSdt
	 RWBFyHzBeBDcI+aJxV93axdzPeJBvnl9jYxTdXnJWNbbs3BOmGQB4umht4B4Qc2QKhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=ZlzT5ENwJMlM6oII1+hiolX9u240ow6khWvG0pKscMw=;
	b=1q5LBRdFfHo69oIhpv4RBZn96SaGO5DRdyEy1Iuwo9PutWzFlT6oAA4ikmkfmxWvJmgQ
	 g/7AhBZlqTYOXR26hYcmdeuf0qVLu0wUMOUQ/b/U74ub4klmWf0jtKS6iUs79jlO/7xMG
	 WsTv6axDOoYG0ma6nnro7l+iUC8wNOxvcjtfnL10+tT5CBQL1bXytqTeGzSjwwCmIw0AK
	 j4zlUedYSATk0PQPL3pjL1vbd8mHh3GxrK8KqHi9Mvd1wbGd7OPSuUGAk+7cSMqhdS8uE
	 RFdoSD3nzi9ym2Ly0K/a+szkVea1w5h//Kh85avrgQMo4QYHd6SDc74SE4XT+vOdVIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=zK2p4kp6;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5106F606A33A;
	Wed,  2 Dec 2026 15:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5106F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=zK2p4kp6
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jfgwj294Pz8XrrJ;
	Wed, 02 Dec 2026 23:02:45 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796223765;
	bh=+JPx4ngIr66o+t4zLrHULp+CIEc7hjb6NJYKeZJN3MU=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=zK2p4kp6slN1WS0e62SM/AeJ8a3kjc69V42/5mbQKnteXNKT6c/c9nLh6fIDgM7cS
	 5PZ7acuMeHTcYe1KSRs+qJqrYAzMOTfGZ7DP3R0TSqygTeSELoNEabJLMJLmydX16A
	 kC6uIGo4xStR33SH72zAHLaCTaTbFH3kX+Ip5ImVD/f1Fvw8d1coYf/IC3lMRIDdkz
	 UylR4cw/1D2jOJgpEjM2gDDJy2vVunPMy9XJFRF11q/aFFe5lVFZvFNFBTIZkETL+i
	 rzyUFeqz8O/ABoL+wc6zZvRGaDNPNIHVzt9hVt3ro5L/t5T7V4kIbJaSwbWK0Ao1CA
	 mR0OLsRjy4D4w==
Received: from njb2app05.zte.com.cn ([10.55.22.121])
	by mse-fl1.zte.com.cn with SMTP id 6B2F2XBV084589;
	Wed, 2 Dec 2026 23:02:33 +0800 (+08)
	(envelope-from han.junyang@zte.com.cn)
Received: from mapi (njy2app08[null])
	by mapi (Zmail) with MAPI id mid204;
	Wed, 2 Dec 2026 23:02:37 +0800 (CST)
X-Zmail-TransId: 2b006b10330d602-715dc
X-Mailer: Zmail v1.0
Message-ID: <202612022302370821qwQKDNO-DJhRMwCSPHOK@zte.com.cn>
In-Reply-To: <20261121233139.1369298-1-kuba@kernel.org>
References: 202611131353550805pQNJ97v2tR6FK-IhhDQ0@zte.com.cn,20261121233139.1369298-1-kuba@kernel.org
Date: Wed, 2 Dec 2026 23:02:37 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <han.junyang@zte.com.cn>
To: <kuba@kernel.org>
Cc: <kuba@kernel.org>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
        <edumazet@google.com>, <pabeni@redhat.com>, <horms@kernel.org>,
        <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
        <ran.ming@zte.com.cn>, <han.chengfei@zte.com.cn>,
        <zhang.yanze@zte.com.cn>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCBuZXQtbmV4dCB2NiAzLzNdIGRpbmdoYWk6IGFkZCBhc3luYyBldmVudCBxdWV1ZSBmb3IgZmlybXdhcmUgbm90aWZpY2F0aW9ucw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B2F2XBV084589
X-TLS: YES
X-ENVELOPE-SENDER: han.junyang@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 02 Dec 2026 23:02:45 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B103315.000/4jfgwj294Pz8XrrJ

Thanks for the review. This is addressed in v7, where this patch is 2/2
(patch 1 of v6 has been applied upstream). The code items are fixed; the
question about users is answered at the end.

> [Severity: Low]
> Does this queue have any users in this series? Every probe now takes an
> async-pool vector and installs a hard IRQ handler:
>
> zxdh_pf_eq_table_init()
>   zxdh_pf_async_irq_request()
>     zxdh_get_irq_of_pool()
>       zxdh_irq_affinity_request()
>         zxdh_irq_pool_request_irq()
>           zxdh_irq_alloc()
>             request_irq()
>
> When the interrupt fires, zxdh_eq_async_riscv_int() dispatches to
> zxdh_dev->eq_table.nh[], but nothing registers on those chains. Under
> drivers/net/ethernet/zte/, the only reference to eq_table.nh[] is the
> atomic_notifier_call_chain() call in zxdh_eq_async_riscv_int().
>
> zxdh_eq.h also exports only zxdh_pf_eq_table_init() and
> zxdh_pf_eq_table_destroy(), with no register/unregister helper. Later
> subscribers would have to reach into struct zxdh_eq_table directly.
>
> The commit message says:
>
>   "the PF side wired here is live as soon as that channel is enabled.
>   Subscribers for the RISCV_READY event register on the notifier chains
>   in later series as well."
>
> Even with the channel enabled, every RISCV_READY dispatch would go to an
> empty chain. Could this be merged together with the BAR message channel
> and the first subscriber? Then the design could be reviewed against its
> consumers, including the event payload, valid/ack handling and ownership
> of the mailbox offsets.

You are right that there is no subscriber in this series: the notifier
chains are empty, and the queue is inert until the BAR message channel
handshake tells the firmware which vector to signal. The register/unregister
helper for subscribers will come with the first one.

We kept the queue in this series because the vector allocation, the IRQ
lifetime and the teardown order belong with the interrupt pools, and the
first subscriber, the event payload and the ownership of the mailbox offsets
are easier to review together with the channel. The valid bit of the header
is handled here.

If you would rather see this folded into the BAR message channel series, we
can hold it. Holding the queue also leaves the async pool in 1/2 without a
consumer, so in that case we would hold both patches and send them together
with the channel.

> [Severity: Medium]
> Should the handler check that a new message was actually posted before
> it uses this event_id?
>
> The >> 16 discards bytes 0-1 of the header. In the 12-byte BAR message
> header, byte 0 holds the per-message flag bits (valid, sync, emec, ack,
> poll, usr).
>
> The BAR mailbox protocol isn't in the tree yet, so this is based on the
> DPDK zxdh PMD. Its header layout matches the comment here (event_id at
> offset 2, RISC_READY = 13). Its receive path rejects any header without
> the valid bit in zxdh_bar_chan_msg_header_check().
>
> zxdh_irq_int_handler() calls the chain on every interrupt:
>
>     atomic_notifier_call_chain(&zxdh_irq->nh, 0, NULL);
>
>     return IRQ_HANDLED;
>
> so nothing earlier filters these events. If the mailbox still says 13,
> ZXDH_EQ_EVENT_TYPE_RISCV_READY would be dispatched again on any
> interrupt on this vector. That includes a stale header from an earlier
> notification, an uninitialized mailbox, or a spurious MSI-X. It also
> covers interrupts meant for other users if zxdh_irq_affinity_request()
> shares the vector when the pool runs out.
>
> Can subscribers then receive a RISCV_READY event that the firmware
> didn't post for this interrupt?

The handler now reads the whole header word, checks the valid flag (bit 0 of
byte 0, the same position the DPDK PMD uses) and returns without dispatching
if it is not set.

> [Severity: Medium]
> What gives the receive sub-channel back to the firmware once the
> message is handled? This handler is its only consumer, and it returns
> without writing anything to the mailbox.
>
> In the DPDK zxdh receive path, zxdh_bar_irq_recv() resets the header's
> valid field to usable. For sync messages it also writes a reply header
> with the ack bit set.
>
> Without this, could the RISC-V core keep seeing an unconsumed message
> and fail to post the next notification? Could a sync-flagged sender
> wait for an ack until it times out? The old header would also stay in
> the mailbox, so the stale re-dispatch described above could repeat on
> every later interrupt.

The valid flag is cleared with a read-modify-write of the first word once
the message has been dispatched, mirroring what the DPDK receive path does,
and this happens whether or not a subscriber handled the event.

This series only receives asynchronous notifications. The sync request/reply
path, including the ack header, comes with the BAR message channel series,
where both ends of the protocol are in the tree.

> [Severity: Low]
> This isn't a bug, but what does table->lock protect? zxdh_eq.h
> documents it as:
>
>     /* Serializes async EQ setup/teardown. */
>     struct mutex lock;
>
> zxdh_pf_eq_table_init() only calls mutex_init(). It then sets eq->irq
> and calls zxdh_irq_attach_nb() without taking the lock. This
> mutex_lock() in zxdh_pf_eq_table_destroy() is the only place it is
> acquired.
>
> The driver core already serializes probe and remove, and the hard IRQ
> path can't take a mutex. Holding the lock here also keeps it held across
> synchronize_rcu() in atomic_notifier_chain_unregister(),
> synchronize_irq(), pool->lock and free_irq().
>
> Could the lock be removed, or the comment changed to match what it
> actually guarantees?

Removed. It was only taken in the teardown path, while probe and remove are
already serialized by the driver core, and holding it across unregister and
free_irq did not protect anything.
