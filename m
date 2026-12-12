Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090509;
	b=YIQaWxpEFI1D1nq+8nhKtBc0thOEdveYvm9wjtsqtREGyzvdwCIgRfRL8KVrMzioINmO
	 HMH6EnWoXMhWTWm5MmlP6f80bS6Ee4QWSV1DLNDUxvPS9dLi56k4ZpeuLYTsFo6D1CtWZ
	 38K3F/Ibei+kS1hBhw8T8jbC0Hlc2VjLCUQ6Dj0lSdyJUXwe+eie385e2XfGgkmjIW0rh
	 zEAYRFBQnPm3MVyK2qOG0Q5pYZQBdLkqpkrHThGo/F6xYrQwr7hYUDMX3cs7At/n0vr4j
	 Da7W/d11uu+fGwGbzjNIx5Uvw+CqfrBeqVrH3ppYl9IZ2K+QoOIh419rgFDIb0/qNBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2+ySxORGrQBbS9x2GvE0GF5JB2RY+9LjhlCpJWoAJFQ=;
	b=x9KR/ZxKrzK4/6d4yVZ3SIN13uL71o8PmANQcOzEI0gOhlBRmRTuvouAZQLQCpS/gFIG
	 gaCg3G3t0ZacxSqSlhbIBw3ytZfD5qq/KpuJULUfgeAbJE3uWtTy6MSk2BqTt2r+HvW+s
	 8shbKHZDDHsGxbtS60hHoJs2+Ofx3ZbbQmCB2dwgpRjCXoXUbeja+emAy2jC7qiI1tBMc
	 ihKGUoMaPVsn22Inhwew5oWPt5i9GM5QZ8l50uS6qFLqzJebf7vR+cOT3ugevadS9mU8V
	 jtNQh2y62J3XxoROU4mPWBctlQJcI6Kd17jZmo1MnaY6eWN/v0IbGhxjgjPsXrl6wbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zD74PlDz;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606D1606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 606D1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zD74PlDz
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f02f04a426so16737535ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090508; x=1797695308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2+ySxORGrQBbS9x2GvE0GF5JB2RY+9LjhlCpJWoAJFQ=;
        b=zD74PlDzXaJwfO/n3R6dM4g8Ecig3CiGZvzDsYU2XK7JOEBpurCwJbSzsSl01m96F7
         mlBqTJ+1y8sgwENd9tjOhlDSIAWbqHHBd/JcIv28Nx43Rx71jJIz0mzlEJTUbwey1Ub6
         +/S/ZxvOPBIr+hWjAnmJbkAhPt8Z7DZHQfjeYoyvW/+TiIA2HkPlAcfzlhWkxdT6BiIJ
         Pr7CqY+nnKyHM2xKUr/qi3PrabF82Khrm2+6Vj7LpfWVpdGf5MpMqzjmnJENE9XIk3Uz
         fA07hdhlY2TwzZoihjPvJ6NvpY4xkgbVT1oet7fXJB9nm7nn38YnFovnBIRoXyxlAoh6
         3nuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090508; x=1797695308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2+ySxORGrQBbS9x2GvE0GF5JB2RY+9LjhlCpJWoAJFQ=;
        b=SCijbsa4m0AvSSMfGgppOyiy8fBSZVLv9HITUNHZAZDzJP8z3Y/kuuKkgN1nf+9lSa
         9rwZ8Lwajda6dvacCJn0FLadmrKvxB14Ej1XFqnzlXKuHpbimkUK2Nw43F1IT7BhLePK
         mMviZpxvKbpuCN2EzsF8ud9RHUnuJzs/8urvxhTQnxmdFCIC1eCeCPaeuQCPkXh8ScAe
         9FII8xNCuL4p630gGvZDEcqUXn1xRRkTdu0Cwtf9Tv/KIPGpaX6xbDdCYA95fag6hkyU
         kPKaepvR06OH43sf8+p9m1deMI+RklTfHv6O304kCwvowfSL5eG9cgyzO/8aifCChes1
         DWiA==
X-Forwarded-Encrypted: i=1; AL+hErFVfSmH8oJGAtvLiVF3ekwP139a1+8yKgq3OMCffSThOaDUqou1vqvW5HCMAC4lTXXxcl5J0ig5lrTeFxI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNRxUi0wyQiwhdrJnL/flUxLuj3+Gz4AdFl6DdFflq/aNKAyHN
	AOz0ImkxSTNTN/O66EJ/TZTD9DuXxNJ7K6sMo3RD7BBanmE3I34GQuYN
