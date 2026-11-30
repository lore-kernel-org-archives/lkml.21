Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064508;
	b=aPxDON9VAqaIUyGl+2/Dt2yzdP1Dj2g2utwssVj3SMIPVHfHt2APQS6vBJRK5vyD3tcN
	 Hd1V7ToKlL5OPHxDY+mfmqHOT8Pi+utYg/gwZOsJxGhklrXB+l13KUybroU213w1lpH/Y
	 RMgXnKM6KGQptf3KrDZBXx0J5Py6rltDJlNTrjjuGHHIZh9asQqClJAPcGAbzKAxdf+6A
	 LnGJ5tE9Z2wFBKeU/3NwnxK8U6STBM+Z/T40oV7Ikzs6Q70iXuM9GlI38yQRXb1sXgJtz
	 1UdiaWPqONQaWGrIA5sOnOUVEGWvfPlvbnOI0RQOy5HRn/7+BVyWt3y2WHoSIz5N94w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064508;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=uh4pdAv9bG6jZEOPd6P5saCUeiUGvyeT7S/Blga8w/s=;
	b=n7Hi40KPqNf+9F6Im8MLgXyYWlQhD3o8CeTKlZI1lUNf3LFv+uxJKjIpy5WqYum+1ceB
	 CdUGYWMXvcom34KMpgOCqkc7LaLobQpaRXmIR4pigYGwm51XVt4WeY/aHjZ3YikvMsSre
	 LNnf+i0NJVek/EZXUfrOR1dSnkN1Wd3f0NvBmfviAe3lveQxAvKpax0pVtHIR705i66hT
	 8wgk+z5lZT2HQ+RwceZUloaRqagqhdG+ZaJxFZ7n4yUIHNVVl2QmuCL8S5vAF0plqLg/A
	 bjLFtlbRgfaEZPBxAmLwKluFyEotcrM+AesidPr1b6y/Kmn6Hl2MS36k8DmfwL6SpAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ne4sqPlE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7QGVv70C;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ne4sqPlE;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7QGVv70C;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B5E606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B5E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ne4sqPlE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7QGVv70C;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ne4sqPlE;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7QGVv70C
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 1981F1FABC;
	Mon, 30 Nov 2026 18:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796064504; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uh4pdAv9bG6jZEOPd6P5saCUeiUGvyeT7S/Blga8w/s=;
	b=Ne4sqPlERM6jSiOafThOBUYY6x/CeUGpeG/LiqcA8eFnTNa8eCiSCaRCt3UO8t1gO+lrQz
	9h7X6qiNuEclXu6aiU92/oWjWyKTPlTX9JMoD10bSsn4NemfyffSJJod5USf5+P74Tz4WK
	Mx8jXChlHb4FOZvJSQjtP6d+feXb3PQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796064504;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uh4pdAv9bG6jZEOPd6P5saCUeiUGvyeT7S/Blga8w/s=;
	b=7QGVv70CS/A67SEmHB020EBb1HRMovcxyyOq73xJv3opW5rN+koVt8FdOnHCVOHajz4OOG
	RTak2rbjhbU+ZYAg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Ne4sqPlE;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=7QGVv70C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796064504; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uh4pdAv9bG6jZEOPd6P5saCUeiUGvyeT7S/Blga8w/s=;
	b=Ne4sqPlERM6jSiOafThOBUYY6x/CeUGpeG/LiqcA8eFnTNa8eCiSCaRCt3UO8t1gO+lrQz
	9h7X6qiNuEclXu6aiU92/oWjWyKTPlTX9JMoD10bSsn4NemfyffSJJod5USf5+P74Tz4WK
	Mx8jXChlHb4FOZvJSQjtP6d+feXb3PQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796064504;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uh4pdAv9bG6jZEOPd6P5saCUeiUGvyeT7S/Blga8w/s=;
	b=7QGVv70CS/A67SEmHB020EBb1HRMovcxyyOq73xJv3opW5rN+koVt8FdOnHCVOHajz4OOG
	RTak2rbjhbU+ZYAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 32E7013408;
	Mon, 30 Nov 2026 18:48:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id D3KSAPfEDWttHgAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Mon, 30 Nov 2026 18:48:23 +0000
Date: Mon, 30 Nov 2026 18:48:21 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Chengfeng Lin <lin2530632123@gmail.com>
Cc: Dev Jain <dev.jain@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-mm@kvack.org, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org
Subject: Re: mm/mprotect: testing a zero-offset fast path
Message-ID: <aw3ErpDOoG3FBr-C@pedro-suse.tail5790ac.ts.net>
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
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
In-Reply-To: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
X-Rspamd-Queue-Id: 1981F1FABC
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[9];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.51

On Mon, Nov 30, 2026 at 05:21:47PM +0800, Chengfeng Lin wrote:
> Hi Dev, Pedro and all,
> 
> On bare-metal x86 (i7-12700KF), I tested mprotect() with the libMicro
> benchmark used by MMTests. Before timing, it writes to a private
> /dev/zero mapping to populate its pages. It then changes permissions
> between PROT_NONE and PROT_READ | PROT_WRITE in 128 KiB requests.
> In a direct-parent / cac1db8c3aad / direct-parent comparison, requests
> took 8.1-8.3% longer on the commit than on either parent run. I saw this
> both with and without reading each page before removing access.
> 
> To isolate one cost, I kept batching enabled on v7.3 and skipped just the
> two pte_advance_pfn() calls in prot_commit_flush_ptes() when idx is zero.
> At offset zero the subrange starts at the first PTE, so neither the old
> nor the new PTE needs its page frame number adjusted. Nonzero offsets,
> protection commits and TLB flush decisions are unchanged.
> 
> Means of nine uninstrumented runs per arm:
> 
>                                    stock before   guard only   stock return
>   libMicro with read-touch,
>     us per 128 KiB request            2.462113     2.377241     2.456938
>   Separate 16-PTE fixture,
>     ns per NONE + RW round trip      2669.41      2591.66      2676.70
> 
> The first row averages libMicro's default usecs/call medians from all
> nine runs per arm. libMicro filters batches within each run. With -w,
> the pages are written before timing. With -t, reading each page before
> removing access is part of the timed work. The result is time per
> 128 KiB benchmark request, not syscall-only latency.
> 
> Request time fell by 3.45% / 3.24% (about 80-85 ns) versus the before/return
> baselines. In separate observations, all 8,192 batch queries returned one
> page and all 16,384 PTE advances had offset zero.

This doesn't match my expectations. What architecture is this? pte_advance_pfn()
is a fairly simple function with (AIUI) a fairly simple, predictable branch.

What's the difference in codegen? Could it be some artifact of code alignment?

-- 
Pedro
