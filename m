Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762725;
	b=KjGcmSLocsSp69wbsoMjEZ/+cOSwYS9KkCJ99Rw8rQVM0XuVGQUjH5kE8ogJAVv0jz9g
	 Ig1nRwC+sgJjz+NrBUvX7ju3SogMbSsORkrH/OP+Iq7FtQUeWASqH+wRuhWj5Y5bG8/oN
	 JhCdgHYIiRy8ifVk27LPzCC2jLvfuaO+nXEPkXdT0MCghoo5+DLC7SRcVxamie6DiZtMD
	 FLs6/Omrp3XtBsy9YJbtqOy8lbcsChiPoHnAyU4hTOyiccC/aK5J0T3T4+QugnrtwwEqo
	 Hd5Xvzsyl46f5RpnFu7kVbZ2IfdELe1hEwIGAsJdrAkpJpnpXJNX2nTuXnHI+PWvR3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RuTmR+eFlJEYiVB1GbEDertRbHRE+a6BCSMZcIAnAiY=;
	b=OgzP6uT3E81JAW4K0xqRlbKTzcP+OSZ6WMXDx3DVv/7nRCa+9sQHqkRezqdeEzGeUKMB
	 JGx2V7iloNgrtDHlLi4SiKQ3DRygHbIxsTYJA3xQ+V1vtZfEFxiZLZ8OtA4AcJV5enpyi
	 ecEStgfB0CyWW8B7vFM4C2lgikMKzWZWQNkSLOQTJwEAkL+ZutdaAYi37p95I/GntBzDj
	 HPpTqCujQ+Dm0iYCaX3rQAJaIdsJ1zEcfWcXy++ANzq62tiPXzopF1COneV+ChmygcMyY
	 4PGz5gUhxNkFIkCQ1UdRL2PbROgD1xNkcb+3OUwMaqkJzXcwae0j7kXNFq8NBlVRP2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAY4M+iw;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBEA0606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBEA0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAY4M+iw
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so6657195e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762723; x=1799367523; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RuTmR+eFlJEYiVB1GbEDertRbHRE+a6BCSMZcIAnAiY=;
        b=vAY4M+iw92uNbPC0X1nBpBcnqQBKnxBfaeFr5GdxXvouEcTxLk+uG0inoL6e29TDKf
         oPdydICTtIKjL8ZSwzbqoUIFG3il1hgu40YPJb1XK/OXvoUv0IJJ+Se+w9SgPHwWYyq/
         JVCusd9XQzk5cE9AVJ2p81co6vDMzAOmkXuaAmlHy2VB87bUale/DnTXcauC3wN1tfdF
         pehZkUGG2Zr9Q6aQe7ezR98nrnSHwyR1Iusa2XTFbOhJctRmdr790WvnQ1TA06KQ/5LZ
         96F/YEH8P1+LTH5DGsUEeq5V+dbGeI7rTLlzrzuxzzMM666Y6atWOq7b3pQVtFQVznsr
         obVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762723; x=1799367523;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RuTmR+eFlJEYiVB1GbEDertRbHRE+a6BCSMZcIAnAiY=;
        b=hIZg4viZa2gSfPymkSa6FHSjoH6DhamhEzjaHr4861hrsoUenwJRG8U4GLO7YqWHK7
         74VCB349mZrIc2DatSH/9lTipIA6soIGMV0ge78DEsvIDobKSuGAGP7cs36XXs1RJXM2
         3iTilWMfMN9q+FTil9ssBwgKtFkMUTjlNnhCGXw/0dfCGUfyIrjlzKff1krWRjktzSzt
         jiDHMNXJ2GEM5ioqqa9sV0pUFfErz9wyUwQLnp9bLTVZiOuGBpvY7xJCJ0Q78n/OBw0D
         NHmyIBDSr9H1f2Q1Kku3o3St/pMYpzgFoTQ9mnKgiTwLDyHl/bQRl/O4wTEZiB7tAsAh
         pfKw==
X-Forwarded-Encrypted: i=1; AL+hErHNHbcNaLxi8V5WFC//06CeEYtd9LA4EBuyl9UPHkeuXQEWD/1+60C5BZUpa/4qPcUGI8dP9AmljCHUaTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZYOg/6svExiq1yesGwdQurGu/y6xdUm6jdWeJmBje2tnO+2VL
	3Q8A/KkunDg/KPqxw5RK9G+hYr1xnY8tE54DvQnvcWQZyl4g4ugy1lv1
