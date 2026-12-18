Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594777;
	b=kkXTiYEWm5kh8f7Ox437wL7i2lkSPXTL0yZtioSfsCoVXvJqjJvYkF6+Mn7oVMqoRaLy
	 Pmg4zkWZnT9W+738FBNf8zTdIk2VucoxKTmIETatoXPuIEB33DSB+5wQLVmMfPnT4lRiR
	 uTrqy6M4sLYsgxHF6W0QKUkgTYAvui9NdBfMfnZd4BSiC1nc68j2Nz3Lmn2wTGHjYBNFY
	 xak3cAPnIe1f+AMMjQLUi4fP4G39XP3nwcD82/wLWbrIILXv7anLZJobA1DMvzkq0gGWc
	 v5vcKiy/hjxNH27woUUbHxdKF1naDBNCHgSQvCMtQ9Q7JcqmoC3hGQieHjSwtj4fQsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WCemcOPO27cctg/4lfOHfPoB8qHY2tG4oItI0MIe85A=;
	b=Qcr7uL3XlZzxMn8mNoX/UjZo6Du/jSwZlO8prG6eqPkhshhb3lH4Hxep5/eKJn2MyuHo
	 GfaFVxKThNBpT4JSVq0jzXmustKItCxT/2jthQ8iwS05LWL7fOcMfmLipqkxT6f8AidKk
	 YFGfrvpjPER1doc+Yj7AE8AsY+m9dVh4PORHwBcrB44kaZkLqSg4VPQuwtouhMt7zp44a
	 ovszxVgq+EiFzhxOlETrs+SO5ihI6Kow0ZXjNBqd2lx3zgYXl81845D3/I6rbz5o5IZdr
	 h8kO9KuQy+gPGnSF0iHCuGAq9UaVdGs8UWTEnUanJ7dJOgGqdUid0beyfat3o+/iymg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QLdUBRL5;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A977606A6AD
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A977606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QLdUBRL5
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c526cd606f0so287597266b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594776; x=1798199576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCemcOPO27cctg/4lfOHfPoB8qHY2tG4oItI0MIe85A=;
        b=QLdUBRL5NFuokQoKbhpXhW1nqvMSub0a3E9mqB5UDonasdQEGAAMngJ0cSvfk5j2LV
         RM8wt0CtWE8Nz2dkLuSUw+Ak0my1yjMLATl5m97TLzlV0IxTi7Rj4jf/MhNDKNfzhn8q
         RVKvvhG0xmKULH0BGBntaQlZK0V92AcqCxeHNF4f16GPx2OHjwbiM4gAIjsxBJtkJHsY
         EQWcQJUBtXxdbjSOPI0n8mcKmJUfc6Avt5z3m+vk+NCE5G71JNVLphTGE0A3EiIDYYUt
         PUPzoWrSHnKLvexEl6Xkv6wNTaW/pSOgPrcSFD6u7wvUED7LqYnqBFcZU4ALapkkR3hv
         DD2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594776; x=1798199576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WCemcOPO27cctg/4lfOHfPoB8qHY2tG4oItI0MIe85A=;
        b=Vvpks77w1tV6tIGdtnzxgmxTJ3CN2Zyu4WmvaN0jxLYNitdpTwF0rHN3cyIpoQD9YB
         3tR6suQjpNa8wuC07lN1RVhw/CocZdLDskqvHmbVKhqmFt3/Q7i0e8weLQgr1VQDqTQw
         e7UNUB1lu4FaJutoJ1UhooFdWIw5HLJIyt3rqhW/itsPE6FBtNeRe+jnm+K7fJ/Rd46j
         A0vEiZArHRu7UgqHILphE1E26X8lQIFJh5zIKcj2E8Gq5x0YXP3f9OCLUd9rlOynkcCX
         2QYItyotaV+KBgMVIGWG/XNI7mO30RHGwHVbTxnY8KNIvRgT/GmiYKm/dZRur+RtTdEf
         2IKw==
X-Forwarded-Encrypted: i=1; AL+hErHqVr7w9UZBMQfFcCwoMnPQHVkrUZThSQonaPtzfIBpucZUqWO6Dc1iCmxrh05xnY9T80ToZE7uMMS+v4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC+KUdwMuhEvdAJBUmDM7ZMxcIl1iDYc/6gYDfK1T0TxfNR/ZA
	EyBFhyDHCfcJvrsCZV5TNV14SSCgCgdYLfwK2i3RGjVO530HFFfbwbwZei1yqklwNA==
