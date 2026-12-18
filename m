Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582292;
	b=wlNYdlHstVzDZssQWLNrdYJD7mHh0bZKvw2YMkE5aiSKkx17v2ZTBx6L6O/fDSM3WVGT
	 Wb3IJH4nKEZJG34Xeqz000d7yWQfrjjSE6fNEFijBU3P5yJ3pGO2ShU6nksF6/EwWVofb
	 7Z4NpInGV4iJ1NZj0zxue4ULE3j0mmzzgisZXBqyK3EW5su0P2GKKn9GDgnQ8BrSeOtI1
	 2JcXVGscL73NGvxRSKK+MMw2TktH8CFdNs4J0coqzbn5A+UMSKK7ttvjqC9JLCv0RwHDT
	 +2XzuEhalZrjBGuec5ckllWxQxeycanGZ4Modw5z0ejPcYWA5UUhZMUBeUv0IGiEjzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582292;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=9TyViZkR7z0+ESNeYcW+q6QIKFu6TCoPA2GZGcv3Ml8=;
	b=rV7vsCAFCmTm31ctwKHNHCy25tN3lmJQjZeYRkcLhaOM+YVPJTD7IJ6eMY7vFqByTqwP
	 uii6df2zfOMOwCnTaopzNHGh+l/YTgD5rROzVd8CaEPHnF7q/Qba4tyDH/ymrT3f2iFXU
	 /AFd8CUX0u4RcB3z8Cq54CWl6QEAYIbC3oOMoM4a18aGUxmoFhghNjUaxXI3A7IQ3ZYxU
	 p963XSVoWjGXGQovSfV+s63hr+PMoK/pTOBlN5Dmadjvv1/2bauveUZABYheNOhfReXQr
	 buUpP2DaHT+XVc46bwhJ8jME8qcGneZ3Fmv7ZRdAxqKDnnyxR8fI98pG7+m/+R3t/3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Qqh9U6D3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UKXqIMfd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MUZ5NcB6;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/VgIVvhq";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E7E606A32D;
	Fri, 18 Dec 2026 08:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E7E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Qqh9U6D3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UKXqIMfd;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MUZ5NcB6;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/VgIVvhq
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E8DBC1F749;
	Fri, 18 Dec 2026 08:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797582290; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9TyViZkR7z0+ESNeYcW+q6QIKFu6TCoPA2GZGcv3Ml8=;
	b=Qqh9U6D37KzkjcudwUwBMBrvq7wsdYo3AnkeLsM+2eqWTF8q9d2NahxsHBOAphcr+RDIFf
	RARzzJ3OQAR0/iE2zTIpGavUd0EUCjXkn9QAPZpofswES3PJPartTPj+WTCrWhOdZZGzJX
	gVZmdVWRYvWdQ7y45399nXmulDXu/JE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797582290;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9TyViZkR7z0+ESNeYcW+q6QIKFu6TCoPA2GZGcv3Ml8=;
	b=UKXqIMfdjvaGogFmk+QWmbxTcDUhwvz0A1BPc5tBgzmM2vOAWAOnPPi5WHASPvgQTromLo
	0ke6iD0tz9FgImCQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=MUZ5NcB6;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="/VgIVvhq"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797582288; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9TyViZkR7z0+ESNeYcW+q6QIKFu6TCoPA2GZGcv3Ml8=;
	b=MUZ5NcB6Pd65CJzV1AWsl5AJY9ogyljY4OOYnOJzpdXinOoDUgGM3LML6OBCv/sWqCf2/7
	Lvh1wGVj+9cOzc7JrEFuyGZtVO75WuIirnOTF9x3dhswLPB5e200r14qLFWzh996BlL8O5
	I1Tdd0hLq+kY6fgOuUL0LfTW8oWvTXU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797582288;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9TyViZkR7z0+ESNeYcW+q6QIKFu6TCoPA2GZGcv3Ml8=;
	b=/VgIVvhqY/tZbeitdqKogE+73V0Io41KeKTVnlko6fY0buNITTntcqboFoNDtnm3hw7reK
	+CSeGgDv1nCGelDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5C9A2134F4;
	Fri, 18 Dec 2026 08:24:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id L8QcEdDtJGt7FQAAD6G6ig
	(envelope-from <fmancera@suse.de>); Fri, 18 Dec 2026 08:24:48 +0000
Message-ID: <35f94046-ef78-4d42-ae8c-8cd4688f67e0@suse.de>
Date: Fri, 18 Dec 2026 09:23:16 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net_sched: do not defer qdisc_dequeue_drop() when
 root is not running
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217142704.839675-1-jbt24@mails.tsinghua.edu.cn>
Content-Language: en-US
From: Fernando Fernandez Mancera <fmancera@suse.de>
In-Reply-To: <20261217142704.839675-1-jbt24@mails.tsinghua.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: E8DBC1F749
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-14.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[11];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,tsinghua.edu.cn:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -14.50

On 12/17/26 3:27 PM, Baiting Jiang wrote:
> Commit a6efc273ab82 ("net_sched: use qdisc_dequeue_drop() in cake,
> codel, fq_codel") deferred fq_codel dequeue drops via to_free, and
> commit a6bd339dbb35 ("net_sched: fix skb memory leak in deferred qdisc
> drops") gated deferral on root->flags & TCQ_F_DEQUEUE_DROPS. Both
> assumed callers execute between qdisc_run_begin() and qdisc_run_end(),
> where qdisc_run_end() drains root->to_free.
> 
> fq_codel_change() violates that assumption: when shrinking limit or
> memory_limit under RTNL and sch_tree_lock(), it trims packets via
> qdisc_dequeue_internal(sch, false) -> fq_codel_dequeue() ->
> codel_dequeue() -> drop_func() -> qdisc_dequeue_drop() without
> qdisc_run_begin(). On a congested root fq_codel (including a per-TXQ
> leaf such as under mq/mqprio, where qdisc_root_sleeping(sch) == sch),
> CoDel drops are queued on root->to_free when root is not running.
> Since only qdisc_run_end() drains to_free, those skbs stay stranded
> even across qdisc_reset() until a later qdisc_run_end(), and leak if
> the qdisc is destroyed first.
> 
> Check qdisc_is_running(root) before deferring to root->to_free,
> otherwise falling back to the existing immediate kfree_skb_reason()
> path. Since TCQ_F_DEQUEUE_DROPS roots are never TCQ_F_NOLOCK, both
> qdisc_dequeue_drop() and qdisc_run_end() run under qdisc_lock(root),
> so any skb deferred while root->running is set is detached before
> root->running is cleared.
> 
> Found by a formal verification tool under development, reproduced and
> tested with a local in-kernel ARCH=um KUnit + KASAN test against
> unmodified net/sched code without error injection; tc-testing
> selftests were not run.
> 
> Fixes: a6efc273ab82 ("net_sched: use qdisc_dequeue_drop() in cake, codel, fq_codel")
> Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Thanks, I missed this with my original fix. Sorry for that.

Reviewed-by: Fernando Fernandez Mancera <fmancera@suse.de>
