Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786424;
	b=sm2FwqTlBeFIytm4TYmy6AW4vLaQoxk9qQucIRCS1QlpaDSzv1U4sq/RoJNXaCaXVDSu
	 +NdNoLLFl9PKzlgV+kC3C5bXYnwd6sgjPW3Z2vD059TVugngH3orfDHfsnhX5OuGOpQBs
	 2uVnhHNgvyC8V8VsH2EtiT5NReroELatQ26XNum1tP9bouTKdq8dg9QJwINL9vutD2cRF
	 xfN1o4lvqEtp7rg3zOxvSYnnSuEZSZYlynBGPpMhyqO/Zc38PQ0dMvR2rNpV8Vdbp2fLO
	 txDDizRaILMxUSjHTn5Pap7dE/jo7jH86k9Kg9yCuqsslmgoQjZrlMGFTILKm1o3pIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786424;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=Zp6FQ1d5tS1kls6+yGj2pTOxQqxlOOtCbxDgSx/ZVL0=;
	b=YdBwJiuChBrRyioeXgkONAAg/8D7NvTTUJMmm9J/5/dWVXTyjH/wDkROEVJ1clEpLgtv
	 41mxnx8C8/66oVeESyb5hxRHq6M0fSsRSVazHu3EYwRTWpNoLWTGKYGzVezqjNO8rg61Q
	 Az+ncCaVEkq6zt2vdBvr7wOFGi89uZhQIBRfGSIjBBvGuRCTrvTEQZ/HBMlDEk9m+4TiB
	 XQ8Lp7vWrBr8CTf+VKps1yeK6BtM+/qJwW10Htnc7dwcUqgv344XVD8gPUgQWjXTQrGDn
	 WAAuQPC8aHy+nSmtM5bIUzwq2WtUA9dWOautv3vH3JoENgmh5tNXTtdZBUrsva6BnQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZjYUgkQb;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZjYUgkQb;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0041A606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 06:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0041A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZjYUgkQb;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZjYUgkQb
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id AACA621C4B;
	Fri,  1 Jan 2027 06:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798786421; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Zp6FQ1d5tS1kls6+yGj2pTOxQqxlOOtCbxDgSx/ZVL0=;
	b=ZjYUgkQbgTKOenQkzlnY6RcQCvA66fm70K6OmfHbj/eLFSChyS2AdJxhPJPk8LTHkreOMu
	t8H40KSZpcO6QXVAYWRymM1wjImqJKU588B1Fu8qoCEHrevHLVMz9crA5rM+9cYe+bG/wF
	z2mCbGmm/YRwgYxUBGsPG01USGv5Bl8=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=ZjYUgkQb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798786421; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Zp6FQ1d5tS1kls6+yGj2pTOxQqxlOOtCbxDgSx/ZVL0=;
	b=ZjYUgkQbgTKOenQkzlnY6RcQCvA66fm70K6OmfHbj/eLFSChyS2AdJxhPJPk8LTHkreOMu
	t8H40KSZpcO6QXVAYWRymM1wjImqJKU588B1Fu8qoCEHrevHLVMz9crA5rM+9cYe+bG/wF
	z2mCbGmm/YRwgYxUBGsPG01USGv5Bl8=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 46BE513419;
	Fri,  1 Jan 2027 06:53:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id QxZtCnVNN2uOTgAAD6G6ig
	(envelope-from <jgross@suse.com>); Fri, 01 Jan 2027 06:53:41 +0000
From: Juergen Gross <jgross@suse.com>
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	sstabellini@kernel.org
Subject: [GIT PULL] xen: branch for v7.5-rc1 2nd batch
Date: Fri,  1 Jan 2027 07:53:40 +0100
Message-ID: <20270101065340.361769-1-jgross@suse.com>
X-Mailer: git-send-email 2.98.0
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: AACA621C4B
X-Spam-Flag: NO

Linus,

Please git pull the following tag:

 git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip.git for-linus-7.5a-rc1a-tag

xen: branch for v7.5-rc1 2nd batch

It contains another batch of mostly minor fixes for Xen related drivers.


Thanks.

Juergen

 drivers/pci/xen-pcifront.c          |  4 ++--
 drivers/tty/hvc/hvc_xen.c           |  2 +-
 drivers/xen/gntdev-dmabuf.c         | 34 +++++++++++++++++++++++++++++++---
 drivers/xen/gntdev.c                | 12 +++++++++---
 drivers/xen/pvcalls-front.c         | 12 ++++++++----
 drivers/xen/xen-front-pgdir-shbuf.c |  9 +++++++--
 net/9p/trans_xen.c                  | 18 ++++++++++++------
 7 files changed, 70 insertions(+), 21 deletions(-)

Andrey Misiurov (1):
      xen/gntdev: don't unlink another thread's map on -EFAULT

Edwin Thankachan (1):
      xen/gntdev: split dma-buf segments at bus frame breaks

Mohammed Alquraini (2):
      9p/xen: don't read the ring order back from the shared page
      9p/xen: don't read the grant references back from the shared page

Yuho Choi (4):
      xen/front-pgdir-shbuf: allocate the page directory with alloc_pages_exact()
      xen/pcifront: Cancel the AER work after unbinding the event channel
      hvc/xen: End foreign access to the ring page on disconnect
      xen/pvcalls: don't trust data grant refs and ring order from the backend
