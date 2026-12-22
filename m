Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980028;
	b=P9Lo6s9zBWYiU/2sbfvvmNg0ffPQJfh8X8CJ4okK07Zqa6vCw82Dzn8swi+oIiBco+N+
	 Qv78dTfDwLbftCVdoVSa4dpzbRjQhhe8GJgXjayHNuOg+vhnUY07GQ5Z8GJthiRcvvJye
	 O5/17Uq1ugN8ROcAtPPmWTLq0eDB/mF1EpjyMPTXaWid8dGw0ny9oH6cISmxbK8RPog4h
	 r5CCycIIKV0j83LX2SpQgaT5ucnBX+yU9LGV84I7hv9CCXS6545MrV3lC2M2JfpThXsmU
	 act0lgqx3laD08S/8owcCCo7n4mvA/kJHT1YTiPDSXKAZLLDyURPig4PH9M8aUTNfoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+2k0lhxXrLtwTWvUcGxnW492/lRKA5hcpO7CHpAun4c=;
	b=dfseGOAiFhyn/aFGyc72SVppcrorRPiyo9luC+Mqg5mFZ3lglbOyo4+3Zc2uBysuoHvg
	 UkeD7V92JbedakwviuuwR6lNKZYYIujaBwG93y0kfT9k0/yFiAcbwPSLfvbwvO8jeuO49
	 gvrvD0qekz6QSBSu0v/V3vvXoW0gYm6jwIXXbSQqGjvwkd4gHSmIDkiWue3FQ3LBbtzB7
	 7kVGDTEog13DB6nEiCGYJyTbxSY0FJPjKyPSyozPh4piJCCg2BK6QeSiEnSgeIogXUqbK
	 Pecalbah+dG9G7oMegG2y+52ukNWwGKJY62554k4agAnDobb+Ci7G5fYHKB8Ohho6zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TACU3ZlC;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257E9606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 257E9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TACU3ZlC
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-560203069c7so11742271cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980027; x=1798584827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2k0lhxXrLtwTWvUcGxnW492/lRKA5hcpO7CHpAun4c=;
        b=TACU3ZlCCNW0vAzx62Pm5PZASkz0+O9MqshkDuO1dMWsJQnl+DMWK9yqxBzRpYhYfn
         gyLRAVeyeVYyp+bzzqcDnHNTQOgXWFFDGeB68FTEx/k9DiyRzpkedtRnhx8GF4yQtKOM
         n90IjQm0T8gE00z3lXXCDHin3M3YnI/oQPHkZCYfrXbGJCRLFHP94Yl+g30mG2f3KtMR
         T3BevgiRW+GWcM2zNx4RJJhAMZGKtdJwx5qFlnH0bfRpCjiRiCkNtbKqA3lL0mjthaOr
         TxwfyvMmjG0QgoK+qawGGDJEZrJTzwRmSqVdkrJ0zFRaqeE+yhRxGjiwEc7vdmoH2QHA
         dh5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980027; x=1798584827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2k0lhxXrLtwTWvUcGxnW492/lRKA5hcpO7CHpAun4c=;
        b=RM4/8+fKkqlLeY0iEvqC8iCefbsY1nJJzt8WBPd/DdUU7bY+SqSddhv/pJ25NZYVbZ
         v4qnEVbGthcSVvyDoz8ZxxgSBrW7YeCMXir6/RwYe4Z80zoeLbuakMYhI3bNcDlHWRqm
         MntL0XyWEwt8W5mbU6BZmhQgObVemcpI9rXha/W17jBHJvvhiJltUmOPjxQeoQFuMTPb
         4YC1oBAryI2hJnkoOqsAwXssWCTOuGPyIJsH7zKpRNrIDydJvxBk9Bq2O9zLUlIKLuq9
         8EZU4RyI7fcOyplTOtmTSvTGZJWZyuIZmtPAH9Wph1GzHfw3j+g4PwCrmidfRwGM1I2V
         D/lg==
X-Forwarded-Encrypted: i=1; AL+hErFAaqw6awlEpnFhkPKrMYwEm0fFFdLAVAsAg72nKbARryaPOMObyXm4ttXSlfiAfBATpixTfvUJgXc39zg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi4qWHHPMEOS+1r7pB4S5IBIzWNcD2WoiEJG3ZAicPcAmX9VkC
	2JrhotZBR/TjvArg59OX1fYAgFa5AYov5R9yZx1vggQrGtzml7P6oV7x
