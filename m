Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386337;
	b=lPwHepW3I+fQV993waPgOsxHT52Fg89tbaWbXtKQQINhqnn1Jpog21tfzszTrEJpw6fL
	 nIX74Hr9179896PJkBvK0uc+WEwM9v07+R/Q66fX/PqiVcMJV4WAelBiVCndSdzKDs5RL
	 8RpYUWwnhmKXVJwoAldZDuikxY3TYiOsVClUUZYq4/ve1c6Mi7+P367Lc1IJz7zpXvnEZ
	 KywS7Q39srngUBLk6O8QBNwjgi9AXkz4MFVBb//tHO0Pj5UkaMLZKfVK1TD2pJYSVGiOn
	 Iol4UT+E5465sROpfHb6BX/nzgOZfUatfQymVKS9247shCfBQS3c6aqymjgX6RGNlFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386337;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=EBKKDgMk0kkz+ZXjAaHNq6pl3DfGaGwkhtvpleENuDM=;
	b=KABawCVSE1W6f1pqRvBGWA7RD38vE0tcI14+xdTYqj9260lq+wXgi7TUE83v9nmtWr1G
	 fgDy4CMJtXP227ZRvdYEI7q3FZ0z3R4Fpqq5dOUplB/uXCKAV68wOwlXkRG4gfxnTs9wD
	 fVcOMuaNThUvEV8Z7oGSGv8AxjciQKG5p7br9DMoNjSxpqIFizDo+QIx5Z8L2pw38OhHv
	 I/5r6btEBFbqEk+BT1JkUnBh8cJTPdnaFQF8fnhvdijPpDhNR5codDWp7r33p+7FwCX0u
	 skoSioAwV3CYwHf+fwbcfHw7+wsEhWK8PFmAmKJVSvAoStyXJ980hccmXDJlsJrM/ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FaSYOpDm;
	arc=none smtp.remote-ip=91.218.175.74
Received: from mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B305606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B305606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FaSYOpDm
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sxDk0r+XpxzNjgT+5MloqIlyajytiv8uUug+txvv78I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797386333; v=1; x=1797991133;
 b=FaSYOpDmJd90wTFChgUo/CjvRR9vTVD+Yozz+SBJ4zvZv1T1XTQ2COoQU/U3mjC4xBBB+ZAE
 J2pFpJnwzs2UzHBbgxllAH4LGCU3TvUCa2fK5tFjQpN3pRFUYOMZ/OFCIwRCv9OBGkEDz2SPkRM
 z935xe4ICrN3ecAuYimgxSao=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a8340754c619a31f;
	Wed, 16 Dec 2026 01:58:53 +0000
X-Mizu-Trace-ID: a8340754c619a31f
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH v3 0/2] scsi: avoid an RCU barrier on every SCSI host
 release
Date: Tue, 15 Dec 2026 20:58:46 -0500
Message-Id: <20261215-feat-scsi-host-release-barrier-v3-0-f25d7211b71e@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFbwIWsC/43Nyw6CMBCF4VchXTumF0DqyvcwLgodZBICpoMNh
 vDuFlbsdPmfxXcWwRgIWVyzRQSMxDQOKcwpE03nhicC+dRCS10qrXJo0U3ADRN0I08QsEfHCLU
 LyQngVVlai6r2RoqEvAK2NO8H90fqjngaw2f/i2pb/6ajAgm5sc4UjamsbW89De/57DGKjY76y
 BU/Ob1xqCpEmV+kc0duXdcvnA26JBsBAAA=
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Releasing a SCSI host waits for an RCU barrier, even though only hosts
that ran error handling have a callback to wait for. This makes every
host removal slower, for example an iSCSI logout or a virtio-scsi
unplug.

Patch 1 makes scsi_debug free its error injection entries with
kfree_rcu(), so that its module exit no longer relies on the host
release barrier. Patch 2 calls rcu_barrier() only for hosts that queued
an error handling callback.

Removing one scsi_debug host gets 31% faster and removing sixteen
hosts in one write 33% faster.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V2 -> V3:
- Add a Fixes tag to patch 1 (Bart Van Assche)
- Annotate eh_rcu_queued with __guarded_by() and refer to
  call_rcu_hurry() in the comment above rcu_barrier() (Bart Van Assche)

V1 -> V2:
- Free the scsi_debug error injection entries with kfree_rcu() instead
  of adding rcu_barrier() to scsi_debug_exit() (Sashiko review)

v2: https://lore.kernel.org/r/20261215-feat-scsi-host-release-barrier-v2-0-4e18ee0470aa@linux.dev
v1: https://lore.kernel.org/r/20261214-feat-scsi-host-release-barrier-v1-0-439a35c3899f@linux.dev

---
Qiliang Yuan (2):
      scsi: scsi_debug: free error injection entries with kfree_rcu()
      scsi: core: skip rcu_barrier() for hosts that never ran error handling

 drivers/scsi/hosts.c      |  5 +++--
 drivers/scsi/scsi_debug.c | 14 +++-----------
 drivers/scsi/scsi_error.c |  1 +
 include/scsi/scsi_host.h  |  3 +++
 4 files changed, 10 insertions(+), 13 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-scsi-host-release-barrier-d16699e1bd30

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

