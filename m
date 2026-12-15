Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336001;
	b=ji/dTPHGMBE+Iiilpytzd+Gb3L1d9TBhQ/x6HSCT5EVpguK8tVG0TueSCFofBiHsR1P7
	 dgNyjVgvH6X+wBwQSWDbvX/D3l9ZBu+NH2ZH2Nq9bwCK6zDXNUJ1ygXhNL3QiaLUp0cd6
	 eDo2pTW0VGXHFvI1fS53tAiGGDB6kDYRU77GHZ0yXYf+1IPSx/tdn20URFAISi8Mm3Bt2
	 AW7OgEfkp8m0ZU2a+R2FdQZD93Bq5zRHqwE9ojx8fQ9w5/P3og7GkOAxm0EMZaVrsP6Bl
	 2p669b91rdLKWlxu4ZaURPaEVY0KBgzxIn2MaASn6enjq+pd1bCMCfKHgxLhTxo+JSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336001;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=Gobwd03SvMCS/4fJrPjcAf4hmp/bRQPS0XCMrUzMx7c=;
	b=WPKfH5VpWuIFarWFy/fmWSUPUgUFqRkfs5b6lHe0yLhtnQ/O392d0gxG1TTVYV4y6rvB
	 0AKuOtRT+gZoS+Mk4a56k2kmSA37yCp+rkvcu7Os+WDMbcKhNx6BNlqaGwEHfBqmnWxHe
	 lARt1GXtxq1sp1LG4wa4SMOIngNxds/cBdQNf998ZQp4RAG17NZ5fjao5e0XIhB4jAKg9
	 lC4jnpan1dZ7tZ+4UzczBW0CYd85DcKdz4olKGKRx33xQNOVxZRG1QVvrJe0Aauv6b0/E
	 se+NdoutoBZXPiY7JAjE84OKiiW0Tw0RQg+0vVqbZAVjn0je5TgM4PVu5kqXZ+S8n3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=VyqEQiwP;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ch+XQJwP;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=pGwbB+bB;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HlstbGC5;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199C6606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199C6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=VyqEQiwP;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ch+XQJwP;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=pGwbB+bB;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HlstbGC5
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DC1F5221E4;
	Tue, 15 Dec 2026 11:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797335998; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Gobwd03SvMCS/4fJrPjcAf4hmp/bRQPS0XCMrUzMx7c=;
	b=VyqEQiwPDG+tk55hWA2JFbVG4+rh5rYQIAxLQU5bbUEqXfvYcrCbmhIAtrgt86EK7oc2N6
	xU4nGlHctkc1iyVQz9Lv7Q/pHbvWrCGDMROkJYc43eFTBWJIol7Wf+mFs7nM3PbIpRAOcL
	5fCdpg9wqdn4MmERXir6ZgmIroN0Z1A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797335998;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Gobwd03SvMCS/4fJrPjcAf4hmp/bRQPS0XCMrUzMx7c=;
	b=ch+XQJwPmqRJTi0T1QJ8jomKasOPXa4G4Dhn35AbPBs6fCLTVf9uiYJvVTG9C5VV6JUuza
	+YZNIfhoOd/4pLCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797335997; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Gobwd03SvMCS/4fJrPjcAf4hmp/bRQPS0XCMrUzMx7c=;
	b=pGwbB+bBWVBis6CE7J7gGIXVOPS8ablK5ow/67WW0sWggSFuqp8ghS2SfVS1dhybe7a81h
	S9XwC+4a+bmf7n0wxkNBwJOV0XZNvXc/4i4ULdajnbDYtX49HvRz9Tt+Jr4XgCD8IahPfB
	XhRwstgld3vn5Ntud9Qywh6msj/VXMU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797335997;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Gobwd03SvMCS/4fJrPjcAf4hmp/bRQPS0XCMrUzMx7c=;
	b=HlstbGC5tYGJmGxNrP4pPQSwJMO6vkswnd15YwC92kzGd60NBVjkogzC2V9g+bnApdZWWO
	ORlJEUknEGa/SYAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 93E9013408;
	Tue, 15 Dec 2026 11:59:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id EFweI70rIWu6QgAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 15 Dec 2026 11:59:57 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 469D511E996; Tue, 15 Dec 2026 12:59:57 +0100 (CET)
Date: Tue, 15 Dec 2026 12:59:57 +0100
From: Jan Kara <jack@suse.cz>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Jan Kara <jack@suse.cz>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] udf: fix extent insertion error handling
Message-ID: <5qpwcbdblcdjnjqwc3cjgsdns4t6j6jhliq6mttf3pjq2rvktz@nvebjod2ebcd>
References: <179667007695.285824.9843629107973857081@skku.edu>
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
In-Reply-To: <179667007695.285824.9843629107973857081@skku.edu>
X-Spam-Flag: NO
X-Spam-Score: -12.80
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Level: 

On Tue 08-12-26 05:49:46, Kyuwon Cho wrote:
> Split the inode_getblk() rollback from extent insertion, then simplify the
> insertion so it reserves one slot before changing the existing extent list.
> 
> Changes in v2:
> - Split the inode_getblk() error handling into a separate patch.
> - Free a newly allocated block on every extent update error.
> - Reserve space by appending the last extent, then walk from the insertion
>   point and shift each extent once.
> 
> v1: https://lore.kernel.org/all/179614474316.1073625.8098996749392452258@skku.edu/
> 
> This issue was found by an LLM-guided test generator used in our research prototype.

Overall the design looks sane to me now. Just please fix the issues Sashiko
found.

								Honza

> 
> Kyuwon Cho (2):
>   udf: free allocated block on extent update failure
>   udf: reserve an extent slot before insertion
> 
>  fs/udf/inode.c | 51 +++++++++++++++++++++++++++++++++++++++++++-------
>  1 file changed, 44 insertions(+), 7 deletions(-)
> 
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
