Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985936;
	b=QEk509rY40Hm6tjZmvhknVkRDyRs5ZWq+v+3/Dn29N510U8tw0L8DTjZeU4xeaLn0JVD
	 PYiceDCrRrlWn55No2M4M5trVg/gFaIrgnl96egxHyPAE6WTvDad5nYkC7B6XIPv7pYe3
	 qi7mzPQcFO4NPxCJz1a9ki4mqRAPeYsLV6s8QiYN18XnEqIwQ+wty2BYizpcAn557Fdbw
	 Zjm35CoP32h9IsG196LlKJlObbkWGxopqPLyUgMl5DzZEI8bxvq4fqr/J+a3DoeXsaY29
	 nrHGKNfPHttzRSGY8zk7GrA6BDv3ovBrG0L11qN6LOLI3ezKPWDpedcKU4qZfl33hLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985936;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=XgL60bYHA0akGCyGCMdDZBYbBmw2wF32UxbaKZR9jrE=;
	b=WtsYdY2V5L1IGbifUt6T50uEi+MphXS13YpJGC747r0Fw0T970Eba8quQGeC+F653RT5
	 aOGRNFaGtdzTDKsKuUoxuo7Lp+Z4EGZpZT4yp8nDr/kTMqSxyEHuqUA9ZCI79X8PAxJad
	 binAYIAWzzvmjHgS7ybiJOquI9B1jURylnXR0IyvBPMd1QT5FhTZ7EFADILIZZJOQT5lT
	 7UyzGdFT4mK+u419b1LfTQJQ0XtA/bcfnXv6MWx8i8/oueSYhZRI8jfoOVq7M5F0NbEYb
	 MxwslR1dfMhAUIlUZ7BfxBW4ZAg8cSRwg8YVWa7EneP3o6raiquFJnurN4DdbTv/QyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ij484gZX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="ZKICA/Vk";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ij484gZX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="ZKICA/Vk";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30485606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30485606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ij484gZX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZKICA/Vk;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ij484gZX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZKICA/Vk
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1E12121F48;
	Fri, 11 Dec 2026 10:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796985933; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XgL60bYHA0akGCyGCMdDZBYbBmw2wF32UxbaKZR9jrE=;
	b=ij484gZXbna3s8RphMfe8VBG13IF/xZM5fP3TwVzopeXZBBIPg696F2KKoXl4UFE8onlrH
	2vtFgOrmD1731yX/1iudYH5VWKcVpxABi13Ww3hHHLyZI4vT+dotNUPewIVv532ZiqkuM5
	8Vb7G4nPa2sd7phayixIbFqBJtHciFM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796985933;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XgL60bYHA0akGCyGCMdDZBYbBmw2wF32UxbaKZR9jrE=;
	b=ZKICA/VkLdLePd86esWXz6f25cN3qQM6NbuMnur0hUjuFMVLXMPpQ66Z773zx5dVcraq/2
	EMK2sZxsCMFWFUDA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796985933; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XgL60bYHA0akGCyGCMdDZBYbBmw2wF32UxbaKZR9jrE=;
	b=ij484gZXbna3s8RphMfe8VBG13IF/xZM5fP3TwVzopeXZBBIPg696F2KKoXl4UFE8onlrH
	2vtFgOrmD1731yX/1iudYH5VWKcVpxABi13Ww3hHHLyZI4vT+dotNUPewIVv532ZiqkuM5
	8Vb7G4nPa2sd7phayixIbFqBJtHciFM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796985933;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XgL60bYHA0akGCyGCMdDZBYbBmw2wF32UxbaKZR9jrE=;
	b=ZKICA/VkLdLePd86esWXz6f25cN3qQM6NbuMnur0hUjuFMVLXMPpQ66Z773zx5dVcraq/2
	EMK2sZxsCMFWFUDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7183D134B2;
	Fri, 11 Dec 2026 10:45:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oxkUE0zUG2v7EAAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 11 Dec 2026 10:45:32 +0000
Message-ID: <9cb5c760-6190-472a-b16b-5914f06698b0@suse.de>
Date: Fri, 11 Dec 2026 11:45:32 +0100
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
Subject: Re: [PATCH 3/3] nvme-tcp: stop sending after a truncated PDU
To: Chris Mason <mason@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Sagi Grimberg <sagi@grimberg.me>, Christoph Hellwig <hch@lst.de>,
 Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org
Cc: David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
 Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-4-mason@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261210192717.31744-4-mason@kernel.org>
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
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 

