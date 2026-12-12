Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090512;
	b=omcmravV1EFEu7aTTSt1v05BvprmgWX3S09iEx5JFR4lUa4d/jcD1TNx2vg32aCBsYPd
	 OzdE1FYMDKNnZeFzMEgk85n0LnPPAFuS1FqQexvTjiu7y7cI2oLRpBRBqUlpa8JFwA3zB
	 Yr6TAqBTgblVESTOxddWPtcgKgY3Ltgi4lCyV4S/TJIF2apbl2LujwQAX5iBMjD39aE/C
	 LY4h6DDcUpaikyCFIL9veik+tj6eCaI8nPXSFlVwYI2isb+rRNT4NmfZo7l787zX6w4GY
	 2kUlPcnEg8mO/NgxZ9cX1cxeqxEVA/lGy0QPLxszshLavEY3UTb2Psh3ZXIu4MxZE+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=odEIhO8OWG0Fh1KbIK/lfa8fpL7SQZXtvm4Rx507MB8=;
	b=bgq/KGwO0j07iE5QqpuTLzRTLZnSwjeiuZDFAJIB3FDDEhowHe8AmM7BrFXyOK2ZusMs
	 1wamYi1j3ZN4n6AIxubj537IKm62JGz6MIx+Lbt/TuzoUxRgTHi4LUXT14iameL/ULnO8
	 VNBzpm53ZtHn2gAAQ1o1QjDqd44wP1dGF7MMZQ8YunAPlCyi7pgxiViXqOmJ5DVaqMP+/
	 7l36vrBPFvin2QOmUzb0mFacW/vtpovEpTXhwFDVMOKPJwz3EzRSa1y90gs9L6L2VpcMv
	 m7VxG35AzAaFdUJidz6+OfZPhdiwiGq+bRCQQMFGgwmA8gSVtYixglAqisPhRSNAKmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9nTTi3H;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806AC606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9nTTi3H
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f066274caeso12712575ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090512; x=1797695312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=odEIhO8OWG0Fh1KbIK/lfa8fpL7SQZXtvm4Rx507MB8=;
        b=e9nTTi3HxGS4XN1IfH6Z4BRrl7GW3GpEP4Q182hhvLKJ+KQm53LgXnUxIxp+1EqgSp
         aenkuwz2OmF43M0VyIiAZxLPlU+m5XiQ5fskVDk6SeeC3sWC54McYGNZHMMrbujiSJoo
         m2dsOMpSzOkmObly8U4nFJRH2LtIiP0Bit5mz2bkFfLgI1VZnBl/QTvAEvVRkmZePguZ
         mIxWhu7NZJR+xImoVB3dukLBBLEl8GBstnCJn19tUctn/oJij2jPIh3lbTbjDZq2N6hR
         His78kuYBWbz/ps3pD3tp2imoin9GIMgnoYjZzlnm5lulDzKkzc0QOFJgpIorjyNnbPL
         Rlgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090512; x=1797695312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=odEIhO8OWG0Fh1KbIK/lfa8fpL7SQZXtvm4Rx507MB8=;
        b=gd0flkgj0VmigBlvoYQR+CRFwyJbo01bKsWQKexkjZe1xIuLCst6L5dlNRltYG55mP
         XDHpwzO9/lDWfMxkGJxnJORtHrr6DUA8BPDurG19Zx6TTQXP4WwwyDxQqt/FnR7ZfKiN
         mdQdqGmHaC14vzZ5PekyRLsxRGp7QG4NZmIs75OVIlmqaPecGHF+YzjTsvhgYcjRhb+m
         Yf7KBKdt9zGKxFrVsrVeP2Nax5LHYLMae0cNK3sBTrQrvk2wC4FZ3k7sGGSmAzzKuu3L
         lQ60pfA9kDTgbju7Q4T9l7UcASYetDGVuyCl2/t81ZpZ/nKGTeSU2PmCfQ1bbUNFgpCs
         P4+w==
X-Forwarded-Encrypted: i=1; AL+hErGAmoIBqufN7AYtF9VpU8IjgDd7bSAgoQF86iAGtcnJSzJFrx3rAFQFLQUJxpTc589qFhxGmZ1FZNJ/thI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFcqgxEeRDSGNRUIRj1c5lmtjGbsV6iNsufxPuzm83IIgWhLJz
	K2+SlX3RXNaf7KHxDpeTYnMFESwhH6J9jloQ3FaHoXHPWk3LbzP72y4o
X-Gm-Gg: AZFdTZdxmsj3mIr1GpFTffHYqt61OoCKA8tF6zOh/kCSO1EZbAgPcOn+/VdCxy6Ebg/
	s7y/btj1WZH5yTc/UWWYkgGieiEBWXLq748h/Smvx6kmHm/2XptKYv0+v7wtTUw4I8uZANpwGfQ
	aQ78M/4U3GZGRiKV+yK7Cf7MzKlzVyUOMEITTPNXqi+u3q5OszOIJBYQyOo3EOp1MI+oitJKVCI
	JMurQBqJFho/T5n5nsB5JxKwKwupvU5fxc/M0RVxJ7mSCg5Uq0cJy3B1jurZ/2DWo01u1XtCBur
	vzRkmeOCSuRdaLQwgRjc8Ur9AR5wTb8phNYWNxeAlijgfitrA84RBemcKNFBCqcP0+l8ScGBgp6
	H6rTBdzwZpAUg9nte+Ifd8DRM6MJ7B5IWduJLSeRYm1GsLsRNwq7GbFXsG72Nd23JQHNfpZMLvD
	1LfsvtpvqWG93ojR6kiOpGu1lo/AHy7Awn03DcBGE4g3p2r99RwrBXL4fsTfNk2PQsVhF92I6cR
	cz0fpnWLBLiHpPFbiXtZVlewN2SDz0ujajQL51uLTiefN2ibS9MevZA3VQG2AC2DZ57PgGYHkFg
	L+H6kB8y4kuPZpE2CcXTH6M4S1NePJr2wkuzy35560jEgLC4goV6qE0DAHaYhVh4XbyajaoaKNC
	nNZjFHLPplODD2yHdtwpf6Mays0DmnqhFm9uLzheaYAkI5IA1zmrlOlzWKyqUHg==