X-Gm-Gg: AZFdTZfzG01GTeF1xduHWBc8A2LLvJpqZpZSua6R/ESr1IQ4pirY6+lD6NYYMmfHwpG
	5UMzre9MB7KBnl42T7hyJy3zqVFuX6N98tvmgTTT85KxgKjvjfKt1WIWiRLlShG3WAv1dC3u9XD
	O+W2SnlIkWDVepBEqK6yBGJ8xi6Qu06xCTild8D114BitoYewxQjIJjAEq1pZjN632C9k9NCBGI
	lZHrE3rB0Bzo3e3Y7F6EAIkR8XE+EnQxIN6g1eSPWqI7gljzJeB9pLahgqLsGmhBnW4B8h8T/57
	O6AeiQFHseAtvWX7ckNYEizvjEcO/W81qqE4FNw/8oA27/Zj8PHDsN980EzNH8hjMQStkObiOQ4
	4/TaWL9CW9whG1ME4JgAwAO3JP0lE5jkHy8sdOc3kaSWcDctmWf7QeMX5vGqR0dgtpA86noWamj
	hXG0pCQbAIVLbzz3bp3PelWOik1Muvb9vhX47vw39FZJmdbYGKQitkgyJQmgncV5kahJeL8R8q9
	duRgZRYf0Xyj96YvkEGnfcRkemwUgtH6GAJTh6A4MQscjT1DZvdz9FFZsAiYK8xxPPo19hHe3Vd
	B/9PfTeHBgPxy+Pn/Yzgm3/HfqMbt2jNLYJzsgNc2REVMPNz+/5+fycJQHOXBE9RiiI44SD7L+C
	g2rUsmqph1CBUko4jdYZ725Vq6uLR4siwFTakSa9o4FJFqrMee9BJz3C/
X-Received: by 2002:a05:622a:60a:b0:560:2391:3d93 with SMTP id d75a77b69052e-5608f472b04mr68701891cf.37.1797980027173;
        Tue, 22 Dec 2026 14:53:47 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be11020sm70639651cf.10.2026.12.22.14.53.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 14:53:45 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Bernard Metzler <bernard.metzler@linux.dev>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next 2/2] RDMA/siw: Handle message lengths above INT_MAX
Date: Tue, 22 Dec 2026 14:53:40 -0800
Message-Id: <20261222225340.72928-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261222044323.48920-1-evanfengff@gmail.com>
References: <20261222044323.48920-1-evanfengff@gmail.com>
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

siw_check_sgl_tx() returns the sum of SGE lengths as an int. A valid
2 GiB RDMA WRITE then appears negative and fails with a local QP
operation error. siw_prepare_fpdu() and siw_check_mem() also narrow
message and SGE lengths to int.

Use unsigned lengths for those checks and reject SGL totals above
the advertised u32 message limit.

Fixes: b9be6f18cf9e ("rdma/siw: transmit path")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
QEMU: 2 GiB WRITE failed before and passed after; remote bytes checked.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/sw/siw/siw_mem.c   |  7 ++++---
 drivers/infiniband/sw/siw/siw_mem.h   |  2 +-
 drivers/infiniband/sw/siw/siw_qp_tx.c | 22 ++++++++++++++--------
 3 files changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw_mem.c b/drivers/infiniband/sw/siw/siw_mem.c
