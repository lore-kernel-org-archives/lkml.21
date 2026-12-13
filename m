Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125439;
	b=NCCwGVA9eyqEFB3ClUVcGDyezduuz9FtV22xoneFlDc5xPRCRMAkNLc59ql1qbaTs2yT
	 Criu+9ybHuPtgZ9uBTGo6qbUUfmQpG8aO+wyGjKZzbM5xwSz7z8bfeUYTX8g6hh4WrfZR
	 Dk2mzJ4PR3vXdJZcoRq0zD4ESxXyqdT+HvfJ0qK6/PWOo+a98o0uGcfcw+seIAvxBKBXE
	 PL7jzdODSMOOetF+OjFzKBigjPzesOrOr8i08BjwS6tB8WvLeYcy1U8t8PO5WL3+k9BMm
	 VIGJoreQqf2dLxttR6nCg8NUlumMUIMa8LVQTRhHj2wuE/pWyzgS1+ifGP/gfFFKxRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HmAZTLWSV2ioOCKN3Gcil4wDxCyaKM0svwXmq4F6Ybs=;
	b=S9XkZ+4dczGzFW8bZFO4jkyI3vi3mHKTiGtT97J59drxKnpr6Tv0A3ZfQjYiFx+rCKlh
	 l9d8f1EpEe1v4LfMD6WZgS4DzebjKOdqGe3GWyZDoEtRjvDeityej4dw2/RdlwsRVGW+C
	 6KxxbSJAmm0g9nZkA85XZVn3cDbHCxIUjCdEzhoya5trQ/r8jypjURp19diK0Fsvpq/Wo
	 uxsTvxSDDRoV75dleDuRvyPfGNo3Uso6TT/GyZvubJyYLO+m4TRUHm7lxyfxt/PgIFX34
	 C5onZUUttben5t9N9QXCeDFIgIOZd3ICSNaEAQBlscQrSLrHADL6Eq2vaVr5C7FO5cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTMynC68;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6308606A325
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6308606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTMynC68
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so944472a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797125438; x=1797730238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmAZTLWSV2ioOCKN3Gcil4wDxCyaKM0svwXmq4F6Ybs=;
        b=DTMynC68/VOYkmdIH2abXEjxAOIc+N8IEDAfltjbLjJgEmIe2MxQ+VSZB3NAHUb03w
         KAtpyWDoaJcxN85ta1y94mD7N9lY+aBuQTjgPXlVi8NknnyttrnA5/dH8D5kN3xCn2dU
         vPV0+sgbc7TOz0xyFdMieI8SGpWXdq3ynmZdYM2IYUeERBkl/rZda1xhKXCr8VH4mvcK
         nKWqNLjGbkQ8qQj9iELff4toR78XdY71iAW7n33bC9HnaIb0PApMFnVdCw/iSTjWm7cV
         5TlHxtWeij/rgTtEPxwVkDLx5pXEIfyPcXLNZRm2XPFDSx7PbaGCXUlXM6CGSEOCRkjJ
         T5yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797125438; x=1797730238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HmAZTLWSV2ioOCKN3Gcil4wDxCyaKM0svwXmq4F6Ybs=;
        b=WlGsMspkr0mErMc8akHsx1A7UZgupJRh+Wxx7g7vOykU0jBWEDQQ+Miq7Ced9S4BFv
         NXpLbkUxEThTP+b575IU2yPjU1A6SNy41PBr0fQpejrFmzDrUz06DvrfIHU1mq72+8Bk
         z4TqsgQB532Cqlo9nxC2KjVHUHXqvTQKCxDTuRuzPQ+gr2uLIpJKJZDyO+5mmyEtlR1Y
         tNshj4XKk21asTQyVzrbz0joA0zULo9asSgZWeq8yET6pryHv0EmHLbruQsitjrEhYGR
         9YY4ux1dxclLg/4g1kcOX1DO1iFA3LDbdsRe3bVPYqTf/kBXhXYPKabsUgxN56p35qTJ
         UuZQ==
X-Forwarded-Encrypted: i=1; AL+hErHQN0fq2bmOxOfnHw7g+94F7TvGKcSQhPYYVPhlp/kWa3GnwXeMiHgiULuTxbh/AfQ8mFOKxYXafhBtiVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqhdQKO3nAyvefVxf/x4jqZsXNkNMrZeJMknZYlG0GHbOIhgPY
	8nkcIWaOzLu6oFWLr/14DgCt8mORDQKzhqQz2EjAcVuXS4A+owoT/Zhp
