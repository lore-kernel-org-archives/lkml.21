Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228217;
	b=B2SHyu0yN6/8HdcykjPtrXEAKMztB3YdobthF/GS+WRLrUeufgc6Vgr3bZtq0+Jqk3n6
	 o2Vfo06vfcn/qe7gQEXZPfWxXkLc23WpbCQW27kAb8sstmuxfWHcxis0UgfTr4gvjgRF2
	 oiz10fu9uaqjuhUzW0K0xBqWOIzCLlWqNqf3we4UIoyJedG87XEsBW8Y4iUIKzKXbTj56
	 tL2/Xmd5GR6xq22D9gOAUrx6EuXg0Su/hNu4C6eNXmiGYiQv3JxZV3LETczykOfnUbSQL
	 D0dRvELn3DJzI4nrR40sS175ZA3IBLlnPMXNRgnOkR6+yCPAmJjAwiZP2a7DS0k/Dvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zKkoXycus4TK8yvaynG8BK7OOOawlUsD+ytEMVJb5RI=;
	b=TLaVG1cCHZNSHZJGYoYDju1fKMvIowcYeB6MODzz2/gV7840bev0dn7dJ9J3c7r5a2j9
	 V2IsXikqkCQJQEAlW2BO1IJ1oIuQdXdKrH11OK++eSWTyfeDsuXFPFRIb2IEiiGrenI/y
	 u5hXGfpuKW0ZsinthO0uEXxp0iYoTOat6gOCI1mAdBhL2ZPuuSLkALrRTjx+B0tY5RJB1
	 HwMn9W1QNtoubn0QPEigkAYBXsTQpeLHptRtqLh2ZqnWzichH4uDXdyWRSijPYoXq4g93
	 LuTMKFPfYqCedqiKaLuF951eC+1tu6g+qPqYQl+pTF7VlaoSAkjf51lMBoNsrKzRBBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLR8ioiD;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2EB606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2EB606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLR8ioiD
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so5146877eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228216; x=1798833016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zKkoXycus4TK8yvaynG8BK7OOOawlUsD+ytEMVJb5RI=;
        b=PLR8ioiDbOwNTgx7rtZ3LrcCxeQlolNF+AdYcy/wjCKBsqG1hK+x6a3pbQZyycruev
         ovHwnogJ+YO5Z9rROqnBX4Sz24ZUhm8cXbGsMUaOJ001MO0JHxyOQRyofZIeE/jvnS0E
         AlQ5cPNvDEZmSk1Bvb/W8gA8OTH2RKdTxQpODl0Myy+LNV0QVPMMUmYB/tCwf9rT6aFv
         kTDfXnCNgJkk5IVYxNgbp0wy2a/woFs07f22yvy6DttD81xfl843g9Oe9DT8XVG1Swm0
         nD6NfQtJa2mg2WP7bCW1wdSXeKnd7iCGTIq221I13dKgyKOobGIrJEiBCur4cj2Vm7oq
         YJMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228216; x=1798833016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zKkoXycus4TK8yvaynG8BK7OOOawlUsD+ytEMVJb5RI=;
        b=ApDf/mleSn1rduPnv9+/3opXnuJTzIYhSkcIRVLlJi+d7ycGNKn0Kvua9jwcJodKj9
         bMf5O4Ao91E3zbJrPloowjuN658jEEnz3GGJUfe/Peu33rrLK+8aM/Oa9WftFWgjiNdt
         5av4XmtcJeATZaZqAKa0xLc8NnLxYQfENNBx4BJNrAPvUA/pE8MjIQdsVs7TCibfFFJ1
         GEnWLOqyaWEGzFYcEwdjB2jFNST0aOyiy5ORbT3Ei82i+TmnU3HlZckLK6KZfFHaH5ff
         jCxrsDJF5BTc9U2F1HmnbGeHfy4SQr5wIwOALan/nEpQOR10siNYaSu1Jod/ATPdqqUI
         G/8A==
X-Forwarded-Encrypted: i=1; AL+hErHN/zIKiyxOv657JWniC8P18GcwB/woSEX7kLoJB7f8xe1iFZZ5E6BSs5GhvO/40sgeVee7goTl3QqXy7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXpiHcoXm5U+M59zeQROKpL0iEmwGJQycQYDlskWpRT3jEwjNP
	eVkhbzYoEvq5QyzkkPuHko2rd3lWDJSdYqJysNvbu3HwqfVdjCz4dCi7XfiDsvI4
