Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102276;
	b=BL8mp8UsyrFkZJVSjyswu+JSAr0TAZTs1Ti1fbfGpLTSvNbEGQcwVkFO9ykHiCEd61ys
	 WpDWSOPX0pDdePByDjWnqp65S46/HAhu0qxH94E+dPdNJq32nsWQC6oIncDRbaEo9Nr8n
	 I3qpyP2rsoJg8Iz9tbR1mtDBkbjUH+uVXU5q9LVDWrHuh739296juaMaR14M/6OhTTPPS
	 TIghGPmjOt9D0tqRo+EXNidUJx6vj3aEWAQVOdcaHiPDvVuPTxPjqkfreWgR2F/B6scm3
	 7w6yF9B+tD/VY//ZYed353bSoCTqBpWRGfCnETsgQFU3UzTpT0P+2lFNU/nXvw8+3pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VHYhYJT0hgGtwYMb+Cu7iXW2B2q01Ml9NhiLRiloLp4=;
	b=lWSyA75PLIglK+k66JAPL4pWfO+QHTkltaQ0kX5ILZJLsFxyjzH8UHMiFRFu0BWUmYnm
	 BYV3tX9ubl5cDR0+cO6przfeYllWdFwZtty701pvfiApX4u5gMYLU6NA/Z//qZuS7UJGo
	 v7zn5DvUFgQ4HTL4cQZxz2WYUDtyduexFa4uGGftPqS2LeWtH07Nbt2oad1kKs4ph2BP9
	 FltlKZfH99g+UvhlMVE5kMvJvTDVNBTNNSEd+HoqITcIaqmRPHsM9pM+VwJ+8oZX6FFD1
	 EnoNp9kcveoHR6WYz3hwx7srUA68akqDkgDKtLaKA8Avpwm6fbLUrpUMvfM+4nFJ25Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CM5l6oSV;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAFB606A33F
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAFB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CM5l6oSV
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5044327eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102274; x=1797707074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHYhYJT0hgGtwYMb+Cu7iXW2B2q01Ml9NhiLRiloLp4=;
        b=CM5l6oSVtDQb8CDxwGAqKbCCB0aIpGuH/8KSIoECbDlODOxcpZkZHJaDh3E2HQ6yZ0
         gL7/hZLL+I0bpIrGIVoflKJplr2POsqynb+ez37xrPG5a8wcYiLdCr7DFdUWBgGWv8gP
         CKi7sItx4vEWdMRIma6hp4xzCLWT3kxWvwiGxt2KlE1AdYDO6xSTPjEqaoLyijsyVnml
         EHLy0uoc7p+piCuC9TE/hTPJVjpsqe/S8XccjSMAb0Awz0pB9sPK4DANSNheEtKYqIMd
         ozZEla4XqEp3jFbXRdk930L6oywnq1L3soFIgONb43bWskpLCLiMMVScPsp5uUE+LUqS
         iflg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102274; x=1797707074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VHYhYJT0hgGtwYMb+Cu7iXW2B2q01Ml9NhiLRiloLp4=;
        b=wSOB3vwoo4p4xEiFuKftG0VnFtSGcX+cgQDQzQxil+oQZGbsX/zSFIUUBe0E8qjOkj
         SsY1ldxY7wkX4XUbtifqdSY9nKdQWibmrZ2cGrHzXzRljnII2S7ujyTJR7Yh1U3TfViT
         6exQICWQeT2xUGUyAfJU6Av4soSRpcCpRXCHUdNKjWxkumk1uid0Tma+NK+Ex85TNNvg
         PlaY9HUdET7AF7i4etSM7pjhE41/5Ug2IXdKwAPVkPh4rBUTL1REUzsM34ec1TFs9gj+
         zpPETdmP4w3k1/hU1YxAzV799DGaeq9BoTqqowiZMukLDD1uOR2+0PAqgFJMoC6yGH8m
         6XXA==
X-Forwarded-Encrypted: i=1; AL+hErF0Xxus89/wO0V3+kjkADmGq7rf/lM6m8V1yUZYt/m7Gt3VMXHacFUV0D5w/zrAInKSiwKHh5si+ZyFIR8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Qpj++a2KIbdZrH8AwlLNuzv3N7OBLMss1VDH+TRWrYUBqJz7a
	sXHsoGe6UCBHwo7qeRPMKE69jn3jz65yFBV/sOmN58iSDhjj0V0qqh5S
