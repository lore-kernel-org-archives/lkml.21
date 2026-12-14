Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258686;
	b=G2ETAGDdWsC+1TTPy8XKINEkeu2scKV+C8QjsLTzno2JuUSnoz8vMvJVncpEbwd2TzJR
	 a+jg9iJPTmqm52GJuYsBt4vaBY9KmytyZYbyMtUDydPKnLDc2fAk8PvE2NGqbZogpQh8j
	 Fobk4SPXsyDXUB1Cfsr6psuIK/AohsNsQJ8vc4X+Fzm5TEYMfLgI1d9cjhujX+hf3bYh1
	 vex6jKS8vg5N0cqZg7fQDC07Us9wpoQcF3SjMRx2ab3whzbsyfQfDR6RSNBCSMzyRH9sk
	 Sy02Bm+9hCyt1z4mx60JVZvnAKWISPmVYHVvtchZVni9SMJByPmXFWA1xfpRweZ5pxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258686;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=c0B6FNrKR8CBMKf/gw9kmD9tO0R+o7rcJNrm7rUqhgM=;
	b=f/j1MGyFN6nv/yLjilgCPKy09K21SqMYC5UFgNPfJRoACCfb/kXTsitRlS3JxWtU3E+m
	 swk+SSixBEmAEq9Azo+lzSBj3yCBK1LHDkF2l1ppfTY8CcBwB3DQ/E9ecp8yZfezs59DM
	 /GZW6JIJkMd06ru2Z2/1Iz1vzDfIZkzV8ZALRmJ9xu5WKdKqlBmcjbwaZ6f5fTYqzb9+B
	 N2keHAph5YmiSyoRKV2Rp0xDHIWi2z2VwhCL4rfb3S1H10ZwazO447KGow1phRXSUWptx
	 xMOJEMLKReWGjO9DWBYfYnAcmacBXr3ONgQApoEc0C2O17xa78cf02KMSkLRXapDSwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxXYFG2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2941A606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxXYFG2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63D11F01564;
	Mon, 14 Dec 2026 14:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258686;
	bh=c0B6FNrKR8CBMKf/gw9kmD9tO0R+o7rcJNrm7rUqhgM=;
	h=Date:From:To:Cc:Subject;
	b=gxXYFG2SoVjsOXbJ4boFM9ab18zGRRvU1V9d2eW5zJQI3HyEHr9sUWzFXnD/UQd7S
	 BGuzVTrJpsAagBLaphftHO56aapfZrJpe0XhkGhu0HSqTiOdd/npUBlvDVeUc/t9WY
	 CHYreusoZsN/sfgyeU4Nod6wk+LvAwwDY3QYvzhLOEtVnCXPo+95chNzbwiI0vRKT9
	 2VV+ovcGskqMD0kF9hl3JFDBC1ucMqjmykFg6dmcd+muvQoPpkaIhGCbyoaB2ykY1K
	 rp00auOVKUnxCbKpUF/VpIw7dtLRDXsnDqW2JpwQ+BNZFZYG/nQC6xyPYivgzj7gw6
	 tl2jsTSAflh2A==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 6F1BB780043;
	Mon, 14 Dec 2026 09:31:25 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:31:25 -0500
X-ME-Sender: <xms:vf0fa8W4fhsGr1rr0cvBfn2bf-haA5zkgQhNOw6vJPFsSXk2mnMyPQ>
    <xme:vf0fa7Z9IJbkrdprEgMLuMJwtpCgbTrZc6C-VXt8sr_AqKOLGBt6q1ykg5NJbYwHG
    e89eaKr85MWhWRb8eehiEIlKC2CT_v27BFOk9UVijnzd5RKgUqi0yYr>
