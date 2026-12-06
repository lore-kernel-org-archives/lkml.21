Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575475;
	b=KpVS50jhAEq6sol8/PkD0YI2ZeTlOPaKXNxn+R3hPrUd9O8aZMAAXOPuO3lQWXm+/3Gg
	 TC0E1GjCptqD62IeZiwVYyg1Gl2Pcmj5r6YI0Z5ZTzg4+T/5SmkgY8c8fADLUXsZlLWbX
	 Whq+280MHZySF1jvq8rDz3yvGdiJ+4pN/Cd/S58IrSt+bVGlwsiqngUzqUkI1XHejDn0E
	 WgYeWI4qOpe1Y8vV0u8RGEtXRaZPcZQHLFMQv97Nbk+0DicoozMotOPPDb24KLqft7K0P
	 JAHUbXg8IIRiHY8MSLlXs6kBUZi23VLJ4PmDenKE0Nfkj3DIEMAgyOEk29B8GDRbGGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XfU8dFic2DJ9EnNcg8hzqIEtVU2BeGmroElxin3iNiA=;
	b=MiankIBbmsl1P4U2unC3bEL0VosuGazsQzLVME5QKOBC460E9Dky9BTlANiuIpjQtrVb
	 i4WV/5kPTkQBsRYMRy0DdRBkhF2F+Q/ujpO0QbzpK/OOim/Hi43TEVxryjkOs+5pHMx3/
	 pj4tbonpx8fq8LWgRKYTDYiv2gCuom0u791XUYghdo8Jigu5FZHgo0LOzaQMSRsZq57ig
	 cjjfy24Ueaho/dxyE+EHC4yo3kH7feHRXgDAmGkprsY0B/WBkP0aJzmXZmtNspn4eh7lo
	 rXJYVmbL3ThXa0fdh2tFQEUcJwbaw5XYkWaMbde1ORVLbedn4EkMswVmcplQjiDT+mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HuTEEvEu;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E75360A261D
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E75360A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HuTEEvEu
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so3347733a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575473; x=1797180273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfU8dFic2DJ9EnNcg8hzqIEtVU2BeGmroElxin3iNiA=;
        b=HuTEEvEu9y4ZErQvyOvaCdriN/LdKwtyxfcCnwGpS7N328VdIqEISQq2TuaipxZnF3
         VdJ046GYbDVMLqAwErDGb3alaS3NHrNM540rhr157AyFPTS++f5WU41cmpMSz6RozsNC
         e8EikJV8kHgaSXkQNtehiqu1Ue6is9sswOcyeleUabSe1JrNKOJuVyAYUbcK5+xigXme
         +WPJ5EV21mpvGhwFyAIxNCAOIRhHoIYyg/NmavRtsFuRc2iigOSuI2BOhG5fMD8GFfZ3
         vpxNWpqz7YEw3mRE9OUg2Gm48UJeaY8LNN7NZGgysuIwP7P7Hosf9xlHNW1Vb8dDXWMQ
         s2MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575473; x=1797180273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfU8dFic2DJ9EnNcg8hzqIEtVU2BeGmroElxin3iNiA=;
        b=zpoBCrE/oIfXE76g/+a91Tmb2FHp+91PG7SHINmF/cNwP3QcXpevyPd/IqV3jMHsD9
         paPnAGP4S49bne5bcbVi8BVDE3geiu005g0Rxtl4eWciKFsFLgV1qWKGeGRn5bKeaJoy
         1WL2OftVhUURjT7TUIHYF4sFdImN+jTfgBRc95iLPrKtP0ISjl7hAZmK6TdcI2tpf+9e
         1MuzBGSqBwmlp4Pto2iqF9TXQH82NS3yXeFum9405a7Ge/pW9ZSGcIAEsZ2sxvCAQkuw
         maTu/0mJBcuRDdVk/sT5NYuxnxLXIQcq4apGmqvlQVWcUd9N3zj1g26XbZqQPkUTuoWB
         N77A==
X-Forwarded-Encrypted: i=1; AL+hErHEeYn4zMaN+McQvllPGUu9wI7HYbIR1PUrJ879sDBr0tHzAFWpwwzoYvXNx/erX1VmpK5tGQonFkWjTsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG32UU4GDB0hIJRVnlZkwoMC0KwpbhfjRdzPDxC+8SKyg0/vQCT
	TrFQhxDlOFL4uR+ZFQwq+F7V4cLnZv4Cw+wl7pRe2XxPzg/er39ykznajaQP+T1qJA==
