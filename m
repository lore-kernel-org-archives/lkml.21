Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747152;
	b=wf3GH2kaBPn0Wi8hC9Sbt5/08XcschtCDpbJBvsy6RO0U4wMCwX5iSrAehYVINbFqAdx
	 hxCw5vOXhCLh6bVohXWtYllrvU0u1UeHZ2BpdsUEOcUnmZigMukTTyE90yKOuQEeCqfbY
	 eSxje4vXMa/idd/vJd7Z1T4gBc8PQrNVStj27w2V/XMYGwVGzwin/rVLiU6TC+EYJSLzX
	 N1RfHwKpx9RERf6zwWiiwb0Q800KG2YM3drztyXJfCNFnpWyCPdfYKmaxGqAkHosb3AbC
	 xsHZjhO0GuCtP3/PBkqDdaQOHqmClUHtJiBGNmS8fJErtYzxPdHQHnm6ck2PokElMuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747152;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i+AgClVlDyPMbR/mRKsD5Y9i1dWtbFMJoOlYTLCzYGk=;
	b=olhPrAsDEpTbOOdRjJL6BvGtlj9CKRCF6GN8zluEHaaYcv4N7+c1QT+6rjPiQ8NQK4KR
	 xmntZSHtYAfknzvdJ9X6qNb+j/tg8o73J2YEAXz2kiiOt1WkeV2375ldtU0K4UqZcgmYI
	 5K2ES5ff7NR7+RzAmVKfqr/mEzagh8yqz5H/9vlWdqrIb59wV4aXKRlirxg1C2Bu3N0bB
	 16+2GB8vZFaJ3iZUBygreuvL5hAAODnLYxnR5NXYdEbo6Ij6mLfi891I7qY++qryGLwqH
	 50T5hilQFH/tI0/oDCkL93QsJd1IOFC/xIJQnjS48bHnVx6xM6bPqHt2O4GbIXh+Wyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k/NsI4mT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E738A606A32D;
	Tue,  8 Dec 2026 16:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k/NsI4mT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796747151;
	b=bWM/2afm67KPMJrQp+x1T5qUrdBnHuRRmWUb/Gai7riZOSzxSg3qHcUVJ1Fc/Fl+p9WE
	 0RS89gq8AD6m0lwdwoUInNxFq3E1D21m8OB8CCzxkPgpABqz6VmrRqFUwVocxLeVBh0YR
	 qJVPaBOp3rxtdd/shfQh0R5xhPDdnkr41ucagFCWpTto0TycOk5p+kv1WKqV3avCbOyOF
	 8brmZSX2oQhNOfo10FtWDadjbCNl2JTEogwSGLr5Soy9VKTYJYT+HHgu/ki8INPtDQxWC
	 wXEi6jvW8q7i3LIQkoWqvz3k7RgFEXCE/2WCqMKXSIbnBTsfhlghr5Ou6SEgxYN2ocQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796747151;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i+AgClVlDyPMbR/mRKsD5Y9i1dWtbFMJoOlYTLCzYGk=;
	b=u0eiw+/gWrzY/iZsjV+oBYfMACGy0Yoa9V+f/W0BW9Qm8Za7tUcf966Bmbk030KP0n9f
	 Os+pgKuJjqyiVCVpHHthAmzcMYsIzYdY8IakFWu0HD7yulYPg0DJDL7G18WMZWJLD1eBK
	 P416aTOkNzFvqNg83A9g06cp8rJely0rvbi0qYFDwF/xF5lBS+0O7Y3BkftkrPcGxjqsk
	 9ooqHX9d2Tekj8+SKKY9AxxnkYHHf0iHo8wJ3V6mACVtfUig/FEV6LO6Z2hc2ExnMG+FD
	 fBROTQDjziRUlnH/yTon3MbzEOnWA6Dm8NcDHYWebKIkyUMngxv7oxPIOtTbpVO/zMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47A641F00936;
	Tue,  8 Dec 2026 16:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747151;
	bh=i+AgClVlDyPMbR/mRKsD5Y9i1dWtbFMJoOlYTLCzYGk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=k/NsI4mTcnZE7oqwWdeVEEeJ+nMTutgscYQDp74vARaT6mLiy33iWNMCKB5pDRBu7
	 p+vYmz6jx/KvJqTTAYIGMsd5jXXBCd+J8GKWQRncQOfgtLfMs6ehDqTKxR3iPDLU0o
	 qVkI7XSu+ZJuTTOMS+qXU7mRcMkLNo8JyfSPLBmg5VNxJfQVq077gnhcmU8sNyUGM1
	 H+sME3i5tfgKFYjvek7jd0inQQkqVxNyi0aiCXdQl21JND364IMTbl3dLxtBpFkLuW
	 vz6iiaHj5zgAT1C6Ab3lVIWjAokB5uXsK8qQSGZoE4IeL7QqmMyob5CDwoq7vDrBVd
	 sGn/0l5CsIbOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA5B751407;
	Tue,  8 Dec 2026 16:25:50 +0000 (UTC)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1_via_B4_Relay?= <devnull+sariorkunemin.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 19:25:50 +0300
