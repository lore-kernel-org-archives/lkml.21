Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744532;
	b=sBVOHDZgxgAuU1PKHSmwzUQV2z//hnWbkOYX4l7+Y3YcEf8RwwyczOHf17Tv6DW09O5s
	 EoBaiI3UfS4prhXZlbmRS+qEtcFXYrHHhzNhpJhFT86awWtl+uITH785gzFfd4QYX9hqi
	 2BS1no5MG0qYylHbnRRPaN7TxsQUsP1VspdrT06x/Ppuau0KhVCFluH8d/Jv2z75YjEFi
	 cSY48wh/KkBawaJO5NmlcgRoZVm2/D3jLdIMNJKPMNBQDDkpaUjAoGpWyb9X/QcRKRYoP
	 jVcSui2evX5ZJa9rhGsty8fJaW9HxRLKuB+wa2Tu1AxAgsF+eUQYDLU7mjjIMXfJvgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744532;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=6Heq8eFSjtHN6GISw93sjo6DX377v/ZLkAdh0TkUxyc=;
	b=r7Jis+MVbk3Q/y0fSOlGec53b5B2vAKKDLqYRBELu/ypGHMqwnzdQdi3maHVshEtDRu0
	 SXv6/qkcVCTca9FBv1jFWzwgf20PGy1T0AkA+F5IAjg4WTl+Ys8rsp8x5uv6DDscRUgmn
	 jcxNPC9//+TkWReEF8ybvfGxVp2wkijbM7KFSSJKxHu0u2hI7aetmIMQbfiJAO5SnexmT
	 Q/tlQGkLljGRpFrVpeJjHKy+JMv044RO2mfsk+Tk89fHwS2jV8qRSVyjyppjFwyk+Itzp
	 mCQ43YiyvWBYUn8Bgc6AbTR/T0PFZAZ59QN522AQriNAwWwy1jREIEtPXbHfQBIF/qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gK0yDie+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752CC606A68B;
	Tue,  8 Dec 2026 15:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gK0yDie+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744532;
	b=j7dqA6M6fTznwajNWduyomymGBZ3e8H6KYHqyr1Vu7zBAsM76wb8I9G2hIqTsgxseBWW
	 nUwqOrfpFjVevNIZ0PV87XdFkPpGkGPNEHOjyD+lgJToAZQ0VFJ/cdnz4Do2AKxreXAul
	 qqrdjxdzJat/1XxVKtCeNeP9WoRrDaHF0jgPxZpi9/9K6/CcvusIqTdpouBYLL7yQKApy
	 ZIFhUYSD74NDMWbV7HF5vDpbRDfyWFxQnKQc7iNGgKF7gJrTbAwe0Ne9UCV2GxY17TsAi
	 +4ea2M9xO60SHOH4/lEkjmHXrCCZZ/YGqNZSLyJdfEYrcerQNplNptHlrcSraSHKMMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744532;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6Heq8eFSjtHN6GISw93sjo6DX377v/ZLkAdh0TkUxyc=;
	b=XyU5VJ2gkSDNSrD4ABo/fCSEelwkfP1BHqzc9yr6Ri0GutW/T8g5H/i2prccwLZHfOg6
	 5rPzzCFphSKEc7X4cG0RyheABD/ySbB6mGnFKwGVY/e6ciJO4uS03GvfP5uxVTGSySs7g
	 ZbCZL6iv2rGkJ9Fq9gKqby/a+Nm84gJBGC41WFgxxka+yj+v3d9jxAe7ocHYa4lIdEQEm
	 TibCAApB7L/tCk4UPfSzOrDJHMqTvGilt0FllZ+PI/5N0A/149lPKJ4hU8BJ5BK2fMYbT
	 DBIDHz5DJqYV3Ns1CTPCdeYvZSgVZIKznOFTvi9UzxSkaeyv4Dhhcc3pQdULGq5gTtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA4EE1F0092B;
	Tue,  8 Dec 2026 15:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744532;
	bh=6Heq8eFSjtHN6GISw93sjo6DX377v/ZLkAdh0TkUxyc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gK0yDie+zftP1Xsv0JXVeEW7VCZz0yZjCHyDRzRLJeTA+LYOViZNQ3h7C4sGze54g
	 DxNqliyt3O5t4oG/BYTy4KcbuX7UxN2cqhY+wkJTR0yfShuBupIT48XUDpa2/a3aUa
	 CoxHbfYsy5jUBAghyj5dm5q4EX//CEC3Mzw/oYqMylKbcTsQ593mFbTK61XBnWlhpe
	 Oxeg7YwimDV1Si0f88dTNMeKwumna+J0R/Bt7X/Y2L+kYJgDDf2NJuDlo/f0sb2ww7
	 Yv/SLY96z/twYRMbz92+VLmX0ZSYdKueTPEv4kYOTiSlV6z8mvjKfVJuKb+/lJ7nXh
	 N3Y6sL1ZPbtRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 33C50513C3;
	Tue,  8 Dec 2026 15:42:10 +0000 (UTC)
From: Sebastian LUCAS via B4 Relay <devnull+gomme600.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 16:41:31 +0100
Subject: [PATCH wireless-next 4/7] wifi: mwifiex: fix races between device
 removal and the iface work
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
Message-Id: <20261208-mwifiex-host-mlme-fixes-v1-4-ed6d16639549@gmail.com>
References: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
In-Reply-To: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
To: Brian Norris <briannorris@chromium.org>, 
 Francesco Dolcini <francesco@dolcini.it>
