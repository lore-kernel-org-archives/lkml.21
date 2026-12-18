Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594780;
	b=cBqc+2sHckBUzwsh4n+Vp734sHEz0K69GMVVmam+9UwzTiW7GCcaaxUkUBYnd0yW9TS1
	 1mx6RUwqelJH+y5FTYbCIKZxH71NS6u2lRZ4iOH4Jq41fG2or57kN7XqEKTFzZOIjPia2
	 EIQ/AyIYKwRdjsQ47gslqFKbvKS36hWavH002G4MoBxL50noG3057pi70nOZ1jrVY9drP
	 f9/Fub+O594EgVMKZXRMlPIHseN22by/K08uCsXzGi4Y3bfVcBcCBqT4iTNJyetyLX0Yg
	 xhLMMVBP6hIPPXlUvcxoCGLCn5CATUmH1vFZuGQ8lHPkC5L0M3z0GgHiSEnszvfWApQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VEBU7iNgU3joBINqhszcRkOauRj0MsK8C/EK7G3oXhY=;
	b=3+PC2JAV4KRzTO9xW7C5G3ZSH6+316tnRg7t2w2/QwFGjGdYd7mLTFbQ1rp+4jLREwYO
	 lQC52UILu3MiTjDKAcDN7kAjoVN/yUbz0SsZSMVXoV2chSqi7+rXlQ4CZCvJvQxMRm6xW
	 7bKFLgBiCfg4tZuzSnuk+LZs154PXltuVavLyZayRgCK3npuU1sfJIk3OhAPii9zO+jxl
	 qPJkyFpv1InPXw5i9FPnnZh6NWE1TboeQR28L5ECLNQpkYpLkky952j2vXxH+51T+krZR
	 Db51zrrVz1fFVOYQDIrTM7JiYh4rzhtkUjPs0QCKz5BNBcX9AKCwjFUKU1qEBavsc/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kcu42siz;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2AE60A2607
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2AE60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kcu42siz
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c525b413cceso329113166b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594778; x=1798199578; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEBU7iNgU3joBINqhszcRkOauRj0MsK8C/EK7G3oXhY=;
        b=kcu42siz4pY6XGvc6v6jjSGCVoExqtPnah70YpK2GxlUwY2BGEF6h66OpY76vfKLwh
         Iwv+WpNel0b3XG/HKVVc4mpZccMFM5193ND/VdDk8LiBNjJqHVuE6Vb9sShOBxqRFHnl
         Bf748S3WjAh0+7uatkET9gesuSwhLYwOhEE8UMx4hzV7+wgfMpLEKhTgUyaxUrGbj2bJ
         xhVg0AiDfnLSsNSqPbVsODUmnCgXx837ls1IYtO+9LHjGFnmOzFVGnoFhSQyxUKWNTmr
         eN9sXkJv/MsTbtGgXb4Eui6MePrMDQC1o2IIpu5irdIhpHivJHmZJLeuri36htvyl75W
         u2CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594778; x=1798199578;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VEBU7iNgU3joBINqhszcRkOauRj0MsK8C/EK7G3oXhY=;
        b=g8l5FTNBt3dZYbZiNq/iGKI98VoyZeMKJwtcr49Bv/1Bw5caqLkyYcPOSZUSIPt/3Y
         KkhTopdKclWEqTcZojh7A60+608wlDR9AK6YKfiEUi+/teDPDVkCgzHKeyRKS7vmfTSH
         SmuSFTqo3hgO++s8Mbs9QEx3cPvCF7b+p7x70w4YC2Y5RkV6VJ+fNcGDlIDZQVgdp+vH
         eJzjViCClfrMKQqTQuHkoEp7I9PcdEOfG6zZx8t3Zb9BRzKYScQMl0t4frP7fAMh90/Q
         AJbZVJGjC5RoooAUHhucNly8tjZeMUJ1qm5Tvj1WXcuVVYEgEvz/sK9QXHuzTkfgicHC
         dzbw==
X-Forwarded-Encrypted: i=1; AL+hErG1pG2wTZ8ekZai7+St5Mkvd8G0Iin9MZuMkIcIZRslSe6J48RcLMKiNnvMm0K3d0GJYm2xUrOFuWPAr1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG1jK/6+HT85vi0HLXWUjl2ye4ftPg0nYDS4VfURbeUwx/WQjh
	iXABIak9w5OHVU8IV/QYZwN8qzsOskWeDSzC4tvmduZI5yg2K00A4HkTdYJgxwOpqA==
