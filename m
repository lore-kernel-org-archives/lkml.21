Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001748;
	b=bMDwNzMVuo/R4GEvLjI5ncxIJj3ffSXUna6qmSu6xdywcOR/E9+z3KmB2yi8JqWPpdnE
	 ysuvZJotU7c8ZR/HpclsFzKA2JAoKoEeDDicOGMq7z8gIrHYhX8hlfd2rKtLyc4wZOGug
	 Cgp7gvshOT5+Am7Se0+m8XTU3/aI5VkVQBL2CCanxhV2f5wRddv9uhOufdBo73h6D3VN/
	 iWtDwIpx0S1EKSzR5r0WwvsisNlQTL/7WeOzGZ95mjTjwba2/BlvWkhU/zXgB28lAZlXf
	 CnHL7KWQKxOE0WED6NTYZEZkM+F/Y5iE1xsicQcVAvsqp4wbbL72XfB2C6hA5V1GIPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001748;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=6FYLBzUXPxzxf93S3k3UV4nV7IqNnl+B/slI+xI2SiU=;
	b=jPzjLj7nQI7ARwLAQv2+qlcnpemtPrvs+kzUZEDQvLl04PvehsZG6t7xDL7ABpvmrFBf
	 evx8agzRIIlJJ5E/761Nye5rmdSR4EI0m9vDLUGsdCccSK5Y0alOGTISkwdn7H9aTSwEz
	 DLsJGDS+yeQupLJhwwOGw7KA8BKgxL/MiBXLnOPnK7/0qgRPey2Ll0hQmuENCTuZE1D4V
	 /paS2or0wfsLfkYZt3qprFtZybmMZ5DY/hJmcVBrTQn7Wh+YyMv9Rr6DoEVToZUT1rodA
	 R4R4modcUfxKjU7uTGHFQkW/mUGpBWfnmmPQ8qHn6wd02GXYXRbC8XFdIzLQF53yraw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlQjqdRi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4F1606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlQjqdRi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E8B1F01563;
	Fri, 11 Dec 2026 15:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001748;
	bh=6FYLBzUXPxzxf93S3k3UV4nV7IqNnl+B/slI+xI2SiU=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=QlQjqdRi742bUL8ek/dhLj3Zktl6U4XZ6eSx2Ss9IYE2nWfmRnOiWC1/A1z3FxN2H
	 KGvCaTojpRyQbnmWwu98JvpV09Fp5FkU8UKWk1zamB6rRFIeR/18X828zYOkCsNAnX
	 mhPmR7ubZ9GNXfAeyKoQurmniWHrrZAqNel0LPN92G8/OVqkZTryIqJCmTgmNaf7lV
	 nSxS9qgSSA+upxXH2U8glIAE6wb1nW8TZNUDx3lzoJtWMHE+YPvvi81hI3ZpP3u3ez
	 mzVMNdvqKhzNym8HcU19LGttGUgrtpOgyjs2lFRg7VodjxhUz4e/JjKRpG24Bmagup
	 wj64dMMfguHHQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 25A81780043;
	Fri, 11 Dec 2026 10:09:07 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Fri, 11 Dec 2026 10:09:07 -0500
X-ME-Sender: <xms:EhIca-_wGc_-GrJFwhxpz1TugCKxggSGantikUo5uhV0kA1b8TzNkw>
    <xme:EhIca5gjZbbSAbjL0EJBqvB-sOJmk3mKbL8cNvvjTPIMWG_M5LKKwnwdilByyJsa7
    aWXwERwQDypQZjlQZy1VCPczGV5LwMLU2CZ-HNB85bibDBlHvhmvrMf>