X-Gm-Gg: AZFdTZdv6USjKC/UW6n1vxlVdbQ39B7uEged7JCKudaTkd4ZEKHoLq2uK5gsSW3gZ5w
	spnH8t7x7p+m/UmMYQsVHBCb4gM2I8psVKEvmnW2noDjKbltjGse4wJkAj3idvTNgqdWYfxBb4r
	QIDVy4YBgUgFojwFWmm7XJ3Qh//y5kpzNqtPB6auCY9lK+hN/XRjk5We/CwNcjXMIQNtqaJ1T3k
	fd+LxNg7NiY2F3CdFGwgem4r+QvCvy/VIaA3JmBX7esF7roffdWfN54UdQ2xa+GTfNFP5IcITVs
	L9FhJCJutd67c0k5t0R8SxN+zglLq6m43/vbCIhGQWhNeE6ekDL8+FRgi52kVojmUcqjipiqkgy
	fgrsrLpr95oQvdTdqvcAfUFEGSQFE6lhsxATpN27EV7G00ZyJWMh0VPHmAnI08Ox8XvtGx4TdvD
	jj0DHJZCt2lRqX7mEXMhJO+rnv0s2gv/GfJw6uRfpeuhkwf4N1sCOBXK1EyGSdO9lvywoWZVpNc
	YWEPgBmSX19Y36tnLnxGnoYVEtcnh4ILJCy1OVbsGV7kLTpad44aM1HiuDV+PyiT2YStiknnMkh
	w6a+iY/CHAWrQgceBpewzz0TIsqli+/xMZPF3RSXZ5jVVKUEGU/3/s8SB2CoImG6QoB1yJdOmuN
	a1fModh0vgTZMEkz8xjJYAUPdQR+tWqMfVKTKBUp2Ief4QTP45UdgX4B7qEGXorXeXgMrDhPXh1
	wzT7e9JSq3mihW/N5PncU+wWgrtHQxL8HleqoHRHX1c1g6XmrbbewQm3xNDjqLQ6nqRf50BFgCo
	lPJYmMWuQHb1hArHBZzyDUiOGtF7n5J10xnJptk0zxJWmGSlzOAmlvwOB9q1u8ZZqAOnL6P7UP4
	WroKSscfXKy+XsCsu0/nUzQMyvCoUBuKXIU=
X-Received: by 2002:a17:907:fd8a:b0:c50:475d:980e with SMTP id a640c23a62f3a-c56a36f77f7mr361692066b.38.1797594775924;
        Fri, 18 Dec 2026 03:52:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:55 -0800 (PST)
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
Subject: [PATCH ath-next 4/8] wifi: ath11k: wait for the data path before a station is freed
Date: Fri, 18 Dec 2026 12:52:47 +0100
Message-ID: <20261218115251.1475297-5-julius@bairaktaris.de>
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

The RX and TX completion paths take the station of a frame from
peer->sta under base_lock and use it after the unlock:
ath11k_dp_rx_deliver_msdu() passes it to ieee80211_rx_napi(),
ath11k_dp_tx_htt_tx_complete_buf() and ath11k_dp_tx_complete_msdu() to
ieee80211_tx_status_ext(). Nothing holds the station between the unlock
and that call.

mac80211 frees the station right after the driver's NONE -> NOTEXIST
transition returns (__sta_info_destroy_part2() -> cleanup_single_sta()
-> sta_info_free()); its synchronize_net() comes before that
transition, while ath11k still has the station in its peer. So a frame
whose peer lookup finds the station while ath11k_mac_station_remove()
runs on another CPU can reach mac80211 with a freed station.

These paths run in softirq context, which is an RCU read-side critical
section. Call synchronize_net() at the end of the NOTEXIST transition,
after the peer is gone, so every user that found the station through
the peer has finished before mac80211 frees it.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..09fc64755154d 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10005,6 +10005,13 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 		spin_unlock_bh(&ar->ab->base_lock);
 		mutex_unlock(&ar->ab->tbl_mtx_lock);
 
+		/* The data path takes the station from peer->sta under
+		 * base_lock and passes it to mac80211 after the unlock, in
+		 * softirq context. mac80211 frees the station when this
+		 * returns, so wait until those users are done with it.
+		 */
+		synchronize_net();
+
 		ath11k_cfr_decrement_peer_count(ar, arsta);
 	} else if (old_state == IEEE80211_STA_AUTH &&
 		   new_state == IEEE80211_STA_ASSOC &&
-- 
2.53.0