On 12/10/26 8:43 PM, Chris Mason wrote:
> nvme-tcp corrupts data on disk if a send fails in the middle of a PDU.
> 
> A send can fail while the connection is still up, e.g. if kTLS can't
> allocate a record. nvme_tcp_try_send() then moves on to the next
> request, which the controller treats as the rest of the truncated PDU:
> 
>      nvme_tcp_try_send()             /* write */
>        nvme_tcp_try_send_data_pdu()  /* announces 64 KB of data */
>        nvme_tcp_try_send_data()      /* fails after 16 KB */
>        nvme_tcp_fail_request()
>      nvme_tcp_try_send()             /* next request */
>        nvme_tcp_try_send_cmd_pdu()   /* stored as the write's data */
> 
> The fix used here is to stop sending on that connection and start error
> recovery. Do the same if an H2CData PDU fails before its first byte,
> because the controller keeps waiting for that data.
> 
> New I/O waits for the next connection, so that it doesn't use up its
> retries. Error recovery can't start while the controller is connecting.
> If I/O is waiting then, the connect attempt fails after the I/O timeout,
> as if the controller had stopped responding. That delay is new for an
> unsent H2CData PDU. If no I/O is waiting, the next request on that queue
> fails and starts recovery.
> 
> Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>   drivers/nvme/host/tcp.c | 29 +++++++++++++++++++++++++++++
>   1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 4db4b8040c527..97a26a762b47d 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c
> @@ -163,6 +163,7 @@ struct nvme_tcp_queue {
>   	struct nvme_tcp_ctrl	*ctrl;
>   	unsigned long		flags;
>   	bool			rd_enabled;
> +	bool			wr_enabled;
>   
>   	bool			hdr_digest;
>   	bool			data_digest;
> @@ -1424,6 +1425,14 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
>   	}
>   	req = queue->request;
>   
> +	if (unlikely(!queue->wr_enabled)) {
> +		/* recovery can't start while connecting, so try again */
> +		nvme_tcp_error_recovery(&queue->ctrl->ctrl);
> +		nvme_tcp_fail_request(req);
> +		nvme_tcp_done_send_req(queue);
> +		return -EPIPE;
> +	}
> +
>   	noreclaim_flag = memalloc_noreclaim_save();
>   	if (req->state == NVME_TCP_SEND_CMD_PDU) {
>   		ret = nvme_tcp_try_send_cmd_pdu(req);
> @@ -1453,6 +1462,16 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
>   	} else if (ret < 0) {
>   		dev_err(queue->ctrl->ctrl.device,
>   			"failed to send request %d\n", ret);
> +		/*
> +		 * If part of the request was sent, the controller waits for the
> +		 * rest and may take whatever follows for it, so send nothing
> +		 * more. On a closed connection, nothing can follow.
> +		 */
> +		if ((req->offset || req->state != NVME_TCP_SEND_CMD_PDU) &&
> +		    !(READ_ONCE(queue->sock->sk->sk_shutdown) & SEND_SHUTDOWN))
> +			queue->wr_enabled = false;
> +		if (!queue->wr_enabled)
> +			nvme_tcp_error_recovery(&queue->ctrl->ctrl);
>   		nvme_tcp_fail_request(queue->request);
>   		nvme_tcp_done_send_req(queue);
>   	}
Why is this gated with NVME_TCP_SEND_CMD_PDU?
Surely the same reasoning goes when we're trying to send the
command pdu?

> @@ -2368,6 +2387,7 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
>   	int ret;
>   
>   	queue->rd_enabled = true;
> +	queue->wr_enabled = true;
>   	nvme_tcp_init_recv_ctx(queue);
>   	nvme_tcp_setup_sock_ops(queue);
>   
> @@ -3182,6 +3202,15 @@ static blk_status_t nvme_tcp_queue_rq(struct blk_mq_hw_ctx *hctx,
>   	bool queue_ready = test_bit(NVME_TCP_Q_LIVE, &queue->flags);
>   	blk_status_t ret;
>   
> +	/*
> +	 * If nothing more can be sent, I/O waits for the next connection. The
> +	 * rest fails in nvme_tcp_try_send(): a reset can wait for commands, and
> +	 * connecting for the I/O of a namespace that is being removed.
> +	 */
> +	if (!READ_ONCE(queue->wr_enabled) && !blk_rq_is_passthrough(rq) &&
> +	    !test_bit(NVME_NS_REMOVING, &ns->flags))
> +		queue_ready = false;
> +
>   	if (!nvme_check_ready(&queue->ctrl->ctrl, rq, queue_ready))
>   		return nvme_fail_nonready_command(&queue->ctrl->ctrl, rq);
>   
I don't get it. We can send request when NVME_NS_REMOVING is set?
Or did I read that wrong?

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
