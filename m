Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814336;
	b=gL2E0GO+DXLG3zeWdmy9ywb8aD8xtA77QfFXgibz5AQwV5oezXInHUUawP9Z7i10qZlW
	 uDxFvv8V+NDumxdTY1iOKzvUZzCeLG9gqdA2OXYDckBOPEHWBnms1R2rYEViUizJTV9ul
	 JdXxbM0/5z8wr7jZ9jR/u7yP8Ztbv196rG2vJ/QJi+j7VO1eK3hElxIuahXbEGlfxiQOK
	 /4yCrRsteCKoH+QZCC6EV4X5RchmjIqHGcV838/X+nQeZJZZRq0bPC40Ai85xnCwdG3/u
	 xR5R81FgDItrV4EVKqQ1nfxLQTkf4e53MY9eLD8aj9yqjt66g2Pnlxf9EipxRKORU0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814336;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lx5eUd1hoD3sAf6Nx4FXzoq/7dYWALUQfrCzPPLB2DI=;
	b=L+FqZ6Wq76Snwz3fKYow6KE1SweKDxDoj15okY2+VInHSUnq/PMZONhsy93MvcNoyOyY
	 G+kOEQKYLRVVjrM7HC37FMxopCwfuv8IgMK3bFABz4sIpCpln6ldeSWFySC2HOE9edbcz
	 NB7cQHL2+XJ4klCt95LkH+l1AQ6wtEzdwWLxPozQNYxGhWSjWjKBTV4n249jbLSdds3zp
	 K0Q4Wx2h3m6eR255fkLM8LWangTmQBPXCcjtaGnyxAy9awS7ZIt91wM0pHRHkiOvNbk1+
	 ReEXxMOj5eeNMWAMxmQhsXMGfWrNLflV17pXKNkdgXiXkUJYNbK2N0XIDRganjVAFGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GG7b2+D0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644E6606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GG7b2+D0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796814336;
	b=xC5mDnry/CHF8TX5y/Ois3AtSVkPJVlAZBJn9b+dy24Ls8r+4e43OyVKxFehWX6k4GnR
	 4mbzeqxnYgrSUpAKW5NR43B/06YYnRa4XcZco/1IkoOQUajwGhuxWQcbOGFxvLQJ9g7gE
	 Kp/bHtVaAZwG0khU2VF4EQZ5tOIricSqY1p/70uxOjhG79ZZEumirEAScIwVNJyQh3DsY
	 EQUmGwRk8UiBTljdFk23FidYisoLE6rDdAB7q8es9OaT73jFX/apDYmcqEydAjxosXH7m
	 Uj3G/675Hco4xjjwEx3f4Htz5gWq2c4Z7zHYjkKnU1a5ObWnhgI0dP9ZR9nNSp+gpjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796814336;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lx5eUd1hoD3sAf6Nx4FXzoq/7dYWALUQfrCzPPLB2DI=;
	b=NEppT8rDLsRDFxkVGLmHLoEPEVBzsSCOzQ36uG1JhPXk5bmBsjO1lFOQDUJJDso/XO6G
	 j5vvhT59i7zvkL7K+ZwlCLXL42XsM1aqi2pNct9Nc9HK6u14ywmoe/gy+FddS3H9JOZPP
	 sXy6Ve1b9KRla3wlsJZ8NWVRbYWNhhmYNt1lwrwk5r5mJIhtXrQmOFMZijS66PkQqn8v/
	 uwYKlgo1HwI3zMUtXFfsalkWlyq+JA6CxjxZpFSREPq5/ZrnA3cwTNUspMzVPi/C3BwM/
	 axkpugshGRK8lZLwQUjK/kzA7hhXklVN/iC4FhMf00kvUhjyDARs2wBefssmCB5LCKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A07871F0092B;
	Wed,  9 Dec 2026 11:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796814336;
	bh=lx5eUd1hoD3sAf6Nx4FXzoq/7dYWALUQfrCzPPLB2DI=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=GG7b2+D0kYxkoqoNvQhtH5OXFbjaMzHVWfx+ZtL7bzOB8cUeFSRAjX6z8ItyghIm4
	 mHMltDUZZH4WEetkxxj1H3c4RHkwTQ19UB2aj0vS3IY1Tx7AdRaEamgoG3nJ0tJdhw
	 LS0jXFvadu6lB5+l0u3YetDGUWzRss2yuT24AFzxPo0wdbmXYTpGzXDNOWUYh0Mu7K
	 gntB+bG7yss/aRyYC3Gl0zc4eFEEdhJVJYixNJKpNFz6X71hw8yWS/xAZf+WW87WMy
	 0gajb+uqaBXCame9pWeRunoW+rLczN1BhQKdL1fmzufD9xxtBr4XKerB+WjMFN+tJr
	 KnOe8dg9pHvqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F36EA51882;
	Wed,  9 Dec 2026 11:05:34 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] nbd: serialize nbd_start_device() across config_lock
 unlock
Date: Wed, 09 Dec 2026 19:05:34 +0800
Message-ID: <20261209110534.368-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796814334; l=4761;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=edafk9QFro5W8Uik2CeX5aZGQ1J0zETAAgViH7yat9g=;
 b=VRgY5P2dDg/U2hJuPnl4zNFf4SWC2Id9GafM7DR/YyasplPFrZRMdHNk/2+/joWXDMl+KSKcy
 agqANJvMfNSBNq33A5RKyp4uDuD0mw1vzvdnj7FHgnnbaldLjzOfDMc
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

