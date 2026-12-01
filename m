Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167709;
	b=0rayv0+/lLw5v7IOBtom3NkOFALvNCxeSHLfYXwYsI/u9c3186b64YbstTbx6veyU9C9
	 BA41ttdnVOTjGUPJIdF9DGVYRI3lKMHZkQF9emZ4EY8/FZLLCKApxEaA58xgAaiJMyHcF
	 rccxsy4vbq3hQDyVFE1BrvB10LByCs0vIlB7zhHfNwnU/U85czQtwI3zwtSmMWtYjsZBr
	 XjgHx75Ze7dvoXqV5MexGYJ3mW8UHdW5JoKkk1QhD2WJ6Kb7e18pFmZPXvYX8KSuOwsYx
	 oEqouOyzGBBc/r+Xq3kWCK3OVGlvH+4S9EsCVWmeHeyvxBN9ejAan4/skaoOVDI7E+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167709;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Uae/IQlD/eSxXnNfZXsI01uk1hbaDlMcExR20mc4XyE=;
	b=QKh4WQVoQJpalyAU1DqLC61CPE8c4qBncAAHc6Kqxk/l4i6rZ5l5UnkWZ50Q45cH7YiD
	 jzrF/tpGqGNt41I1yFGhe+26GSiFGQFSsoPaNrhGFON7D3Yl7pXXuXK3TxJnboGaJemhW
	 Q5wcEHwGF5xhDbQhuQrwju+6mVWYCDqHdV6vtmtOJ0Iz249zu35EvuVJ4MrL7JOHqeWx5
	 MtORjZm9y9b1rIJ/M7nazePmAFumLUJEJvP/FO1OvPMHtFHtW5wUCPsE+gxCyFc+PtRwh
	 3XRrgqmZ55/NPBj+ElMGbpVc1R/OvLqdy7vAlgjdor2LjjAXPYVSpuTl86Cw21acniA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUdtujyY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17066606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUdtujyY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D68E1F000C1;
	Tue,  1 Dec 2026 23:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167708;
	bh=Uae/IQlD/eSxXnNfZXsI01uk1hbaDlMcExR20mc4XyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RUdtujyYVDYjsAclhbifHtLq4gl24elRVQTUp49dE61sUlTe3/1rZ6G7wwKVLNg4l
	 79if33zPb5T4f1298//acXnjC75G8aOb2UHn5ev6UIQouRiz6hzxA31I0ZN0QRBq9K
	 FIWgSlNFRendrKnzZWjSwcsVecTewTllo8XEdtHE01stXRNu4Xz/0QHbzvUWvL0MMM
	 NjaMu3fpNB7IImHBB21Ltds4PoGd4XaxTH6caNQx0ocYRm44mLvRyL7nU4VQ+Y+BBB
	 Goc8lUWqa5fwdc/DUfKLZnXzWXUV4sRzxMPqd444l/Es93s/zLzAQqFywKdnVvnHVd
	 cfSv+Y/MMR/bA==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Changyul Lee <lcy8047@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 1/2] slimbus: messaging: hold lock until transaction is completed
Date: Tue,  1 Dec 2026 23:28:14 +0000
Message-ID: <20261201232815.537957-2-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232815.537957-1-srini@kernel.org>
References: <20261201232815.537957-1-srini@kernel.org>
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

From: Changyul Lee <lcy8047@gmail.com>

slim_msg_response() releases ctrl->txn_lock right after idr_find()
and then uses txn. If the request times out in the meantime, it
returns, and txn is no longer valid.

Keep ctrl->txn_lock held until complete() returns, so the timeout
path in slim_free_txn_tid() waits until slim_msg_response() is done
with txn. Call idr_remove() directly, since slim_free_txn_tid() takes
the same lock.

Tested on v7.3 with a delay after idr_find(), in QEMU with KASAN
and on a DragonBoard 845c. Without this patch, both reproduced the
use-after-free in slim_msg_response(). With this patch, neither did.

Fixes: afbdcc7c384b ("slimbus: Add messaging APIs to slimbus framework")
Assisted-by: LLM
Signed-off-by: Changyul Lee <lcy8047@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/slimbus/messaging.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/slimbus/messaging.c b/drivers/slimbus/messaging.c
index ee127ef42046..28a029623059 100644
--- a/drivers/slimbus/messaging.c
+++ b/drivers/slimbus/messaging.c
@@ -29,22 +29,24 @@ void slim_msg_response(struct slim_controller *ctrl, u8 *reply, u8 tid, u8 len)
 
 	spin_lock_irqsave(&ctrl->txn_lock, flags);
 	txn = idr_find(&ctrl->tid_idr, tid);
-	spin_unlock_irqrestore(&ctrl->txn_lock, flags);
-
-	if (txn == NULL)
+	if (txn == NULL) {
+		spin_unlock_irqrestore(&ctrl->txn_lock, flags);
 		return;
+	}
 
 	msg = txn->msg;
 	if (msg == NULL || msg->rbuf == NULL) {
+		spin_unlock_irqrestore(&ctrl->txn_lock, flags);
 		dev_err(ctrl->dev, "Got response to invalid TID:%d, len:%d\n",
 				tid, len);
 		return;
 	}
 
-	slim_free_txn_tid(ctrl, txn);
+	idr_remove(&ctrl->tid_idr, txn->tid);
 	memcpy(msg->rbuf, reply, len);
 	if (txn->comp)
 		complete(txn->comp);
+	spin_unlock_irqrestore(&ctrl->txn_lock, flags);
 
 	/* Remove runtime-pm vote now that response was received for TID txn */
 	pm_runtime_mark_last_busy(ctrl->dev);
-- 
2.53.0

