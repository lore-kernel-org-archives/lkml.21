Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744531;
	b=R7fSj5V5EnK/QzwabQm+JHGW/n7RBa9e/wbBr5+kthoS2ar6aTazjY+9BeQyjLiGiJUt
	 9XZSPM0ZlwE8ln0ilz2/bba0r7e02KU/VJyBPZW5kES0YdKaQ1ULVwPTINzqn7Az78bMA
	 39gd+OOBtybyqF+Saeh4M9iOnkQsfdpLPZ5oqpxL15Pn06HbK0/UyLoMZaEXDpW0qs/hJ
	 90cp3qlIH1LDrlwhbN0/QMluTxmB0DDjycgBxt1vyD+u6iKcsAT3uumPanPT5NTzKhrBu
	 klJgqcthye2lHTEaSFuv1w9sbMAoVBvVA0SqUm0h9NWSNzzJR2Xy8VXV7W6/TiQeuEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744531;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Uus1dcXViWc7IJq6L8jpXKZZ93kdG2dvff/DNnXc7bM=;
	b=JkTpkxiNoDX00bkL1monOIdA8PQfYqyEvm3XkoGE6bHCzpg1g7w+Ak8ou5abWAmAlkHD
	 ya7kpyOaFRqeO8SuavjP2R17CwsJE1rhKPkPikpGClwNQEyy0q3iTdkWvG25ITYdTEpJx
	 8dMx76P4aK9Pd0hIMZaboyyfqXRic4BBSBPlbXnxL9f1jXzLxtYa9kDwwyrigJ82mFimS
	 C6hBaykyLMSPDvgQnYx0f8jyP4giFH8DtnjJ57GCeK+dPbDmExO7Mp24P0U9kGhl9llUE
	 DnA3ll+G9WfTFUcXs78YJyl5ohm1hDdY7i86SAApVoX6NBGwO6DV+iL1v9wrAtl7ubQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n51pi+Qv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71B4606A32D;
	Tue,  8 Dec 2026 15:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n51pi+Qv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744530;
	b=pZA6usYVommaUOg9qAyyDU7oWkvdxx5AAW5bLIHjpkOiWi1Gu5c7We8FIn5ts7LCvwr5
	 Op6UA3h3R/PC1R6bIKEo1qXnrljF5ePekABoNFFTOEbKBi/64Tad6NIyDi1AJREIkYxQX
	 S2nS9BpHJyMh9fp7kOu8k/w/fnv0qrMvFiw3rrgAZ1sA0ExDjFKckV6NXuVjE28o/XFvG
	 LsH71TpjgaaIFhL6rHMN1pjb9z3oInPneY/KwkIpzEWVBYjvkCBgg9ObOEVBw0MlHhktj
	 nOogvZRoFWplG6YwL7gtWtkJSxz9YunGTY2rop8ECG2tOV85PEgbi11vkTxaCty9MHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744530;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Uus1dcXViWc7IJq6L8jpXKZZ93kdG2dvff/DNnXc7bM=;
	b=osXeZ/Hlpo8J6KY7ajgLbrk0pkC6TIYZicsbzugSyRXyrtiuV4D8tmf6inBW1+0FZ70S
	 g7b2K1MH8M84Mfe9CR+yxDuZvXten0iF7NPcxtpfTLql/trfSkgNe4OJIbcrsSWMamirF
	 MkR+4oc5xklnb9+jQqdePBalxsBuNV5SXaBACoQd9aInw999Nas9NocTXiivigyarYiym
	 BhTdBY4irJ45FXpL4nDTIEXkpbtCCKwYKTna+XkkmnIG/YSTK0CeN8zsEb+FpuPYh0QXa
	 ltvFGOBbAL4c2uaHYcrLxliI8lpcSvgYMT4ZAHNlMpiN2OUJ9NoC4PTv5iN4RfP1jhg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 276901F00A04;
	Tue,  8 Dec 2026 15:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744530;
	bh=Uus1dcXViWc7IJq6L8jpXKZZ93kdG2dvff/DNnXc7bM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n51pi+QvZwyETH/RNieVHJDPNTXiqq97Ga5Gtw0NRJtQWUYplLolwnOvDON2qPMMC
	 a8wg5xMewjJutmlR2pWnhJ9jqDyaDsF+yZhBEjR5Rs+Pi0T8yt987U+lhtNErko3iP
	 Mdiv1CK/nbcCaVli6l/xH7OpVDa5RmGBDHXe9fEF1X8n3R6Jrz4G1X1sX6eG0KeqMi
	 mfxrwzN/yke7kzL7eWyq3+KcTftVgel66zUN9hriZMzmYIko8Mdce6+kI+qDDojXv9
	 hhVkEZZ8sEQ5P41I3smPzfKYmS18kU5rBNMEwd6UAZpYIIsKGv1Zr85r/e7ZhcC7kG
	 EFpYiA+fgxrZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A839C513AC;
	Tue,  8 Dec 2026 15:42:09 +0000 (UTC)
