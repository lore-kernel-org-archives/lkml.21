Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125435;
	b=WJ4iYRaZVWRgOagvom1c8G6YZmiOUw4qK3y0UMGhDwSsFUWg6wRKWXJZDWLwkF0zeNXf
	 qiDlLMvOqB6MX3JcrMFPCBsxz5wGJ0KrIUNjGP6tOMeXfssieA8UUpFPyA8PeNOworGk8
	 MrxkNt97gEYn7xIeZcrC/budQQq2XPKOH744D3wxapdIGn5ybXoRr7pm3VGZSru9Bsh/p
	 zfQwxnrkc2/fBFKE2vFg/Jl258p/VBTB1ybErpn1/7aMP2q0iyMatctf73rYR9ycFgq71
	 MS1tYE2lnzYJKXwFib6wtRCKiO9SDtLc3SyifiMijK5uJW3Tuswuzy4Sq7SVZ0Dvomw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VHYhYJT0hgGtwYMb+Cu7iXW2B2q01Ml9NhiLRiloLp4=;
	b=da9ZAscKsXOZ+ekTzteLqZZVTZ/2RGXt9gvm1FdBqv2TgyNpHp/B4kgwlQV4emh8Kalp
	 i13WCP8YUKr9xl4I7K2NoUmDzYAz8wLyd8etQV7ZQNebp8FAoenC/xcaJ/PTfBW/7cK7Q
	 b526w3l3ut6qR6dxPT7Ht+MHk1khNSoG4cZX1W29dhOCrJPOF+ZAgeU2HSDO4Xi/lxYXE
	 8BVBQOcpIMVjLP0deVfN9eb5EM6dVFJsFdEsMg4uigXkEbhHDLlCHbc1op8pXrnL9KoZZ
	 F46AuqPuJa1dIjBPVHfiBWIXhH9LlimYzGDcY5eDC1D8Xq7DmsISohxl2VF4lixU6hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fufRRa8h;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADE2606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AADE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fufRRa8h
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1babf0ab1so68358a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797125434; x=1797730234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHYhYJT0hgGtwYMb+Cu7iXW2B2q01Ml9NhiLRiloLp4=;
        b=fufRRa8hxEVkCFlczsHQp2b6VIGwo9fNCz9Ulw25OYc9vN6/tu13w5o5yl/SOSUuYj
         NRwpyoQRSsdl6U4jSdr+DBZKdnJ+vLUgq55iYE62m8bgEDUzk11p/SvR0UAwo9dlQ7Iv
         O3AtGTmz4N6xTL4XiFjea8xnXWbwH3fBax+Gh3f4MQSs2mYivTb0RxlCmqB+gSjA0HcV
         wvA4m8aIRTeNOVVBqVX+d4oWXxdl66C7tciJ8fLYgGC2DWhDYLnKrBv9d2fHV5UN1a9l
         Yl4NFcxAOh5HA97Co5qcaRgx/6+yX3eLEVvh6H4AHvb4zL1A7WpTmeUAINdPh1YJxwd3
         B+yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797125434; x=1797730234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VHYhYJT0hgGtwYMb+Cu7iXW2B2q01Ml9NhiLRiloLp4=;
        b=10TO3CmeRhfbiH69bhsvAeQBkVjAvuvfG70Kde4a+EkNvCrZ9HS/uvD/xy2ebuih2D
         Mg34dqKY1OsO5oNbKXOBQZQ4u5nRh8jS9vWYq13l4QxHO3oM7yg78wgB39++M1l9L6s1
         Z2jUspHdNInblyEfX9W31elOAUcENFB174qpOwvS/Q0sPhZfGJuBuw1uPUEOwmetWHn4
         B3W9tSkOYzvwMYokNPNae/hi5dyB2qx4PDTX6MxVQtuo1ey+LVk9UUeYmbEGX4YuptMA
         4O4vOFfMKJpJWCDnMaW+V1YATsibfbEL4vW4TBU+aBJvRXGanEO2293yheseUxTW6BvB
         ZC3A==
X-Forwarded-Encrypted: i=1; AL+hErGUDoPbasbA805w4OrCX+7qbpIHYKy6t7bQzCkk8Z13wvgQoR22ivtOkHNHR3Y2SiqkKG2HR8Ai+TATok4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOfIHtEa4xuDZTVpWyjy9sjeWffpG9jHqWbc2wWjXB12JOj/iv
	K6Cx+D8PAd96o7HYDHsMCr6SG1bORAhcHGh7/2Epr3zxb32AAU2XRL5N
X-Gm-Gg: AZFdTZfDSgG6CycV1fPl74SE+ffh11sq6s6HdH41NV45hBbBspASHUoxu8FuQ0x7GZ+
	R4XdAN/ERc/osV2d7uJahSoZ/DKxJrVz3il4fiGjmG4Sk75deY/u66Fv6gj3RnByhZKGceQQj+j
	FDbYijLF5wb1D42dNl1Wg9MD+p/HjciX4A/BFYxKw9moqEGc6Rf4bEIAXpHKnZpG7eqrKyhNHPA
	R6rQ7Ub+QUm4sVWc+WEZHVkZ+VxukcwE5mZhForcfqpHoyjByTDyR0VY0PC8cIHLFErMbW1hQJ1
	q+KIffv3NJUBYdDaq+YCTrLUFBymWd/HndQqxCAxejxvIpsJR4xF2taypr3h8ayMIqg6pWLp62M
	6Yk2kKsu8DAY6Ql9Fx7MjYr6uiD/0go6lbiiFmZQEMDQOKX/pxF+2hnHxLvv2Ns0f1jIf3BhjUe
	id5eyPmYGS2fBK80s4gPTp8JMjLNJmgzFFdAlZFtvdClbDsr1CxLPr3oLdTRtTfNTK1hpQcQTT4
	prLlfsizFK16C0PDKDF+meJii/K2ckDGhhwW+Q6E9HNR3//Hh0d4uhqMmaZf3J19P8lfw0F0LQt
	hpYBxRrd07ETtjFhB2ojliHzSMcyWOgFVW1YQCdpF9C00HJByoyn/Ndw8I+aAS5gjNaqxIqCaQu
	0FwR0mVpPQ+FZtVKwq0bYt8DrhpIrAQODdfXjon55FsWKfPZ8W0aLAOA=
X-Received: by 2002:a17:90b:2703:b0:3b0:9deb:d994 with SMTP id 98e67ed59e1d1-3b8ea01bademr1349323a91.64.1797125433660;
        Sat, 12 Dec 2026 17:30:33 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm10127164a91.2.2026.12.12.17.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:30:33 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] nvmet-auth: serialize the controller authentication state
Date: Sun, 13 Dec 2026 08:30:08 +0700
Message-ID: <20261213013009.244493-2-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013009.244493-1-ihopenre@gmail.com>
References: <20261213013009.244493-1-ihopenre@gmail.com>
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

