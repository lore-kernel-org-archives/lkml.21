Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594776;
	b=NICCJUsCh6ik3ZVm00SDyGknGoqtBFqytt8EUHCFoKGYX/neBpqgHKjIiBgUgMR2Jfqr
	 lzz0mp3boPLYlzVWeMkPwor/YV2dXAphmO1Mir8NSiIjHHolK/i4rH7pTH3ytg9nRTcGM
	 K40NzRpvsqGsW3fkxSe5EffnhUX21DsFWk/T5Pb96u13cG5wUdCGldnfNAR9N6JlDhyqh
	 YiNWoH1oxmk8bnEY+rdotYDwHSOJ0SNYrTV9KIovYnL7hBrMLRMozvWNca8DkPemMEtPd
	 08ZU6WZ6hNdv3dm6c0VOly/s7RJiLyC/YxZt45OPCFB3Eaok7BfiIEbbaMnvnWsELuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DV6aufvC/yb27iLZfCpcPeKsfTpcRBVFHREPzd5PKl4=;
	b=g3X3tEC4nQIqiTnWTzdQBmEZ46RJ0FjPJFh4NL6zVclLPvVHchUqQSOutNbTQB9SJG+h
	 yw4cztatR3s4Qe8QyzibqH3fQsWFoWiO6Vnta0kx9dR1AL/15Xggz6jFCo7C2x4pmh078
	 SSerU4iwbfeOwk+x/P6+0zmgxD4ownYtV76RqMt57gqBU/IL3jhwRwr7j3GNV779C6j5k
	 tiG/KkGR/U+SF95Uo6Rv+J2g76WHfmq9tMihYobl1p2aWOZ9XViN1Ufot/Bevjruro47k
	 lEcy0dqFFTA2tWzz7nLEMsPb8O1iZLULYltHTn4IQRHbfx6qo3Wq61BKUPAqKe/nqFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EGxgMoft;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614E7606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614E7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EGxgMoft
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so2379646a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594775; x=1798199575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DV6aufvC/yb27iLZfCpcPeKsfTpcRBVFHREPzd5PKl4=;
        b=EGxgMoft1lOxESc0CKzOIfT5UEpQjYA3kAaAOFfLIU8TBz4y3ottPA42TbSo90vyVv
         YExiwKnnIfqCOWJw3hC2BAGgJYA9+8uTy2NsAgE7KpqIsxOihpOpae2jDwP8Z8Ovq/kO
         xlXt37atxnpIF6O9SJy9NKkSJQYntiLYf2G5Cd7ty+y6XVH36T08WD5pgc8g8Tl3P1c1
         b8o8wMZvHvvnrrT4QBXnY0BFTb2nr+fwmGbDovffiAO0Q51vFVovGVCx4aO5KfeEM8Pl
         E9VEnaawsHKrRWHntej5SIsyYh4ikDPrg69VjPlE7/EMo+ozTA203wiB/O1JXV6QUw4e
         e2tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594775; x=1798199575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DV6aufvC/yb27iLZfCpcPeKsfTpcRBVFHREPzd5PKl4=;
        b=f4WTjueeh9WM0x2CNczd7c/tJtgiSlVe3JwnzPs1mB49jvHiMcpgl3GVyoxoYuH9ri
         ZI4oB5Yk1KtyUNIcf0Op8D4eB2CyGG31M5p4Ew/bSPz01mlNWs68D3SXs1DYU3ybEp/F
         7ARuxeGyO9sXBJM02LfDPR1XM1DRmFNFMK2XMM3Kf9ggr/eJxQyteI0ik9RW1RadG+/P
         lyrYhUJiNNUiQZJWuFzeKGQH47BVGNibO0JMhH9ZWFEa9q5XwCt980qgwQKO/HXzWYgb
         cD1pb3Q8supoCjfHrDg+KCL9NOhiDPDwL3dqaK/Y35N9qCq5y+eRrabuAJaLpnkMVc+M
         Bjwg==
X-Forwarded-Encrypted: i=1; AL+hErFF8ydgdZnHXykYYDO76OSsWzizjizQ/BPqRLmqQn8MQoKbtsJQ/yeKpCwrs0bG3Xvkrmja6cfsalJNaVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNwDjRdFcm8iEQa6pKXXy1i6qLldRv5H3UjeuHQdeGYfeOghpj
	yiHr88b5rw+ljVsEkxDWNzZU7efUNH7QqyEvAW059MguKnoQSvtx6zGh9f9lcZ2mRA==