Subject: [PATCH wireless v2] wifi: mac80211: check for a NULL link in the
 MLD data RX station loop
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
Message-Id: <20261208-mac80211-mld-null-link-v2-1-8ccc2f1ab54c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOQQ6CMBREr0L+2m/ahhh05T0Mi7b8wte2mBZQQ
 7i7gAdwOZl5MzNDpsSU4VLMkGjizH1chToUYDsdW0JuVg1KqJOUosSgbSWUlBh8g3H0Hj3HB1b
 K2dJUxjVOwgo/Ezl+78U3eHEiTzlD/XPyaO5kh613y3achz599g+T3Il/c5NEiaW1Zy2EMUbra
 xs0+6PtA9TLsnwBdWm+btgAAAA=
X-Change-ID: 20261104-mac80211-mld-null-link-82fc4b8bfdf1
To: Johannes Berg <johannes@sipsolutions.net>, 
 Benjamin Berg <benjamin.berg@intel.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796747150; l=1802;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=ICQHEi3dEhNU01cnCB5Soeo2Ggp/JiLbYrcgiUawNh8=;
 b=FSnwHqeB8WvcEjO8E+vu5L5uC4kvyUsa+OrQe0SsHX01p/nV+Vs2eIdSiDKRiaXL5/mHB1a7G
 r0FBV3vk6EuDwLHP0xDfe/RpexnJ4QdTX0nRSEI4X01Bp254jTLZNUW
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-Endpoint-Received: by B4 Relay for sariorkunemin@gmail.com/20261103 with
 auth_id=1408
X-Original-From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Reply-To: sariorkunemin@gmail.com
Content-Transfer-Encoding: 8bit

From: Orkun Emin Sarı <sariorkunemin@gmail.com>

Since commit 6d531b9af16e ("wifi: mac80211: rework RX packet
handling"), the MLD link station loop in __ieee80211_rx_handle_packet()
passes rcu_dereference(sdata->link[link_sta->link_id]) to
ieee80211_rx_valid_freq(), which dereferences link->sdata.

ieee80211_vif_update_links() clears sdata->link[] for a removed link
before the link station is taken out of the hash table. A frame from
that link's address in between finds a link station with a NULL link.

Skip such link stations, as the management frame path already does.

Found with AI-assisted code review (Claude Code).

Fixes: 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Regression in v7.4-rc1 only; released kernels are not affected. Still
present in v7.4-rc6 and wireless/main. No reproducer was run; build-tested
with W=1.
---
Changes in v2:
- Shorter commit message.
- Use my real name.
- Link to v1: https://patch.msgid.link/20261104-mac80211-mld-null-link-v1-1-4cc9a00bbbaa@gmail.com
---
 net/mac80211/rx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index ecee9348c7..038bca60a7 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5469,7 +5469,7 @@ static void __ieee80211_rx_handle_packet(struct ieee80211_hw *hw,
 			sdata =	sta->sdata;
 			link = rcu_dereference(sdata->link[link_sta->link_id]);
 
-			if (!ieee80211_rx_valid_freq(status->freq, link))
+			if (!link || !ieee80211_rx_valid_freq(status->freq, link))
 				continue;
 
 			if (rx_data_pending) {

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261104-mac80211-mld-null-link-82fc4b8bfdf1

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>


