Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744531;
	b=JF2BsCE9P2DlNnJheQlZnmv07kCd+luhVK2FH4fDTb3pk0hbY/nzN5l0l2Amm0jlaeJ+
	 K+K3gWJcKkkYvatLKKVUTiUAAnopMjsLwRGu3DBEhfU3+x3Nt9ZdVQBIa84B1jaUSFnmS
	 /Odyy0qWAh6GrT8Cw86olqtSEaX6F/qhB7FHCCxzIUcJBAT2eq7gr8mkaphFPceHmc0BV
	 i6cuq/jjbG44BucaqOmS7uWTuCQ8nxxUnAkgXhxpVrIA2L4uWONk/BamyhxtGLp1N9kWe
	 aksZvQ+BJSrTiI3IYQBEJ0vBnszxEPyXEp/lOSNH5wEqodan6pudUPIgdtwFAGo13RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744531;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DIQufSbFN58RlwBXKpudZB2MrXnGMzpB8CBI/NKtKaM=;
	b=SLZKTt2i2iMin8pHMH4vhqL38hwgfFrryQbPJNFkq/z4b1cyE31e7On099s6Lt4YhD6W
	 B8A2EZdqJimDE68XloVMLbC0f2BJ+HritTBPUI1LdpEro0m15YzJWl7nfJqAZAa4JyNZO
	 RIL5nTLdXMvL1WZVktrintK6PtB2xHB6BUt8Fho8m5t9u2wh+Q2S5g7hjkdJvGCpKMGb3
	 Dbvr3jm3WiZtSQIWL6TvA3yoPIXgk0o0aq3WZAIbdDsE6/g0F6sJ+xzSGR1QVX3BWhUIe
	 QoiMR6kfYB3r2diATa3MELBjMYlDhUxWdCWhWXv2UWxYq4efpEnZ5kcQJ/fE0NDQYow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7J1iXF3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F533606A334;
	Tue,  8 Dec 2026 15:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7J1iXF3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744530;
	b=ecwgX7SD0qBaLJOc+ULRUk32FOtQAnOuMoyoC2+Dja1GZnJdEJkkUUkTLrrlEO7yxoCO
	 4GhHPnD+MTDKPHfMDGnudIJKmue5XkrkKloB/CbwF8w/30gnfXV49heGxalwLwfVN/+Gu
	 OuPRwRCt7mXfBO1mT/KQz0ZQGQOW08XeYZ5rk8BSn4pNjrmNHWKdpb7VzATad2UZuWJlw
	 OKOCzw2agtw0t+pEQKJo7U+1zFtgiig5oqb3aDDdXCXSoZvl9tVRxt+MHiA+vSVez1Jqg
	 mYFq5LykA2mj3gyZkQC7AB3cmBIXhiBw0CHMMZTA57J/CXn+fduRLli7kn1q9nuFicA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744530;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DIQufSbFN58RlwBXKpudZB2MrXnGMzpB8CBI/NKtKaM=;
	b=pqidKSwWXaZsF4bVlSBgNMHbG5JqRlJBeqzIJR0NPQwIsuvsh4y5ArdkrmlJlEr+3jNM
	 5bozJ9blnpzCNDaZD+yHnaYT5XquqSIia94DBE2vPpGg76kfi5/IzlWBe2P4eJDRPJRIE
	 v0Ziyqy4XIYxyHczrArnjcdGdkYChMKD8jtgFAEzTHfd/u7OHc1n4OjMnLbUeN1xPkE3m
	 /ZuxzvsE8V4krtP3L8aSL04uVSQkG2hgu1xbqUIqCbjsjHOM9Sb+84KwtGw9/ZYzgvSAx
	 kiGovDRqu1wnPtoEAXDnO9vfoPaiCfcBUDllpE9/uwUCOSi3ThQ+9H1L6sfoHkijB6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 519B31F00A06;
	Tue,  8 Dec 2026 15:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744530;
	bh=DIQufSbFN58RlwBXKpudZB2MrXnGMzpB8CBI/NKtKaM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q7J1iXF3o2XZ93+wigpYmk+6fmARDdltnjkG1YUdWjFXdLNlHKshP+hV6UEXqPlJE
	 gck4dW4MIwbkqp16DosRISCa4PnslP25COAT7dph0D2tUP91+1NFkHtS0LR1erxcYA
	 WL270ULJTfmMIZi5lYoaNIXhwDvOeyGVtZqSsQlARQ/TWhEUVvE/LIVgmQ9uHwCglm
	 o3h31lFqWfushzjXTIKc6NWPW2N24rdCSlfG4YQY6/dp4t14sA6cyL202uL45Bi/0L
	 MaZ7n9WMuMTsL0hrhuOsrAT8sQU8ZcY1f6Yg5yj/oAo42hNRlFudXNYhb4FQpZPa1k
	 0Q/OloDwC1Mtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D31C7513BB;
	Tue,  8 Dec 2026 15:42:09 +0000 (UTC)