X-Gm-Gg: AZFdTZfxz+Bvlz0n85Ol3K/T0WJ3dOCc1RunIEEyyMTSJmcK5Ng0Z6TZhLCEI6dhl33
	OCYXU7CM/aDcEd8XOcUyGnnWTI3Vx+l38CeGKbFRYJmULRTpqaP7W/njf/O9J98AzsnKLPW488c
	JGBKb4aKAnoK+MNMT1S2uMSJ8SE3FRrehKGJY/z87ZUqdyIsDrKHz3LURoYXihdFf0H+Q2DUhDs
	yav811BCqneLfttWuElkKvZJrXVYx0lCNZu3PfuCNlZ1T1h0vNMqAmuyUZtMZU8j1X1MuC6tEsl
	60TaZjRNvUZzBU1MbUdwFU58HmsLSi5k3C64l6SaZEVQgZO/J6kDDM7zrcJqg+vg0Ewbj66kedm
	ks6P8QC8Zl8pB+3xvTSSV4ebK5x21hwykZrO1Q70xGwdmuSaKkf5cO2cQx1Lu91qdJ00tzwXjeF
	6H8tfz+wwTj4sYcRjESzH0eKCJtsiQVKvrFz88+8vrk1KnyG1xDHzGpb3dpWUEiKBKaUEo60LO/
	IJZXGU6abfWRx3kW5Yaw8uMu1unt2hYIgOL2HFTzvYtX/jnFl3H6nuhyuKlfURFB4ynodKyS7XI
	QUdug2qKIM9tPcWFTv2gDPUCrwiBOHwHL81ToxA4wRul4Wxq/dRJhAGXqQ==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bdcf8911b6mr487136075e9.10.1798762723112;
        Thu, 31 Dec 2026 16:18:43 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm419587815e9.1.2026.12.31.16.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:18:42 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:18:37 +0300
Subject: [PATCH] IB/rdmavt: bound num_sge of receive WQEs from user space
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-rdmavt-rwqe-num-sge-v1-1-8b8a9a42e190@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2MD3aKU3MSyEt2i8sJU3bzSXN1ioJIUw0RLS8skY4OkRFMloM6CotS
 0zAqwqdGxEH5xaVJWanIJyCil2loA+BbjGHcAAAA=
X-Change-ID: 20261230-rdmavt-rwqe-num-sge-d1a999b30ba5
To: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762721; l=5481;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=uVpUryVNeAUVc1er0kmHBx8AlRzSD/u0Va3ytG21QTg=;
 b=RuPgc7pAWaC/VQ6bRFSaTAcyHmJZ1h4ysvwb4su04XKQ3yySH/vBfcYxs9wRiOLYAkRGUSerA
 dKESraGPGSpA0yof+bbioZa0BDTXnfh9h1XhhRqp91aNk7ajx/7wVlo
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

For a QP or SRQ created from user space, the receive queue is a
vmalloc_user() ring that rvt_mmap() maps writable, and the provider
library posts receive WQEs straight into it. init_sge() then walks
wqe->num_sge entries of such a WQE and fills qp->r_sg_list, which has
room for max_sge - 1 entries, without checking num_sge. num_sge is a
u8, so a user can make the receive path write up to 254 struct rvt_sge
past r_sg_list. The SGEs are also re-read from the ring after
rvt_lkey_ok() has checked them.

rvt_modify_srq() copies the same num_sge entries from the old ring into
the new one when an SRQ is resized, writing past the slot and up to
several KB past the end of the new ring.

Read num_sge and the SGEs once and reject WQEs with more SGEs than the
queue was created with. rvt_post_recv() already does this for kernel
QPs.

Fixes: 832369fa6410 ("IB/{hfi1, qib, rdmavt}: Move logic to allocate receive WQE into rdmavt")
Fixes: b8f881b913f3 ("IB/rdmavt: Add srq functionality to rdmavt")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Any process that can open the uverbs device of an hfi1 port can reach
this through the receive ring it posts to. Based on current mainline
(f69035c81d). No reproducer was run and I have no OPA hardware.
Build-tested with LLVM=1 W=1 and INFINIBAND_HFI1=m.

The rvt_cast_sge() helper loses its last user and is dropped; the SGE
is now copied field by field into a local struct ib_sge.
---
 drivers/infiniband/sw/rdmavt/qp.c  | 47 +++++++++++++++++++-------------------
 drivers/infiniband/sw/rdmavt/srq.c | 12 +++++++---
 2 files changed, 32 insertions(+), 27 deletions(-)

diff --git a/drivers/infiniband/sw/rdmavt/qp.c b/drivers/infiniband/sw/rdmavt/qp.c
index 3602b9ff21..43e91e4ecb 100644
--- a/drivers/infiniband/sw/rdmavt/qp.c
+++ b/drivers/infiniband/sw/rdmavt/qp.c
@@ -2239,29 +2239,14 @@ int rvt_post_srq_recv(struct ib_srq *ibsrq, const struct ib_recv_wr *wr,
 	return 0;
 }
 
