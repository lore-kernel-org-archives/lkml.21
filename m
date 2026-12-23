Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032409;
	b=GPHPx74siW21enbzVEivthmRBgqclpFigmpxmw8oG0H06h9Rmb3UoJoQbCxwo0kvWr6t
	 R2dn7+0dK+ZWKVhxLERaVIyAyRCTFOO2kSQiHXPpwAiWCKpoN2nX+D6dG3SRHHLYX1KVk
	 ZBiWNx6fKU0VcJQMCB9dcIDHGmBUVH55DTY81O5NP/pNyVZry1hAdMXQ4jbp/yHE37qfF
	 PLKn8McwDkwT77Jzv0pmE3dvHi3KNnzxASfgYgZMJ2py/c5v9xk/3JIcXdluVQIYkslCy
	 qw6A+dbuhqkJfKWYUCO8AATkH24wAgDXwkjqGI+dRZxl8j19d3u69GjzjiQfA6ICjYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=;
	b=vmHYW37XksheoDj/m7ifd6K8IutEEokx97UZlbZ+9tOmQ12CcqUNWyh9qNhbx/BuA/jP
	 kfkCsvg6UF7Di9Qngn/aGo0a0mHi8QYOLqMExiWy7QPevjU3ntrIKdLDvqtq1arUnAVGT
	 4HKxMjvZ9YqBzV6GaFwx6O/qCgxS7xhstpxPI9BQuRXXtvy2IBaP1PqynXynRjOCZqPrV
	 vfGNdC37pdrxin2sCx1EJE0LsZs3z5HFB9MkVYSWL3W0bvEOOy00KeopDmKu3AxlFjAFr
	 ueYwjwzYgwLnWmkGnrFHckVLP75KfAdo0pW2p1arcqAJnvalDbKyyl7x/jdjw7oGfeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cjAOF25I;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10FE60A3812
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F10FE60A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cjAOF25I
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5235be7be9so235228466b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032407; x=1798637207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=;
        b=cjAOF25I2lx17HV8ks9nA18R4FTHlHTXjzbNahP+7C8uoomtrP5HWBbZJbwIfKGxnu
         BixKsgm8YMhItcDWja51TC2UEdt0UPF21R/TIWvaIgiATd3ztq/TXzjUjK263k7Iqvms
         5zdnzP0FL1uHW6UU17z7+uTmVh8SRDuLAlQPecDb1dikebaOY6Dv4D/sAKZZ5gOwfmTK
         WzYBoU/GVS69tGrq0bBHCSreTGYfOPCr57Uy/+EGt+NWFLzi2SEgBI/MOUyI8PHS6wOw
         Mk4f59/GdGPJTvJlRcfNANjRIR2Z7oChfztIWq4OhP4lduo2L14EZXzkDLArClgSwFGZ
         3CIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032407; x=1798637207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=;
        b=rafQiEcW/LT7HI1xTYGGpwFL5jyWn3wzIGuSf4QgV5aiJPGyJu1zBoPocB3RmtTYAK
         G1wpUe5sQS9l0PlRyPuBuZPsp8eCm7bVCRKdw7uOlmYVG+QLZuYqvQfe7FUNDWMf3NB0
         UaFuT017ooTG/DTvK97aBOvUVePwura6Mt6eB1fILRm6P7GY2JtUvVjTlgh3OLTPvftn
         Ztj9P0DRl5wD6fZqZNer6Xu1vrQ6agDmSFmnkwEe6Yklqge+kApiEEUZWwhLSrxu2ZP1
         nWE2/VHYFCWZTSorrOrFw14a9N5owjjx6BERS6ag3sWzEaTyqFOrXbvXPqOZzuUT2gvq
         uloA==
X-Forwarded-Encrypted: i=1; AL+hErGylmaExlk7UUyTqmnwrTIwFCA4tr4Kmg+UbMIoEWvHUeUZRp9PzWh0RqMhLk+qDGZDs1F39oz0FqoaFkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEqC+8bsIXfL+upPjNe8KVA+ON5mLxWpUCuSYx9PMjbs+2idMD
	z2TnLVuvzIbUgNRwz2rytSSmZFle2liUxEV5fxYayd0w7aZy+ugqhbP76Yf35x3Ncg==
