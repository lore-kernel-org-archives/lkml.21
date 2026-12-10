Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931799;
	b=lcFSp5CtV2aGyml42LdaT1A1mFeQyhx0ZVaY4JBGHZ8TXbgAcTLWzOG6I14QkwuSK9QD
	 1RF47WltklWB4CAqAbVYV/vfVQ3ZCjDb7GaFkVd5uEpWQETRrhScqzEaamgPGIdpZXRjk
	 +NwAdg6PoNK99yCk0rvj8683CophnRaAF+5MmJVmMPu/D4lIdJjSfJ2415zB8OKeI0Gz9
	 xI72fLoagvR0hipXj3E0uVgtX8ZX+fFSrCbO7HdaV+rFXOIN8kCCKqlatuOlvumKjtW9Y
	 uepSGLwk4CiTBJFnx5vxPdAAJD3r/CFOAG/5eEpzwyeoI5vidBfLNYpyrr+Ahu+BKPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931799;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=gUfxnxgBqBmFtRQa5P7RgVBWdyYwqXGY89LQoegpunQ=;
	b=dBEA3R3U4KoqPNyoEeFN/HwJ+ll+7PZdLlUynEj7dOArWM+vfZrACkMtTpF+k9KBY12l
	 9AuM0oZnTcaLSUtRO9PiEkmPGZV6GgBKz0o3vfQkcU9Ov0KEdcBmCdN7rcKOHAcynchkk
	 dj+BzEXprHa68JXR7j40WTpaTtDQjEXHiw/W8yas0IvAbd9UKiAR1HyfjeoApPX331Dqu
	 wnMOJtQSCl7bGHLy2wg929EYFzj6akClU73jhnHLXN6V9omZbyrtH4dHhQA6MYoNuM7jg
	 TpGk4AmE0NaVdrIU2XfN3tmSTLrOc/MZXEgzHHI/McdqtTOjTzaCgtlk0qCVHRudjaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZ021SX1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E87606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZ021SX1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6F1F1F0092B;
	Thu, 10 Dec 2026 19:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931798;
	bh=gUfxnxgBqBmFtRQa5P7RgVBWdyYwqXGY89LQoegpunQ=;
	h=Date:From:To:Cc:Subject;
	b=GZ021SX1IbKAtDK27dt1KDSou23Sjbp3pJO4QomtscygEknHC97Cy8wLgJTb8rVah
	 z+l+GOKx9Q4M8Z5exiqZubFVphNd22NRC2E8bHCt+sOXA6lLfzUG2EM8esT8OScvb9
	 jRqpcJ+RgMAjKkTs+jzdP7YvHSi0WVU9OaAaqgPM0XNex5hjk/6A4EYzMpf8e2Toub
	 oVwqvhXdRlq77AEZf17BcitQ5aAf+8TrUsTNROZRuyO4NAmZLNAtZ8w5ersU29X2di
	 CfRRZt9hq3tvGqH9ajnQi9i0GZrGPTJjDX+yczaDqfl+1VFCQGSbcg6BN7cI150gjk
	 Ot5WBVtczhmuA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 3B84F780043;
	Thu, 10 Dec 2026 14:43:18 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:43:18 -0500
X-ME-Sender: <xms:1QAbazFfTaUcOT2Z9McClWBhL1HU78q6I79sFClNQPmdUXV70EiSWA>
    <xme:1QAba7JhMgAXWt5JMByYrx2Nq0N-X8SncvFyge0Wtzg32zOmBnG32R_zbgnYV4Cwa
    mfpWfUg-br8Q5nF_EiyRTCVbzFL491WSDr-PmuwJQy4tBiZ70wC0lWa>