X-Gm-Gg: AZFdTZd1grYq3Kdk/Dw17jS3A4paJS1CNoZqEOC9bapU/6nhN3A6zfA/zCBLlx/41yO
	jGFl5byQvhPTNXCdQTjS9b/ls2lRk7T6SI80yLQNv5yPzhx02bYUoZEdevaFkOy9jVCNprfYpKV
	yK6IWWWPB8QnjDHUDaqUU1EWKKGpSmtsFKLwcY4HizupxTsotMF24drzL2bRdUDAB/FSFzYRJGR
	boOnCQg94oPUc8UGiMdMrwG80OEA7sv3xunzOX1HGBngnSgzJNUnrR2Ojzd/OGBCIpBDQe4a5/H
	AtbRRTIUn0+1L8QWSYLbZQxjM5Sby+85aifMM0p2XBDqvlg1He4X0LWxFBbLDxcTI5ccG4AIYRc
	MdzmsaWEXhEb/mzffJEHeRWylL7TRL5tadR/9IP7PkBJ2Q5ijoLVOhMCr87FTnNzlKZ7WFa5uz2
	buTDYr5VadgJWcyPan+SUh8RCkzLJlvdo0tUl35GgCCfOSExtcFa8GC4GboQFJl4fbXavCku5Wv
	10PLYRx/+YWsk1/AA/4izvINE9rFvqIn/rvn8tzxwtv/GLCj/fEKhp+DJq4smzU8ZRwE2+iLZdn
	yduBJ8TigHmNblRWH2COJf0+wjqb13dnMy6iUxIhxxxoVxLAFozYlTVXPNtXLD13KIegoEmrMSG
	QEcwP8iqZjrzX081c+0zsPvE2ZXHEOj3KkOJ19zisd/t4X971ex+PrT33fyd/okmOlc5XYtIBnz
	7i+uZDfqWl3ToDb0NJN72jppIqmvtG6NeNbB4aKrTD2qYAATS1MqYFcdtyP4VC5w5xlcyAz9QJe
	LLKfwEIBnpT1IbHs9vFsMHj5pKxQTmIjn64WwwMmprfvWYwLpYQBwIIfKjKwwNed+FzNJ9fgHVs
	5h1x6gTloMsGAARUpXUI6HSv9+BQFDrj1Yk=
X-Received: by 2002:a17:907:96aa:b0:c55:8f9e:ad15 with SMTP id a640c23a62f3a-c56a376aedcmr375039666b.43.1797594774771;
        Fri, 18 Dec 2026 03:52:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:54 -0800 (PST)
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
Subject: [PATCH ath-next 3/8] wifi: ath11k: free the TX buffer of an unknown HTT completion status
Date: Fri, 18 Dec 2026 12:52:46 +0100
Message-ID: <20261218115251.1475297-4-julius@bairaktaris.de>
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

ath11k_dp_tx_process_htt_tx_complete() warns about a completion status
it does not know and leaves the frame in the TX IDR. Nothing completes
it later: the frame stays DMA mapped, keeps its IDR slot and its count
in num_tx_pending until the IDR is torn down, so
ath11k_mac_flush_tx_complete() waits for it until its timeout.

The firmware releases the buffer with such a status as it does with
REINJ and INSPECT. Qualcomm's open source host driver for this
hardware generation (the WLAN host common tree on CodeLinaro,
dp_tx_process_htt_completion_li()) frees the descriptor for every
status other than the ones it handles, and treats MEC_NOTIFY alone as a
notification that does not release the buffer.
Free the buffer as for REINJ and INSPECT, and say on MEC_NOTIFY why it
is left alone.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 75330b6c5725f..f4da38fd773f9 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -422,11 +422,13 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
-		 * use WDS offload functionality.
+		 * use WDS offload functionality. It does not release the
+		 * buffer; the frame completes through the TQM.
 		 */
 		break;
 	default:
 		ath11k_warn(ab, "Unknown htt tx status %d\n", wbm_status);
+		ath11k_dp_tx_free_txbuf(ab, msdu_id, tx_ring);
 		break;
 	}
 }
-- 
2.53.0

