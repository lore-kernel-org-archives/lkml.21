Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246500;
	b=RdHWXkB8bWCF56UT3q6AptRPRD1o3K8cyCiSd09FthhGnkBj78R2rv8twBssb/FZ3+3i
	 Ey39KvpsxsDH3OblZmqmpkZUrqsH6ZdXI02VBxejdKB9cat0C/LF24/s//2TCg5x8Ifw8
	 aFQtUEIbIcvel0ER+4xIbI+gs8ubCPCwAdJGZB/YBY+RiN7wMYOZxV71pld6d8vlhTywQ
	 tbiVAV4Xoqrv2P+2DVzv7yf2QdXUPaj+6GtolOuRHBhKWM9y9LSkhX4NQ/Avd94PlcDqn
	 13Yfvgb6UApdSrJAiBLKl7XjDQNGC+u9yZORkKLGSTNAAlDFr+/5Ml1YY0kopMSOlxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246500;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Flag:X-Spam-Level;
	bh=BO7XTwAyrNjZcqD6KIYsFnao4VXWdoOeFWiHnXSRwkc=;
	b=SbUbg3e4PUZ/aafqXjTmYr66S/XciwAWLBBvoAHAhxtbCvkYV7nu2YrcQ26pjWhejRNF
	 9sTXlO4/P3k0kDI/5odGxUN3F6zrFsdyIua5dFhu80m9gKP2TfZhrvIMIaSwTd0xsa6Ft
	 pt195hwOkesuQUt9uKkmSu1fEDZkrEslbJgMDZIWJ142b66lQAu2BK8D4V5IUWsPaMXtW
	 3pHZfG0XO/xuM5bW8tvcX7tzYEpUcq5fYX/+R04oiaFX8nSWi5G9hM2d7bX8FDaJpfWTC
	 ghccRMUwgIzibNbhbjVtC4H69Lcy4Vf5zDzy/xJ33D8AR3434KZKaE+9E2cQbzTAcbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TN+49fRQ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZKN0fGKZ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="xh/0d0LP";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=usCH4aLx;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349EA606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 349EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TN+49fRQ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZKN0fGKZ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xh/0d0LP;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=usCH4aLx
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9DA59227D2;
	Mon, 14 Dec 2026 11:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246498; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BO7XTwAyrNjZcqD6KIYsFnao4VXWdoOeFWiHnXSRwkc=;
	b=TN+49fRQzJDtsCMdMVSvcAGUFe/CI20BgmJwraR+SeANvmkmwFjb0eUJDYwNK76oNoCZph
	KEbzXzCcQ86SYoL5O7D5/bAr86YbXmrokZDJ6W9UcYbS05ceGHW0WNWZwbzFhWJywvboz2
	QDd9/P/ZHJMKO5zBZrakBGGATBHsyFk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246498;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BO7XTwAyrNjZcqD6KIYsFnao4VXWdoOeFWiHnXSRwkc=;
	b=ZKN0fGKZClEYfi06JltMjjnuepaU7pmXGK61EdowCYqeTNTElocdKO+xMXBXMjCexYxShG
	KTfsjneTKmD+8gAw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246497; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BO7XTwAyrNjZcqD6KIYsFnao4VXWdoOeFWiHnXSRwkc=;
	b=xh/0d0LP5ZNFSkkyvAERjPUbaFj4os4F2JbT7DTcyXF5tMZRHhor+qud+IWCkA04L7HYQJ
	Bv8Nne0uKGdb8EA7pxZZk/wzKEaFkTmieJXkLbYOZVUlsoH1l2EAduyD/+rStXqFhkl2xD
	KAl/4B5gQ+VBOu0sOHkXhYRZBUycTnk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246497;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BO7XTwAyrNjZcqD6KIYsFnao4VXWdoOeFWiHnXSRwkc=;
	b=usCH4aLx9zfDlfuKkLP33EPmHS2fgwPeyH39lK7+pmOhdQWJUZw+S51GLhPRvt3tje9w6Z
	V8b6FZGLOK+tg8BA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0089C13353;
	Mon, 14 Dec 2026 11:08:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id vTEaISDOH2upYgAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 14 Dec 2026 11:08:16 +0000
Message-ID: <c306dddc-e503-431f-aafb-bcb2f3ebbd82@suse.de>
Date: Mon, 14 Dec 2026 12:08:16 +0100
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
Subject: Re: [PATCH] nvmet-auth: reject a reply whose C2 equals C1
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261212032430.8917-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261212032430.8917-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.29
X-Spam-Flag: NO
X-Spam-Level: 

On 12/12/26 4:24 AM, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> The DH-HMAC-CHAP spec requires the controller to fail authentication if
> the host sends back the same challenge it received from the controller.
> nvmet_auth_reply() doesn't check for this. Compare C2 with C1 and return
> NVME_AUTH_DHCHAP_FAILURE_FAILED if they match.
> 
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on mainline 03b7d7c0643b in arm64 QEMU with KASAN: a test-only
> host change sent C2 equal to C1, accepted before and rejected after.
> 
> A reproducer is available on request.
> 
>   drivers/nvme/target/fabrics-cmd-auth.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
> index 34c2e14d0bd9..7f9f42592788 100644
> --- a/drivers/nvme/target/fabrics-cmd-auth.c
> +++ b/drivers/nvme/target/fabrics-cmd-auth.c
> @@ -216,6 +216,10 @@ static u8 nvmet_auth_reply(struct nvmet_req *req, void *d, u32 tl)
>   			 __func__, ctrl->cntlid, req->sq->qid);
>   		return NVME_AUTH_DHCHAP_FAILURE_FAILED;
>   	}
> +	if (data->cvalid && req->sq->dhchap_c1 &&
> +	    !crypto_memneq(data->rval + data->hl, req->sq->dhchap_c1,
> +			   data->hl))
> +		return NVME_AUTH_DHCHAP_FAILURE_FAILED;
>   	req->sq->dhchap_s2 = le32_to_cpu(data->seqnum);
>   	if (data->cvalid) {
>   		req->sq->dhchap_c2 = kmemdup(data->rval + data->hl, data->hl,

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