X-Gm-Gg: AZFdTZeRSOKTZ3mLtejZvamzbgkAteFZPFVPdpzVATz7FCF22JZwR+VVV8jVu8wNGFy
	yDpGuL3VZ33/A7vvMJLEebVdCtrNgVdR+blloDSZ8vIUvuDoojqsEnSM0/F6Hunro3FAH3bpT4n
	E5vIcEqIp6lfuqx2bkyGV0WPpacAxh+hGZF5/zgkEQd+p0xcOKJ2pA4vdk9H8CmxR00sEhpzZnl
	ErKtnQWEoQeuLuzjvtaM7t0IlaVjO9X7iQRHhk9wIIunSzV+HahDxzrBwrQqSdXFKwV4bD0O9ag
	YNgG4McOJRG2rUloRqIjmOOIA3u9Bt8OtQewxpnKSJflC1YKqdiafyqWpP4hnumjxpDX9c1iZvn
	MF6ejPNHvaq87MvJH9uAMYdq3894JQzRSXLKO4XFcX7kdu74tJYymHBgzHqQWMhR4LdbFEhBTV/
	eiRhcoP3DGZev/VC2RZ3Ydq4JR6mtHWPKbolT7sRQaYF672RSrhTFtOy9W381xcUBkVp7LK/t/r
	/zQ9+Ve0y+aRcxzYpWI0Mc3HNn4Lw7upF6vHKHdBwsJB6ayTSgTcYs+0K2FBqaxPUBOuXw8glg8
	epYv3R045HypeloWNYuWoFOPJixSId7qUzpeSpFo42JdtGDT8q7OV2Od2tbmyMS5fFp/eBb0CKL
	tPscXqJGNiZUlnkdd2kdv4amBwyvaEjGgPw+1SNHbFgWENDK0G/jz1cI=
X-Received: by 2002:a17:90a:c88b:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b8e0746527mr2076131a91.56.1797125438142;
        Sat, 12 Dec 2026 17:30:38 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm10127164a91.2.2026.12.12.17.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:30:37 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4] nvmet-auth: fail the transaction when the hash was changed
Date: Sun, 13 Dec 2026 08:30:09 +0700
Message-ID: <20261213013009.244493-3-ihopenre@gmail.com>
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

The hash negotiated for DH-HMAC-CHAP is kept per controller in
ctrl->shash_id, but the challenge values belong to a queue:
sq->dhchap_c1 is allocated with the digest size of the hash in use when
the challenge is sent, and sq->dhchap_c2 with the one in use when the
reply is received.

nvmet_auth_negotiate() falls back to a hash offered by the host and
writes it to ctrl->shash_id, so an AUTH_Negotiate on one queue changes
the hash under a transaction which is in progress on another queue.
If queue 0 got its challenge for SHA-256 and queue 1 then negotiates
SHA-512, a DH-HMAC-CHAP_Reply with hl = 64 on queue 0 passes the length
check and nvmet_auth_host_hash() reads 64 bytes from the 32 byte C1:

  BUG: KASAN: slab-out-of-bounds in nvmet_auth_host_hash+0x3ae/0x820
  Read of size 64 at addr ffff8880034957c0 by task kworker/0:1H/94
  Workqueue: nvmet_tcp_wq nvmet_tcp_io_work
  Call Trace:
   nvmet_auth_host_hash
   nvmet_execute_auth_send
   nvmet_tcp_io_work
  Allocated by task 72:
   __kmalloc_noprof
   nvmet_execute_auth_receive
   nvmet_tcp_try_recv_pdu
   nvmet_tcp_io_work
  allocated 32-byte region [ffff8880034957c0, ffff8880034957e0)

The host does not have to be authenticated for this: a Connect for an
I/O queue is accepted while the admin queue is still unauthenticated,
and both queues take authentication commands.

Remember in the queue which hash its challenge was generated for, and
fail the transaction with "hash unusable" when the controller uses
another one by the time the reply or the Success1 request arrives.
These are the only places where C1, C2 and the session key are read:
nvmet_execute_auth_receive() frees them once Success1 has been sent, so
Success2 needs no check.  The buffer length for Success1 is checked
against the hash of the transaction, so that the host gets the Failure1
rather than an "invalid field" error.  The check relies on
ctrl->auth_lock to keep ctrl->shash_id stable while a command is
processed.

