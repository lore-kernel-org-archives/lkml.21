Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246672;
	b=kvzQhU0NfdNPB8/jkA+EWUljsxa/Q9F4jHXkAZeXdY0xj/EqPlTVvQnPfOqa58wW/i03
	 G4K/j/W3nOs6Kz7tQ3roYtPY9lqR5nKNjr6vx8/oIoIP4RGuCY1MyqfKnpr0mMd4DHwfs
	 5+A5Tj2ObHYqcRWZdlU0f3SLc/YDiUEH/VYQKq4vLIt5B2wzrCT58CQGkuFKVhsd+I/bj
	 8y9TFBOKuZyPl0zi4Msck5rwAhuhpBGuwo56hQImnMnjcEiU84tEtQ7JJcSDRQffFcIGD
	 UVlgl6+9y2SZZ7+1VRz1TTBgB/7/fZNTpTFV/PzktPDRCvCKtvXQt5D7mPgLIxLu69A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246672;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=r++wvU1ry6mZfvZPVJ8GnmOYuY6mmiVlSVjT84t/dt0=;
	b=NtoWGbsROMEmL9lsyCJ2BdgPj/sopglopai8l9dVhpl+HXiMxDVXB9ZDQa2OVLgeOaYM
	 FCSuWSDRC8jRqBI5ZO6XqhaMaBuX45JUocsBuQyX0uWRfTyMLxUvKwo7xL6IabqQdZa8T
	 lCz1WKZ+q7gZbAnLeozlRL2EuzDNEYBjv+xK8UgY+y2bXMn/2P+M9APIMIg11iBP4PZF8
	 G48Z3KlI5LiZmiOkdKZpW4b/xiH4DCVA+lMNvjjAz3b3dcV48BIq7+FYMr7VKGjgozjHD
	 GszDbE1CcrFNzmw8oK+4xqNFo5vvESMcgTXvx3Fi+oXjKbvfutiyYfXiVQaKQRE8VGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jUOesS9s;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RLr8Szve;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=N7w1Ovau;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0VsWHTlt;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6798606A69E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6798606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jUOesS9s;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RLr8Szve;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=N7w1Ovau;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0VsWHTlt
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A24031FEED;
	Mon, 14 Dec 2026 11:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246668; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r++wvU1ry6mZfvZPVJ8GnmOYuY6mmiVlSVjT84t/dt0=;
	b=jUOesS9sGvVjIWGJtFWdATlTXAwAEvxO2ne7tt2kQkfEcdhctK2LidQ0xN8WBkEgt5R8kD
	cYrTlEj/oqGCbQW3QJAAeSuGvlHDHCCIGIhk9kmIpFDJGk7S9PjcaCGOK8bOUyZ/D4sNvn
	OX1QBM9jes3qC20tbLPHU8qsU0slbUE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246668;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r++wvU1ry6mZfvZPVJ8GnmOYuY6mmiVlSVjT84t/dt0=;
	b=RLr8SzvePySiYRQpw4t/KfyuRgY6IJ3BzzmqsMe0qgPUsYjTO2f+w61afHv+8GNpYJ457o
	LikBNiAeDAR98oBg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246667; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r++wvU1ry6mZfvZPVJ8GnmOYuY6mmiVlSVjT84t/dt0=;
	b=N7w1OvauZ26M/wznqTRqV8T5+cUUi9AN4zRF1XyorF0NplR3px3L+jQrPrzb1S55kYlxX2
	TklLhFSeq5n8G5zgv9Jpx8F+0tEzlnJWuh+M/oxW5x8hbmcFdgFNszoJakh8CRSgYjcUZf
	JnLYBBTI2xMQeaNvRGO8buqQ+q5r7Jo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246667;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r++wvU1ry6mZfvZPVJ8GnmOYuY6mmiVlSVjT84t/dt0=;
	b=0VsWHTlt2dm3sMYW1hcMW1dgbqAvYWe9ilCHeESmFmOIDQLVgrvTFm03cj871kl5QcrDsK
	SE0wA9JlXX9MPrCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6CB0913353;
	Mon, 14 Dec 2026 11:11:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4A4FEsvOH2ucZQAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 14 Dec 2026 11:11:07 +0000
Message-ID: <22ac8d46-01a0-435e-b9c7-7a578a1d2ede@suse.de>
Date: Mon, 14 Dec 2026 12:11:07 +0100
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
Subject: Re: [PATCH] nvmet: reject TCP ports with TREQ required and no TLS
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261212032433.8960-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261212032433.8960-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -13.29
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo,stellman-greene.com:email]
X-Spam-Level: 

On 12/12/26 4:24 AM, Andrew Stellman wrote:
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
> Tested on mainline 03b7d7c0643b in arm64 QEMU with KASAN: the port
> answered plaintext before the fix; linking failed with EINVAL after.
> 
> A reproducer is available on request.
> 
>   Documentation/ABI/stable/configfs-nvmet | 3 ++-
>   drivers/nvme/target/core.c              | 6 ++++++
>   2 files changed, 8 insertions(+), 1 deletion(-)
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
> index e31d65228c11..88c032f85248 100644
> --- a/drivers/nvme/target/core.c
> +++ b/drivers/nvme/target/core.c
> @@ -322,6 +322,12 @@ int nvmet_enable_port(struct nvmet_port *port)
>   
>   	if (port->disc_addr.trtype == NVMF_TRTYPE_MAX)
>   		return -EINVAL;
> +	if (port->disc_addr.trtype == NVMF_TRTYPE_TCP &&
> +	    nvmet_port_secure_channel_required(port) &&
> +	    port->disc_addr.tsas.tcp.sectype != NVMF_TCP_SECTYPE_TLS13) {
> +		pr_err("TCP port with treq 'required' needs TLS 1.3\n");
> +		return -EINVAL;
> +	}
>   
>   	ops = nvmet_transports[port->disc_addr.trtype];
>   	if (!ops) {

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