X-Gm-Gg: AZFdTZfwTPU9MxsalEjyO1fhUSpHJ5MqoCcYqUl4dBrGr+askWZyoW7GLzCZCDSfQa9
	sAcGQ+O+sDE/c3TjK67DT15v/EV/6d8uYuqD1K5/8+YQs/sdX5VF3HU++8WysBwFQBXf9I5NJ5S
	TguwXQYQ/MuGXPshVDLKv9f8pdhaFLFrQk85O7DlT/Mh/vO35QUa7dczddy6OZkRhx3jh0IGbs9
	gPVHcMLmbjdXRn0+R699x/n7UqaxyvXtb9UYqF3qcbxnJVKdTqxaD20ztXQz7//QeIJBQXL/VG8
	32F84YEqycNTB/njAiL1aEsshdTN4We7GB+efc0GxPTK846bM2mgUUjFWPLxiss8JS3MRH1vFdq
	dDqu30EYfq4RhQR9s0L9W/V4LAaIAIhZP5Sxquj9r/trmfjemSTMxV0maFRID25324jNKKCAJUM
	SiSCfOiyg6yPWydFckhuYpmGyZ5LGj6NbWB3NbHhDgtzeZT0S/APSHr6sLyLPhBrwiAAxH+LG7j
	/giNejrPHSQtA1j5qiXRPfmiErECf+CepqEoFICLDrs4rD1j831Nz0+mnW5LoZJpNGdBum8WaLv
	VNS1MSQP7+pOcUTKOpKapbb4ifiXzX8lathEiewjkc7Fgasdr1rIQobaEfsez73wfLaC7TgyG3k
	1f6/0hl7mhrZzukNdiVzRmJBjvbNOlx7StH1kwMxIRHoIcK+1RQVV5iNKoMU0K44+JlTAP/pa+q
	BtSpMaT5/prhrohKfng6DZWsiDSuIMU8inSgKtXqD9hldh
X-Received: by 2002:a05:693c:2d8a:b0:38a:c23c:300b with SMTP id 5a478bee46e88-38b27aa673amr18417575eec.24.1798228215999;
        Fri, 25 Dec 2026 11:50:15 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm24729877eec.8.2026.12.25.11.50.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 11:50:15 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH rdma-next RESEND 3/3] RDMA/rxe: Set a completion status on the remaining check_ack() errors
Date: Fri, 25 Dec 2026 11:50:08 -0800
Message-Id: <20261225195008.54115-4-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261225195008.54115-1-evanfengff@gmail.com>
References: <20261225195008.54115-1-evanfengff@gmail.com>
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

From: Yifan Feng <yifan.feng@bytedance.com>

check_ack() returns COMPST_ERROR in six places without setting
wqe->status: a read response or an atomic acknowledge whose AETH
syndrome is not an ACK, an atomic acknowledge for a work request that is
not an atomic, an unexpected read response opcode while a read is in
progress, a reserved AETH type and an unexpected opcode.

rxe_completer() warns about a work request that reaches COMPST_ERROR
with IB_WC_SUCCESS and completes it anyway, so a response packet that
takes one of these paths completes the work request with IB_WC_SUCCESS
and byte_len set to the full length while no data was placed in the
buffer.

Set IB_WC_FATAL_ERR, as the sibling path for a read response of a
non-read work request already does.

Fixes: 8700e3e7c485 ("Soft RoCE driver")


Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
 drivers/infiniband/sw/rxe/rxe_comp.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw/rxe/rxe_comp.c
index 917963ea7c2b..84517990dca3 100644
--- a/drivers/infiniband/sw/rxe/rxe_comp.c
+++ b/drivers/infiniband/sw/rxe/rxe_comp.c
@@ -316,6 +316,7 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 			     IB_OPCODE_RC_RDMA_READ_RESPONSE_ONLY))
 				break;
 
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
 		}
 		break;
@@ -330,8 +331,10 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 	case IB_OPCODE_RC_RDMA_READ_RESPONSE_ONLY:
 		syn = aeth_syn(pkt);
 
-		if ((syn & AETH_TYPE_MASK) != AETH_ACK)
+		if ((syn & AETH_TYPE_MASK) != AETH_ACK) {
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
+		}
 
 		if (wqe->wr.opcode == IB_WR_ATOMIC_WRITE)
 			return COMPST_WRITE_SEND;
@@ -352,12 +355,16 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 	case IB_OPCODE_RC_ATOMIC_ACKNOWLEDGE:
 		syn = aeth_syn(pkt);
 
-		if ((syn & AETH_TYPE_MASK) != AETH_ACK)
+		if ((syn & AETH_TYPE_MASK) != AETH_ACK) {
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
+		}
 
 		if (wqe->wr.opcode != IB_WR_ATOMIC_CMP_AND_SWP &&
-		    wqe->wr.opcode != IB_WR_ATOMIC_FETCH_AND_ADD)
+		    wqe->wr.opcode != IB_WR_ATOMIC_FETCH_AND_ADD) {
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
+		}
 		reset_retry_counters(qp);
 		return COMPST_ATOMIC;
 
@@ -408,6 +415,7 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 			}
 
 		default:
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
 		}
 		break;
@@ -416,6 +424,7 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 		rxe_dbg_qp(qp, "unexpected opcode\n");
 	}
 
+	wqe->status = IB_WC_FATAL_ERR;
 	return COMPST_ERROR;
 }
 
-- 
2.39.3 (Apple Git-146)

