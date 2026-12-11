Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001567;
	b=OZFjsPNGym64Pd52dh0Gv92SJQiRFElCVkFzhpNm791EjOVxA8Xy0Oc+2eQxASFz6Kdp
	 vxdbLae3NGKktU3VLfWN2zZkv4Q5Q0Z65QhkI6gH3TyUgUDZbMsVxh7eKN9GwtJRFsCQb
	 KHg9YjBGpaFAJ6//i8XLabwCp8PUY8x9FYlz1ycBrjRxUfwX3VFDxB2tr+fkaMB+XEyff
	 v97dX5t8/6NUIMjVMTBKbtcgxkE1lh0ARc0oIF8lmQojufTgdq9r/n4p/aIYTWPSSs4F3
	 S2asZNgeWC1Fqwie0Gl3MDrgJUHwLoixPKEsmCgnynGIKjfA5MXpGXiAVBaa2DQdfPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001567;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=1USBH3qtmIX8Fd21FnaUxsS7ja1VEYIbdkJNHZyRwHc=;
	b=Cbynl6HEMs7ldM6afMb0ONpxnzhrNaPf3ZtkFN4jCR4/GsuW+q7ngUxCpN7AzL5sna7t
	 oFSvu2uwv1Xqi3QgR7hqybK2/DinLQ2LvWyfjnDGpPSOBeKv+vfAFB0nyPOjpUflMjWmv
	 FChDIcyZrMGQ6o+KtNTnRvFf/WU/nIK9MIZdU9fJmvsGJSMm+soEIcMZLcRDs43lpHYEy
	 iNSu534XOOlwLQo1IyKyEFXB6DLLinux6BZcyAXX8gTbWUenx16nRryYbgP4dz+Nz6Ivm
	 VyCXHMFi5iY4SERVxuEefRbjytrxspgxvNSTZSmzAzxdnVkROuXfyrRKAIQcLQY04nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgPejA3A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0865606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgPejA3A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B85F1F01565
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001567;
	bh=1USBH3qtmIX8Fd21FnaUxsS7ja1VEYIbdkJNHZyRwHc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=fgPejA3Az6IHkgZuLWtpjUshf+sX3NGiF0AoziIyda+Rtfa38pLG8PNISqUu5hjaU
	 MAV0xPbOL3afDAaOnkbQjvlD6F6XP6zCS4w7JylT9GeDl6K42AsbTQi4k0abpc0VTX
	 Z3pBgWi4P+XZ9kQ0wafpTMseBhJZE21QhnGUjBu0YVOX3vpaG+/TZ8YPwPUMe9irXf
	 1jg4ZHyIBm/e+y9fLJywqhBdaDdbIDEaGw+d/oiGUr61utrNZkecQeZ0LAF23FsIOA
	 cSPTQSwkq1uA/60xKD4fXrsW4aVBEV/Kodc8IxbUdPO87vIwi/hjVEuk1hFa0cieGc
	 jmyv1x98eF9Gg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 88342780043;
	Fri, 11 Dec 2026 10:06:06 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Fri, 11 Dec 2026 10:06:06 -0500
X-ME-Sender: <xms:XhEca9zvtu1pilgT9DQaOP52ylw_tzUGJawXdYzsTUpqlrR-XYcBKw>
    <xme:XhEca4GcwlQKkBOIPXaMAoLifuS0SGyVENLRMIeCBHmwEe4SqTUOQ2_wrYpDCq6bB
    Ouokd7PszURxTIn9hQWmz6zY4g9en64GTSMgJL1yvuRGQrTw5O39LUD>
X-ME-Proxy-Cause: dmFkZTGilBSEyWAe36TMnSipz4FWOy9fnecgOyace9847e16pcQrXumpWHdEJMDUMgODbZ
    bbwmQUyRykDJ9iAF3IyhomNSVb71e9tIxFuQjg9UjiTKdu0DpR+/tpYkBaD+4zGHMHYExO
    3i2FMGagt7BKp9OaP4B73EoyU/qMcwukO4qXoFz43xKqTQZG/3Fg0i5TZGe9/UqNc5a234
    TDHZhr30HCulJ4AuuP6rdWzSjE5nr3bNDQWyh2PWOvt8LSzkFHws4uXL7LGX2fHHpIX+EW
    Ano2EeMRRBL6+iJ3hd69qlw/8lpTxaad90YErIL0EQDEi5nwO6wLBIonEG1oSue8V1DAMV
    3BTWhN+B8bRBmOZPhXR/+KyhbVRey/j3atWunGPFbUrFi5Fuse1i6db5go8ydrLT2gAcu1
    /d8sWwfd7w2/7lDH/QaPygR039JJ2F00k5VKcl0yTUDdMJ/OHkAfL1G9WR2/HprWB18sQP
    iw3FSu+71V++YF+Yjwv6XGDBriNvlEyhgogMR5VEiLDSY/vEUIKgtpyj8+tTszTfkf8euK
    mXgmViI2fDwpPO/3kY5ZMqziIHddkDNukIRu02ed54Di4B2pZlKo7QjLz2PhZ3y3hW91lF
    yMKUvR76yUOrfygQWv8rFXJmEvajhQTgS9hlMHVTS0ibuTpkmzJE9AJOTLZA
X-ME-Proxy: <xmx:XhEcazDNNJFfD_i3gKXZLa_w5Qti6BtBykZxn-R2phjDTAPLvXHmSw>
    <xmx:XhEca58zth1LW3EB74j9pwOW6oK2EQJSWeDS7zw8B4TgSX7c9pmxVw>
    <xmx:XhEca_TQj5r1OFnw8ohht9rINtKCkaO-3z7Y2klbNpXJ5Z9nHRSBeQ>
    <xmx:XhEca9UWs7VtVWr9j5nK2QlJjfKgIxnli9VUXrYHlQHTZDEeOrX-Mw>
    <xmx:XhEca5RPxnkOkPFaec3qmK8n697jijwqaSHt1a7mQ3ckKUHPq3M1R66_>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 4A48CF60088; Fri, 11 Dec 2026 10:06:06 -0500 (EST)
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
X-ThreadId: AoTjhGpppsf7
Date: Fri, 11 Dec 2026 10:05:46 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Christoph Hellwig" <hch@lst.de>
Cc: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Jens Axboe" <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
 "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <1796975521.1.54741.0@kernel.org>
In-Reply-To: <20261211064835.GD26950@lst.de>
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-3-mason@kernel.org> <20261211064835.GD26950@lst.de>
Subject: Re: [PATCH 2/3] nvme-tcp: don't splice the header of a PDU with data
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 1:48 AM, Christoph Hellwig wrote:
> On Thu, Dec 10, 2026 at 02:43:05PM -0500, Chris Mason wrote:
>> The header is spliced, so TCP sends it straight from req->pdu. But if
>> sending the data fails, the request gets reused, which overwrites the
>> header before TCP has sent it:

[ ... ]

>> The fix used here is to let TCP copy the header if data follows it.
>
> Wouldn't the proper fix by to uncork the tcp send queue on a failure?
> Not really sure what the right API is for that, unfortunately.

It looks like ->splice_eof() is the API for that?  But it only pushes the
skb.  TCP keeps pointing at req->pdu until it's acked, so the header can
still change while it sits in a qdisc or waits for a retransmit.

-chris
