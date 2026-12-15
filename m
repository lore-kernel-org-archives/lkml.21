Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321274;
	b=EZtHaewuiyjXeCSkyy6U2z8bG4b4wcb04GHh9bFed7dJgCpGUd31cSIhyS6Kvq1PJyft
	 BcdVjtNuJnjmrOMtpGSRpfZjXGJyAxenHK1b85zbJz6wSs0nHYcH/uUnyBFhaopPpKxW4
	 Sv+jEc4kZnNjUtW4Q+jidYw83Chm1AAIriJ/11AB0IvPOy9m94KsjL7q3tNnShGUgInEW
	 h8vr3cYGQCVS1NFm1p7ZIUG8UD0s9nT0O04u08IgQxV5HK6tDVFUgqHAtGFHGRW6Gu8iK
	 tyC+TlM3QmDfnOBo7+FT65u0KWSjEfoS2xBavWBbluZvN17y2VbgyjweW7JbDU8jnIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321274;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=oiMUmCrwIROvuIORBVmCfoUBKPRGolL5aJ4eiORmQEU=;
	b=XUCR4zp7BzAd9nP001q+kjTVaHTYem8kddvjuKZXcHCxLLHpgr2MPQfGarm1TNvVxcGS
	 f+5cVYZ+dDJ/JIKlcbWy75xNee65znQDPCP3Grpk1sImAZLouYjNZx7pZIpxMHSWME/Cz
	 iklnlmIpHdzWmYy+Y1i1E435WyxriyLLYlmPDxD90zc2H4awrM6QRTxPa4QNhO/DCCLH/
	 kThEuAoJiuFO4B2lUUHGCPCN0LVF4QfR6yjAGhUTAou+ZFCItLT0vkfLZZ8GvR19aKc8J
	 3/B7YgQC0KSowh5T1DwEKw6Fo9leQl1HknmTO6+tq2p007ReQRj9jYkrLTe7fcj+jNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=G0IxWqYz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JmMKrS3s;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=G0IxWqYz;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JmMKrS3s;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5F4606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B5F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=G0IxWqYz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JmMKrS3s;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=G0IxWqYz;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JmMKrS3s
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 80B801F385;
	Tue, 15 Dec 2026 07:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797321272; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oiMUmCrwIROvuIORBVmCfoUBKPRGolL5aJ4eiORmQEU=;
	b=G0IxWqYzPKEKS32ZfpfujuydtwlCv053nH5texQrYIzja1JiidpyezpXy2GZHfKHZ+H7cv
	H4FUffoe+82tRrI70iArKQCC3W7FJlJYBb+tC5aJetGzq7JAgqTyBzJCb65/1mNy+/OtOl
	+CO4mheMHNkWK4UVxVQ231ERhilf6TU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797321272;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oiMUmCrwIROvuIORBVmCfoUBKPRGolL5aJ4eiORmQEU=;
	b=JmMKrS3seyZJUJj+ZSLZxCviOfcVY5rP2fTaBessUbo6Ap9QWZ6NeY2GNC2gCni0Ex9+F7
	VqUNKXNbTk8IoYAQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797321272; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oiMUmCrwIROvuIORBVmCfoUBKPRGolL5aJ4eiORmQEU=;
	b=G0IxWqYzPKEKS32ZfpfujuydtwlCv053nH5texQrYIzja1JiidpyezpXy2GZHfKHZ+H7cv
	H4FUffoe+82tRrI70iArKQCC3W7FJlJYBb+tC5aJetGzq7JAgqTyBzJCb65/1mNy+/OtOl
	+CO4mheMHNkWK4UVxVQ231ERhilf6TU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797321272;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oiMUmCrwIROvuIORBVmCfoUBKPRGolL5aJ4eiORmQEU=;
	b=JmMKrS3seyZJUJj+ZSLZxCviOfcVY5rP2fTaBessUbo6Ap9QWZ6NeY2GNC2gCni0Ex9+F7
	VqUNKXNbTk8IoYAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1B80413408;
	Tue, 15 Dec 2026 07:54:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id EA61ATjyIGshRAAAD6G6ig
	(envelope-from <hare@suse.de>); Tue, 15 Dec 2026 07:54:32 +0000
Message-ID: <c3f1d371-65fa-47c2-9347-d0a03eb40523@suse.de>
Date: Tue, 15 Dec 2026 08:54:31 +0100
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
To: Chris Mason <mason@kernel.org>, Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
 Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
 "David Hildenbrand (Arm)" <david@kernel.org>, Josef Bacik <josef@bacik.io>,
 Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
References: <20261214113736.31744-1-mason@kernel.org>
 <20261214113736.31744-2-mason@kernel.org> <20261214150717.GA3494@lst.de>
 <7968d151-1981-4b2a-8fce-66b0f2260252@app.fastmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <7968d151-1981-4b2a-8fce-66b0f2260252@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -13.29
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
	RCPT_COUNT_SEVEN(0.00)[10];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email]
X-Spam-Level: 

On 12/14/26 4:37 PM, Chris Mason wrote:
> On Mon, Dec 14, 2026, at 10:07 AM, Christoph Hellwig wrote:
>> So we're not getting the proper networking fix for this?
> 
> Maybe I misunderstood, I thought you wanted this form first
 > and the networking one as a fixup.  I'm happy to send only the
 > networking bits.>
Yes, please. This 'sendpage_ok()' magic should go away, and should
be handled in the network layer.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
