Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014821;
	b=gPrgdcjTVmiZ8fj8IZ1DHdFV/b3KL4XUK9X4aHjF5KR+qEjRFXb8W5561UBeuMtAnkDa
	 K05WRcUcodOOZ5s4DCGUzWwck3e41fq7tgLTBlLAKlvvaauj8f6dUjuZ28DBOIl5Vx6+P
	 fsYx3c+Kp6OJvJql3Mo4SZ90abjaBezYKIgpD9PCvPVVfv05cOatSFCuCbZu9XkiDA5yL
	 Ou2DgcmaSRTdB9JnxKKwsVYtFSbiEX/xmze+UNZTZPV/BF16XPmnzURIDoNfkDjXjusiv
	 jTlfMPR7MNy7sMimL69g/83vU+jAd7KGyHQXaZLwLdmEiDTjzaEjvdokdh2IxYg0D2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014821;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=jeSxFRWiWbzoQiC120znWbwGm8hM/aZvogZMw8bJ9ig=;
	b=1Nh6BcMQCqO2qsyMEyAySDtZS6H30kWeMgQ0lY2xxJTdMGcsANXAAYNBc9Reh22767dn
	 fgoIH7lD2mGMGnHV8ryCyLMC9nvzZ/Tu3OTE7SmfiqJmNyMOK9jJ9omRITNzAq71YrD7Q
	 CY4pFXVKMliYcmSx6vCSEw92dfiyoHzJdTK/ZDMi3LkEv3ved6Fpw0VBZpbUPgarA+ydu
	 dIp50l86/9CWKbtTCD0SfTE9dtaQPc6AhugVgfw6VM5zIu4RoKo9Nj4l7SQ3Swa3iUC/C
	 BNxfrc8g+LMO72bP5QqGMz9k/Y7ITkkH12KiInrYPfattLvz7zSBYuz+10VXJ28MJ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFAB606A327;
	Mon, 30 Nov 2026 05:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFAB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpsz18t1796014795tddeef5f4
X-QQ-Originating-IP: mvpDRfbwewUhpfBPSFoJdmxlsCrBq4UU/zYBmjTCiNc=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 12:59:53 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1358183070594685500
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Felix Fietkau <nbd@nbd.name>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: Avoid out-of-bounds read in
 ieee80211_rx_mesh_data()
Date: Mon, 30 Nov 2026 13:59:50 +0900
Message-ID: <A94592C570CAD61F+1796014790.205263-1-huxinyao@kylinsec.com.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: OJaSdNvGbayWa1j9yuw/xsY835rA3GlfUvEqYN1McD6jed/5+tbzX9Sm
	446eAbz+IxKpPtUdFHpfUvWR2m+THbUbcA7ptv3lSiMGjUUZGA/w9beDgQM7s96anaLLNbX
	vTqBdl3pHPA8KMpTpx+C7Vncf5Pkr0uQz1jZ2Upf9c6iq3F/cMKiDmIXqLjFY14tjB1mLiS
	iuqhVr9r3VuENOlwDeIlfsBzjqCl1eTksiTJD4cyIzvx47k0Avv46tDr6t1Iiyof8ItDZku
	3xWkTceVswCnpVONv94Y2CcePOhfoX/ea/iBN0j/xS2bmENrR+Mvj7eCK4CFiLEv3IsJ+9X
	ijHA4/Se9mT0aD/N+J3cwfOSN1/5AmW1IobDFWZ10kj+tgSyazNmGuMxFEXPxyTVBZIWW69
	Z8RraIQYB4yg84N25S8nz+XGf3lNYANFXeDeOKn/R4vQxI5tlDrUyy83naanqZunOz7z4X8
	L2HokTKWFKtx3puLhE9dLI88FfTbeX7heWd71mNBfBv1UEvy97J+tXR0uFc6ZPY9V5ITbDL
	4O9uNsPqFEV9Og/gnegaLuEL3GgD3kwpsEFz+66b4Ki2tOSTCdV3cSw3tTktdAmNzkLR4Lc
	0Oy8ZPgPbchZqf/zo/+2mr446dLdBoPXE1pVvrz/cGCaCU3bvZEcB0uqRec/hTwerUlFvuB
	jQNt9tgu/dWX2A0xMDv+Z7sA7xdounJ6LSZ9sAU+wfjRv4OsDJYWnoD7xuv6pjDdOSzb62j
	0DZBHDJ0xgSSffccP7O/u4UkeJPynwRTNYz8PC0TIhZ3/rWJEh+2aMC2ZTRL3o2JSAZ+D6C
	/wzqWRlkyeISPmtg0vwdGq90GTCoxNTwwgv5P6fbKfztD9yowzfvHNcSg5XL+1Cgmak54A6
	Ay8t6GBy/NTSjqccxb0rmL/OVyAz1FQu1RRYgko5ux7KzNM0By2xdXkC0cmp/H0EzJGrD7Z
	dolq8cOEu70fR4SulX5L/2fj2YVA+eEpwnkqQ/T90LCTvB2nqtPSu+0Ip3K3B7wF94sX472
	Pf65t3fzjC9pfrDfVBdgKYwkXNOf4=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

ieee80211_rx_mesh_data() only pulls sizeof(*eth) + mesh_hdrlen bytes on
entry, allowing forwarded mesh data frames with fewer than 8 payload
bytes.

After pushing the 802.11 header onto the linearized fwd_skb and adding
mesh_hdrlen to hdrlen, ieee80211_get_8023_tunnel_proto() reads 8 bytes
at fwd_skb->data + hdrlen without checking the remaining frame length,
reading past fwd_skb->tail when the payload is shorter than 8 bytes
(unlike ieee80211_strip_8023_mesh_hdr(), which checks hdrlen + 8).

Check skb_headlen(fwd_skb) >= hdrlen + 8 before calling
ieee80211_get_8023_tunnel_proto().

Found during a GLM-5.4-assisted code audit and verified manually against
mainline; compile-tested only (not triggered at runtime).

Fixes: 986e43b19ae9 ("wifi: mac80211: fix receiving A-MSDU frames on mesh interfaces")
Cc: stable@vger.kernel.org
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
 net/mac80211/rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 64352e4..f4bb98b 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -2925,7 +2925,8 @@ ieee80211_rx_mesh_data(struct ieee80211_sub_if_data *sdata, struct sta_info *sta
 
 	skb_reset_mac_header(fwd_skb);
 	hdrlen += mesh_hdrlen;
-	if (ieee80211_get_8023_tunnel_proto(fwd_skb->data + hdrlen,
+	if (skb_headlen(fwd_skb) >= hdrlen + 8 &&
+	    ieee80211_get_8023_tunnel_proto(fwd_skb->data + hdrlen,
 					    &fwd_skb->protocol))
 		hdrlen += ETH_ALEN;
 	else
-- 
2.43.0