X-Gm-Gg: AZFdTZfMFdTqQZ5OHJPkJfDd7ntAsGzZEe2eZMjDwjdulY6VgV0V9bVWaiE1pSk5qKt
	Zr5+V5q3hCzbMzY+rwDuKAL90q8SzlQGnrjg3xinwW3Yg2KlSpb31ZOCzXbTo+Rn70WDGq8LymK
	LTxsJKj1wqhGIY2T/YX+VxwZ+Vje2+DHNOs6Hsyx4N7oVjehU64iTz+2lhZkkXMDUrnBfcycF9l
	S8RTaHfOq6rSAIzj9YDU7TQkukCxQ2MpRZgK+TY+dvmPxSGWSXV/pJeNoVa3diziDyhBRsAmAko
	luH4MGwpdCOy3vg8XTou8dKYkjpSNgKZEg6WON1tV2Jk+J1zqsdfwOHYYHAM68ypLVZIvz9Amv2
	JdVf2U+Jk4AN66B8YDewLJqTWvA7TNdZgbPCL7vBYI1mI/M2cGWeV3VhAk3xZaXc299SAPLH5m5
	dM7Xtrjs+fe08qmiapU4hpExKttFcNo/IKzT1CDit8L4eSr8wlkAU07BavztKQPm1QThnIf17VA
	mVmuo9KD5j1UyCYJ3C92pUAxeldWo3IAWf+eH9fakRz1xlJgVx68CTjrXrQoCTkhongh7ZSvJcJ
	/srWY0MwE/7nGfnseJPxg79BMU6hWvrF+Tl4W9z1i8k8Fq3LzVxBwL84eZShBzBO9CPdEiOE5yh
	gej/LV4Vene36tzTH/j8XB0PqED6bpO7XLi4RFA0qr8WRcgWv2JJVfVA=
X-Received: by 2002:a05:7300:7c0d:b0:381:1eb7:938e with SMTP id 5a478bee46e88-389fc804f83mr1807633eec.4.1797102274257;
        Sat, 12 Dec 2026 11:04:34 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm9701414eec.23.2026.12.12.11.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:04:33 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] nvmet-auth: serialize the controller authentication state
Date: Sun, 13 Dec 2026 02:04:16 +0700
Message-ID: <20261212190417.45849-2-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212190417.45849-1-ihopenre@gmail.com>
References: <20261212190417.45849-1-ihopenre@gmail.com>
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

The DH-HMAC-CHAP keys, the hash and the DH group are kept in struct
nvmet_ctrl and shared by all queues of a controller, while each queue
processes its authentication commands from its own context.
sq->auth_lock only serializes the commands of a single queue.

An AUTH_Negotiate on the admin queue restarts the authentication and
calls nvmet_setup_auth(), which frees ctrl->host_key and ctrl->ctrl_key
and installs new ones.  A DH-HMAC-CHAP_Reply processed on another queue
of the same controller at that time still uses the old key:

  BUG: KASAN: slab-use-after-free in nvme_auth_transform_key+0x315/0x350
  Workqueue: nvmet_tcp_wq nvmet_tcp_io_work
  Call Trace:
   nvme_auth_transform_key
   nvmet_auth_host_hash
   nvmet_execute_auth_send
   nvmet_tcp_io_work
  Freed by task 72:
   kfree
   nvmet_setup_auth
   nvmet_execute_auth_send
   nvmet_tcp_io_work

The host does not have to be authenticated for this: a Connect for an
I/O queue is accepted while the admin queue is still unauthenticated,
and both queues take authentication commands.  It only has to use the
NQN of a host which has a DH-HMAC-CHAP key configured.

Replace sq->auth_lock with a mutex in the controller and hold it for
as long as an authentication command is processed.  Nesting it inside
sq->auth_lock would leave nothing under the queue mutex alone, so the
queue mutex is removed.  Its only other user, the transaction expiry
work, takes the controller mutex through sq->ctrl, which stays valid
there: the work is only armed by an authentication command, and
nvmet_sq_destroy() cancels it before it drops the controller reference.
Take the controller mutex around the initial nvmet_setup_auth() as
well, since the controller is already on the list of its subsystem by
then and an I/O queue can attach to it.

The mutex is not placed under CONFIG_NVME_TARGET_AUTH so that
nvmet_alloc_ctrl() needs no #ifdef.

This was found by code review with the help of an AI coding assistant
(Claude), which also drafted this patch. The use-after-free was
reproduced under KASAN over nvmet-tcp on v7.4-rc3 and no longer shows
with this patch applied.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 drivers/nvme/target/auth.c             |  2 ++
 drivers/nvme/target/core.c             |  3 +++
 drivers/nvme/target/fabrics-cmd-auth.c | 22 +++++++++++++---------
 drivers/nvme/target/nvmet.h            |  3 ++-
 4 files changed, 20 insertions(+), 10 deletions(-)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index a4a2a5cfd823..305b5e46f77f 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -152,6 +152,8 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
 	struct nvmet_host *host = NULL;
 	struct nvme_dhchap_key *host_key, *ctrl_key = NULL;
 
+	lockdep_assert_held(&ctrl->auth_lock);
+
 	down_read(&nvmet_config_sem);
 	if (nvmet_is_disc_subsys(ctrl->subsys))
 		goto out_unlock;
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index e31d65228c11..66d936c8cb12 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -1654,6 +1654,7 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 	if (!ctrl)
 		goto out_put_subsystem;
 	mutex_init(&ctrl->lock);