X-ME-Proxy-Cause: dmFkZTEerqEgxPEurMsfEchMg6/4b23vc0d/lgoDRMpoGp+Ej7inX5CXuqca5/elpa3/vz
    3qLsU9QLAnVCrNCJpKOiT3jrK3HGJlNGZSmIOcz5Xd1xYCz8acAA5TYXVEypOyA/7RoQSO
    v82YJLekQUlyeRaXpOS6Ruwm58cLJpYY5y/OeimG1Nomda7yTLKvKaFNAfKWHNqOlBV72Z
    BaJHcHypxtrnganOUTvw2SupnjgojwQ+PTmf80jwkjyRJ0arQMimTEsR8jLGuuP10403eI
    m0J5iHcY3T3d44HHdGSanqsnoDRtikAL9VOlRgUwtdEg6gpCCA23tFWW8gtWdDJv5HVLi3
    QIfTnDD0hQFKisV3r8WGnMKB90+yFpN1OrC7gCSuMokUM9ZwXv0Uk/SnX5ppbHHkOgjyQE
    TTlBNJ+Y9lXQMjaFnnECpHy+6YhsYg6IYYNvZB9p8nI9BHl0i09MsdJzgBukkGGXNFRCo5
    FJvEx7C4ek+zOiaeRtpyxAB/rKh2I5diLH/dMkkufh3h9HXFgzphcDUFfboCWRgkTHZ3Li
    SCO2edvNkYJZalwJGQ5+Av1u785m3NujKRhaA27zNj/t+1n2W/TwnQ7xP2QhZXiq8vwNXS
    GR3578FyQelYfeEbTU+6duiWr268COJC40aooDC5iP1Xnmn2/JaDkwaYM2Hg
X-ME-Proxy: <xmx:1gAbazUuOOPhgwu-BMGt7L01L068rtoNr2QrZXNlyuZjH-mOkhEHzA>
    <xmx:1gAba8AA7dhzMnU8MT127D-5EYE10r2UDBmbVblqX_KZtdmq23fjrg>
    <xmx:1gAbawHOnEWMvgMtiLuiYfPK4zkP2TN6OePX2xiIEkI1aH-UqLoeWA>
    <xmx:1gAba16DkMOvNVja9NxFQK03Y1hiqBg3F3OvH93oE5R17WzFYV3Xug>
    <xmx:1gAba-mb3CweQCb675qiEjTtsOpPpNM3h-4KjTlc3evBpI-OdHLWPis5>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id CE032F60088; Thu, 10 Dec 2026 14:43:17 -0500 (EST)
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
X-ThreadId: AjZGq0g2lqTs
Date: Thu, 10 Dec 2026 14:42:57 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org
Cc: "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <20261210192717.31744-1-mason@kernel.org>
Subject: [PATCH 0/3] nvme-tcp: fix data corruption after a failed send
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi everyone,

These are AI generated fixes for data corruption in nvme-tcp.  If a send
fails in the middle of a PDU, we move on to the next request, and the
controller takes it for the rest of that PDU.

Patch 1 is for a regression in v7.4-rc6.  Since commit 7cdb6670b716
("net: skbuff: limit folio refcount when splicing pages into skbs"), an
unprivileged user can make the send fail.  Patch 1 alone is enough to
stop that.  It looks like iscsi_tcp and drbd get the same -EFAULT, but
they drop the connection, so I left them alone.

Patches 2 and 3 fix older bugs.  A send can also fail on a live
connection for other reasons, like kTLS running out of memory.

Patch 3 looks a lot like Josef's "nvme-tcp: start error recovery when a
send fails" [1], but it doesn't replace it.  It leaves closed
connections alone, and blktests md/001 passes.

Two existing hangs aren't fixed here:

- nvmet can hang if a connection ends between a write's data and its
  digest [2].  Patch 3 adds a way to get there, because we now drop the
  connection when the digest can't be sent.

- It looks like a reconnect can hang in blk_mq_update_nr_hw_queues() if
  a queue stops working while a rescan removes several namespaces.  A
  truncated PDU can still trigger that.

The bots tested these with reproducers, injected send failures, and the
blktests nvme group over tcp.

[1] https://lore.kernel.org/all/20261029155252.2332266-9-kbusch@meta.com/
[2] https://lore.kernel.org/all/20260912053921.49151-1-kumar.shivam43666@gmail.com/

Chris Mason (3):
  nvme-tcp: copy data if splicing it fails
  nvme-tcp: don't splice the header of a PDU with data
  nvme-tcp: stop sending after a truncated PDU

 drivers/nvme/host/tcp.c | 47 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 43 insertions(+), 4 deletions(-)


base-commit: 15e8f9651c2027eaee7a0db01a8a219876f47287
