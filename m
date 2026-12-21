Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866098;
	b=dPrbbIkinBe2dGRd6OQ6mWCuaoWAj2N71LCh25qT2pAaxQgVyKOngJcdVTIl53s7r6Sg
	 lfPtgaoJFtHrjj7PEsk9R/M1vPKupY2fC/8Qpuu9UZRYIPGmy1STkjpDHmT6mTM+3SKUr
	 /7pBVNdZIWG0ngIiBkJVF/OhRgD1D43l8cGKPUAWZdoLHhCt4WzMYmWobp8dqdwnSGaAi
	 ZAo97hPkNteZ3S7Q27zMOkOJC1WRbuHW4G3xWIyK3sUvifceTZ6MFI5bFiSDBATzEK4OK
	 WjuHT4ufI5+CAqwKOzmipW0u2E/GO5nHg1LZCJrBfJSJ6vjNhNJhjMoPZSdqxlizGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866098;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TEEa/QDoMIdXhj6180UP5RDwPtmCHa8XaiTXaCtpufI=;
	b=xma9I2md85hwNq6LMAi6WNHkwKOCbKq54KV8xijIXgCf5ilnIIv5RxQGLb2066Iqr92a
	 WB4omvFVE+l2R6UKOdWSZdQsWSL8eIv6STSvHyCbAqAPUBuSYiTWRst3lq10DuJscnwcE
	 idVyiAU9PDJeuuNd51E+s8HmfSQ/2Onc00roWFdz/rqAlM1nbPt71QJJWWTXRVZ3I8mox
	 IYhQPxWPoWuy3+UsFVEl8AdKT9PqrasfHc1h0sPCn1mF6wzDB5dh3D+iQgswhw2YOIuVG
	 56Nbw7fnxjjL4CyMAGc+nwzGWjL7CVAyG9EcxTz5vNg1hV2nJFjRY34AxXLCV/9epkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=OmL01I6g;
	arc=none smtp.remote-ip=109.224.244.120
Received: from mail-244120.protonmail.ch (mail-244120.protonmail.ch [109.224.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0456E606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0456E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=OmL01I6g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797866086; x=1798125286;
	bh=TEEa/QDoMIdXhj6180UP5RDwPtmCHa8XaiTXaCtpufI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=OmL01I6gFGXF5kNjRw4HqvSIFS/eZUhHGgA1pboVh92Wqm/FjR/bnp7lQ58Jklg/U
	 GVSAFfrlM1eRTiOB/j4v0ubw59j2rlYvue/2Ye0ht0OUOVWj+vHgUzcdb4P9/Gp4Pe
	 L1SN0Z+c+AuIHGCcmZ5aq1a9A6hWKgBYdk6nZ294ZBcNZpEN6vC0aBH+DbmjeIlnE8
	 HtncMDtevX8uEoZJmqYsrB+Hq7f3L+E8wPuDVdFWcDpQoaS+yeFn9wSp5lRe9sc5Wm
	 pjl+ULYIUl0hOZwzC9DPQB86WScQoVOzwaM6gAT/g1hyF5l23jFKi/OFp12KMdg1NA
	 614gOYi8ssrrw==
Date: Mon, 21 Dec 2026 15:14:37 +0000
To: Christoph Hellwig <hch@infradead.org>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: Jens Axboe <axboe@kernel.dk>, Damien Le Moal <dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>, "Martin K. Petersen" <mkp@kernel.org>, Bart Van Assche <bvanassche@acm.org>, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] block: call blk_zone_write_plug_bio_endio() before bio_endio()
Message-ID: <pber8rq6lgTwaOwORkRY9uQd0CQyISm8ztGOUc2zek3m4WJoDiMKGTm0x9VTr3bIi7nMf6niFG4PdMaBksgRN-5gTVf0c9_fpsZEE7Ont44=@raidlab.org>
In-Reply-To: <ayjKfc2T7hsHqEgK@infradead.org>
References: <20261221023009.393071-1-mc@raidlab.org> <ayjKfc2T7hsHqEgK@infradead.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: a0ad13e291d69f02a500fab6c0af82fea10a5272
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Christoph Hellwig <hch@infradead.org> wrote:

> Can you explain why this needs to be fixed?  The device will fail these
> spurious I/Os, which might delay error recovery (or usually the lack of
> and just file system shutdown), but which otherwise should not be
> harmful.

Besides not sending I/Os that are known to fail, this patch also fixes
an effect in current code that Bart pointed out for v1 [1]:

> If the zone is recovered before the sibling bio completes [...],
> the delayed blk_zone_write_plug_bio_endio() will run once
> __bi_remaining reaches 0 and execute disk_zone_wplug_abort() and set
> BLK_ZONE_WPLUG_NEED_WP_UPDATE a second time, aborting newly plugged
> writes and invalidating the recovered write pointer tracking.

v3 fixes it only when the device fails the bio. But more testing turned
out that v3 misses the same effect when the plug refuses the bio:

1. A write fails, and the zone needs a write pointer update.
2. The plug refuses a bio with a raised remaining count. bio_io_error()
   cannot end it yet.
3. A report zones recovers the zone, and a write succeeds.
4. The bio ends. blk_zone_write_plug_bio_endio() aborts the zone again,
   and the next write fails.

> Also the Sashiko comments on the bi_opf manipulation and non-atomic
> bi_flags update is kinda real.  Not sure how to best deal with that,
> maybe by splitting blk_zone_write_plug_bio_endio into a per-I/O
> one called even with __bi_remaining elevated, and a separate one
> only from bio_endio when __bi_remaining has been decremented in
> bio_endio.

I have a patch that handles the Sashiko comments, uses your split idea
and takes care of the case described above. It is almost ready, I will
send it as v4 in a few hours.

[1] https://lore.kernel.org/linux-block/b70fc3a6-1fbd-494c-a1e0-35d09feac1f=
4@acm.org/

Miroslav