X-Gm-Gg: AZFdTZcvhuBmAOjpr2GaCqYnrUVS8jxRdyAHA9wTvrpgWvcatTgNU0uGh8ye1Bq0XDT
	JPTIuxvqwhAQvYVOxJXa48ALTyRvyvkCqfudDjp0cAMFB3pak4ccv5VLF8QEvX0rhffhLTQw6nJ
	NzGtC5tnnyPOnUBDf/Q+An2Nt7/WDBr4heRFOifN1dDVuE6qFjUx7I6EFZTJkP6+aoDT0vilqsZ
	+2hQzXkoidWGJS6FqUqJXtLtEojnwd3g735hesWHg43sLdEqiPWT5sgAUV1BML3lAOzcoePOU29
	aPJW1NkQEeAcgaPU92rU+DL033UsGVTVIYzR8cIWYJL828WWxwKtSl8KYS0z2bXeLGFpnAvdy++
	vgdJVkdgSkCkoqu/sJBmfJvdu0ONa5kIQPMXOktRjNtJrh4puGJ7UTpDcXPj581knS/lK3MczDZ
	7GCZFz/52HHA/KqJAXGVG0qw1NHB9rXY/xK8pD68SYbnDdxfiCvgehp5DdS3dLQUdDud1vfN9vy
	Oivx3CX7xceU8JLlrhkTO1J9cI8HsZCmK8P+UYSXUThyLo1oSOwk0Dqv4dPcABjitcmKphDBym/
	zfyuFfozlWAf+/QuNnwm6nHzDohzluNebSDty43W9zwbEVqv/x2PjpUYp2y+qtkpt7rFYcRxXm6
	4yOpvbK5Y0wBe2hyCRsYStIbPi0jSA8h5lXu0rm2gwS7X7FG7yXNOrtkV76vzkG73nruPyXamxh
	bi55pCEi9dQqD6cGmqljX7cHpfM8jVpfWQplzZe5pfoExyznlwt+xVhL5TD4cJy2mMj4pSMQWZN
	tkid9bvAh44ZKfx7UTzQJKwuKIwJw3jJE3uUC2DVapGsHDXSQrLu2xJbonmidGVavZ+ZTnPUarP
	XX25g2Lxo759UIcV77eePNCVUzQvldIDz/LLk+tb3u8nbxguMt29nW4=
X-Received: by 2002:a17:907:9614:b0:c54:e209:58bd with SMTP id a640c23a62f3a-c59ea963c94mr427069766b.48.1798032407433;
        Wed, 23 Dec 2026 05:26:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 09/14] wifi: ath11k: keep a peer the host has not deleted on a peer unmap
Date: Wed, 23 Dec 2026 14:26:28 +0100
Message-ID: <d457e579e4695e19f45e8be19e186a26493e087b.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

ath11k_peer_unmap_event() frees whatever peer the firmware names in an
HTT PEER_UNMAP message, whether the host asked for its deletion or not.
A peer the host still uses is then freed while the peer id and address
hash tables return it, and while its RX reorder queues and fragment
timers are set up.

The hash tables do not tell which peers the host still uses: when a
station moves to the other band, ath11k_peer_create() takes the old peer
out of them, and it stays in use until the host deletes it later.
Mark a peer as in use from its creation by the host until
__ath11k_peer_delete() asks the firmware to delete it, and let an unmap
event free only a peer that is not in use. A peer the firmware created
on its own is never marked and is freed as before.

No firmware is known to unmap a peer the host has not deleted.

