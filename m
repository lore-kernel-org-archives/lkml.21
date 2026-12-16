Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423653;
	b=r1udZmrDEL6qqwtR2OLP30y+/6FSRe9zjLmdJCpywQrt69t66TySaOrgqJqwguaB2Mbm
	 hmkXnm6NXR7zRcw6zzu1+tW6ZcnnWXwJpGp8UNxEeyhx3PX8dH5/KNeao44jJiz+h1b+B
	 b7xjHq2JqhLL1v/El2exoTIzMr7X+P8AqT8P6ZlqHyTSjLSnLGip6fPggXkS+OTrSqEku
	 +R/n0pQmKLCrMaAwvrU9FdeAqjsZ0Lss1GXGICEIkGIfyAm9nMPAbt1fywnPzhCo3bBJk
	 WUZqr4VKR7SakTTDcK/63eiat4eGHAzeRVFKQ5DyOwmMUIesqQfLDOImYR1cy6/XKrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423653;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=UvoB24C3NIWAa5x4nguP6vxangF8eem4DVZTU+68RzM=;
	b=DOHokzBInHzIZrWBwYuWPSJfYhydIjc8qL1GZQYhGDoxL3KoPyWDAV0A6PgcIx3ZP1LP
	 P/kFsSg+n4gvMrkCi+HtPu+BbXv87o+lGq0vx39jZ2dAHqZdLySgLG2DNG+a6XkGwUH74
	 Y+vlghgmFEKui0Za3Hu83uV7ygzCFkgcsuUgjulHTbmuviCYhicdXvPLi1+nUY5LBU6I0
	 m563HnFMAOECdHMdPkkwRtutOjB87HoX6LlsQowmQz4lleKniLAFxIzITPGiqhCH0kkFK
	 ktrrOkY/ERdOJtOFIO+aC6+9j2EWhu6lmlO9DgJ2UsTzbQkPZhEJS+zWDW4ur0LKaNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=T3OSERM8;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YPHjU2UG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=T3OSERM8;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YPHjU2UG;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9AB606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C9AB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=T3OSERM8;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YPHjU2UG;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=T3OSERM8;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YPHjU2UG
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4CA33222AF;
	Wed, 16 Dec 2026 12:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423650; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UvoB24C3NIWAa5x4nguP6vxangF8eem4DVZTU+68RzM=;
	b=T3OSERM8gVX4QaIj2GwlrE0ve+z89skFiBQ1gKn+PXjKZYvVMG1nmq1ebUN3L8i7s5rqlM
	2J2eBMqAtYCGYegTeJ0eGtTXMSkx9zpj9OQyRk+1zW3m976clytwcO2+Kr/KIccUlcbKEc
	/s7nJfOsWcCRhA1Seh1hPMv1sNl/XOE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423650;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UvoB24C3NIWAa5x4nguP6vxangF8eem4DVZTU+68RzM=;
	b=YPHjU2UGUNjBKglVYwAIeQNU+So/eJI5DS7tsnrZo41bkUzqHobkPTCtYuaGqQnuIBJKlV
	kRW16vyCtNB3d5BQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=T3OSERM8;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=YPHjU2UG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423650; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UvoB24C3NIWAa5x4nguP6vxangF8eem4DVZTU+68RzM=;
	b=T3OSERM8gVX4QaIj2GwlrE0ve+z89skFiBQ1gKn+PXjKZYvVMG1nmq1ebUN3L8i7s5rqlM
	2J2eBMqAtYCGYegTeJ0eGtTXMSkx9zpj9OQyRk+1zW3m976clytwcO2+Kr/KIccUlcbKEc
	/s7nJfOsWcCRhA1Seh1hPMv1sNl/XOE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423650;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UvoB24C3NIWAa5x4nguP6vxangF8eem4DVZTU+68RzM=;
	b=YPHjU2UGUNjBKglVYwAIeQNU+So/eJI5DS7tsnrZo41bkUzqHobkPTCtYuaGqQnuIBJKlV
	kRW16vyCtNB3d5BQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0291C13505;
	Wed, 16 Dec 2026 12:20:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 0ozFOCGCImseIQAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 12:20:49 +0000
Message-ID: <e83dcc0e-8a49-4240-86fe-14a86ba898fc@suse.de>
Date: Wed, 16 Dec 2026 13:20:49 +0100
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
Subject: Re: [PATCH v2 1/3] nvme-tcp: copy data if splicing it fails
To: Christoph Hellwig <hch@lst.de>, Chris Mason <mason@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
 Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
 "David Hildenbrand (Arm)" <david@kernel.org>, Josef Bacik <josef@bacik.io>,
 Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
References: <20261214113736.31744-1-mason@kernel.org>
 <20261214113736.31744-2-mason@kernel.org> <20261214150717.GA3494@lst.de>
 <7968d151-1981-4b2a-8fce-66b0f2260252@app.fastmail.com>
 <20261215082527.GA28876@lst.de>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261215082527.GA28876@lst.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[10];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 4CA33222AF
X-Spam-Flag: NO

On 12/15/26 9:25 AM, Christoph Hellwig wrote:
> On Mon, Dec 14, 2026 at 10:37:31AM -0500, Chris Mason wrote:
>> On Mon, Dec 14, 2026, at 10:07 AM, Christoph Hellwig wrote:
>>> So we're not getting the proper networking fix for this?
>>
>> Maybe I misunderstood, I thought you wanted this form first
 >> and the networking one as a fixup.  I'm happy to send only
 >> the networking bits.>
> I was hoping to get it fixed in the correct place - networking.
> But I guess we can carry this as a bandaid for now. *sad noise*
> 

Sigh.

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