Cc: David Lin <yu-hao.lin@nxp.com>, linux-wireless@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sebastian LUCAS <sebastian.lucas@actia.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744525; l=3846;
 i=gomme600@gmail.com; s=b4web; h=from:subject:message-id;
 bh=RCfubi1PL1uH1KYdYIddxnESuIYaCzncVjJBCAiYItQ=;
 b=Vv8gGFcbt4L3MVeetHDmoDSicpf71bgjsQLXcjnOS0OtxtPAYQEG86GVP0peNIAapvPYL58pc
 tCXS3e3/CgXCCZOS8HXW5XHu2oDGckNW7x22Sk6CTmFeXkk8OzYkUOa
X-Developer-Key: i=gomme600@gmail.com; a=ed25519;
 pk=/HiazxZc9wDoTxBDZT9YkSdrk6MXUAFD28cKiEMk0Po=
X-Endpoint-Received: by B4 Relay for gomme600@gmail.com/b4web with
 auth_id=1801
X-Original-From: Sebastian LUCAS <gomme600@gmail.com>
Reply-To: gomme600@gmail.com

From: Sebastian LUCAS <sebastian.lucas@actia.fr>

The SDIO and PCIe remove callbacks tear down the adapter without
synchronizing with the iface work (card reset / firmware dump). A card
reset requested before or during removal, e.g. by a command timeout
while the shutdown commands are sent, can run mwifiex_shutdown_sw() and
mwifiex_reinit_sw() concurrently with mwifiex_remove_card(), both
tearing down the same adapter, or use the adapter after it has been
freed.

Disable the iface work at the start of the remove callbacks, so that
any running work is waited for and no new one can be queued.

Also, when the firmware fails to come up, card->adapter is cleared by
unregister_dev() but a firmware dump can still be requested through the
devcoredump sysfs interface, and the iface work then dereferences a
NULL adapter. Skip the requested operations when no adapter is
attached.

Signed-off-by: Sebastian LUCAS <sebastian.lucas@actia.fr>
---
 drivers/net/wireless/marvell/mwifiex/pcie.c | 15 +++++++++++----
 drivers/net/wireless/marvell/mwifiex/sdio.c | 15 +++++++++++----
 2 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/pcie.c b/drivers/net/wireless/marvell/mwifiex/pcie.c
index ecbe864b0..ba3b71127 100644
--- a/drivers/net/wireless/marvell/mwifiex/pcie.c
+++ b/drivers/net/wireless/marvell/mwifiex/pcie.c
@@ -434,6 +434,11 @@ static void mwifiex_pcie_remove(struct pci_dev *pdev)
 
 	card = pci_get_drvdata(pdev);
 
+	/* Make sure no card reset / firmware dump runs concurrently with, or
+	 * after, the teardown below.
+	 */
+	disable_work_sync(&card->work);
+
 	wait_for_completion(&card->fw_done);
 
 	adapter = card->adapter;
@@ -2829,13 +2834,15 @@ static void mwifiex_pcie_work(struct work_struct *work)
 {
 	struct pcie_service_card *card =
 		container_of(work, struct pcie_service_card, work);
+	struct mwifiex_adapter *adapter = card->adapter;
 
+	/* card->adapter is cleared when the firmware failed to come up */
 	if (test_and_clear_bit(MWIFIEX_IFACE_WORK_DEVICE_DUMP,
-			       &card->work_flags))
-		mwifiex_pcie_device_dump_work(card->adapter);
+			       &card->work_flags) && adapter)
+		mwifiex_pcie_device_dump_work(adapter);
 	if (test_and_clear_bit(MWIFIEX_IFACE_WORK_CARD_RESET,
-			       &card->work_flags))
-		mwifiex_pcie_card_reset_work(card->adapter);
+			       &card->work_flags) && adapter)
+		mwifiex_pcie_card_reset_work(adapter);
 }
 
 /* This function dumps FW information */
diff --git a/drivers/net/wireless/marvell/mwifiex/sdio.c b/drivers/net/wireless/marvell/mwifiex/sdio.c
index 417dc2649..6b18b4b07 100644
--- a/drivers/net/wireless/marvell/mwifiex/sdio.c
+++ b/drivers/net/wireless/marvell/mwifiex/sdio.c
@@ -853,6 +853,11 @@ mwifiex_sdio_remove(struct sdio_func *func)
 	if (!card)
 		return;
 
+	/* Make sure no card reset / firmware dump runs concurrently with, or
+	 * after, the teardown below.
+	 */
+	disable_work_sync(&card->work);
+
 	wait_for_completion(&card->fw_done);
 
 	adapter = card->adapter;
@@ -3020,13 +3025,15 @@ static void mwifiex_sdio_work(struct work_struct *work)
 {
 	struct sdio_mmc_card *card =
 		container_of(work, struct sdio_mmc_card, work);
+	struct mwifiex_adapter *adapter = card->adapter;
 
+	/* card->adapter is cleared when the firmware failed to come up */
 	if (test_and_clear_bit(MWIFIEX_IFACE_WORK_DEVICE_DUMP,
-			       &card->work_flags))
-		mwifiex_sdio_device_dump_work(card->adapter);
+			       &card->work_flags) && adapter)
+		mwifiex_sdio_device_dump_work(adapter);
 	if (test_and_clear_bit(MWIFIEX_IFACE_WORK_CARD_RESET,
-			       &card->work_flags))
-		mwifiex_sdio_card_reset_work(card->adapter);
+			       &card->work_flags) && adapter)
+		mwifiex_sdio_card_reset_work(adapter);
 }
 
 /* This function resets the card */

-- 
2.39.5


