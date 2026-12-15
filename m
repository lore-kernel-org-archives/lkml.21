Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316830;
	b=QSboaquESzMrcjzPk4SSfB88zF0aaYPHyPKJfc2wN5FPNeCWCRGO439IGs3jBOQBBJmM
	 CYw1nvNMRcxGVl1y0F1lDKvOYg7+OlPAxzMvhLPFXslS53+BtLO6MxGUGw8TR4iXLcdy9
	 SqIl9XwD1MLZ6JZtSt0v3+qVzP43X22SCFhAS45pzTAzt4YOYRgJLaCubZFfiaymvdsqH
	 iMXfx79F3zC6EgmoUnYF0pAsumG+RbWAiUyhH1iJ5d1fmTo3q1Fa0oR29NfIA9+dYUd2g
	 V5xwrCHVtm0Fbk9uQkHtqF6DU4Rdo/BlBnmVmtMuR7011IWCX9J9kvrVeK3PKerFqoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316830;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Sv3kAoV81F55wv/Zbz240d3SrfSgsm47YrTR+lymOKo=;
	b=w8iqHENbUyVHkSCTTHt+tdvixN73spey/0pFTFXl3bg2F2fGiM1NBce01u1cnmUxjTix
	 kaNTCgvKcTqOq+t1G1OtsrOkZvFZhhZ8hnNTVHlK/AUFE1JisaD9j2NcXS8sHCos1osbU
	 WQB+u2BhyaKNbIUNBrKejdN2m9k9V4G+SKHq3Vg8jY/7fOJxUTKq5UDX1Q+uQSjPsUFSy
	 yZvdzEtyDTi8vJ5K4G6WEalkouDcibHYaX40Mp68PbhMJs2Rouf7XJG0P1DcYyxIAtF1T
	 IkoJvEouC+/4CYTBoxW/Um7OPNDNBpgLCdMNxnuI3M41fNf3HFBLpC5NvKCKBwtbRGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lOKxOvC9;
	arc=none smtp.remote-ip=91.218.175.55
Received: from mta0.migadu.com (out-55.mta0.migadu.com [91.218.175.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC8E606A696
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC8E606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lOKxOvC9
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dIqgi5s4XQ6WVHJfIx3VI8GeSP5FA0PpSWCkJmucp+I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797316827; v=1; x=1797921627;
 b=lOKxOvC9+FW1SQeMkOGU5h1rujp2PotUoZ6Dw3BsrguYMvihpdZR6TD+WcVFbt6kgHI5A/VX
 qZagZtOmaGhEzdvRNJACH61XBzXGFgoKKxD4a9KC3Uw6D1BMSMZ+z6rRaTCxY7/44jY4JQ1OSeg
 5kxTZRrtJ9Hkp3dIXZbUJcSo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fbd669035e2b166f;
	Tue, 15 Dec 2026 06:40:26 +0000
X-Mizu-Trace-ID: fbd669035e2b166f
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 15 Dec 2026 01:40:04 -0500
Subject: [PATCH v2 2/2] scsi: core: skip rcu_barrier() for hosts that never
 ran error handling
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
Message-Id: <20261215-feat-scsi-host-release-barrier-v2-2-4e18ee0470aa@linux.dev>
References: <20261215-feat-scsi-host-release-barrier-v2-0-4e18ee0470aa@linux.dev>
In-Reply-To: <20261215-feat-scsi-host-release-barrier-v2-0-4e18ee0470aa@linux.dev>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

scsi_eh_scmd_add() bumps host_failed from an RCU callback, and
scsi_host_dev_release() calls rcu_barrier() so that no such callback
still runs when the host is freed.

The barrier runs for every host, although only hosts that had a
command go through error handling have queued a callback. It costs
an RCU grace period in the context that drops the last reference,
such as an iSCSI logout, a virtio-scsi or USB storage unplug, or
scsi_debug add_host writes.

Record in scsi_eh_scmd_add() that a callback was queued and call
rcu_barrier() only for such hosts.

Removing scsi_debug hosts by writing a negative count to add_host (40
single-host and 5 sixteen-host removals per round) on a 32 vCPU VM,
three rounds alternating both kernels, wall time per write (median of
the round means, min-max in parentheses):

  hosts per write  before (ms)          after (ms)           change
                1   48.4 (46.6-51.7)    33.2 (33.1-33.9)      -31%
               16  581.7 (467.8-595.1)  389.6 (386.7-423.2)   -33%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/scsi/hosts.c      | 3 ++-
 drivers/scsi/scsi_error.c | 1 +
 include/scsi/scsi_host.h  | 3 +++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/hosts.c b/drivers/scsi/hosts.c
index e8361ba655644..9a8ecdf446079 100644
--- a/drivers/scsi/hosts.c
+++ b/drivers/scsi/hosts.c
@@ -356,7 +356,8 @@ static void scsi_host_dev_release(struct device *dev)
 	struct device *parent = dev->parent;
 
 	/* Wait for functions invoked through call_rcu(&scmd->rcu, ...) */
-	rcu_barrier();
+	if (shost->eh_rcu_queued)
+		rcu_barrier();
 
 	cancel_work_sync(&shost->eh_work);
 	if (shost->tmf_work_q)
diff --git a/drivers/scsi/scsi_error.c b/drivers/scsi/scsi_error.c
index 5fc78210f0fa8..02c11d4e16aaf 100644
--- a/drivers/scsi/scsi_error.c
+++ b/drivers/scsi/scsi_error.c
@@ -342,6 +342,7 @@ void scsi_eh_scmd_add(struct scsi_cmnd *scmd)
 
 	scsi_eh_reset(scmd);
 	list_add_tail(&scmd->eh_entry, &shost->eh_cmd_q);
+	shost->eh_rcu_queued = true;
 	spin_unlock_irqrestore(&shost->host_lock, flags);
 	/*
 	 * Ensure that all tasks observe the host state change before the
diff --git a/include/scsi/scsi_host.h b/include/scsi/scsi_host.h
index daaf1247673ff..648874f90c6ba 100644
--- a/include/scsi/scsi_host.h
+++ b/include/scsi/scsi_host.h
@@ -667,6 +667,9 @@ struct Scsi_Host {
 	/* Don't resume host in EH */
 	bool eh_noresume;
 
+	/* scsi_eh_scmd_add() queued an RCU callback, protected by host_lock */
+	bool eh_rcu_queued;
+
 	unsigned active_mode:2;
 
 	/*

-- 
2.43.0

