Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246106;
	b=tUYH8MR6BZHEic94pIRXfAMdg/E7CwL/H+HJRDCt3BcZQCOtMfgvR6V7a/NW8X9uCzWn
	 xQFwPFYzsGOF/6XerCCv6mTrVgvIVoPv6R+mHnk75VjxG2x+5yal1EZ7t97onyBhWbW1N
	 xqOm2DoVd4XN2JI4aihn33U+2vgWaTTgsMrR4U8ozgdn+ygFnyWoV05y6DY6W6+vCiOka
	 c22y4AwOVX/IXjrSfyuvNs/kiQMSmR6t3xw+GLnYAPmjK7Un1uMuBtl0Uu9/3ksGYGAaT
	 MYPi2KTucDqEfanJjY+rIO4ewj1qtXb6MWZH4cSL1fclKmLIV+BpxQ8sPrAjz4HNthA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246106;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=w6RjOR/JoJjnR3u5ZrtQM5dcuo4UnX7e4b2IFjjN3Qo=;
	b=0RPTFd7CTLOyPygxVIArPmb7siKYBYTtR2xi+Okc753jp3D8OIiYQ2042quMp0z5BCc2
	 ReT8NuVPCtayU7mcfVTgK8yfFkTAKFyltNGTeaz3eQtyVQGHFya2ZHLJ/q1GT5ChB1HK6
	 E/Er05GTX1uh5n/hEOXrDQ8W3mwpz6TvFuYf6YbHgFQ6I5zGRmpBPk7PAfSZIEi0QMxhM
	 hw6ze9q4Hr2AMZwj+iTlS5ClmGGnf4Bcz6pC/jaFZDhyzPZPF3KLl6QFIf60x4mBrywqk
	 lsc85u5j+OKLh2VT8xY/AvNlM/oQNY3olkbT0bIeS/aIDgyUlFuAhQG54rE7bi6XX/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HxT0mUN3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N829mr97;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HxT0mUN3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N829mr97;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C447606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C447606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HxT0mUN3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N829mr97;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HxT0mUN3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N829mr97
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5AEDA1FD73;
	Mon, 14 Dec 2026 11:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246103; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w6RjOR/JoJjnR3u5ZrtQM5dcuo4UnX7e4b2IFjjN3Qo=;
	b=HxT0mUN3xGPazN70DgZar94RShXIVjz9U73UBNhit0fxb0kLRXWbBrQRNUA1OW0oyGnEl6
	mzwbhFl3gE0GqvKz4B/C+D7G9a+7QzRB52zm2S3YvvaK7ZwsZhcjitEPDIhaGBd3ZMCnSD
	R3umCz8CcJMsibOh5P0TiZB5tKcBzlo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246103;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w6RjOR/JoJjnR3u5ZrtQM5dcuo4UnX7e4b2IFjjN3Qo=;
	b=N829mr97N87rFhygcAxOp1Bdn2wOR1qqbwnhi2QMNVIKbHFG/Hv7akFQQLYQ7koLW0a8Cv
	aq7vOQFlOupeWVDA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246103; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w6RjOR/JoJjnR3u5ZrtQM5dcuo4UnX7e4b2IFjjN3Qo=;
	b=HxT0mUN3xGPazN70DgZar94RShXIVjz9U73UBNhit0fxb0kLRXWbBrQRNUA1OW0oyGnEl6
	mzwbhFl3gE0GqvKz4B/C+D7G9a+7QzRB52zm2S3YvvaK7ZwsZhcjitEPDIhaGBd3ZMCnSD
	R3umCz8CcJMsibOh5P0TiZB5tKcBzlo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246103;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w6RjOR/JoJjnR3u5ZrtQM5dcuo4UnX7e4b2IFjjN3Qo=;
	b=N829mr97N87rFhygcAxOp1Bdn2wOR1qqbwnhi2QMNVIKbHFG/Hv7akFQQLYQ7koLW0a8Cv
	aq7vOQFlOupeWVDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1763713353;
	Mon, 14 Dec 2026 11:01:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id R42YOJbMH2uWXAAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 14 Dec 2026 11:01:43 +0000
Message-ID: <7f8385c1-4ebf-45ef-b332-4d525716003b@suse.de>
Date: Mon, 14 Dec 2026 12:01:42 +0100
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
Subject: Re: [PATCH v2] nvmet: reject TCP ports with TREQ required and no TLS
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261212175854.36801-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261212175854.36801-1-bugs@stellman-greene.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 

On 12/12/26 6:58 PM, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> It's possible for a TCP port's configuration to have TREQ set to
> required and SECTYPE set to none. nvmet_enable_port() accepts this
> configuration, leaving the port accepting plaintext connections even
> though discovery tells hosts that they need to use TLS. Have
> nvmet_enable_port() return -EINVAL if a TCP port requires TLS but
> doesn't have TLS 1.3 configured.
> 
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Fixes: eb398812bd04 ("nvmet: Set 'TREQ' to 'required' when TLS is enabled")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> v2: Move the check after the request_module() block so a concurrent
> addr_trtype write can't get past it (reported by Sashiko AI review).
> v1: https://lore.kernel.org/all/20261212032433.8960-1-bugs@stellman-greene.com/
> 
> Tested on nvme-7.5 23d20e47c809: with a private 3-second delay, a
> concurrent addr_trtype write got past v1's check; v2 refused the link.
> 
> A reproducer is available on request.
> 
>   Documentation/ABI/stable/configfs-nvmet | 3 ++-
>   drivers/nvme/target/core.c              | 7 +++++++
>   2 files changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/ABI/stable/configfs-nvmet b/Documentation/ABI/stable/configfs-nvmet
> index 36b587404ee7..6c2aeebbb9c3 100644
> --- a/Documentation/ABI/stable/configfs-nvmet
> +++ b/Documentation/ABI/stable/configfs-nvmet
> @@ -26,7 +26,8 @@ Description:
>   		addr_treq: Shows or sets the transport security requirements.
>   		Accepted values: "not specified", "required",
>   		"not required". For TCP with TLS1.3, "not specified" is
> -		rejected.
> +		rejected. A TCP port with "required" needs TLS1.3 to be
> +		enabled.
>   
>   		All attributes require the port to be disabled before
>   		modification.
> diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> index 4a8c1b989f5b..69f9037adea0 100644
> --- a/drivers/nvme/target/core.c
> +++ b/drivers/nvme/target/core.c
> @@ -336,6 +336,13 @@ int nvmet_enable_port(struct nvmet_port *port)
>   		}
>   	}
>   
> +	if (port->disc_addr.trtype == NVMF_TRTYPE_TCP &&
> +	    nvmet_port_secure_channel_required(port) &&
> +	    port->disc_addr.tsas.tcp.sectype != NVMF_TCP_SECTYPE_TLS13) {
> +		pr_err("TCP port with treq 'required' needs TLS 1.3\n");
> +		return -EINVAL;
> +	}
> +
>   	if (!try_module_get(ops->owner))
>   		return -EINVAL;
>   
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