X-ME-Proxy-Cause: dmFkZTGRnLw+ki0XDldw9S60qzCEQZ+rG7pUakT7YWb2TByfUWMcDiwPxYkCmb+1A6Ke4h
    hJHdU1bQ0irGh1OMINRZ6HozzMW8HkNX5tnwIfHeYT3rhUnQd7h5GrhBm9DhSd+Gnf9sXy
    eUbAz4oYlJ6pdtOQO9pKc1IvtOqmgsl89+/Uq2bA7m7HhvRFz3WIhVxeeVgGzxVvn+rm/I
    6+/24wOpXcBgwhGrD2VJwlCG72W0TZIYdxPlDrLp5Ii2LxQs+00pcsXJ0CzaftDjokLn0J
    8Z2zy1qs952GOc4mZqek/Hmi4/pzl/Wqmuj2P7cd6OyACaaFGHRAhAO/J6OcR/JQ3wy1Gy
    RI2npnkYEZxzkER1MGqItHEBRHEPciTsUhbAebmNCGY7clJ0AoGvxjZfwjLSWwhcH5ipZ0
    LebtyKTyOAN1+tcHDqYcpuatg1u1m9cNaD28gpimP6AeOKgzGDIbvJ0UkL0hpkP1XFoGsL
    4VFxkbIbP6Ixk8mTZCx8IdX4DuSA1SURncwlKI0XHKcQd8tuXMB/6B89mbF+CrZdjCYErQ
    h+tqx0jhh65bDk31uvnsvNIxz1RLy6IJLvuz1SkyGpsuu5N3hXBgq+aU9DrkTz5neOUGIQ
    3OqMKPOCGepzFSvUV3J3UTVoa0QGxGticgdlhVlp76tNY3GH6mlGfI06tLgg
X-ME-Proxy: <xmx:ExIca2I-BYrYhfViysYDwHO6Y3Vy7LM8B63UoumYOZE0SBTF6F3hLQ>
    <xmx:ExIca0ITotG9RKQ0HTNZ9WHhyzBEcKK2i9MDNqKOow_yoBnORTz2vQ>
    <xmx:ExIcaxjo528LcqeRAEm2xd9jAWYQ8HYlYEAzqJYlZatgxpfdQFAsNQ>
    <xmx:ExIca-Ny1Yg7wF5BE-Jbhoo1ZH3LKVLZipTcT43kITxWCcv01Kvm4A>
    <xmx:ExIca8qe2FST76eOdlMRi5r6D_la3HOWgfzCPICmGpd3HlGNs7ipdb6T>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id DA684F60088; Fri, 11 Dec 2026 10:09:06 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AntfRX2HssV7
Date: Fri, 11 Dec 2026 10:08:46 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Hannes Reinecke" <hare@suse.de>
Cc: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org, "David Hildenbrand" <david@kernel.org>,
 "Josef Bacik" <josef@bacik.io>, "Hannes Reinecke" <hare@kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <1796989184.2.8630.0@kernel.org>
In-Reply-To: <9cb5c760-6190-472a-b16b-5914f06698b0@suse.de>
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-4-mason@kernel.org>
 <9cb5c760-6190-472a-b16b-5914f06698b0@suse.de>
Subject: Re: [PATCH 3/3] nvme-tcp: stop sending after a truncated PDU
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 5:45 AM, Hannes Reinecke wrote:
> On 12/10/26 8:43 PM, Chris Mason wrote:
>> +		if ((req->offset || req->state != NVME_TCP_SEND_CMD_PDU) &&
>> +		    !(READ_ONCE(queue->sock->sk->sk_shutdown) & SEND_SHUTDOWN))
>> +			queue->wr_enabled = false;
>
> Why is this gated with NVME_TCP_SEND_CMD_PDU?
> Surely the same reasoning goes when we're trying to send the
> command pdu?

Yeah, req->offset is there to catch a partly sent command pdu.  We only
skip this if none of it went out, since the stream is still intact then.

>> +	if (!READ_ONCE(queue->wr_enabled) && !blk_rq_is_passthrough(rq) &&
>> +	    !test_bit(NVME_NS_REMOVING, &ns->flags))
>> +		queue_ready = false;
>
> I don't get it. We can send request when NVME_NS_REMOVING is set?
> Or did I read that wrong?

Those don't get sent either.  They fail in nvme_tcp_try_send() instead
of waiting for the next connection.

If the send failed during a reconnect, waiting can deadlock.
del_gendisk() holds update_nr_hwq_lock while it waits for that IO, and
the reconnect needs the same lock.  Sorry, the comment wasn't clear, if we
make a v2 it'll have it reworded.

-chris