-/*
- * rvt used the internal kernel struct as part of its ABI, for now make sure
- * the kernel struct does not change layout. FIXME: rvt should never cast the
- * user struct to a kernel struct.
- */
-static struct ib_sge *rvt_cast_sge(struct rvt_wqe_sge *sge)
-{
-	BUILD_BUG_ON(offsetof(struct ib_sge, addr) !=
-		     offsetof(struct rvt_wqe_sge, addr));
-	BUILD_BUG_ON(offsetof(struct ib_sge, length) !=
-		     offsetof(struct rvt_wqe_sge, length));
-	BUILD_BUG_ON(offsetof(struct ib_sge, lkey) !=
-		     offsetof(struct rvt_wqe_sge, lkey));
-	return (struct ib_sge *)sge;
-}
-
 /*
  * Validate a RWQE and fill in the SGE state.
  * Return 1 if OK.
  */
-static int init_sge(struct rvt_qp *qp, struct rvt_rwqe *wqe)
+static int init_sge(struct rvt_qp *qp, struct rvt_rwqe *wqe, u32 max_sge)
 {
-	int i, j, ret;
+	u32 i, num_sge;
+	int j, ret;
 	struct ib_wc wc;
 	struct rvt_lkey_table *rkt;
 	struct rvt_pd *pd;
@@ -2273,16 +2258,30 @@ static int init_sge(struct rvt_qp *qp, struct rvt_rwqe *wqe)
 	ss = &qp->r_sge;
 	ss->sg_list = qp->r_sg_list;
 	qp->r_len = 0;
-	for (i = j = 0; i < wqe->num_sge; i++) {
-		if (wqe->sg_list[i].length == 0)
+	j = 0;
+	/*
+	 * The WQE of a user QP or SRQ is in a ring that user space maps
+	 * writable, so read each field once and bound num_sge by the size
+	 * of r_sg_list.
+	 */
+	num_sge = READ_ONCE(wqe->num_sge);
+	if (unlikely(num_sge > max_sge))
+		goto bad_lkey;
+	for (i = 0; i < num_sge; i++) {
+		struct ib_sge sge = {
+			.addr = READ_ONCE(wqe->sg_list[i].addr),
+			.length = READ_ONCE(wqe->sg_list[i].length),
+			.lkey = READ_ONCE(wqe->sg_list[i].lkey),
+		};
+
+		if (sge.length == 0)
 			continue;
 		/* Check LKEY */
 		ret = rvt_lkey_ok(rkt, pd, j ? &ss->sg_list[j - 1] : &ss->sge,
-				  NULL, rvt_cast_sge(&wqe->sg_list[i]),
-				  IB_ACCESS_LOCAL_WRITE);
+				  NULL, &sge, IB_ACCESS_LOCAL_WRITE);
 		if (unlikely(ret <= 0))
 			goto bad_lkey;
-		qp->r_len += wqe->sg_list[i].length;
+		qp->r_len += sge.length;
 		j++;
 	}
 	ss->num_sge = j;
@@ -2400,7 +2399,7 @@ int rvt_get_rwqe(struct rvt_qp *qp, bool wr_id_only)
 		RDMA_WRITE_UAPI_ATOMIC(wq->tail, tail);
 	else
 		kwq->tail = tail;
-	if (!wr_id_only && !init_sge(qp, wqe)) {
+	if (!wr_id_only && !init_sge(qp, wqe, rq->max_sge)) {
 		ret = -1;
 		goto unlock;
 	}
diff --git a/drivers/infiniband/sw/rdmavt/srq.c b/drivers/infiniband/sw/rdmavt/srq.c
index 8122b46ed4..83003da374 100644
--- a/drivers/infiniband/sw/rdmavt/srq.c
+++ b/drivers/infiniband/sw/rdmavt/srq.c
@@ -194,12 +194,18 @@ int rvt_modify_srq(struct ib_srq *ibsrq, struct ib_srq_attr *attr,
 		p = tmp_rq.kwq->curr_wq;
 		while (tail != head) {
 			struct rvt_rwqe *wqe;
-			int i;
+			u32 i, num_sge;
 
 			wqe = rvt_get_rwqe_ptr(&srq->rq, tail);
+			/* the old ring is user writable */
+			num_sge = READ_ONCE(wqe->num_sge);
+			if (num_sge > srq->rq.max_sge) {
+				ret = -EINVAL;
+				goto bail_unlock;
+			}
 			p->wr_id = wqe->wr_id;
-			p->num_sge = wqe->num_sge;
-			for (i = 0; i < wqe->num_sge; i++)
+			p->num_sge = num_sge;
+			for (i = 0; i < num_sge; i++)
 				p->sg_list[i] = wqe->sg_list[i];
 			n++;
 			p = (struct rvt_rwqe *)((char *)p + sz);

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-rdmavt-rwqe-num-sge-d1a999b30ba5

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