+	mutex_init(&ctrl->auth_lock);
 
 	ctrl->port = args->port;
 	ctrl->ops = args->ops;
@@ -1740,7 +1741,9 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 
 	nvmet_start_keep_alive_timer(ctrl);
 
+	mutex_lock(&ctrl->auth_lock);
 	dhchap_status = nvmet_setup_auth(ctrl, args->sq, false);
+	mutex_unlock(&ctrl->auth_lock);
 	if (dhchap_status) {
 		pr_err("Failed to setup authentication, dhchap status %u\n",
 		       dhchap_status);
diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 34c2e14d0bd9..7b35757c00dc 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -18,7 +18,12 @@ static void nvmet_auth_expired_work(struct work_struct *work)
 	struct nvmet_sq *sq = container_of(to_delayed_work(work),
 			struct nvmet_sq, auth_expired_work);
 
-	mutex_lock(&sq->auth_lock);
+	/*
+	 * sq->ctrl stays valid here: the work is only armed by an
+	 * authentication command, and nvmet_sq_destroy() cancels it before
+	 * it drops the controller reference.
+	 */
+	mutex_lock(&sq->ctrl->auth_lock);
 	/* A command may have cancelled or rearmed this timeout. */
 	if (!sq->auth_expiry_active ||
 	    delayed_work_pending(&sq->auth_expired_work))
@@ -30,13 +35,12 @@ static void nvmet_auth_expired_work(struct work_struct *work)
 	sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
 	sq->dhchap_tid = -1;
 out_unlock:
-	mutex_unlock(&sq->auth_lock);
+	mutex_unlock(&sq->ctrl->auth_lock);
 }
 
 void nvmet_auth_sq_init(struct nvmet_sq *sq)
 {
 	/* Initialize in-band authentication */
-	mutex_init(&sq->auth_lock);
 	INIT_DELAYED_WORK(&sq->auth_expired_work, nvmet_auth_expired_work);
 	sq->auth_expiry_active = false;
 	sq->authenticated = false;
@@ -268,7 +272,7 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 	u16 status = 0;
 	u8 dhchap_status;
 
-	mutex_lock(&req->sq->auth_lock);
+	mutex_lock(&ctrl->auth_lock);
 
 	if (req->cmd->auth_send.secp != NVME_AUTH_DHCHAP_PROTOCOL_IDENTIFIER) {
 		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
@@ -297,7 +301,7 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 	}
 	if (unlikely(tl != req->transfer_len)) {
 		pr_debug("%s: transfer length mismatch (%u)\n", __func__, tl);
-		mutex_unlock(&req->sq->auth_lock);
+		mutex_unlock(&ctrl->auth_lock);
 		nvmet_check_transfer_len(req, tl);
 		return;
 	}
@@ -444,7 +448,7 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 		nvmet_ctrl_fatal_error(ctrl);
 
 complete:
-	mutex_unlock(&req->sq->auth_lock);
+	mutex_unlock(&ctrl->auth_lock);
 	nvmet_req_complete(req, status);
 }
 
@@ -563,7 +567,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 	u32 al;
 	u16 status = 0;
 
-	mutex_lock(&req->sq->auth_lock);
+	mutex_lock(&ctrl->auth_lock);
 
 	if (req->cmd->auth_receive.secp != NVME_AUTH_DHCHAP_PROTOCOL_IDENTIFIER) {
 		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
@@ -592,7 +596,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 	}
 	if (unlikely(al != req->transfer_len)) {
 		pr_debug("%s: transfer length mismatch (%u)\n", __func__, al);
-		mutex_unlock(&req->sq->auth_lock);
+		mutex_unlock(&ctrl->auth_lock);
 		nvmet_check_transfer_len(req, al);
 		return;
 	}
@@ -653,6 +657,6 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 		nvmet_auth_sq_free(req->sq);
 		nvmet_ctrl_fatal_error(ctrl);
 	}
-	mutex_unlock(&req->sq->auth_lock);
+	mutex_unlock(&ctrl->auth_lock);
 	nvmet_req_complete(req, status);
 }
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index e33884a81efc..b87a96a8de7f 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -162,7 +162,6 @@ struct nvmet_sq {
 	u32			sqhd;
 	bool			sqhd_disabled;
 #ifdef CONFIG_NVME_TARGET_AUTH
-	struct mutex		auth_lock;
 	bool			authenticated;
 	struct delayed_work	auth_expired_work;
 	bool			auth_expiry_active;
@@ -308,6 +307,8 @@ struct nvmet_ctrl {
 	struct nvme_error_slot	slots[NVMET_ERROR_LOG_SLOTS];
 	bool			pi_support;
 	bool			concat;
+	/* serializes the authentication state of all queues */
+	struct mutex		auth_lock;
 #ifdef CONFIG_NVME_TARGET_AUTH
 	struct nvme_dhchap_key	*host_key;
 	struct nvme_dhchap_key	*ctrl_key;
-- 
2.53.0

