Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332426;
	b=kcNu8kHwMcTzrjQOb2P8FeNFdUKO1hvbMmFrmbJZCM8lpGb8wmAJWozAMcRGvXeTOB9O
	 uyMuWPtqWw7cpEjR5sW+bXFZ7SPPeTAjEiBrbpymWoQO2MZscyxVTU4zADiQByh0cBb1O
	 gmr2FhjalgyV7ZS37NIgOZLkU3iaCwK0mXnSsHIQ6RgKY2lSm4T9lgopMVtXDfPDOpwRV
	 XHMf07tNGdPELj82NiTKbUj5SDdA3HYmBhRZglg/RUpHBNaITpMIufla7yqcUgyrSqqrc
	 WchxrrrBy3c5LQMNsqexy33XfeZXEPW3Ym5tjNpOvvHbPNMpWm7LkmiRKfJv4F8R7AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332426;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=hDwLlghLu+ob6dXMClkEP/+xQW4Qv8XRKzVWltdd7kY=;
	b=rwRa83OCEaor80RLarxN0/NPPh35ZPi5Eyi5awEz6E+reYeyk8+977W8QPHS7+JzUlAE
	 z7oWmGlxjwrVK0ZItWJEaORbbRDaPZpoWupLR9oOlkmViXrRtbdAyij1AOHxWc62i7FIX
	 CgT4Ezq+99j7eyuz+08b2SiUt/DKihx9tphmbZfbHYHqP5IOFMj+jAZeNB5ToUDdKA9jb
	 Szn48gUhYZ3ere+tQj50xOgL9wtC73HkF0wiF/fkMmMFGnwgb0qnSOs+KnhbodxA7lRtO
	 1EtuQMnSkzl329lWbwzxJTq/vUok071ZzY0DQunfKqvNsrxX2xfsKkkXxX+mWCepJxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ANt8KtSD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QLq59k0q;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ANt8KtSD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QLq59k0q;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F169606A31D;
	Tue, 15 Dec 2026 11:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F169606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ANt8KtSD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QLq59k0q;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ANt8KtSD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QLq59k0q
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 31F8522428;
	Tue, 15 Dec 2026 11:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797332423; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hDwLlghLu+ob6dXMClkEP/+xQW4Qv8XRKzVWltdd7kY=;
	b=ANt8KtSD2ago+HE/aX6lt2ULm3IpTreGzz4+VIvW9PQ9S/VGgQaHAyTEuyrAzJwPqbS5HO
	CvsP8h50GC26B+FPi/MrzcWh++nYZIjxTJOPIGz7A8Jy/a+3LF3bgSiDVUS2+SRyGCufln
	g9DmrHiPg6qKWCPQX2V/HTlnUGgq6rk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797332423;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hDwLlghLu+ob6dXMClkEP/+xQW4Qv8XRKzVWltdd7kY=;
	b=QLq59k0qhWxvjZYwAnv72f52SfiOsbX1LcUikECwrKGe2/j3Mo3wuWXeYr3Jbt5iUiDpoA
	WPAIsyEMS9U+6zBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797332423; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hDwLlghLu+ob6dXMClkEP/+xQW4Qv8XRKzVWltdd7kY=;
	b=ANt8KtSD2ago+HE/aX6lt2ULm3IpTreGzz4+VIvW9PQ9S/VGgQaHAyTEuyrAzJwPqbS5HO
	CvsP8h50GC26B+FPi/MrzcWh++nYZIjxTJOPIGz7A8Jy/a+3LF3bgSiDVUS2+SRyGCufln
	g9DmrHiPg6qKWCPQX2V/HTlnUGgq6rk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797332423;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hDwLlghLu+ob6dXMClkEP/+xQW4Qv8XRKzVWltdd7kY=;
	b=QLq59k0qhWxvjZYwAnv72f52SfiOsbX1LcUikECwrKGe2/j3Mo3wuWXeYr3Jbt5iUiDpoA
	WPAIsyEMS9U+6zBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1E0AB1344F;
	Tue, 15 Dec 2026 11:00:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id cOOaAMYdIWvPBQAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Tue, 15 Dec 2026 11:00:22 +0000