X-Gm-Gg: AZFdTZdmeq6ezuonYSUNT+x4dPzrkfUVhAMfwNkw3F+5LucdoVgT2GMjxViGBGU60iK
	ZEEoZr5txmDXsVvp89ez7e7keoUxAAUxjWCCEdtNeIhVoCeQkPmIuln5wPmlLxwdpLlhf3vxi0t
	Z/Y3alZhY8SBzJHTYvvaOWpm7YmerMqXg/f7aIz97gqhU/nybpOHYMU7dX2pmz4XbIl9xmRMRQV
	x6JsWtDGSLZIZ3bYqz16QbD0YBCbIYFPIBvencXxMF6pgKwTbzQ+rPsxMvi/ogFmswIiFcljrVo
	etzn7+Il9dK/LPPu7p0I5LImNKrfYkftHswzVyb3nhK2nZN+8yH8pjJT1BITz4pck+HXkTrLuaH
	bgqVIo8yF/KwMhsZjqhU2tPCKUsvXwoSdVGSuKvlmT05zH3kck4M2IyO4+LWa95xAlB3yWMgp7M
	dZ8OOeFO+b2GUDzjJOtuW21AFOkabyaotWKEv7uxm8ghPiUmxKkvd2nW3+LAKXiErn7eRXOY5DL
	ZGLGObHcOP1LOS/M/tVPpbiYa3M1kG3tFIZ0OIlOmDCWy7x5tLW51krqyOuHPxASbLd13EKt7pq
	djw3k9RnUFDIX24b3W3Y6aiElSiBRxm0w0J2mpY0Q/V/fxWUYWu5KBlw1ITuN3wQlR6qS/yFgSW
	rWpkES1Oci19M+amwl2EuS3lzk/HOALKFuTRsM2bzYOkZWvV3ozo7vuqRaKu3n5SzWzNx9etbBK
	zxzovrATvses4wq7qYLFFtsa6a8PnNVV4NgMZOKKsifrr5b2XtPugMjwXjd7PwhBoHCb6wNdvXI
	I6GgE6QO+6Q8q/dYlnYT2dP515BLA6AJfEB0akRFdcb2W4AJP8sQBCef8tY/dpY5vQHeDytFZfZ
	O1B7BQuTZ+2Wjgyu6rvJlfOVhGcfKUs5vW3vi2SCttY=
X-Received: by 2002:a05:6402:234b:b0:6bc:df72:a575 with SMTP id 4fb4d7f45d1cf-6bcdf72b008mr2337438a12.12.1796575472934;
        Sun, 06 Dec 2026 08:44:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:32 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 12/14] wifi: ath11k: copy the peer address for the RX debug message
Date: Sun,  6 Dec 2026 17:44:10 +0100
Message-ID: <20261206164412.2654357-13-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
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

ath11k_dp_rx_deliver_msdu() looks up the peer of a frame under
base_lock, drops the lock and then prints peer->addr with ath11k_dbg().
ath11k_peer_unmap_event() frees the peer under base_lock, so on a peer
unmap at the same time the message reads freed memory. That takes
CONFIG_ATH11K_DEBUG and the DATA debug mask or the ath11k_log_dbg
tracepoint.

Copy the address while the lock is held, in builds that can print it.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index bf10f94d17f97..a593b52cf8643 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2568,6 +2568,8 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	struct ieee80211_sta *pubsta = NULL;
 	struct ath11k_peer *peer;
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	u8 peer_addr[ETH_ALEN];
+	const u8 *addr = NULL;
 	u8 decap = DP_RX_DECAP_TYPE_RAW;
 	bool is_mcbc = rxcb->is_mcbc;
 	bool is_eapol = rxcb->is_eapol;
@@ -2585,15 +2587,21 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 
 	spin_lock_bh(&ar->ab->base_lock);
 	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
-	if (peer && peer->sta)
+	if (peer) {
 		pubsta = peer->sta;
+		/* the peer may be freed once base_lock is dropped */
+		if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
+			memcpy(peer_addr, peer->addr, ETH_ALEN);
+			addr = peer_addr;
+		}
+	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 		   "rx skb %p len %u peer %pM %d %s sn %u %s%s%s%s%s%s%s %srate_idx %u vht_nss %u freq %u band %u flag 0x%x fcs-err %i mic-err %i amsdu-more %i\n",
 		   msdu,
 		   msdu->len,
-		   peer ? peer->addr : NULL,
+		   addr,
 		   rxcb->tid,
 		   is_mcbc ? "mcast" : "ucast",
 		   rxcb->seq_no,
-- 
2.53.0

