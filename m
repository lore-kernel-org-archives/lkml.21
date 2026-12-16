Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386350;
	b=w3yK35eaXKMBrl/mOHG8HKd6PbjAqP/aEuU8JQbxHZ1OKBNnPkUa4XRhZSl8OJIic27N
	 ZUCr0rtb68pnrGPGRgW4tG6dFJETqxiCwM98jSNU+CBfU0o6JyuEk6PwtrUbDAQ4L1eWn
	 oAmbDaVFf028V5MtvtyTLz+gzuz2rXiuoAy5XD4FH0LhqiaCYfBY9AVDN1MI0mxUQZ9mn
	 q1+QYhGrayrN/6mhUSqOKuBXxhq8lHzS5QSS/S9b9AYUqro2Jt/05ViO47cW4jQrcVFf8
	 KyaSEBu4621MD0ZuZdIL//X5nur3e3jxl99Vs3M+CcTbnEa7dvRtONNR85Ywen/xfVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386350;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=TmbXfo2MY8NDSp0kYsOhH25/POaoPhkEMbV+AUg63oI=;
	b=aRWttRGWYDwT3+ghI1Ji0exX7oz2Rh6vMLYNXhG48BWHQOMku//et2EsZ5A7hwEGf3SE
	 8sMx9sRZOybsWN1l7LKefrZon/ZrO+Mv0/2grfoKZcKURS/L9iSTQAKmGVWa3KeQ8sYdP
	 D8CG/WlictrxcdxkMidx60YHdJZPHV32EblkaWeOpxIYUo4V53wSwUHmTL2f81lza81oj
	 JifZVfjvP7KMH5a/YtV9gGHMwMJpsw3nJVP4gEGYhaNhdQ7OIOwv9hNvnhrJZaQZV6zD/
	 EEa7hioYbNXWDyi9TzlGSfqjT30bQVaefxpFFJ5TzuSs9ht3PHQeSc2yDAQnOEvp+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=h7wmtol5;
	arc=none smtp.remote-ip=95.215.58.219
Received: from mta1.migadu.com (out-219.mta1.migadu.com [95.215.58.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40C6606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=h7wmtol5
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=r3TYCYPPhYipDXeTe+cgHEs152PxSkxG6QWcYUeXEVI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797386346; v=1; x=1797991146;
 b=h7wmtol59xV8Z+45Kx9tG85dTuz0x/wBEp1pmgX5wZst5RHLpIhrH4ihmH/2YVT2OaZjVUbj
 l/ahZMsl7DmNy7m89z5AcDa5up8A5YHE2I5CeWWuH3OEIbgDAUaF4O5gt3hHQbvu8IguaA+6La2
 HigUCyEaZCbrkTFEA8jWhtKw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0f2264cd2c8e79cc;
	Wed, 16 Dec 2026 01:59:06 +0000
X-Mizu-Trace-ID: 0f2264cd2c8e79cc
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 15 Dec 2026 20:58:48 -0500
Subject: [PATCH v3 2/2] scsi: core: skip rcu_barrier() for hosts that never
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
Message-Id: <20261215-feat-scsi-host-release-barrier-v3-2-f25d7211b71e@linux.dev>
References: <20261215-feat-scsi-host-release-barrier-v3-0-f25d7211b71e@linux.dev>
In-Reply-To: <20261215-feat-scsi-host-release-barrier-v3-0-f25d7211b71e@linux.dev>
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
 drivers/scsi/hosts.c      | 5 +++--
 drivers/scsi/scsi_error.c | 1 +
 include/scsi/scsi_host.h  | 3 +++
 3 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/hosts.c b/drivers/scsi/hosts.c
index e8361ba655644..04442e7bb6c27 100644
--- a/drivers/scsi/hosts.c
+++ b/drivers/scsi/hosts.c
@@ -355,8 +355,9 @@ static void scsi_host_dev_release(struct device *dev)
 	enum scsi_host_state state = scsi_get_host_state(shost);
 	struct device *parent = dev->parent;
 
-	/* Wait for functions invoked through call_rcu(&scmd->rcu, ...) */
-	rcu_barrier();
+	/* Wait for functions invoked through call_rcu_hurry(&scmd->rcu, ...) */
+	if (context_unsafe(shost->eh_rcu_queued))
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
index daaf1247673ff..71056336aa5c3 100644
--- a/include/scsi/scsi_host.h
+++ b/include/scsi/scsi_host.h
@@ -667,6 +667,9 @@ struct Scsi_Host {
 	/* Don't resume host in EH */
 	bool eh_noresume;
 
+	/* scsi_eh_scmd_add() queued an RCU callback */
+	bool eh_rcu_queued __guarded_by(host_lock);
+
 	unsigned active_mode:2;
 
 	/*

-- 
2.43.0

