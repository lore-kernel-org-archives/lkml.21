Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102278;
	b=cbzzaKemOAVosnI5SrZEEJrQuxDEGpDuBiIqewobBG1qgz5eB4p0cEiyLOwgjqU4lhvX
	 qQG53YaiAb+bqBqUOz2oBO3j5t3D7jPme1s1oI8vamH0IO7C7IqMxMkRSz8v5TsSbThhW
	 c/CIynlI9c9noIQqs7I0xhLzigsyTzAxH6lZ+k4qqHaJM6YcvikjWtU8kzN0PAW9bclk0
	 vZpMyhabX7Gv4WUyZs+O5txGTHJdSOosLlkV6ZS7cuOVzjve41UUisYkl8Wnfr2RugJ/X
	 v0IyPlZUC/2LFj0HwaabK/cMLoKl8iWbvL+6pAZBD98p2KZdwyfF9bzVIw6FxgPAwAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A164FtDY0JBH/aIsxIKdKUhku3KItMd7hAWzzA8CasE=;
	b=laa5cxxczScmGWfPqO2yGFRdWHqOjwK43OAJ/0W+berPLU+h+pEe4WcyRwMjOV/7Jv/B
	 1VoFlDY+7Kkx+C/Yll5NqUkuZ1yO9Js2p7FowVeyup5Xi/9ccExxxbcAl/4k/7Gcv0DJz
	 VO9Z3BpmsOH1FWdyDv4u2XNKPqjjG46q8J5V9OaNcS3+A9jQkwXrMKN/4t+wHiP6k+HCX
	 pa20f75FSHnUSOwc1GY0bzq/FZW8jIEo9dJKrSpwHcblby2sjCPI/i6T8gn1paYH9LxdE
	 IVERfGRYvVpVtUFd6G8komUU82UUIsjIWbLi1Vb+YnfvGbO9bA9eBJduFlWNnjwME2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2+4lZPn;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68319606A33B
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68319606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2+4lZPn
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3866a784546so2636716eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102277; x=1797707077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A164FtDY0JBH/aIsxIKdKUhku3KItMd7hAWzzA8CasE=;
        b=q2+4lZPnbNnuKSkTO5Xoc4vT4pgvK4t+oEu9ReA3eUwR0rZlYWHlvd6ABD+uokf7Uh
         TuoSi8Y4/2hxTYbAKyMUf8OjBRJFxy+XBk3/pY8TXA6kSm/IwyPY00SQWxoionpnFfJL
         ceC0xHZwmjaYwAxammzpollwJUHfUL4o6+YStpOalf61TXWRDkw13mP98OtGVpyLQFNr
         McKNk8jIiAhnFq4W4rzcrt4u+PV37utIYRF+ZUEpssEJVClpnH33nliV+Z40/wKxI09v
         xN5qOjlJaxH4l5Bjj+fYUFNk1qjG+o2qLLtMfTDo0UUqF1h5XKfgATQwpLTdXDxRWUj8
         0FZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102277; x=1797707077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A164FtDY0JBH/aIsxIKdKUhku3KItMd7hAWzzA8CasE=;
        b=lATA1oMnhPKQtamoSmAlm7KxXZyKsX7Im5CUdEdRlIBZM0N7MwaAqKiw1+QwtdPMji
         tTOsY8yp1riQdNHEMPpZok9PwsjOzLsaPQ+G4TUmMg9Tvor9qdkZY+uncTO0g35/vrtx
         XzSKbaQxU7x/RhbFa/sOzlnjuxVldQGS/K2uOuChgXWhrMjusr3DHMX7Sx28FfJ1d8A7
         ieTXAwJUmW3GOzbFX39s8WUmLP5Nnw/5xzOcfFT9v5PaOQMSzQXjwf2ZkM2629qfe0gn
         foEQq5yJjE9VIfv1n0khy5Jc7yTTsJfAmxp19ARM4hxl24zsLp4DnkSYV/Lg5dgc0MS4
         5c1g==
X-Forwarded-Encrypted: i=1; AL+hErG3MKbS9TI8g79GHc/M8nIBMxpvwbUiAtJR4x4arxnJd2brjif8P5cKLN4MAQLmf2BKBUEApfiFFDmd4GI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwAOz87V4QjbmTc46u5Xw5HJTZlFcOe0Rok31WXy2xmCwfjLf/
	ChdT9dDfR8mmKVdxDbpNcH9hHBBJX4GVc7Xd8iKsP/blzsAM1THNHdJO