X-Received: by 2002:a17:903:350d:b0:2ed:3057:4f79 with SMTP id d9443c01a7336-2f4a92b4865mr9090415ad.20.1797090511733;
        Sat, 12 Dec 2026 07:48:31 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm4994275ad.16.2026.12.12.07.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:48:31 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] nvmet-auth: fail the transaction when the hash was changed
Date: Sat, 12 Dec 2026 22:48:01 +0700
Message-ID: <20261212154801.1981-3-ihopenre@gmail.com>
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
another one by the time the reply, the Success1 request or Success2
arrives.  These are all the places where C1, C2 and the session key are
used.  Success2 is the last message from the host, which does not read
a Failure1 after it, so a mismatch there ends the transaction with
Failure2.  The buffer length for Success1 is checked against the hash
of the transaction, so that the host gets the Failure1 rather than an
"invalid field" error.  The check relies on ctrl->auth_lock to keep
ctrl->shash_id stable while a command is processed.

This was found by code review with the help of an AI coding assistant
(Claude), which also drafted this patch. The out-of-bounds read was
reproduced under KASAN over nvmet-tcp on v7.4-rc3 and no longer shows
with this patch applied.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 drivers/nvme/target/fabrics-cmd-auth.c | 35 ++++++++++++++++++++++++--
 drivers/nvme/target/nvmet.h            |  1 +
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index fe068dd5d450..b9a40a08f44d 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -43,6 +43,15 @@ void nvmet_auth_sq_init(struct nvmet_sq *sq)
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
@@ -379,6 +388,26 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 			NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
 		goto done_kfree;
 	}
+	/*
+	 * The challenge values of this transaction have the length of the
+	 * hash they were generated for.  Any queue can make the controller
+	 * switch to another hash, so do not go on with a different one.
+	 */
+	if ((data->auth_id == NVME_AUTH_DHCHAP_MESSAGE_REPLY ||
+	     data->auth_id == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2) &&
+	    !nvmet_auth_hash_unchanged(req)) {
+		req->sq->authenticated = false;
+		req->sq->dhchap_status = NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
+		/*
+		 * Success2 is the last message of the host, it does not read
+		 * a Failure1 afterwards, so end the transaction right here.
+		 */
+		if (data->auth_id == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
+			req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE2;
+		else
+			req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE1;
+		goto done_kfree;
+	}
 
 	switch (data->auth_id) {
 	case NVME_AUTH_DHCHAP_MESSAGE_REPLY:
@@ -477,6 +506,7 @@ static int nvmet_auth_challenge(struct nvmet_req *req, void *d, u32 al)
 	req->sq->dhchap_c1 = kmalloc(data->hl, GFP_KERNEL);
 	if (!req->sq->dhchap_c1)
 		return -ENOMEM;
+	req->sq->dhchap_hash_id = ctrl->shash_id;
 	get_random_bytes(req->sq->dhchap_c1, data->hl);
 	memcpy(data->cval, req->sq->dhchap_c1, data->hl);
 	if (ctrl->dh_tfm) {
@@ -503,6 +533,8 @@ static int nvmet_auth_success1(struct nvmet_req *req, void *d, u32 al)
 	data->auth_id = NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1;
 	data->t_id = cpu_to_le16(req->sq->dhchap_tid);
 	data->hl = hash_len;
+	if (!nvmet_auth_hash_unchanged(req))
+		return NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
 	if (req->sq->dhchap_c2) {
 		if (!ctrl->ctrl_key) {
 			pr_warn("ctrl %d qid %d no ctrl key\n",
@@ -532,7 +564,6 @@ static void nvmet_auth_failure1(struct nvmet_req *req, void *d, int al)
 
 u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 {
-	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	u32 al = le32_to_cpu(req->cmd->auth_receive.al);
 	u32 min_len;
 
@@ -546,7 +577,7 @@ u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 	case NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1:
 		min_len = sizeof(struct nvmf_auth_dhchap_success1_data);
 		if (req->sq->dhchap_c2)
-			min_len += nvme_auth_hmac_hash_len(ctrl->shash_id);
+			min_len += nvme_auth_hmac_hash_len(req->sq->dhchap_hash_id);
 		break;
 	default:
 		min_len = sizeof(struct nvmf_auth_dhchap_failure_data);
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index fbd28c7177ec..de8a75b487e9 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -170,6 +170,7 @@ struct nvmet_sq {
 	u8			sc_c;
 	u8			dhchap_status;
 	u8			dhchap_step;
+	u8			dhchap_hash_id;
 	u8			*dhchap_c1;
 	u8			*dhchap_c2;
 	u32			dhchap_s1;
-- 
2.53.0

