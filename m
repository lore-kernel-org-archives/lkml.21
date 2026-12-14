Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264322;
	b=WVqwSmoCAjVmj592iZqcMviLMt5tJqbi2jeSBzqXoqq3jMxOnjZC6EUR8dOcKaQj5GdM
	 eXBFdFYdgpFdkuOlQAUVcBSnOtKNeS/gJdL7acNbeUOxdbAHFqET5VueCH8qABj140SOU
	 Oh9fmdrsb4ju48u63ng9yGd/T8g2pImmtuTttFFInH9WQ/WYUfeOB5edGOzq0Lz+ckTpY
	 tKL9BlctVUHGWLsgwPh2ZMhKbpDrjCl7n1t+a86KofjmC6+Kcdjjrrwpd8qbsk8okHZjr
	 y1/8Hr2jZc5VYBPO0YbsRNDm0qy8YLTRZPLDsf22CtzU/gGt/dxj1PlAbj6dYuOuBrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264322;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WXFQ12PjvAwAXMUMIWY40JgYVvtNaVVQtvsDJWgSjzQ=;
	b=ItlXt04Th7l7eg7p2KTF4HNTh+flvmKfGwlmwwjxugOoPKgKlCuyiX1iGgCs4iUhOMnu
	 Qq7ExqM0hHgQSf7KZmP4w6ccroNKq1MlOBU6XV4ENr26Srpn9SAbwVWXpK5bk5dZR/H7s
	 gqMn+QSWEjSJaGl/rqdPYTwb2Jyf2kawvhaKVrad1f+qbknd3cHSdEYVxJhnRXpAjyHgV
	 0kra6cN7IvvubWrx8OeXEAZvvQI9u/eiT+G3M1iTnXjvxxU7CpP9SOPEvKJ+uYqL3nEpi
	 DdAx4GksJRj4nouMQORV9KxIStC1vCSjj0z8g2W7muRYt1fuJU5JWH5nd6zRQ8/eBDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Y2y0YOVg;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FE7606A69F;
	Mon, 14 Dec 2026 16:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FE7606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Y2y0YOVg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=WXFQ12PjvAwAXMUMIWY40JgYVvtNaVVQtvsDJWgSjzQ=; t=1797264321; x=1798473921; 
	b=Y2y0YOVg01vOGq9lzRXCJV81xdN1NqRUj17deFaw2G0vJwKQiHlsWeeUprSO+X7k+q2IxyHINSZ
	VA8HGu+55uqjU+kvz4gtOAqckSsyPf3a4zNNpnQrAcujSkTwR0SudZxDHQD0U/B4cYeuKUUxZAxWe
	Uvp09AEGBlYOR2xfclrc11i4RW/8Qu+1u+PKbJ1I3yarKc72Ja7ipb4bzQKsfiNFPqYYp5d3a6Xhu
	NnRuDcKF/ytmmp22yxiXPxlMcrfH1WV8Q0DIIzuxUZoN0PYgaPtVWrhS3IWEDAMhV8d9wDTJmxCDl
	oO++HM+NZIb6CyHYuQ5Zng3NcJj0y530bahQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 14 Dec 2026 17:04:08 +0100
Subject: [PATCH RFC 5/7] wifi: rtl8xxxu: factor in different location for
 MAC address for SDIO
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
Message-Id: <20261214-rtl8xxxu-sdio-v1-5-d3c2f1705eb1@kemnade.info>
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
In-Reply-To: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
To: Jes Sorensen <Jes.Sorensen@gmail.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 hns@goldelico.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1833; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=CUWTgj979rVH0gM7/rbTg/cT5l+IaAIgQ2iHiZ6CtzU=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrIBOeTrkqbeKzIyC9QKRAdYS7wGdRhhfozVRyI
 XKwj/KhJhSJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCayATngAKCRCEYUX6QCjc
 8cliD/9vSqUP3cde9NZd01/4ioZ/AP/xlrwciLO38FwoZznycxh1sg2ozZ0q4Xs0CWX3d3JtJ+h
 fHm+EIooWR4wARp6DJDmoS6N1KS2OBb5YIANv0MrUK9sT+dG/etKwREULBS+tFcR1uoosvKd5qF
 O4TzleHbJ8ZQc1t1+ZgR7W9PDkN+uo639BCH98Tbiv+yUewD4q+yjhBToaOtvdBgWntCkSYqcAy
 EMqeQ1cHGk8phcChAxc7jWKMcx83Bs3w17HwLI8U3WYBRRbL8gw5Eqk97Wb6hX6BgDjYlelrKlV
 lFaSN/vNCRDOiYuqcIP4Tb+8Hephk7Y3JRgomd71Bb71hRIqYNNBwI9lOhwo2ZU4nzkrkeKcDnZ
 haiIZndAcwSMA8YxXpLbKeekVSQINFNZbaP9nEvDihyi49utG1TzWESeaOG4NK9mFVIw6gxjBTI
 86ExArhYqlEzuaOFVTWwDIpI8w54KwzFtEzdZkqDIBFT6zUa8awIhSV7nOYRA02+pfaMUWvY9Rs
 S+Hm1lZe3aEBt8qpwwDuT4cp//oko99M9SQwEJgoOqynOQnOFBLfYCpc8LkbDXaMUXFZykkSjLy
 CeNVr0UQN7q2ykR5GEB9/lYSphW4lvDbaaUiItchVZZgMo7244OjJO06fYWrl4E6Lvoy6NuBV0U
 1tVKCvI/4n2qlMA==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

SDIO devices store mac address at a different location than USB devcies.
Fix Efuse usage accordingly.

Source: Efuse dumps of vendor driver, file include/hal_pg.h
in vendor driver.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/net/wireless/realtek/rtl8xxxu/8188f.c    | 6 +++++-
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h | 6 ++++--
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188f.c b/drivers/net/wireless/realtek/rtl8xxxu/8188f.c
index 1848b490d85fa..0e513f217b398 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188f.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188f.c
@@ -709,7 +709,11 @@ static int rtl8188fu_parse_efuse(struct rtl8xxxu_priv *priv)
 	if (efuse->rtl_id != cpu_to_le16(0x8129))
 		return -EINVAL;
 
-	ether_addr_copy(priv->mac_addr, efuse->mac_addr);
+	/* SDIO devices store the mac address at a different location */
+	if (priv->udev)
+		ether_addr_copy(priv->mac_addr, efuse->mac_addr);
+	else
+		ether_addr_copy(priv->mac_addr, efuse->mac_addr_sdio);
 
 	memcpy(priv->cck_tx_power_index_A, efuse->tx_power_index_A.cck_base,
 	       sizeof(efuse->tx_power_index_A.cck_base));
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index 902c63f678b93..4beabd6a7578c 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -1202,9 +1202,11 @@ struct rtl8188fu_efuse {
 	u8 vendor_name[7];
 	u8 res9[2];
 	u8 device_name[7];		/* 0xe8 */
-	u8 res10[0x41];
+	u8 res10[0x2b];
+	u8 mac_addr_sdio[ETH_ALEN];	/* 0x11A */
+	u8 res11[0x10];
 	u8 unknown[0x0d];		/* 0x130 */
-	u8 res11[0xc3];
+	u8 res12[0xc3];
 };
 
 struct rtl8188eu_efuse {

-- 
2.47.3