X-Gm-Gg: AZFdTZfmC7o/O8fLIBTXcVFnXn7LZfw7OSUIabNBk6JLuNQk1gRQCmoSjtFXwL8KOC9
	MGOa7driwotO/yH6UgpxMHUoGUwGNgqWwmhVvufnB5A/KSWLpwnoF9aanYKuTwZXaK7sXIFr2FH
	IYFKGBrCcTp8afOHxE0lZ7NLA3XPIPTy9WSjMKbqqrl4Um2GPplCJtcwnPMH0YlCzFmHLD1kY4L
	0VoLeKXLH5Gl+w28kkYu9/j4F8K2Feu82DV5AMLU4WG6YLoMjomiYDL+zpQTe53fdi9Lc7fy9RB
	/h17w8rKeyqpRBO7IMVoMNk+Hyw45Gv668Dn5zVILr/OAGghqXpNzRLuYgmdUzKJZclXSBlBsrN
	OADagdj5MdPjVUZVq+QqZD4bfkS+oTTXers/L2XRxEJwgnh7t8lY9dyBSq0E6sPNqJf7Zzd/39u
	ILYBLixx9tTuBpGRMW6+eQb/uRN5gI7g3eAqBCfpHlM+17F+hT2vEu5U+UU14BhKvR2pXZAfV4F
	vaOlKhmmBj0JuXwzQqzZAN+wkldow5SnEw8FhqrZ3yyY1OjdZb2/L7bV9WRw8Y75yKJ5Ofs7kBU
	y4950q+X3OMjwMbzztLHw/+HRU4Vq7Di27GJjY937JviMbItmXB3uppewQwYbC467g+mGbsQnLs
	LOjZ7y3RMv0GVwzFN4Xhqreif9D/yR/IrI+NtKQOBt3s0AG5A2vYpLZxmwquw4Pf4XF6FRM6L6P
	/wp4Yku17YhYWCxs7E9eXCPZ7GF8NN0Q++cdFdTHPmjZ9sxnW1YkTB5CCvhY1egmDdjvxU6+4Tk
	wv5Oy+6PMmKYPtYTljbMeHE2POKTSZ6Zj63eT/yzS+kv9QoT2tN2ru9s57BV/dt2VYVeicpm5Op
	Gw+C0S/+K3rBBD5F+ThijSRXsOItpPW8uNc=
X-Received: by 2002:a17:907:c05:b0:c55:48e6:d65e with SMTP id a640c23a62f3a-c56a37128a6mr393992466b.34.1797594778170;
        Fri, 18 Dec 2026 03:52:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:57 -0800 (PST)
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
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 6/8] wifi: ath11k: keep a peer the host has not deleted on a peer unmap
Date: Fri, 18 Dec 2026 12:52:49 +0100
Message-ID: <20261218115251.1475297-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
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
HTT PEER_UNMAP message. The host deletes a peer in
__ath11k_peer_delete() (or replaces it on a band change in
ath11k_peer_create()), which first takes it out of the peer id and
address hash tables and only then asks the firmware to delete it.
ath11k_peer_unmap_event() does neither: for a peer the host did not
ask to delete, the peer is freed while ath11k_peer_find_by_id() and
ath11k_peer_find_by_addr() still return it, and its RX TID queues and
fragment timers are left behind.

A peer that is still in the hash tables when its unmap arrives was not
deleted by the host. Warn and keep it; it is freed when the host
deletes it or, if the firmware no longer answers for it, when the vdev
is deleted (ath11k_peer_cleanup()).

No firmware is known to unmap a peer on its own; this keeps one that
does from leaving a freed peer in the hash tables.

Fixes: 7b0c70d92a43 ("ath11k: Add peer rhash table support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/peer.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/peer.c b/drivers/net/wireless/ath/ath11k/peer.c
index b30a90698544d..5f62695d0718b 100644
--- a/drivers/net/wireless/ath/ath11k/peer.c
+++ b/drivers/net/wireless/ath/ath11k/peer.c
@@ -109,6 +109,16 @@ void ath11k_peer_unmap_event(struct ath11k_base *ab, u16 peer_id)
 	ath11k_dbg(ab, ATH11K_DBG_DP_HTT, "peer unmap vdev %d peer %pM id %d\n",
 		   peer->vdev_id, peer->addr, peer_id);
 
+	/* The host takes a peer out of the hash tables before it asks the
+	 * firmware to delete it. The data path still finds a peer that is
+	 * hashed, so keep it until the host deletes it.
+	 */
+	if (ath11k_peer_find_by_id(ab, peer_id) == peer) {
+		ath11k_warn(ab, "peer-unmap-event: peer %pM id %d not deleted by the host\n",
+			    peer->addr, peer_id);
+		goto exit;
+	}
+
 	list_del(&peer->list);
 	kfree(peer);
 	wake_up(&ab->peer_mapping_wq);
-- 
2.53.0

