Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376089;
	b=THv2HmeHsEZTUyoON9IczrWoBckdIt6cmU1sSiw3NA/aaI9c+fFCD2BDj5L77dgReSM8
	 QTmRximhvWYzlcksr+v4sdbjOKr8tiFmwOBDf3B++zKJ2IDctkPBbvm45UVWiofSGXYVj
	 cEBUsl0P7pkQdGjxXN82A69NofxrjGlfzHOcOlbuIzFHVrr2SO0VD3dKiikOGXJ0J5LPl
	 sE/Cr4LsaAutlC93owhTM3C5ovMUcm3+kM542iz2KXr7+ntT70Bdmd1WH2+qvEfqMtg4X
	 R3NW86GP2E8QFfg9yenjIOJUS9apc4F+fnQ7rbx6ngrE7/H9NdiHmAGO4McGIUsOKvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376089;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=fjU+wIoL7sTSbJRzlJRtH8MJIefU93AfyP5vlPNcCfI=;
	b=1u3m8ix3Vg4O0LaRLHEnQSixeS0TgglZl7KtS80tD0wnvAtkeUuko0Yykygfb7KAd8H7
	 pnUAwFaZqo3MRK2ihxqdLaJt4WAaaljFe2r2YCUz4+LLl3+A0JQ+Z40oPW0Jty2xtJEvS
	 Ujjhz2p7XOwu2qPL6UpGWPFuZwrpUzmncYjBYhyso6UyAjxZwQY+ScUZ1PX6qcXuwQlsQ
	 kW8EPEASAGqqjpyMH59iFlCRl5F/bGXW9FZXgyTc2BkQEhgyXHVsZSr5++8dLjZ3WdWGW
	 1sFY1RSTenGG0f+9Q0QFGs4wvsNT0U56+NE1rlDCkcw2dUnik3tmmS3jegNjpOhRkVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uxdkD+5y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KXLtelfY;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uxdkD+5y;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KXLtelfY;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6823606A334
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6823606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uxdkD+5y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KXLtelfY;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uxdkD+5y;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KXLtelfY
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id CDF84380F2;
	Fri,  4 Dec 2026 09:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796376086; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fjU+wIoL7sTSbJRzlJRtH8MJIefU93AfyP5vlPNcCfI=;
	b=uxdkD+5yomfJd4HPXJTC/dAc5oYTHNJh0//4h/1YUFfDP13S8naebYek+4zkVfFkwQOalV
	xgrB6x31Kdo5aq7dBy0l0DHjE3wGycWOHVM+/aja9JVddBraK50vxSk1ekxsXpa86pYc5C
	39pTreB/7v6JfNpk+u2CUZQRSFtoZF0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796376086;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fjU+wIoL7sTSbJRzlJRtH8MJIefU93AfyP5vlPNcCfI=;
	b=KXLtelfYARU6XQOKBEdeOMkcAc1kGVG2UCPmoEjTilDozBEX/DdKjLgrzAnKmRTUTf5qdz
	Lp6bin+R7Tm7KGBA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=uxdkD+5y;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KXLtelfY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796376086; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fjU+wIoL7sTSbJRzlJRtH8MJIefU93AfyP5vlPNcCfI=;
	b=uxdkD+5yomfJd4HPXJTC/dAc5oYTHNJh0//4h/1YUFfDP13S8naebYek+4zkVfFkwQOalV
	xgrB6x31Kdo5aq7dBy0l0DHjE3wGycWOHVM+/aja9JVddBraK50vxSk1ekxsXpa86pYc5C
	39pTreB/7v6JfNpk+u2CUZQRSFtoZF0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796376086;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fjU+wIoL7sTSbJRzlJRtH8MJIefU93AfyP5vlPNcCfI=;
	b=KXLtelfYARU6XQOKBEdeOMkcAc1kGVG2UCPmoEjTilDozBEX/DdKjLgrzAnKmRTUTf5qdz
	Lp6bin+R7Tm7KGBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5050F1352B;
	Fri,  4 Dec 2026 09:21:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id nvDWOhSGEmsLDQAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Fri, 04 Dec 2026 09:21:25 +0000
Date: Fri, 4 Dec 2026 09:21:23 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Jann Horn <jannh@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP
 MADV_DONTNEED
Message-ID: <axKFt-fP6ipJc0Mg@pedro-suse.tail5790ac.ts.net>
References: <20261202102818.1317130-1-alex@ghiti.fr>
 <axBclzdTGie9Szz2@linux.dev>
 <CAEmasaW1OYAiUaeDHXzK+sxsD_bPFD1wo-+dPLJ4BzNffABkmA@mail.gmail.com>
 <axGEZylbb6Xx2sbT@pedro-suse.tail5790ac.ts.net>
 <CAEmasaWFDjgPmnjjPd788BtyJDECGpg+JY3ctR=jqgXv2betMw@mail.gmail.com>
 <axHLt5GiyFV0DvGS@linux.dev>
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
In-Reply-To: <axHLt5GiyFV0DvGS@linux.dev>
X-Rspamd-Queue-Id: CDF84380F2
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[23];
	MISSING_XM_UA(0.00)[];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -13.51

On Thu, Dec 03, 2026 at 12:07:54PM -0800, Shakeel Butt wrote:
> On Thu, Dec 03, 2026 at 04:36:31PM +0100, Alexandre Ghiti wrote:
<snip>
> > >
> > > MADV_NOHUGEPAGE? But that requires a VMA split, which sucks. I had the
> > > idea (from Kiryl IIRC) on my post-LPC list that splitting off these
> > > hints onto a separate tree (freeing us from VMA splitting) could be a
> > > good idea.
> > >
> > 
> > I thought about using MADV_NOHUGEPAGE indeed (and all the other
> > madvise flags)...The hint tree sounds like a nice idea indeed.
> > 
> 
> MADV_NOHUGEPAGE takes mmap lock in write mode and malloc implementations are not
> keep to do operations that take mmap_lock in write mode.

Right, that would be the point of the separate hint tree. Though I don't know
if the maple tree lock would prove to be a challenge there. But we could
definitely avoid the mmap lock in write.

-- 
Pedro