X-Gm-Gg: AZFdTZe3PErI4yk6PF7mJmSEkJt09S6y5JUv1dxk7JtDPyrg1Fdcl4Uoe0l/+xTHSLY
	Z17frvHhR+N/0LDV9XI1ZciEkEKtpjIwwMlsWHmTn1fg/9wnsN24aG1APNrJLL1jdGw+lBOmfjx
	X3YtSTEcN/+VVr6/tAiGnpy6x6ppn91MxOLb+hioyMud7cjxyj99AIfHnRg3iaf3s7pTXBI7OlX
	N2Dc0cJskv3d1wLDGprSJmp+NeJiksqsVXazPdE5exXmdbx/BoKZYYfWXuUc4CoPbsX6LlAT5HJ
	mGAvzOEXP63w7WiiYYbrwS13PTVyWBpkNDw1nl3HIC55392q6iExiErO8ZUTZ01PcgkTJdOMxEK
	SPYKfRjQE7YNCQxGAvPjM5VUPIjLrqPoS6Wmc/W93/Z3ppl/yY0APkt6+rasyY9VQKPyPnVMoJi
	5XhhaYsH9JdJF24DQgyYBsAVmu02tsjW54JKDI+zmvqpPQA2rbdBvuVlJs4N1nLahPqf+IKNxkg
	pJNtsghCaWqzAacD/vrPu+pGXoVoFmjD/lcd30yNtB4eNNtjcE6x5X3C3CroCv9H00fQDwgE+6b
	dq8/g5E3K0LpKUGckctpPfgfpoHwyoDI5k/85hBOE3mMBHqur/ysPnboYRuL5LdaQeLKzOladjh
	fR42TW/tMkvAM3KENaMzDoLOyRHxj7EJcHut5gaByaBEiSXX92p09stJp36iNcA==
X-Received: by 2002:a17:902:e80a:b0:2ef:f37c:723 with SMTP id d9443c01a7336-2f49f52898cmr17988855ad.9.1797090508335;
        Sat, 12 Dec 2026 07:48:28 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm4994275ad.16.2026.12.12.07.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:48:27 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] nvmet-auth: serialize the controller authentication state
Date: Sat, 12 Dec 2026 22:48:00 +0700
Message-ID: <20261212154801.1981-2-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261212154801.1981-1-ihopenre@gmail.com>
References: <20261212154801.1981-1-ihopenre@gmail.com>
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

Add a mutex to the controller and hold it for as long as an
authentication command is processed.  It nests inside sq->auth_lock.
Take it around the initial nvmet_setup_auth() as well, since the
controller is already on the list of its subsystem by then and an I/O
queue can attach to it.

The mutex is not placed under CONFIG_NVME_TARGET_AUTH so that
nvmet_alloc_ctrl() needs no #ifdef.

This was found by code review with the help of an AI coding assistant
(Claude), which also drafted this patch. The use-after-free was
reproduced under KASAN over nvmet-tcp on v7.4-rc3 and no longer shows
with this patch applied.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 drivers/nvme/target/auth.c             | 2 ++
 drivers/nvme/target/core.c             | 3 +++
 drivers/nvme/target/fabrics-cmd-auth.c | 6 ++++++
 drivers/nvme/target/nvmet.h            | 2 ++
 4 files changed, 13 insertions(+)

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
index 34c2e14d0bd9..fe068dd5d450 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -269,6 +269,7 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 	u8 dhchap_status;
 
 	mutex_lock(&req->sq->auth_lock);
+	mutex_lock(&ctrl->auth_lock);
 
 	if (req->cmd->auth_send.secp != NVME_AUTH_DHCHAP_PROTOCOL_IDENTIFIER) {
 		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
@@ -297,6 +298,7 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 	}
 	if (unlikely(tl != req->transfer_len)) {
 		pr_debug("%s: transfer length mismatch (%u)\n", __func__, tl);
+		mutex_unlock(&ctrl->auth_lock);
 		mutex_unlock(&req->sq->auth_lock);
 		nvmet_check_transfer_len(req, tl);
 		return;
@@ -444,6 +446,7 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 		nvmet_ctrl_fatal_error(ctrl);
 
 complete:
+	mutex_unlock(&ctrl->auth_lock);
 	mutex_unlock(&req->sq->auth_lock);
 	nvmet_req_complete(req, status);
 }
@@ -564,6 +567,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 	u16 status = 0;
 
 	mutex_lock(&req->sq->auth_lock);
+	mutex_lock(&ctrl->auth_lock);
 
 	if (req->cmd->auth_receive.secp != NVME_AUTH_DHCHAP_PROTOCOL_IDENTIFIER) {
 		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
@@ -592,6 +596,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 	}
 	if (unlikely(al != req->transfer_len)) {
 		pr_debug("%s: transfer length mismatch (%u)\n", __func__, al);
+		mutex_unlock(&ctrl->auth_lock);
 		mutex_unlock(&req->sq->auth_lock);
 		nvmet_check_transfer_len(req, al);
 		return;
@@ -653,6 +658,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 		nvmet_auth_sq_free(req->sq);
 		nvmet_ctrl_fatal_error(ctrl);
 	}
+	mutex_unlock(&ctrl->auth_lock);
 	mutex_unlock(&req->sq->auth_lock);
 	nvmet_req_complete(req, status);
 }
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index e33884a81efc..fbd28c7177ec 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -308,6 +308,8 @@ struct nvmet_ctrl {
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

