Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372509;
	b=WJhJD31kkImjQK/Mxk+cyO5fniP/dKkKisxuM9NE9A4o0hi/5i/Vb4PT5y9S+9IU7MZS
	 PdzfU32XL4SqUx520PQnpznuS3TeBAiroKe3ugQqBBcHm+hwtbeO8yxdrBdSguOENJ0ic
	 22NttRtv2x85T12Fa75yyIRYYNdluh8ZyrVCbc3DihOJL6HCztBJg5r0V2xydwUsCZdum
	 O55sqibHTFmmJB8h5utl593Uks6GO5PBnhNpCZGmlWeUvXYR/fpk1H3xCtXr3+FaRlV9b
	 FiV5EQ/wPIqqSNcsFk5WpUVpJ1l6DpRskvy8jkAOJ3GK3aLlcpjEBr0TA9urHLxWbjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372509;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=4axlZq9P/5MpS8sjb1OQPUZJSR5nom8bUMAflcaz5/A=;
	b=PsYV4fyBQhtCGHks6Sm7BQX390/YKKw/nTNR3BD1FpAbamkJxnxRVFLcpy6OVaKBPrJT
	 oivv9jNReWnq8CCjUow9JEIFtKOrhkYOJUsFfnvx+luI9Ynpcj2IB+pKcdPOypGFMCELo
	 KjYJFLOlqKsl41phIUk+U3tQQl3u8rEEkAz+VQwbFJIg4NQbr78wj5FQJ9TFtZ1Gyh96y
	 gJea2euQ4nnixmEta+MjvisdN8tiqsYr0OE+b32OWqoptqFL/CciwdmoBrHzPuCcQ6Sxz
	 QLTwjU4Ju4u2ueeQf26qcAjjzBK5eIh1YEOUnU7yq1gShwrP3bTnB/fElwPWWKNLAbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=V7yjXPyp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=d0F68gzX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=buRrKcx4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2Nr9HzHf;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890B9606A32C;
	Fri,  4 Dec 2026 08:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 890B9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=V7yjXPyp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=d0F68gzX;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=buRrKcx4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2Nr9HzHf
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 7480D5FB29;
	Fri,  4 Dec 2026 08:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796372506; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4axlZq9P/5MpS8sjb1OQPUZJSR5nom8bUMAflcaz5/A=;
	b=V7yjXPypyxPtSpcj4zKc4TfKMvjBQ5vNodCCPHWGz6btM9QgaCI+gPa7ZMhFUVOGGNA9hI
	TZDNWwpqV5rqfFj/st6k8yl8GJwaAp/eioAIXi7UnvuDSYq0RT4IycaF2YXi6Y8b9qbLiT
	VOOPvs7RnuI1Y0dynQsR4H7dzCJNaVY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796372506;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4axlZq9P/5MpS8sjb1OQPUZJSR5nom8bUMAflcaz5/A=;
	b=d0F68gzXOjvOvHY5+A417bIoyGf8AByqk3grupgnmMWEdd1LScs5EZqvwY+UA9/TXbyvvF
	Yo0MZKWf4varrAAA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796372505; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4axlZq9P/5MpS8sjb1OQPUZJSR5nom8bUMAflcaz5/A=;
	b=buRrKcx4Wl1wkuTZN1TVfTNEo03DCWcZ1U5vZr1FYgtpwWX6iYNtDW8bxVPaMBlEBwNu3y
	qV7sn3/c72WfYnuLD2CmT22lh/7MngJEhRnu10cnRKSgumEHdduRfLR7XazQQh3NVI619A
	Qr5O38KITfPnouFiJuXwWgYWZEUYvUg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796372505;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4axlZq9P/5MpS8sjb1OQPUZJSR5nom8bUMAflcaz5/A=;
	b=2Nr9HzHfHGe2gjyAk2imm+OrDFm6ePa1b1q2QhQjes7O28sr2NSJzj2L0orMjxi/VziXjC
	JZz330kAXfNE4ODg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E34651342D;
	Fri,  4 Dec 2026 08:21:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Ck8zLhh4EmtQTwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 04 Dec 2026 08:21:44 +0000
Date: Fri, 04 Dec 2026 09:21:44 +0100
Message-ID: <87pkvhtq07.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Joonho Lee <mynameisjune111@gmail.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	linux-sound@vger.kernel.org,
	anton.yakovlev@opensynergy.com,
	mvaralar@redhat.com,
	tiwai@suse.com,
	perex@perex.cz,
	mst@redhat.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v33 04/18] ALSA: pcm: notify drivers after linked prepare completes
In-Reply-To: <179634617856.15491.368694265706846481@gmail.com>
References: <20261113-fix-virtio-snd-recovery-final-v33-0-13a934ad5ece@gmail.com>
	<20261113-fix-virtio-snd-recovery-final-v33-4-13a934ad5ece@gmail.com>
	<871p7zyjfb.wl-tiwai@suse.de>
	<179634617856.15491.368694265706846481@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Fri, 04 Dec 2026 02:03:32 +0100,
Joonho Lee wrote:
> 
> Hi Takashi,
> 
> I tested virtio-snd without "prepare_complete" on QEMU. At first guess I
> thought it needs a direct callback at that time, but I think that not
> introducing the callback from your introduction is much more beneficial.
> 
> But in some cases, if both streams were already PREPARED when B's
> re-prepare failed, userspace could still call START on the group. A
> started on the device, B rejected START, and ALSA stopped A and returned
> -EPIPE. Is this rollback implementation policy is acceptable? Love to
> hear your thoughts.

I guess that would be fine as long as it doesn't break the existing
usage patterns.  OTOH, it's no mandatory behavior, as the management
of linked streams is a matter of applications, after all.

That said, if the implementation doesn't look too intrusive and
verifications with existing apps using the links are done, that can be
a nice improvement.


thanks,

Takashi