Date: Tue, 15 Dec 2026 11:00:20 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Chris Mason <mason@kernel.org>
Cc: Eric Dumazet <edumazet@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, David Hildenbrand <david@kernel.org>, netdev@vger.kernel.org, 
	Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>, Christoph Hellwig <hch@lst.de>, 
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] tcp: fall back to a copy at the folio refcount limit
Message-ID: <ayEZoV8E4-V3V_J5@pedro-suse.tail5790ac.ts.net>
References: <20261211172730.32051-1-mason@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211172730.32051-1-mason@kernel.org>
X-Spam-Flag: NO
X-Spam-Score: -13.30
X-Spamd-Result: default: False [-13.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Fri, Dec 11, 2026 at 12:42:55PM -0500, Chris Mason wrote:
> nvme-tcp corrupts data on disk when writing a page that has reached the
> folio refcount limit.
> 

The idea looks relatively sane, but:

> TCP can't take a reference on such a page, so sendmsg(MSG_SPLICE_PAGES)
> fails with -EFAULT, even though a copy would work. nvme-tcp then gives
> up in the middle of a PDU, and the target takes the next PDUs for the
> rest of the data. Other senders, such as iscsi_tcp and libceph, drop the
> connection.
> 
> skb_splice_from_iter() has no socket to allocate from or wait on, so the

This read a bit confusing. Yes, skb_splice_from_iter() can't allocate. I'm
not sure you need to mention that.

> fix used here is to switch to TCP's existing copy path. Zerocopy TLS
> offload still gets the error, which it needs to limit its own page
> references.

Why?

> 
> nvme-tcp mishandles other send errors the same way, and that needs a
> separate fix.
> 
> Found by LLM code inspection, and confirmed with LLM generated
> reproducers on an unmodified kernel. Fixed by LLM, and tested with
> the reproducers and existing kernel selftests.

What is fixed? nvme-tcp still mishandles send errors, so that wasn't fixed.
Is there a separate bug? I assume not, or this would be Cc: stable?

> 
> Fixes: 7cdb6670b716 ("net: skbuff: limit folio refcount when splicing pages into skbs")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> David Hildenbrand wanted to fail here instead of copying [1], but that was
> before nvme-tcp came up.  I posted fixes for nvme-tcp, and Christoph would
> rather have this part in the networking core [2].
> 
> UDP, KCM and AF_UNIX still fail at the limit.  Their callers only report
> the error, lose a datagram or stop using the socket, so I left them out
> of this fix.  skb_segment() can also still fail on pages that were
> already spliced.
> 
> [1] https://lore.kernel.org/all/8e4ac3be-8d0e-4846-9577-6c968ceab776@kernel.org/
> [2] https://lore.kernel.org/all/20261211064715.GC26950@lst.de/
> 
>  net/ipv4/tcp.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 80de376a9d2ef9..f4a0afa862ba9c 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -1375,6 +1375,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
>  					tcp_mark_push(tp, skb);
>  					goto new_segment;
>  				}
> +				/* TLS offload needs the error to limit its own
> +				 * page references.
> +				 */
> +				if (err == -EFAULT &&
> +				    !(flags & MSG_SENDPAGE_DECRYPTED)) {

This is IMO too flimsy, perhaps MSG_ZEROCOPY_OR_FAIL (or some
less-horribly-named variant) would be good. At least internally.

We're also not falling back on any other zerocopy errors. What makes this
special?

Perhaps what we want is MSG_ZEROCOPY_MAYFAIL, which users can then use.
(or the inverse semantic, but I don't think it's useful to switch semantics
for userspace consumers of zerocopy)

-- 
Pedro