index 2a08817d3cce..d7ac3ec9bf42 100644
--- a/drivers/infiniband/sw/siw/siw_mem.c
+++ b/drivers/infiniband/sw/siw/siw_mem.c
@@ -132,7 +132,7 @@ void siw_free_mem(struct kref *ref)
  *
  */
 int siw_check_mem(struct ib_pd *pd, struct siw_mem *mem, u64 addr,
-		  enum ib_access_flags perms, int len)
+		  enum ib_access_flags perms, u32 len)
 {
 	if (!mem->stag_valid) {
 		siw_dbg_pd(pd, "STag 0x%08x invalid\n", mem->stag);
@@ -153,8 +153,9 @@ int siw_check_mem(struct ib_pd *pd, struct siw_mem *mem, u64 addr,
 	/*
 	 * Check if access falls into valid memory interval.
 	 */
-	if (addr < mem->va || addr + len > mem->va + mem->len) {
-		siw_dbg_pd(pd, "MEM interval len %d\n", len);
+	if (addr < mem->va || addr - mem->va > mem->len ||
+	    len > mem->len - (addr - mem->va)) {
+		siw_dbg_pd(pd, "MEM interval len %u\n", len);
 		siw_dbg_pd(pd, "[0x%p, 0x%p] out of bounds\n",
 			   (void *)(uintptr_t)addr,
 			   (void *)(uintptr_t)(addr + len));
diff --git a/drivers/infiniband/sw/siw/siw_mem.h b/drivers/infiniband/sw/siw/siw_mem.h
index e4f3a5a4f81d..75201c4fd7d1 100644
--- a/drivers/infiniband/sw/siw/siw_mem.h
+++ b/drivers/infiniband/sw/siw/siw_mem.h
@@ -14,7 +14,7 @@ dma_addr_t siw_pbl_get_buffer(struct siw_pbl *pbl, u64 off, int *len, int *idx);
 struct siw_mem *siw_mem_id2obj(struct siw_device *sdev, int stag_index);
 int siw_invalidate_stag(struct ib_pd *pd, u32 stag);
 int siw_check_mem(struct ib_pd *pd, struct siw_mem *mem, u64 addr,
-		  enum ib_access_flags perms, int len);
+		  enum ib_access_flags perms, u32 len);
 int siw_check_sge(struct ib_pd *pd, struct siw_sge *sge,
 		  struct siw_mem *mem[], enum ib_access_flags perms,
 		  u32 off, u32 len);
diff --git a/drivers/infiniband/sw/siw/siw_qp_tx.c b/drivers/infiniband/sw/siw/siw_qp_tx.c
index 7190182f644c..7565f662a2d3 100644
--- a/drivers/infiniband/sw/siw/siw_qp_tx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_tx.c
@@ -705,7 +705,7 @@ static void siw_update_tcpseg(struct siw_iwarp_tx *c_tx,
 static void siw_prepare_fpdu(struct siw_qp *qp, struct siw_wqe *wqe)
 {
 	struct siw_iwarp_tx *c_tx = &qp->tx_ctx;
-	int data_len;
+	u32 data_len;
 
 	c_tx->ctrl_len =
 		iwarp_pktinfo[__rdmap_get_opcode(&c_tx->pkt.ctrl)].hdr_len;
@@ -722,7 +722,8 @@ static void siw_prepare_fpdu(struct siw_qp *qp, struct siw_wqe *wqe)
 			cpu_to_be64(wqe->sqe.raddr + wqe->processed);
 
 	data_len = wqe->bytes - wqe->processed;
-	if (data_len + c_tx->ctrl_len + MPA_CRC_SIZE > c_tx->tcp_seglen) {
+	if ((u64)data_len + c_tx->ctrl_len + MPA_CRC_SIZE >
+	    c_tx->tcp_seglen) {
 		/* Trim DDP payload to fit into current TCP segment */
 		data_len = c_tx->tcp_seglen - (c_tx->ctrl_len + MPA_CRC_SIZE);
 		c_tx->pkt.ctrl.ddp_rdmap_ctrl &= ~DDP_FLAG_LAST;
@@ -756,19 +757,21 @@ static void siw_prepare_fpdu(struct siw_qp *qp, struct siw_wqe *wqe)
  * @pd:		Protection Domain SGL should belong to
  * @wqe:	WQE to be checked
  * @perms:	requested access permissions
+ * @bytes:	total length of SGL
  *
  */
 
 static int siw_check_sgl_tx(struct ib_pd *pd, struct siw_wqe *wqe,
-			    enum ib_access_flags perms)
+			    enum ib_access_flags perms, u32 *bytes)
 {
 	struct siw_sge *sge = &wqe->sqe.sge[0];
-	int i, j = 0, len, num_sge = wqe->sqe.num_sge;
+	int i, j = 0, num_sge = wqe->sqe.num_sge;
+	u64 len = 0;
 
 	if (unlikely(num_sge > SIW_MAX_SGE))
 		return -EINVAL;
 
-	for (i = 0, len = 0; num_sge; num_sge--, i++, sge++) {
+	for (i = 0; num_sge; num_sge--, i++, sge++) {
 		/*
 		 * rdma verbs: do not check stag for a zero length sge
 		 */
@@ -787,10 +790,13 @@ static int siw_check_sgl_tx(struct ib_pd *pd, struct siw_wqe *wqe,
 		}
 		j++;
 		len += sge->length;
+		if (len > U32_MAX)
+			return -EMSGSIZE;
 	}
 	if (j)
 		wqe->sqe.num_sge = j;
-	return len;
+	*bytes = len;
+	return 0;
 }
 
 /*
@@ -827,7 +833,8 @@ static int siw_qp_sq_proc_tx(struct siw_qp *qp, struct siw_wqe *wqe)
 					wqe->sqe.num_sge = 1;
 				}
 
-				rv = siw_check_sgl_tx(qp->pd, wqe, perms);
+				rv = siw_check_sgl_tx(qp->pd, wqe, perms,
+						      &wqe->bytes);
 				if (rv < 0) {
 					if (tx_type(wqe) ==
 					    SIW_OP_READ_RESPONSE)
@@ -835,7 +842,6 @@ static int siw_qp_sq_proc_tx(struct siw_qp *qp, struct siw_wqe *wqe)
 					rv = -EINVAL;
 					goto tx_error;
 				}
-				wqe->bytes = rv;
 			} else {
 				wqe->bytes = 0;
 			}
-- 
2.39.3 (Apple Git-146)

