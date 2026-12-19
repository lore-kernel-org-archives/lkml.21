Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691868;
	b=v0hVyzOBCxSwN+K9x/Ntj7z5RkfrGVjo26lhfgjPbNUX92tlQbwqNCc7jtO4rqihY8dC
	 C9emuJmw/naVL5ATwVZizsVbT7/nztjpkXnEY3SejSYumTDuMaBQzxsDplU+1W3qD1UVo
	 97XsdVoJZSPg6EpUK45TH1soF1XwYoRVa9WoFsK8jAT3rpnsqEFelV+Yx2DGYo2KJa+xN
	 JqeWFncrlBY9CHlYQBmBmPySZTNWLaLtf0li8tm9d30NFVL6rS4dxzW4hw09Q4Ib0Df3E
	 cr6DwWFROudk37x723LNRfvtwG2wXWx4a3+FS0CXvLq4yZ3wwFRxy5aiyTcrk7MLTow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691868;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=O1gb1seJfQZJ30w0ZKZ8IyzYru+z3i8kMwbbgSBxJzg=;
	b=OjOgn1WclGpjoe5HDAyyAK0Y8bSG6rPWTILGFml8ZCXChhc8n7AxLskzHjPt72avQlFf
	 Uxemmf6lPGGfHbAy7pD+h1A5U43YvwDvEAUqShidrUk14WRGKfKlVpn3yq+Frw/N+HSJm
	 etWj9B//jC8h88w2SMBWBZASJsyKy5JQfUAyz8JCDXAU82AnpthgraZYq/Qhuo/lAKq0r
	 KPEum5gBqXLhN0Hk1y2LQkNZSJ25wuR8Kr7jB6jwUqm3Ab7G+/vMRRbRw+QnW55DlB5bQ
	 rO8RDjh1eL7XJfAEaTT1kwgdApaZvIT/NnklZLxNGmtsYFCK7QE81UwAQvdwLk06zyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jZ195l4c;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jZ195l4c;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6346606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6346606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jZ195l4c;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jZ195l4c
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id DDF521FAAC;
	Sat, 19 Dec 2026 14:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797691865; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=O1gb1seJfQZJ30w0ZKZ8IyzYru+z3i8kMwbbgSBxJzg=;
	b=jZ195l4cr/Fkm7xpmBSqahKVOmvwR9tvZRK5tDlQlDtNY21QxSbr5l9wr+5cCsE8zb+YED
	0R/VED2dQXF/TJWhZrPJ65eDYhXm44GAfbp9Pg4xvgYSDuMR0s0AUW+Pin5hlrBnb8rHRy
	zipNcu8gLc9NzqB/eCYaDxsUnDZpTj4=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797691865; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=O1gb1seJfQZJ30w0ZKZ8IyzYru+z3i8kMwbbgSBxJzg=;
	b=jZ195l4cr/Fkm7xpmBSqahKVOmvwR9tvZRK5tDlQlDtNY21QxSbr5l9wr+5cCsE8zb+YED
	0R/VED2dQXF/TJWhZrPJ65eDYhXm44GAfbp9Pg4xvgYSDuMR0s0AUW+Pin5hlrBnb8rHRy
	zipNcu8gLc9NzqB/eCYaDxsUnDZpTj4=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A0C601363A;
	Sat, 19 Dec 2026 14:51:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id cXU+ItmZJmtRSwAAD6G6ig
	(envelope-from <jgross@suse.com>); Sat, 19 Dec 2026 14:51:05 +0000
From: Juergen Gross <jgross@suse.com>
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	sstabellini@kernel.org
Subject: [GIT PULL] xen: branch for v7.5-rc1
Date: Sat, 19 Dec 2026 15:51:05 +0100
Message-ID: <20261219145105.3438058-1-jgross@suse.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Flag: NO
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

Linus,

Please git pull the following tag:

 git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip.git for-linus-7.5a-rc1-tag

xen: branch for v7.5-rc1

It contains mostly some small fixes, a few cleanups, and a small series
by me improving statistic data handling in the xen-blkback driver.


Thanks.

Juergen

 arch/arm/xen/grant-table.c          |  4 ++++
 arch/x86/xen/grant-table.c          |  9 ++++++++
 drivers/block/xen-blkback/blkback.c | 41 ++++++++-----------------------------
 drivers/block/xen-blkback/common.h  | 23 +++++++++++++--------
 drivers/block/xen-blkback/xenbus.c  | 22 +++++++++++++++-----
 drivers/pci/xen-pcifront.c          |  8 ++++----
 drivers/xen/events/events_base.c    | 16 +++++++++++----
 drivers/xen/grant-dma-ops.c         | 12 +++++++++++
 drivers/xen/grant-table.c           |  5 ++++-
 drivers/xen/privcmd.c               |  5 ++++-
 drivers/xen/pvcalls-front.c         | 10 ++++++---
 drivers/xen/swiotlb-xen.c           | 11 ++++++++++
 drivers/xen/xen-pciback/pci_stub.c  |  2 ++
 drivers/xen/xen-scsiback.c          |  3 +++
 drivers/xen/xenbus/xenbus.h         |  2 +-
 include/xen/grant_table.h           |  1 +
 16 files changed, 114 insertions(+), 60 deletions(-)

Changyul Lee (1):
      xen/virtio: Fix use-after-free of grant DMA data after rebind

Haoxiang Li (2):
      xen/blkback: Fix memory leak in xen_blkif_init()
      xen/grant-table: fix resource leak in gnttab_init()

Juergen Gross (3):
      xen-blkback: Remove statistics logging on console
      xen-blkback: move statistics data into sub-structure
      xen-blkback: make statistics data persistent across disconnect/connect

Julian Vetter (1):
      xen/events: Mark rebound IPI ports pending on resume

Lin Liu (1):
      xen/swiotlb: Bounce mappings that cross the segment boundary

Lunfan Zhang (1):
      xen/xenbus: make XEN_BUS_ID_SIZE large enough for 5-digit domids

Mike Rapoport (Microsoft) (1):
      xen/events: replace page allocator calls with k[mz]alloc()

Praneeth Balasubramanian (1):
      xen-pciback: Hold the device lock when initializing seized devices late

Sasha Levin (1):
      xen/pcifront: make sh_info_lock a raw spinlock

Suyuan Wang (1):
      xen/pvcalls: return -EINTR from recvmsg when the wait is interrupted

Yehyeong Lee (1):
      xen/scsiback: disable the IRQ before draining in-flight requests

Yuho Choi (1):
      xen/privcmd: unregister xenstore notifier on init failure

Ziheng Wei (1):
      xen/pvcalls: use free_page() for sring in pvcalls_front_remove()
