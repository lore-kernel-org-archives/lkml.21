Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804607;
	b=Ibuyg7so1RXBnbrI6M8XCnpbE52Gsw9PUCchgYcZxs8Q09qoV/T5KTNizsKF7hVNQiQv
	 RiFYQv8UMpNCZXcxBNk/9kt/24gaxg03dreibKFXjoKebUhdSUjFi9jpwH5Y6HUFvFRdh
	 8Bi4X8UNUarEH2J6tium228lljKDQuNizCKHRBNo/iKiUqOzdPZ41I8UrmhcBbPzYvlu6
	 a7GuKNGDkAAThr/RPptqn6ZFmkJxBeWnOHTO3U5E85Du+mNEKAE8C9jRb/bw1Td8PRlo4
	 U5IhOCNQYCofwc+A9AxOeP92cS6fKETE6g8nYoGzxZrKP105QhgAkDabVs3ES+6WoGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804607;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=2hLOd8WP0QPhJkiTULSE7S5BVfRydZLMy8k/Hi6lt6A=;
	b=2XlDMivbfBjrqAjSLizYBwYkiY+XswOtkggFTTai2nyMtX9Hd7kVSgCE5t6u5eKCE8QX
	 J5c/ghmUPx6AdzwjC7gtwawloRCYywu7EikbWZ61AkRMtyUkcr4BwBEHtOfSK/tpAaatu
	 JMm6M2NZ2eiMQ0rGOiOQINqNzgL6cHqjqksf/3pXPmnggEH/TqIhYPThx/GmykJf8p3lB
	 6L31c41OZap0TEB0HU2RxwEIyfWDDxGAHUdE6WBegTuW8QBsytq3AM+e8WpQOIPcVJ4ar
	 AedeBuVANSF3O+UI86x3Gq0LJBWpMHUrX0R1GG4FIT1jXkFPVVdi689yKT/MaT7C9xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TYSQr9tb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7LwolAj9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TYSQr9tb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7LwolAj9;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33753606A32F;
	Wed,  9 Dec 2026 08:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33753606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TYSQr9tb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7LwolAj9;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TYSQr9tb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7LwolAj9
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3E847222BE;
	Wed,  9 Dec 2026 08:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804605; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2hLOd8WP0QPhJkiTULSE7S5BVfRydZLMy8k/Hi6lt6A=;
	b=TYSQr9tboZ0Km72J+HbspN8umwVuEDzc+XWhYZwD7SeFXGQHSUOh8CQTM8Kpj3oUE3pZuk
	t9UCn9PPjIFany281E1eijXYaFGYOpdvjM6mbX4U7IgSwZ0ms3UmRvApqg92wpv/oOiP2x
	z/vK8w1cJfKUeXJnqIIVMZ6eRORGzao=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804605;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2hLOd8WP0QPhJkiTULSE7S5BVfRydZLMy8k/Hi6lt6A=;
	b=7LwolAj9PIR/RqcxZDN2+TCXK4ZROfThryjVeYbrQxHpkwjJkSOMiDjfLubBcsdAQnZloo
	D19uv7fBjYOhNsDA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=TYSQr9tb;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=7LwolAj9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804605; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2hLOd8WP0QPhJkiTULSE7S5BVfRydZLMy8k/Hi6lt6A=;
	b=TYSQr9tboZ0Km72J+HbspN8umwVuEDzc+XWhYZwD7SeFXGQHSUOh8CQTM8Kpj3oUE3pZuk
	t9UCn9PPjIFany281E1eijXYaFGYOpdvjM6mbX4U7IgSwZ0ms3UmRvApqg92wpv/oOiP2x
	z/vK8w1cJfKUeXJnqIIVMZ6eRORGzao=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804605;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2hLOd8WP0QPhJkiTULSE7S5BVfRydZLMy8k/Hi6lt6A=;
	b=7LwolAj9PIR/RqcxZDN2+TCXK4ZROfThryjVeYbrQxHpkwjJkSOMiDjfLubBcsdAQnZloo
	D19uv7fBjYOhNsDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D2BE0134AB;
	Wed,  9 Dec 2026 08:23:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id bFIGKfwPGWvjCwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 08:23:24 +0000
Date: Wed, 09 Dec 2026 09:23:24 +0100
Message-ID: <87se06c16r.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs: sound: fix typo in utimers.rst
In-Reply-To: <20261208154202.48812-1-matvey.poloskov.dev@gmail.com>
References: <20261208154202.48812-1-matvey.poloskov.dev@gmail.com>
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 3E847222BE

On Tue, 08 Dec 2026 16:42:02 +0100,
Matvey Poloskov wrote:
> 
> Fix a grammatical typo ('binded' -> 'bound') in the code comment example.
> 
> Signed-off-by: Matvey Poloskov <matvey.poloskov.dev@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
