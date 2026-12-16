Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423692;
	b=rMglTzgkn64CvEyGtcHpl3rhI0TeNJm5sRjQfWEucFNYy6Xi3jba7MVT7X6kvnrICZwr
	 tP5jINbyooRBkZTdtcx/wcLUX28gRsW0s3I2419Ni8ytm9VTD7D2Onn0Em+1HBCcVGnP3
	 4gnKirM3vmgRCLMyQP6mOtFQ60cjFYg5bPwXvGNj9WBAQj6OiPLOTnoC3hiQq3R9JR0du
	 /td/BJ6SuOlDWpR+zR/zU8lPy5EmrFCNbqYePNVsysZZ/Jqrhjqnz2MR+DFQlfc7ZeNPP
	 SuaZbH+ahlKBh1xKy/BzWLglDZJbf4nvo4j6t/vNNN6w1cu/yKab9Hm7gwcYVNpE2aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423692;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=qm3maLeE9K1Z0eCX1vfpDJFO0hfYJt4jXXrMypMcoiQ=;
	b=XCIrxZM9z4j9wJI0DY9eQSqVshRJyCmPJVSFJEgKaMFTXyY7NxVK0xX/F6YBZCx+hTg7
	 MekznPX41JjboMXP2+ZKuEK8P0sIVc6E45RjY13/ayJ97PrwDTy8ljZESdr/rjCHKHeZV
	 jmterOJd5+eOZqazds0LlB4qR6He+Ce5oTih5nb9jFCKsStt8SjyVCV1GH+E7C2GVxYML
	 csZVyut/vbVygoMogQjDvEr1T5LqMmysV9A1MqhkETWGxol2oG+E5QY4H9dmCCmKhjupl
	 8tLkIR+fF+P196VzX5bzQ/WHLErkzlT4r0fwBwylppGAuqMpb+SrUlsGt416RAvmgCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YdsrOQgS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="GymHX9f/";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MtFeSIpc;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qNDv7T0n;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4915D606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4915D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YdsrOQgS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GymHX9f/;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MtFeSIpc;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qNDv7T0n
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 80270222B4;
	Wed, 16 Dec 2026 12:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423690; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qm3maLeE9K1Z0eCX1vfpDJFO0hfYJt4jXXrMypMcoiQ=;
	b=YdsrOQgSVym7ncNNMpJM/1Y4Iax6NeZs0tZJUQORgJGh8/A3jTbXXK6QySKxZNGSZwmddL
	Q/J6HaI6+q/4tY1lmw8xxlibLDy8yqzcJr9PNU1+xnt6FhJ5rH/k8+l3ejVhj5IASI/Ye4
	4LK+hsi9iJY0Kn1EGNqwPEcBNykYci4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423690;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qm3maLeE9K1Z0eCX1vfpDJFO0hfYJt4jXXrMypMcoiQ=;
	b=GymHX9f/4MK7O7Qh7WdFNEWVuXAFq8Ol+IwtjgQ0gH27ajI/9WEleX+63y5hwNuxBvK6f8
	9SwVF5HrUOWX4aCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423688; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qm3maLeE9K1Z0eCX1vfpDJFO0hfYJt4jXXrMypMcoiQ=;
	b=MtFeSIpcsKM0qMzrmKmuv85ikqGW7hsh+fT16iMkpengNigRa/H+0q9o5eP+XEtFXa76mR
	cdOC5h7XHzeBdL+Dtz08Bh+E9Mr3vmila9yT3TNt5FbeS7FDXrdMeuQ3bwgbKkqTp8Z4es
	GNYW8FG8L7TIqA6HKBTzPbdvDSj3RIA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423688;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qm3maLeE9K1Z0eCX1vfpDJFO0hfYJt4jXXrMypMcoiQ=;
	b=qNDv7T0nAPw/27TRovvHoik6OYDZHI1YEK8xCNxpsvaxp0SEgdfBvU0mfLm6Ed3mY87406
	HqdHh2vsRoqSD/BA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2202213505;
	Wed, 16 Dec 2026 12:21:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 892nBEiCImtpIQAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 12:21:28 +0000
Message-ID: <69b0466f-6c19-4c74-9305-743f0356f3ae@suse.de>
Date: Wed, 16 Dec 2026 13:21:27 +0100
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
Subject: Re: [PATCH v2 3/3] nvme-tcp: stop sending after a truncated PDU
To: Chris Mason <mason@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Sagi Grimberg <sagi@grimberg.me>, Christoph Hellwig <hch@lst.de>,
 Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org
Cc: David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
 Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
References: <20261214113736.31744-1-mason@kernel.org>
 <20261214113736.31744-4-mason@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261214113736.31744-4-mason@kernel.org>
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
	RCPT_COUNT_SEVEN(0.00)[10];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 

On 12/14/26 3:31 PM, Chris Mason wrote:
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
> Notes:
>      v1->v2: use WRITE_ONCE() for wr_enabled, and merge two if statements.
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
