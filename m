Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588262;
	b=oyIImce4s3Ltg7gYuNM3HpaoaBzPPdEau/TA3O47b12B+ZmDx4nxHg02Sy8rb2MBrnyF
	 a7AWa2y6fDPTYcDRi+bdTPCaIYYjKINPKu1JOEulgzymx+MNey9XesdXp3haqRFCcj6iy
	 3Z5Wzu1naUH8tWuSGFCDzlFueKEqf9GFWxpfGu1raHeOQA709I5KaFlbT+7vdoGHGsebW
	 m+WlQ7kDF6cYwQGiizf0xukgFqdrsxfq9oi8+vVmJnm5wXvySrqtJP2b7eA7QLz2Eqc6O
	 RQERxSc1JYKQFfFS0VYWtZiN8WxFtga89jEYjc6jcnogoLwACv1r8gHD+MCjZOtjjBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588262;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Flag:X-Spam-Level;
	bh=IO2ctAElCmOhwdRiYYBq2wLh+GViWcFwAyGiv1I0Ees=;
	b=vFc2vdih1RPbk0qozqYyhEcdEQKaEpkUuVB9O0lzYnKbDrpHoyQMgarJUYclG/wnVM5Q
	 hyX4n+IYMX4v6XXq9Q3CRMXYJQEXxwepIQ5tBG79Ct5LcvHF9cr+CN34WTKIbR1cPRYDd
	 TEMNgE+Pc8KUw6x+Y7czCH/RKVnCzpBg/6oh9wIQtH2QEff+OmIdzAM41Rx890BS2crJM
	 EXhfWvIDYyjrd3H//+vXum4CP362t8/78uvaeDYnO/wn90Qx1zFLbrcpYP53P2ZLWV9f5
	 mCvlHj4VT/toKjztJXvCQW5URVPfGkfRiFHKW3nLP5yGE3O37Sa/MfC/bVf8tgPMqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1o6GEX6H;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=V5GTPmJI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rI+xnh8z;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Wh6egH6j;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117CB606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117CB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1o6GEX6H;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=V5GTPmJI;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rI+xnh8z;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Wh6egH6j
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 86F0E22465;
	Fri, 18 Dec 2026 10:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797588259; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IO2ctAElCmOhwdRiYYBq2wLh+GViWcFwAyGiv1I0Ees=;
	b=1o6GEX6HV3ZOonW9RmnqdREsm+hUld+0xm8rDVF2vt2z5xr2kzBRph4DkadWUewVr7sDRh
	GFHlEzNpxWdNKTHItbXfhEmX5bGdYNT258Rd1bzr4ZtYjGiPO0ClbDxDbQ2wyP3pCPwZ9W
	Ktz8MWTsv1jpref5p3d0degXpPoz3l8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797588259;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IO2ctAElCmOhwdRiYYBq2wLh+GViWcFwAyGiv1I0Ees=;
	b=V5GTPmJIh57QgDflMKJI72stzc5EgJEv7bhle/T3CpNQyfS8grpm9uT+YyS4yvKxti/nQ3
	5KTMj8OIfOwg/JAA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797588258; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IO2ctAElCmOhwdRiYYBq2wLh+GViWcFwAyGiv1I0Ees=;
	b=rI+xnh8z3YtuKvWCvfX12nefX/izTWXqCXRf7FzkeVI0I++ucAAqcjVeTEl2oK6RyCONdN
	PgtQLOpPyznFKot4ZDv7M92RiwsuKfCkyWl+Jcorm1Oc9L6LpHF2MGzWMPULi4SJpVP+Hn
	rH6fqHh4JBmCmWBVJBVTojozZvB3/Ss=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797588258;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IO2ctAElCmOhwdRiYYBq2wLh+GViWcFwAyGiv1I0Ees=;
	b=Wh6egH6jL/yjQeW2tMrNyozb27doMSXEz/ZQEw1lYXjdHF9k8Es4JWo+fe/Wn/2r8VP1tr
	t0dONtTw8EsqjbCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 42B521348F;
	Fri, 18 Dec 2026 10:04:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id toLuDCIFJWvEcwAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 10:04:18 +0000
Message-ID: <0e29ee6b-daa1-4721-919d-c1684102a3cb@suse.de>
Date: Fri, 18 Dec 2026 11:04:17 +0100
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
Subject: Re: [PATCH] nvmet-auth: generate a DH key pair for each transaction
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261212175856.36822-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261212175856.36822-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCPT_COUNT_SEVEN(0.00)[7];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[stellman-greene.com:email,imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Score: -13.29
X-Spam-Flag: NO
X-Spam-Level: 

On 12/12/26 6:58 PM, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> nvmet_setup_dhgroup() generates a DH key pair when the controller is set
> up, so nvmet_auth_challenge() uses the same DH value for every
> authentication transaction on that controller. Generate a new key pair
> in nvmet_auth_challenge() for each Challenge and free it after
> nvmet_auth_ctrl_sesskey() derives the session key. This moves the cost
> of generating the key pair from controller setup to each Challenge.
> 
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on nvme-7.5 23d20e47c809 (arm64 QEMU, KASAN, ffdhe2048): one DH
> value in a connect and two reauthentications before, three after.
> 
> A reproducer is available on request.
>   drivers/nvme/target/auth.c             | 134 +++++++++++++------------
>   drivers/nvme/target/fabrics-cmd-auth.c |  21 ++--
>   drivers/nvme/target/nvmet.h            |   8 +-
>   3 files changed, 87 insertions(+), 76 deletions(-)
> 
Hmm. Yeah, okay.

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