X-Gm-Gg: AZFdTZc6sKvi+bdV4X3oP2a9x+uXmYOFzvD4vkxGNikC1fsDPmI4+ChuodfmJgVMJ6r
	cwJQPQQIT/a+9u4phuO88qcWXhD66hnhOo6ZyNIc8hQYW5UOSGBOpL9l6lnCSRXrgZGL7SUQg7c
	b7tdM3Nl3Zr7BjRttnGtAES1H6KOdiGpaQS8f1vq6NIr7wePPzCJ9cjwuC+qvpTKE9P6DImfobF
	uEmI/ovbRF5m7CoY0LkISAC2IrhDEj2w+G4FSJsMi8VILi2a7hEn48pYUJ4IkqzWzjALOyFuFe3
	vRVpcLXyO1fGoJ9SaIRuxaghfhXj75E2Y7CaLqyYjYmg8YCWQtDFA3EYDvf0Tj+0CyOetgcu/E1
	hChWMucrHrcX2Eo2O3r6zALZpny5PpX0nbL6UGtHH77fZThC1TeYFumK06QDHnrvCyqU04b3VYS
	gFUcvA0EkvcS/Q1m9ebeJeZO6/VL2WpexpfXYzdaQegcq0NnFDL1fI4XPSW/9HwO3U4EHy2gBc+
	18YBKO7JvnWUu3NCpDPCPepzU2kZf+YXGDL10CFgNhVnwHr/D+L40XI7lA4bQNtTZuvCyOip1Xx
	LZSfdIN7VP5KOczuneRbeinnKzZUO+JmrwBa4aoVpHgJTxi/jGLxEXdhC3O+kJPBngU9alXZxe3
	sKGHlQQ9laU3JSFiql5+VgdLQNT4LfCAXloFj308i9Uc7lBQYlLYV+3I=
X-Received: by 2002:a05:7300:fb8a:b0:387:4e5c:397d with SMTP id 5a478bee46e88-389f6315e6bmr2951945eec.11.1797102277271;
        Sat, 12 Dec 2026 11:04:37 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm9701414eec.23.2026.12.12.11.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:04:36 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] nvmet-auth: fail the transaction when the hash was changed
Date: Sun, 13 Dec 2026 02:04:17 +0700
Message-ID: <20261212190417.45849-3-ihopenre@gmail.com>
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
index 7b35757c00dc..88793a584b79 100644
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
@@ -381,6 +390,26 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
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
@@ -478,6 +507,7 @@ static int nvmet_auth_challenge(struct nvmet_req *req, void *d, u32 al)
 	req->sq->dhchap_c1 = kmalloc(data->hl, GFP_KERNEL);
 	if (!req->sq->dhchap_c1)
 		return -ENOMEM;
+	req->sq->dhchap_hash_id = ctrl->shash_id;
 	get_random_bytes(req->sq->dhchap_c1, data->hl);
 	memcpy(data->cval, req->sq->dhchap_c1, data->hl);
 	if (ctrl->dh_tfm) {
@@ -504,6 +534,8 @@ static int nvmet_auth_success1(struct nvmet_req *req, void *d, u32 al)
 	data->auth_id = NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1;
 	data->t_id = cpu_to_le16(req->sq->dhchap_tid);
 	data->hl = hash_len;
+	if (!nvmet_auth_hash_unchanged(req))
+		return NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
 	if (req->sq->dhchap_c2) {
 		if (!ctrl->ctrl_key) {
 			pr_warn("ctrl %d qid %d no ctrl key\n",
@@ -533,7 +565,6 @@ static void nvmet_auth_failure1(struct nvmet_req *req, void *d, int al)
 
 u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 {
-	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	u32 al = le32_to_cpu(req->cmd->auth_receive.al);
 	u32 min_len;
 
@@ -547,7 +578,7 @@ u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 	case NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1:
 		min_len = sizeof(struct nvmf_auth_dhchap_success1_data);
 		if (req->sq->dhchap_c2)
-			min_len += nvme_auth_hmac_hash_len(ctrl->shash_id);
+			min_len += nvme_auth_hmac_hash_len(req->sq->dhchap_hash_id);
 		break;
 	default:
 		min_len = sizeof(struct nvmf_auth_dhchap_failure_data);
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