Fixes: 7b0c70d92a43 ("ath11k: Add peer rhash table support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/peer.c | 27 ++++++++++++++------------
 drivers/net/wireless/ath/ath11k/peer.h |  5 +++++
 2 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/peer.c b/drivers/net/wireless/ath/ath11k/peer.c
index b30a90698544d..22bdb5c428898 100644
--- a/drivers/net/wireless/ath/ath11k/peer.c
+++ b/drivers/net/wireless/ath/ath11k/peer.c
@@ -8,15 +8,15 @@
 #include "peer.h"
 #include "debug.h"
 
-static struct ath11k_peer *ath11k_peer_find_list_by_id(struct ath11k_base *ab,
-						       int peer_id)
+static struct ath11k_peer *ath11k_peer_find_unused_by_id(struct ath11k_base *ab,
+							 int peer_id)
 {
 	struct ath11k_peer *peer;
 
 	lockdep_assert_held(&ab->base_lock);
 
 	list_for_each_entry(peer, &ab->peers, list) {
-		if (peer->peer_id != peer_id)
+		if (peer->peer_id != peer_id || peer->in_use)
 			continue;
 
 		return peer;
@@ -99,9 +99,9 @@ void ath11k_peer_unmap_event(struct ath11k_base *ab, u16 peer_id)
 
 	spin_lock_bh(&ab->base_lock);
 
-	peer = ath11k_peer_find_list_by_id(ab, peer_id);
+	peer = ath11k_peer_find_unused_by_id(ab, peer_id);
 	if (!peer) {
-		ath11k_warn(ab, "peer-unmap-event: unknown peer id %d\n",
+		ath11k_warn(ab, "peer-unmap-event: unknown or in use peer id %d\n",
 			    peer_id);
 		goto exit;
 	}
@@ -307,15 +307,15 @@ static int __ath11k_peer_delete(struct ath11k *ar, u32 vdev_id, const u8 *addr)
 	 * have 2 peer with the same addr assigned to different
 	 * vdev_id. Make sure we are deleting the correct peer.
 	 */
-	if (peer && peer->vdev_id == vdev_id)
+	if (peer && peer->vdev_id == vdev_id) {
 		ath11k_peer_rhash_delete(ab, peer);
-
-	/* Fallback to peer list search if the correct peer can't be found.
-	 * Skip the deletion of the peer from the rhash since it has already
-	 * been deleted in peer add.
-	 */
-	if (!peer)
+	} else {
+		/* Fallback to peer list search if the correct peer can't be
+		 * found. Skip the deletion of the peer from the rhash since
+		 * it has already been deleted in peer add.
+		 */
 		peer = ath11k_peer_find(ab, vdev_id, addr);
+	}
 
 	if (!peer) {
 		spin_unlock_bh(&ab->base_lock);
@@ -327,6 +327,8 @@ static int __ath11k_peer_delete(struct ath11k *ar, u32 vdev_id, const u8 *addr)
 		return -EINVAL;
 	}
 
+	peer->in_use = false;
+
 	spin_unlock_bh(&ab->base_lock);
 	mutex_unlock(&ab->tbl_mtx_lock);
 
@@ -434,6 +436,7 @@ int ath11k_peer_create(struct ath11k *ar, struct ath11k_vif *arvif,
 		goto cleanup;
 	}
 
+	peer->in_use = true;
 	peer->pdev_idx = ar->pdev_idx;
 	peer->sta = sta;
 
diff --git a/drivers/net/wireless/ath/ath11k/peer.h b/drivers/net/wireless/ath/ath11k/peer.h
index 20c68ef523017..be2c703efb129 100644
--- a/drivers/net/wireless/ath/ath11k/peer.h
+++ b/drivers/net/wireless/ath/ath11k/peer.h
@@ -35,6 +35,11 @@ struct ath11k_peer {
 	u16 sec_type_grp;
 	bool is_authorized;
 	bool dp_setup_done;
+
+	/* The host created this peer and has not started to delete it.
+	 * Protected by ab->base_lock.
+	 */
+	bool in_use;
 };
 
 void ath11k_peer_unmap_event(struct ath11k_base *ab, u16 peer_id);
-- 
2.53.0