From: Sebastian LUCAS via B4 Relay <devnull+gomme600.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 16:41:28 +0100
Subject: [PATCH wireless-next 1/7] wifi: mwifiex: support WPA3-Enterprise
 (WPA-EAP-SHA256) in AP mode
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
Message-Id: <20261208-mwifiex-host-mlme-fixes-v1-1-ed6d16639549@gmail.com>
References: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
In-Reply-To: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
To: Brian Norris <briannorris@chromium.org>, 
 Francesco Dolcini <francesco@dolcini.it>
Cc: David Lin <yu-hao.lin@nxp.com>, linux-wireless@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sebastian LUCAS <sebastian.lucas@actia.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744525; l=1332;
 i=gomme600@gmail.com; s=b4web; h=from:subject:message-id;
 bh=1RncIpCG9DpMdnW4FsZhPwDO4MzrNQJjbHE7dRSSsZ4=;
 b=hVZRrnvliP/ePzLNPuSGFJ5muWq4iO+X1GhpT3ad6sULWXIGqMaBK6kcwCLRyDScPgfXEkjMu
 MtBBT4N1+PVBqQJK6NWAThn6aLvqnjp8+6au5O+sUU3EqeP6L+VUdIH
X-Developer-Key: i=gomme600@gmail.com; a=ed25519;
 pk=/HiazxZc9wDoTxBDZT9YkSdrk6MXUAFD28cKiEMk0Po=
X-Endpoint-Received: by B4 Relay for gomme600@gmail.com/b4web with
 auth_id=1801
X-Original-From: Sebastian LUCAS <gomme600@gmail.com>
Reply-To: gomme600@gmail.com

From: Sebastian LUCAS <sebastian.lucas@actia.fr>

mwifiex_set_secure_params() ignores WLAN_AKM_SUITE_8021X_SHA256, so
no key management is configured when hostapd is set up with
wpa_key_mgmt=WPA-EAP-SHA256 (WPA3-Enterprise only mode), and the AP
is started without any 802.1X key management.

Handle WLAN_AKM_SUITE_8021X_SHA256 like WLAN_AKM_SUITE_8021X and set
KEY_MGMT_EAP. The 802.1X authentication and the 4-way handshake are
handled by hostapd (KEY_MGMT_ON_HOST), so the firmware only needs to
know that EAP based key management is used.

Tested on SD8887 with hostapd and wpa_supplicant using
WPA-EAP-SHA256.

Signed-off-by: Sebastian LUCAS <sebastian.lucas@actia.fr>
---
 drivers/net/wireless/marvell/mwifiex/uap_cmd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/uap_cmd.c b/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
index 1c0ceac6b..3ddcf0fa3 100644
--- a/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
+++ b/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
@@ -56,6 +56,7 @@ int mwifiex_set_secure_params(struct mwifiex_private *priv,
 	for (i = 0; i < params->crypto.n_akm_suites; i++) {
 		switch (params->crypto.akm_suites[i]) {
 		case WLAN_AKM_SUITE_8021X:
+		case WLAN_AKM_SUITE_8021X_SHA256:
 			bss_config->key_mgmt |= KEY_MGMT_EAP;
 			break;
 		case WLAN_AKM_SUITE_PSK:

-- 
2.39.5