From: Sebastian LUCAS via B4 Relay <devnull+gomme600.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 16:41:29 +0100
Subject: [PATCH wireless-next 2/7] wifi: mwifiex: fix P2P GO management
 frame registration with host MLME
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-mwifiex-host-mlme-fixes-v1-2-ed6d16639549@gmail.com>
References: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
In-Reply-To: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
To: Brian Norris <briannorris@chromium.org>, 
 Francesco Dolcini <francesco@dolcini.it>
Cc: David Lin <yu-hao.lin@nxp.com>, linux-wireless@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sebastian LUCAS <sebastian.lucas@actia.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744525; l=1775;
 i=gomme600@gmail.com; s=b4web; h=from:subject:message-id;
 bh=hYQYLmeofUrdjLJLaUisIv2eiUTwtYvFS7ESYLfKUGs=;
 b=LZzxoAoTkITbvwMR2YONdYYBVyPmd7aJ8RFhGrgXLor9yBBCOyYOmA6CVQqd/Mf8wzimO8vVt
 vFg3l5fuO2FDwDWD5+a1+d16Tc9Rri4u348PQTunaf2kaz+sesoe8Y7
X-Developer-Key: i=gomme600@gmail.com; a=ed25519;
 pk=/HiazxZc9wDoTxBDZT9YkSdrk6MXUAFD28cKiEMk0Po=
X-Endpoint-Received: by B4 Relay for gomme600@gmail.com/b4web with
 auth_id=1801
X-Original-From: Sebastian LUCAS <gomme600@gmail.com>
Reply-To: gomme600@gmail.com

From: Sebastian LUCAS <sebastian.lucas@actia.fr>

When host MLME is enabled, mwifiex builds its own copy of the
management frame stypes and extends the AP rx mask with the AUTH,
ASSOC_REQ, DEAUTH, etc. subtypes so that hostapd/wpa_supplicant can
handle them. The P2P GO entry is left with the original, reduced mask.

A P2P group owner is an AP from the MLME point of view: when
wpa_supplicant brings up the GO it registers for AUTH frames, which
cfg80211 rejects because the subtype is not advertised for
NL80211_IFTYPE_P2P_GO. Group formation then fails.

Use the AP management frame registrations for P2P GO as well.

Fixes: 9588469d0697 ("wifi: mwifiex: add host mlme for AP mode")
Signed-off-by: Sebastian LUCAS <sebastian.lucas@actia.fr>
---
 drivers/net/wireless/marvell/mwifiex/cfg80211.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/cfg80211.c b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
index a30fd0c93..19bc7ec45 100644
--- a/drivers/net/wireless/marvell/mwifiex/cfg80211.c
+++ b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
@@ -4763,6 +4763,15 @@ int mwifiex_register_cfg80211(struct mwifiex_adapter *adapter)
 			BIT(IEEE80211_STYPE_AUTH >> 4) |
 			BIT(IEEE80211_STYPE_DEAUTH >> 4) |
 			BIT(IEEE80211_STYPE_ACTION >> 4);
+
+		/* A P2P group owner is an AP, so it needs the exact same
+		 * management frame registrations. Without this, cfg80211
+		 * rejects the AUTH frame registration done by user space
+		 * when it brings up a P2P GO and group formation fails.
+		 */
+		adapter->mwifiex_mgmt_stypes[NL80211_IFTYPE_P2P_GO] =
+			adapter->mwifiex_mgmt_stypes[NL80211_IFTYPE_AP];
+
 		wiphy->mgmt_stypes = adapter->mwifiex_mgmt_stypes;
 	} else {
 		wiphy->mgmt_stypes = mwifiex_mgmt_stypes;

-- 
2.39.5


