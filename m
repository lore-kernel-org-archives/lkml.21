Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246644;
	b=T0HyCmvqeNOOiDhjm9ZeXy5pM1azfmXBlZJi/9YyI7RezFpWxnNWPzan+b4IFNIgAHKD
	 CHObVwiH+m3KVs8o5YJqPIqMUELZ8vSZ1dlezs/aLhj4EMWjBepy8L4reRkWTb56k1sWN
	 sYcVGQPLd2kL+v01qpKDm7B+wJ8h9nkm8VQonSABa16+NzzTBMcSxghD+l0t3snGef3Zn
	 WHc4OEVqqSNpu21vDMZP5YxrLLHZ9wSayfoQSzGaiapOpLglwTq2COYPcy/r7xXacz/iU
	 aw/YOcGQRztQBHIM5FlVaHYzW2dRyrQvAolQ5yhpc7jK+IOqOnNb3FNxu+q58Hf+gFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246644;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=PlpRDthvMzhqe+S1besVSgvUvJj0aiqQ92NcakYCST8=;
	b=fFOAZ+Ff6BdHUlScG352HY9q4lrPOrcivJ9g0JG0ixn+WRvvNApCha24HMfNvF6sp3x4
	 PmOVzZOao1leX/4EJSkbkVmlUuYUjDYVD0zcLJYcjWg7tN3e38QlEas0Ja6MZgjQBh3ju
	 v+WWH0EXsKQhRJkAM3yPBxcCaiCdukZ23ijL1lUZbd7PdO7uOb7cPGXUovty47HtWOfJL
	 s8chT3DJlJLzW2YQTo5TueL5Q9p2ZOM8qk8Tx+SHGqoKRg7XYcq+KVpuAyYYlsT7/BaRq
	 fOk9PYmmjtjFVqvkvepy6zCen07Z1eOg848JRql7Psvq5zBWXFMmym1nBuSxH9X4+bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=L8e1Wz+q;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rhmenASZ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ScoxgqHJ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=NTaz8c8V;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCAB606A692
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBCAB606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=L8e1Wz+q;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rhmenASZ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ScoxgqHJ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=NTaz8c8V
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B456722305;
	Mon, 14 Dec 2026 11:10:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246640; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PlpRDthvMzhqe+S1besVSgvUvJj0aiqQ92NcakYCST8=;
	b=L8e1Wz+q9T1HdcBSffgspbZ83lUu+RwBmJf4mzN/D99bFfdulG8rBsulFSWtpg6vOhXdU3
	vbxM376F4Sw2wHo1V5kMeV9hWVyCNb2xefA16sPWO9juOjAieGs2CkrIG/Pixl59XNV8Ta
	yHNdF9Etl5cp0CP0JJweWYa7/BRbIP0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246640;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PlpRDthvMzhqe+S1besVSgvUvJj0aiqQ92NcakYCST8=;
	b=rhmenASZsDyf5157bkk9zv27FBSMrzqe2TDxWqxlnBzRN1bkmyxT6aFFGPNTPRBFdaaBtn
	B1pJ6syC+G7H2mAQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=ScoxgqHJ;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=NTaz8c8V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246638; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PlpRDthvMzhqe+S1besVSgvUvJj0aiqQ92NcakYCST8=;
	b=ScoxgqHJbzSgGqFqZjoXJfzkIWql4Ake8FqBtrz5wQmCOOCBNvtR1YvArXvK93g5uI6/0Q
	KqewlzArTV9TAMz4a9J7OwVDXmdOkV2r8T35TGiPI7uHQQrgDophIzJXOlQZIgTmHpy2q6
	o+lnLLOnvq4TfPn7OKORvSQpMEaQO80=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246638;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PlpRDthvMzhqe+S1besVSgvUvJj0aiqQ92NcakYCST8=;
	b=NTaz8c8Vh9jAoce7OnFaC4hcHctjcApHCz0vWG/GzO6IPTy1Xk5kAiqqt85ftfBfj0PCSQ
	lEIq9mfTxyjCHNBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6333E13353;
	Mon, 14 Dec 2026 11:10:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id gznOC67OH2sBZQAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 14 Dec 2026 11:10:38 +0000
Message-ID: <d1b1a09d-a3a6-4a24-bc10-c8d862303ea9@suse.de>
Date: Mon, 14 Dec 2026 12:10:37 +0100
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
Subject: Re: [PATCH] nvmet: require authentication before property get
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261212032432.8938-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261212032432.8938-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: B456722305
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,stellman-greene.com:email];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -13.50

On 12/12/26 4:24 AM, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> nvmet_execute_prop_set() checks whether the admin queue has
> authenticated, but nvmet_execute_prop_get() doesn't. In testing, a host
> was able to read CAP on a controller that required authentication
> without authenticating first. Add the same authentication check to
> nvmet_execute_prop_get().
> 
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on mainline 03b7d7c0643b in arm64 QEMU with KASAN: an
> unauthenticated CAP Get returned success before the fix and
> Authentication Required after.
> 
> A reproducer is available on request.
> 
>   drivers/nvme/target/fabrics-cmd.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/nvme/target/fabrics-cmd.c b/drivers/nvme/target/fabrics-cmd.c
> index 35d8c2abfcaf..8f381dc0fe59 100644
> --- a/drivers/nvme/target/fabrics-cmd.c
> +++ b/drivers/nvme/target/fabrics-cmd.c
> @@ -47,6 +47,10 @@ static void nvmet_execute_prop_get(struct nvmet_req *req)
>   
>   	if (!nvmet_check_transfer_len(req, 0))
>   		return;
> +	if (!nvmet_check_auth_status(req)) {
> +		nvmet_req_complete(req, NVME_SC_AUTH_REQUIRED | NVME_STATUS_DNR);
> +		return;
> +	}
>   
>   	if (req->cmd->prop_get.attrib & 1) {
>   		switch (le32_to_cpu(req->cmd->prop_get.offset)) {
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