When building Success1 fails, the queue is now moved to the Failure1
step like on the other Failure1 paths.  Before, it stayed in the
Success1 step after the Failure1 had been sent, so the challenge values
were not freed and a later AUTH_Receive could still return Success1.

This was found by code review with the help of an AI coding assistant
(Claude), which also drafted this patch. The out-of-bounds read was
reproduced under KASAN over nvmet-tcp on v7.4-rc3 and no longer shows
with this patch applied.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 drivers/nvme/target/fabrics-cmd-auth.c | 28 ++++++++++++++++++++++++--
 drivers/nvme/target/nvmet.h            |  1 +
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 7b35757c00dc..31c4b0880e91 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -47,6 +47,15 @@ void nvmet_auth_sq_init(struct nvmet_sq *sq)
 	sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
 }
 
+/*
+ * Tell whether the controller still uses the hash that the challenge of the
+ * transaction on this queue was generated for.
+ */
+static bool nvmet_auth_hash_unchanged(struct nvmet_req *req)
+{
+	return req->sq->dhchap_hash_id == req->sq->ctrl->shash_id;
+}
+
 static u8 nvmet_auth_negotiate(struct nvmet_req *req, void *d, u32 tl)
 {
 	struct nvmet_ctrl *ctrl = req->sq->ctrl;
@@ -381,6 +390,18 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 			NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
 		goto done_kfree;
 	}
+	/*
+	 * The challenge values of this transaction have the length of the
+	 * hash they were generated for.  Any queue can make the controller
+	 * switch to another hash, so do not go on with a different one.
+	 */
+	if (data->auth_id == NVME_AUTH_DHCHAP_MESSAGE_REPLY &&
+	    !nvmet_auth_hash_unchanged(req)) {
+		req->sq->authenticated = false;
+		req->sq->dhchap_status = NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
+		req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE1;
+		goto done_kfree;
+	}
 
 	switch (data->auth_id) {
 	case NVME_AUTH_DHCHAP_MESSAGE_REPLY:
@@ -478,6 +499,7 @@ static int nvmet_auth_challenge(struct nvmet_req *req, void *d, u32 al)
 	req->sq->dhchap_c1 = kmalloc(data->hl, GFP_KERNEL);
 	if (!req->sq->dhchap_c1)
 		return -ENOMEM;
+	req->sq->dhchap_hash_id = ctrl->shash_id;
 	get_random_bytes(req->sq->dhchap_c1, data->hl);
 	memcpy(data->cval, req->sq->dhchap_c1, data->hl);
 	if (ctrl->dh_tfm) {
@@ -504,6 +526,8 @@ static int nvmet_auth_success1(struct nvmet_req *req, void *d, u32 al)
 	data->auth_id = NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1;
 	data->t_id = cpu_to_le16(req->sq->dhchap_tid);
 	data->hl = hash_len;
+	if (!nvmet_auth_hash_unchanged(req))
+		return NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
 	if (req->sq->dhchap_c2) {
 		if (!ctrl->ctrl_key) {
 			pr_warn("ctrl %d qid %d no ctrl key\n",
@@ -533,7 +557,6 @@ static void nvmet_auth_failure1(struct nvmet_req *req, void *d, int al)
 
 u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 {
-	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	u32 al = le32_to_cpu(req->cmd->auth_receive.al);
 	u32 min_len;
 
@@ -547,7 +570,7 @@ u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 	case NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1:
 		min_len = sizeof(struct nvmf_auth_dhchap_success1_data);
 		if (req->sq->dhchap_c2)
-			min_len += nvme_auth_hmac_hash_len(ctrl->shash_id);
+			min_len += nvme_auth_hmac_hash_len(req->sq->dhchap_hash_id);
 		break;
 	default:
 		min_len = sizeof(struct nvmf_auth_dhchap_failure_data);
@@ -623,6 +646,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 		status = nvmet_auth_success1(req, d, al);
 		if (status) {
 			req->sq->dhchap_status = status;
+			req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE1;
 			req->sq->authenticated = false;
 			nvmet_auth_failure1(req, d, al);
 			pr_warn("ctrl %d qid %d: success1 status (%x)\n",
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index b87a96a8de7f..d45092a09155 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -169,6 +169,7 @@ struct nvmet_sq {
 	u8			sc_c;
 	u8			dhchap_status;
 	u8			dhchap_step;
+	u8			dhchap_hash_id;
 	u8			*dhchap_c1;
 	u8			*dhchap_c2;
 	u32			dhchap_s1;
-- 
2.53.0