X-ME-Proxy-Cause: dmFkZTGPgfzJoADkpql6sDer4OQhybkfLvUPM5mZDCtjJL0/6XSdFc7LVzCxGpors0pF6X
    fqFSg9JaZ9gohORWUQG7UjdoX8wVABVcJvIuDa1PHmUI79rN3cDED+eqhlexfaeJCyKaIF
    iS+pX7kpfRybTCU6DmBGhczWGX/LsmnBxwwOgYavyiHrM0k6ozOLqsw4jgiC+fSiHnBL+D
    3BICNtgZcE8WHF+x1A7y52CQfZefPjrMPUti+cq72lFYB8zlR4cYLQuY04gnCfDnaGoiI6
    D0uxenHxzpZz3Ttufv1XNnmr9Sn4bSmUbBDan4980SbZtD/hlk8eonlLYE7AV0CBshmwry
    PsMfoSexxs25YceznSpgzdIKJc5ID+RaaHF829CTdTL3Tys/qUEEdjM6+H4QDjj8P7fg8K
    bbZrjHXg1TwyQCjU3PssHpGeZHQKLg2c1MrLHw/q/1S3DGWtgZlfz7pJM6oDeQC3Wl4TP2
    XZmlzNqSbwRyxYF1/mrLk9Qxp/Ob6Hz6r4kKaRsTr0JrIUoMqjOx5KMg1mOWZPencAS+KY
    F/6i6GhFTBiIOUzia5LSa+BKPOw7nx3Y37DAQ8k1IdCO28bleB6pPeo8h2tFP/qLX4FsfF
    rUp1EiBmSuGCIuXBrcayzWpzDAj97R61Bf/Fy172zTw/nR5EFnwXazqdo67Q
X-ME-Proxy: <xmx:vf0fa4lK6s8oUaAsbmykIZdrwZcgj8O2Y1t-hyedje43xRXLGce9Qw>
    <xmx:vf0fa4SIppsFOtIOr7VXuI0z7kD30U0pCDe24ACMCjGwzEWRB_q8QA>
    <xmx:vf0fa3W0Rf_X8yyoYRQuqwveLl9BKt5chckvYKQsApZAYlcNCpInsA>
    <xmx:vf0fa8LadppYXCOMTNTEd5usHR58yIpYHEYtjgpK6mJNscsZ6DT7Sg>
    <xmx:vf0fa32po-fLMubRwfT-Ljm1eKa45xFgjxf3VWCu_eavgYaePehrXjPj>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 3EC74F6008B; Mon, 14 Dec 2026 09:31:25 -0500 (EST)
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
X-ThreadId: ApGF2MyXXhkF
Date: Mon, 14 Dec 2026 09:31:05 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org
Cc: "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <20261214113736.31744-1-mason@kernel.org>
Subject: [PATCH v2 0/3] nvme-tcp: fix data corruption after a failed send
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi everyone,

This is v2 of the AI generated fixes for data corruption in nvme-tcp.  If
a send fails in the middle of a PDU, we move on to the next request, and
the controller takes it for the rest of that PDU.

Patch 1 is for a regression in v7.4-rc6.  Since commit 7cdb6670b716
("net: skbuff: limit folio refcount when splicing pages into skbs"), an
unprivileged user can make the send fail.  Patch 1 alone is enough to
stop that.  I've also sent a TCP fix for the same regression [1], and we
can drop patch 1 if netdev takes it.

Patches 2 and 3 fix older bugs.  A send can also fail on a live
connection for other reasons, like kTLS running out of memory.

Patch 3 looks a lot like Josef's "nvme-tcp: start error recovery when a
send fails" [2], but it doesn't replace it.  It leaves closed
connections alone, and blktests md/001 passes.

Two existing hangs aren't fixed here:

- nvmet can hang if a connection ends between a write's data and its
  digest [3].  Patch 3 adds a way to get there, because we now drop the
  connection when the digest can't be sent.

- It looks like a reconnect can hang in blk_mq_update_nr_hw_queues() if
  a queue stops working while a rescan removes several namespaces.  A
  truncated PDU can still trigger that.

The bots tested these with reproducers, injected send failures, and the
blktests nvme group over tcp.

Changes since v1:
- Add Reviewed-by tags from Christoph (patches 1 and 2) and Hannes
  (patch 2).
- Patch 2: say in the commit message that the data is still spliced.
- Patch 3: use WRITE_ONCE() for wr_enabled (Sashiko, Christoph), merge
  two if statements, and reword the comment in nvme_tcp_queue_rq().

v1: https://lore.kernel.org/all/20261210192717.31744-1-mason@kernel.org/

[1] https://lore.kernel.org/all/20261211172730.32051-1-mason@kernel.org/
[2] https://lore.kernel.org/all/20261029155252.2332266-9-kbusch@meta.com/
[3] https://lore.kernel.org/all/20260912053921.49151-1-kumar.shivam43666@gmail.com/

Chris Mason (3):
  nvme-tcp: copy data if splicing it fails
  nvme-tcp: don't splice the header of a PDU with data
  nvme-tcp: stop sending after a truncated PDU

 drivers/nvme/host/tcp.c | 47 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 43 insertions(+), 4 deletions(-)


base-commit: 15e8f9651c2027eaee7a0db01a8a219876f47287
