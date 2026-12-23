Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060529;
	b=EIbBmRH7SoDHQn/dGVw55XZ0YGOpKRgOeOknMiLbLT88rd2O3yUG7AiyYB5zIWF6wN47
	 XzrRTXWGE58MixymP4EC+Xn0P+ohuustTUDnputGRFeMwtmrcpPjhW2dRjXv9vNJhVNNS
	 MjauDhTFKRPn5cvVCprYHFtc0zuqrcJQY+no4w08Ou6KmVGQeu/yzU+WegO8mFkSrATg0
	 duqbG0ldRPn9zfX+1fCbS/o7wpVKb17hrdx1kAMrgki/k4XTQwGX7qtYjgu744ZsPMtRz
	 xr44bLUAIsZLerswLmHfk5jHXyx+3RQ3GooCzZeXc2srgGk0jRpS71taa9rxGmcZYXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060529;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=K7qbBrbGzVr89VNPYByeV888OREvmoF7cqe9UAaf1gk=;
	b=3bgKGf/TP5dmhx7dZFm1x6waGDxpEBflGoZtjPCBflUzIwWEvYDoMOj6UXFBl7bJGGqu
	 ySOiZ2EUeiyO2nOl+PCQ3mSI3Zu8MoCoZrL3IzDzxE8Byw2dkqP9fYJo1zJglgLrBS88P
	 C0oeG2r+XOsr79nqATThbCx50CWzscOLLJGjBg/G7eJWK7SADbMQfGNdpr7bAjvqOVE7m
	 Qy4ODYu+2t3/g5jRq8Q3W96Qn8GHaf0BaOQeE9sPYPg7HhTsabFHzQv0DGCfD4M4tToyg
	 8bCKEH2p6Ipn6Hq5yAgU3cRtlwrSY3a1etEDRJKWkbeaLd0Y/x5/0mY1vVABubuvyxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=AZm13ZgY;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19F1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F19F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=AZm13ZgY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798060525; x=1798319725;
	bh=K7qbBrbGzVr89VNPYByeV888OREvmoF7cqe9UAaf1gk=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=AZm13ZgYXMoSXjOke6qmFhWq23MX0yqjW1gyo3lbwyzuuK9TH3L1meLTXJITcMdXU
	 O/8O1M7Z9clO+NUGrOfYtvWGi2gRcJ0zU47pd41SmAdmI94YOZCdYa2Qvli4aIEqcv
	 yz0K2OY2IZ6WUK6DdP4gKwcs7Vy6BgpMd4p/KUi95PufTKjNNhEk9ESd/yGn90iBv7
	 cwGv6PvHJ5afEFZtMT0zp+3pVksCXhB89ZfSKPBeExbGwlLKyrG3WVpAtZi83fIvUe
	 q9aqkNYZuc8O040W3jVfeC0wom99UOGozq+VKFuGyqSf1cVBzJUyzhW+hOeoSXlRuh
	 mHlnpOxxVKdtw==
X-Pm-Submission-Id: 4jvlBz4Fntz1DDKk
From: Miroslav Cimerman <mc@raidlab.org>
To: Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Bart Van Assche <bvanassche@acm.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] block: fix zone write plug error handling
Date: Wed, 23 Dec 2026 21:15:14 +0000
Message-ID: <20261223211516.2422186-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Patch 1 rejects a write that starts past the zone capacity before a zone
write plug is allocated for it. Without it, patch 2 would leave the zone
unusable until a zone reset after such a write.

Patch 2 is the patch from v4. After a failed write, it aborts the
plugged bios before they are sent to the device.

It has one side effect for SG_IO writes to a zone. Because the plug does
not see the write, its wp offset becomes wrong. Without this series, a
rejected write followed by a report zones corrected the offset. But now
the BLK_ZONE_WPLUG_NEED_WP_UPDATE flag is set only if the device itself
rejects a write. Otherwise the zone has to be reset. I think this is
fine, because a well behaving user should be responsible for their
actions when doing passthrough commands, right?

Changes in v5:
- 1/2: new (Damien).
- 2/2: do not abort or set BLK_ZONE_WPLUG_NEED_WP_UPDATE if the plug
  rejects a bio (Damien).
- 2/2: handle a failed postflush like a failed write again, because the
  device may rewind the write pointer (Damien).
- 2/2: new commit message.

Changes in v4:
- Split the error handling out of blk_zone_write_plug_bio_endio() into
  the new blk_zone_write_plug_bio_failed(), based on Christoph's idea.
- Handle a bio that the plug refuses in blk_zone_wplug_handle_write().
  v3 handled it only when the bio ended.
- On a blk-mq device, do not abort for a partial completion of an
  emulated zone append without an error, or for a failed postflush.
- New subject.
- Dropped Reviewed-by from Bart.

Changes in v3:
- New subject (Bart).

Changes in v2:
- Call blk_zone_write_plug_bio_endio() when the request completes the
  bio, instead of a new function in blk_update_request().

v4: https://lore.kernel.org/linux-block/20261222005327.375214-1-mc@raidlab.org/
v3: https://lore.kernel.org/linux-block/20261221023009.393071-1-mc@raidlab.org/
v2: https://lore.kernel.org/linux-block/20261221001533.375825-1-mc@raidlab.org/
v1: https://lore.kernel.org/linux-block/20261220213724.168533-1-mc@raidlab.org/

I used an llm to help me with this.

Miroslav Cimerman (2):
  block: reject writes past the zone capacity before plugging the zone
  block: handle zone write plug errors when the bio fails

 block/blk-mq.c    |  5 ++++-
 block/blk-zoned.c | 55 ++++++++++++++++++++++++++++++++++++++++++-----
 block/blk.h       |  4 ++++
 3 files changed, 58 insertions(+), 6 deletions(-)


base-commit: b4157e095cd34c055d821541deaec9dab2d71209
-- 
2.53.0