Commit 8b428f42f3ed ("nbd: fix lockdep deadlock warning") started
releasing nbd->config_lock around blk_mq_update_nr_hw_queues() inside
nbd_start_device() to avoid a lockdep dependency with disk->open_mutex.
However, none of the preconditions validated before dropping config_lock
are protected or re-checked once config_lock is re-acquired:

1. Two concurrent NBD_DO_IT ioctls both observe nbd->pid == 0 before
   dropping config_lock.  After the first caller sets nbd->pid, creates
   the sysfs pid attribute, and spawns recv_work, the second caller
   re-acquires config_lock, overwrites nbd->pid with its own PID, and
   calls device_create_file(&pid_attr), triggering a sysfs_warn_dup()
   warning ("sysfs: cannot create duplicate filename '.../nbd0/pid'")
   and returning -EEXIST with nbd->pid corrupted (or spawning duplicate
   recv_work workers when CONFIG_SYSFS=n).

2. While config_lock is dropped, concurrent NBD_SET_SOCK (after
   NBD_CLEAR_SOCK resets task_setup) or NBD_SET_FLAGS can change
   num_connections or clear NBD_FLAG_CAN_MULTI_CONN, bypassing the
   multi-connection validation check.

3. For netlink-created devices (nbd_genl_connect()), a concurrent
   disconnect while config_lock is dropped can clear NBD_RT_BOUND and
   shut down the sockets, yet nbd_start_device() still succeeds and
   nbd_genl_connect() sets NBD_RT_HAS_CONFIG_REF and leaks a config
   reference.

Introduce NBD_RT_STARTING in config->runtime_flags and set it while
config_lock is released in nbd_start_device().  Reject concurrent
nbd_start_device() and nbd_add_socket() calls with -EBUSY while
NBD_RT_STARTING is set, so num_connections cannot change across the
unlock window and the retry loop is no longer needed.  After
re-acquiring config_lock, re-check NBD_FLAG_CAN_MULTI_CONN and abort
with -ESHUTDOWN if a netlink-bound device was disconnected in the
meantime.  Also clear nbd->pid on device_create_file() failure.

Fixes: 8b428f42f3ed ("nbd: fix lockdep deadlock warning")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/block/nbd.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index b2b27f90a7ed..433bc5115647 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -85,6 +85,7 @@ struct link_dead_args {
 #define NBD_RT_BOUND			5
 #define NBD_RT_DISCONNECT_ON_CLOSE	6
 #define NBD_RT_HAS_BACKEND_FILE		7
+#define NBD_RT_STARTING			8
 
 #define NBD_DESTROY_ON_DISCONNECT	0
 #define NBD_DISCONNECT_REQUESTED	1
@@ -1287,7 +1288,7 @@ static int nbd_add_socket(struct nbd_device *nbd, unsigned long arg,
 	if (arg > INT_MAX)
 		return -EINVAL;
 
-	if (nbd->pid) {
+	if (nbd->pid || test_bit(NBD_RT_STARTING, &config->runtime_flags)) {
 		dev_err(disk_to_dev(nbd->disk),
 			"Cannot add socket to a running device\n");
 		return -EBUSY;
@@ -1514,27 +1515,34 @@ static int nbd_start_device(struct nbd_device *nbd)
 {
 	struct nbd_config *config = nbd->config;
 	int num_connections = config->num_connections;
+	bool bound = test_bit(NBD_RT_BOUND, &config->runtime_flags);
 	int error = 0, i;
 
-	if (nbd->pid)
+	if (nbd->pid || test_bit(NBD_RT_STARTING, &config->runtime_flags))
 		return -EBUSY;
 	if (!config->socks)
 		return -EINVAL;
 	if (num_connections > 1 &&
 	    !(config->flags & NBD_FLAG_CAN_MULTI_CONN)) {
-		dev_err(disk_to_dev(nbd->disk), "server does not support multiple connections per device.\n");
+		dev_err(disk_to_dev(nbd->disk),
+			"server does not support multiple connections per device.\n");
 		return -EINVAL;
 	}
 
-retry:
+	set_bit(NBD_RT_STARTING, &config->runtime_flags);
 	mutex_unlock(&nbd->config_lock);
 	blk_mq_update_nr_hw_queues(&nbd->tag_set, num_connections);
 	mutex_lock(&nbd->config_lock);
+	clear_bit(NBD_RT_STARTING, &config->runtime_flags);
 
-	/* if another code path updated nr_hw_queues, retry until succeed */
-	if (num_connections != config->num_connections) {
-		num_connections = config->num_connections;
-		goto retry;
+	if (bound && (!test_bit(NBD_RT_BOUND, &config->runtime_flags) ||
+		      nbd_disconnected(config)))
+		return -ESHUTDOWN;
+	if (num_connections > 1 &&
+	    !(config->flags & NBD_FLAG_CAN_MULTI_CONN)) {
+		dev_err(disk_to_dev(nbd->disk),
+			"server does not support multiple connections per device.\n");
+		return -EINVAL;
 	}
 
 	nbd->pid = task_pid_nr(current);
@@ -1544,6 +1552,7 @@ retry:
 	error = device_create_file(disk_to_dev(nbd->disk), &pid_attr);
 	if (error) {
 		dev_err(disk_to_dev(nbd->disk), "device_create_file failed for pid!\n");
+		nbd->pid = 0;
 		return error;
 	}
 	set_bit(NBD_RT_HAS_PID_FILE, &config->runtime_flags);
-- 
2.43.0



