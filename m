Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986100;
	b=UO4INmetNTOrfBPsW7lY93KibST+zcOhssTLPJz25n2gUF8kw3Vo911N6R2zaP3Owg5h
	 QWW1WB5utsBWK7RiqQp+ufepet3p/JpfPydJgzbDIwWRpBiiw34o/cliP7JQyWneGLQTo
	 aDwrmcC0nQx7pRkRoXDAFouF8K1At1sawVPkHa5+t7mD0iOZKtonn+uNvka+bXXpA4vta
	 VBoyjnozdx7wVA24eWUDL4v9mNLeIaWmrZdmPymLfiCHjgWtlC8BHbmI2mCtg8vzD+VQl
	 GWXNJbCuW5C0RtinTlxDLrdOqMEOThXPLb5xJerojYu3Ycy/14tBCEZp+hT4XUnWosg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986100;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=03QZLZmMDxxL82g1OQgsQylgiy1F4B8YrHDoqIwSVjo=;
	b=kJ9vPJN8UWvwGp9NVrSKBIm2pJWGD3jg6YH4Lc4AKCXMLUVUpR5JeMWTa+UTF4HD/FiU
	 aNoMYge4X1RcTaivIaAh7GjcrwDGbGFXvjIk/fpKZciJxXlzGpIwRnxnchmlA8db+6a6O
	 bOvYjY7kXRHw7pcwvy6y0brmUTp9TROcXl1k0AQvfKfDPAlKNYtZaVCXD6Gkc7hCREoNb
	 eBJsaGxXg37Z7D53S2KzTAJD7s1aa9Z4gH4jM7JTSwJGySKL5FvEcaxFrne+bdH36MRZj
	 YzKsoHegAeX4nqyWjhJHU3yUMs01b3yc3ucSkqeL5jYj5+uUgq2h+n/wtS9VyCXHGJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jkNeL7nz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/8csavR6";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jkNeL7nz;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/8csavR6";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 986C3606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 986C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jkNeL7nz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/8csavR6;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jkNeL7nz;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/8csavR6
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1007121D11;
	Fri, 11 Dec 2026 10:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796986097; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=03QZLZmMDxxL82g1OQgsQylgiy1F4B8YrHDoqIwSVjo=;
	b=jkNeL7nzvU3TGt0aK4UxEp4nULZgyezX8kBJRsNXqYxNtYBd2OJu3gH/wNEbjqYMB9JWU0
	3z0+FowI+Vhz/0CXTMy3o4zHO2GLXq8GiUGyjWL0aBx0ejprY7aLRnBjRM6b7RfyvQNbXs
	0WetO/Zv0EeqGRkkUAPJ40hVhrOaSas=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796986097;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=03QZLZmMDxxL82g1OQgsQylgiy1F4B8YrHDoqIwSVjo=;
	b=/8csavR62zDEWD0TWTeKuPum010KeUFu3dbcT8I+6Kg9j+1lsiM1IAuElU2jaYgV87uwcb
	E6qMD14azsAvfvCA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=jkNeL7nz;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="/8csavR6"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796986097; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=03QZLZmMDxxL82g1OQgsQylgiy1F4B8YrHDoqIwSVjo=;
	b=jkNeL7nzvU3TGt0aK4UxEp4nULZgyezX8kBJRsNXqYxNtYBd2OJu3gH/wNEbjqYMB9JWU0
	3z0+FowI+Vhz/0CXTMy3o4zHO2GLXq8GiUGyjWL0aBx0ejprY7aLRnBjRM6b7RfyvQNbXs
	0WetO/Zv0EeqGRkkUAPJ40hVhrOaSas=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796986097;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=03QZLZmMDxxL82g1OQgsQylgiy1F4B8YrHDoqIwSVjo=;
	b=/8csavR62zDEWD0TWTeKuPum010KeUFu3dbcT8I+6Kg9j+1lsiM1IAuElU2jaYgV87uwcb
	E6qMD14azsAvfvCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AC27F134B2;
	Fri, 11 Dec 2026 10:48:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lKYNI/DUG2tIFAAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 11 Dec 2026 10:48:16 +0000
Message-ID: <4025a21a-c22c-4146-9dc8-e8f9e3e4dcf0@suse.de>
Date: Fri, 11 Dec 2026 11:48:16 +0100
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
Subject: Re: [PATCH 2/3] nvme-tcp: don't splice the header of a PDU with data
To: Chris Mason <mason@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Sagi Grimberg <sagi@grimberg.me>, Christoph Hellwig <hch@lst.de>,
 Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org
Cc: David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
 Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-3-mason@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261210192717.31744-3-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 1007121D11
X-Spam-Flag: NO

On 12/10/26 8:43 PM, Chris Mason wrote:
> nvme-tcp sends a corrupted PDU header if sending the PDU's data fails.
> 
> The header is spliced, so TCP sends it straight from req->pdu. But if
> sending the data fails, the request gets reused, which overwrites the
> header before TCP has sent it:
> 
>      nvme_tcp_try_send()             /* 8 KB write */
>        nvme_tcp_try_send_cmd_pdu()   /* TCP references req->pdu */
>        nvme_tcp_try_send_data()      /* fails after 4 KB */
>        nvme_tcp_fail_request()
>      nvme_tcp_queue_rq()             /* reuses the request for a read */
>        nvme_tcp_setup_cmd_pdu()      /* overwrites req->pdu */
> 
> The controller then parses the write's data as PDUs.
> 
> The fix used here is to let TCP copy the header if data follows it.
> 
> Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>   drivers/nvme/host/tcp.c | 10 +++++++---
>   1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 0d5b75b992bce..4db4b8040c527 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c
> @@ -1315,6 +1315,13 @@ static int nvme_tcp_try_send_cmd_pdu(struct nvme_tcp_request *req)
>   	else
>   		msg.msg_flags |= MSG_EOR;
>   
> +	/*
> +	 * If the data can't be sent, another command reuses this memory while
> +	 * TCP may still hold the header, so let TCP copy it.
> +	 */
> +	if (inline_data)
> +		msg.msg_flags &= ~MSG_SPLICE_PAGES;
> +
>   	if (queue->hdr_digest && !req->offset)
>   		nvme_tcp_set_hdgst(pdu, sizeof(*pdu));
>   
> @@ -1353,9 +1360,6 @@ static int nvme_tcp_try_send_data_pdu(struct nvme_tcp_request *req)
>   	if (queue->hdr_digest && !req->offset)
>   		nvme_tcp_set_hdgst(pdu, sizeof(*pdu));
>   
> -	if (!req->h2cdata_left)
> -		msg.msg_flags |= MSG_SPLICE_PAGES;
> -
>   	bvec_set_virt(&bvec, (void *)pdu + req->offset, len);
>   	iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, len);
>   	ret = sock_sendmsg(queue->sock, &msg);
> 
But that would disable splicing for all data transfers, no?
Is that what we want?

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
