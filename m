Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796599302;
	b=BUpNtFKj3jAPtsUTGOmq1QyEnJ11wdKzzWEzd6PMJ0pLqVE03qTZeZHtKqSSVw3m3kfk
	 xCtrvqBPjpin23aH1mZXNd7r2FVfPgaacuHGMVNwg27TVzBXGl/YFSpMeidBM3NK+5zX+
	 zDJWQ/bRCTnT5nHI8QR4/ldga3GdzLLzkaeYNpnOoolSUwfZZ70CXK45UhkLB3/dJF9PG
	 lcQq2G8Zz/Tx25UOzsyg5iOhJ2om3U8Sy4uVPoBdbVQv0sAhAySPqnntW8VbSxnsQBpxt
	 4DME+ikYPVWzX49LGEVRqs41zAHiDDBlKWaYoZdKUh84bNGQS+OcQsHD5HcVlGCNYTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599302;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2cI6LntY75rwMJxdYQai2JEUt+33NaExmMKEQ7ZiSGQ=;
	b=3EU/SIcULUPU1qdx80C20K7bLuCaw8XYzeRdL2EDh6axG10gjwjEwxZr3wzCf6TPsL1P
	 GVzWy+52JLCNcmuJJJqjdHUpP445udm1P/JSOol9cli/773Kj/1SOFp/5Nlczri0mVhJD
	 k+KJ62zo14VINe3pOngAqtVQMOK0oYE1TWwhfa7YdAs96YaPKyFwiY9N3BinmRZdZXmJn
	 CWd20al9y8yovc5cqzZb0zwVlMdMoCW+YaCBxPm/j1IBNdM4nvh6QuFK6gvCk8Bq2R1WC
	 ucOyDIlG+lrUZVpBfpXxCE6DBZGPPm+ClpphvTntifqfOWnnKuRnd+eodmfnmdUV23Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YjQRzk/t";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DBE606A32F;
	Sun,  6 Dec 2026 23:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YjQRzk/t
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796599302;
	b=afW4jw32BcUYwwhNj3DjJXnpGCZqIQvHJGGUtGuThGTp7KJ4AZlRl9ZxpShigV8USDRm
	 T5ezQKEAWE6YcEwwQqfweVgw7aNyqeYeFM0VpHM6TSKtFvanKp0fRnx+JEWfMFhQ4sT1m
	 NgNhKl4e1VPPRZ7ivtSpg6u5QwKbh88w1wHgBUCdOR1HjFeTobuKQlWCNztqh1Y8Dcvl3
	 /Wj5cn13lPIxAGkRCxhpSHH25NgD1hZv9JNvnwxoZxBukBLog2h2IaAOHqvHqxOtzHw+k
	 Y9/d5Yz2SM+emhTELAlqgBOqUNRFY7wFxrDDcuUK+iBSpgySRGi6TtTBJBFGb8GZGlw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796599302;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2cI6LntY75rwMJxdYQai2JEUt+33NaExmMKEQ7ZiSGQ=;
	b=djj96zFDZX4TptppSd5Rcfs3dOuoQSYSIIQ7aou1bOEYMlexNYkebqX3yno0Pu/Hb4eH
	 C/0T99nWzJO5ydP+ryZAKn0h0K1cHhW8E8W1CP/jCQ760YSCFuJi5CiRA7f3G2uXRFP1R
	 UvSEnVlfEtbVcPd1GB1byO5gevqBOMBIRbhu0I2VqOlplFYwJADf0wMyNyypr52Pvou7F
	 qS9Aga+LIVXgjSGsWbeB0z/Nl+cDHoeFLzaYc4C8NjpNszJiFl0Gpe01TaUY798W9Ldu9
	 pehhX0awZUkM/kMQO5FEP5ePQ3OJlMFaADnq4fphi4+XFu2gFcwMJJclQpYO71fHG6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8352C1F0092B;
	Sun,  6 Dec 2026 23:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599302;
	bh=2cI6LntY75rwMJxdYQai2JEUt+33NaExmMKEQ7ZiSGQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YjQRzk/t6twpmpvDXV2tXmbdnHhkd9b6CjYSu+bmDrP5h/SeN4JQEvEpkS6dGsIzD
	 C/oaq+pH6ntFOuM4ZIDB2mEEVRPbpFgOSbd73l6oFCclCbbHUhMiQvoS7wpzl6uS6C
	 jEcYNCJaF2xeTC5WoHQR1Ct1zgpwdkkDqkwPAnnR7FQ+8VE+/G27Lnu1RniQF4XKEg
	 jgx31+55umKnr3Ga5LQefQmNjcQIya0s5lpu0NFGe5jmBl580dEpb+skhxXFByCQfu
	 tt2dUelVu+dmypkOSnv/XplJi1/q5vh8eeDwz+4vAoLb3VUNl6HGSDzLIcAFqFWTkr
	 Qq2dHm0ZttVIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F45C509D9;
	Sun,  6 Dec 2026 23:21:41 +0000 (UTC)
From: Patrick Fischer via B4 Relay <devnull+admin.tsv-stahl-riesa.de@kernel.org>
Date: Mon, 07 Dec 2026 00:21:37 +0100
Subject: [PATCH RFC wireless-next v2 1/2] wifi: wlcore: Allow lower drivers
 without firmware statistics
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
Message-Id: <20261207-upstream-wl18xx-fw-stats-v2-1-17e0362fc7af@tsv-stahl-riesa.de>
References: <20261207-upstream-wl18xx-fw-stats-v2-0-17e0362fc7af@tsv-stahl-riesa.de>
In-Reply-To: <20261207-upstream-wl18xx-fw-stats-v2-0-17e0362fc7af@tsv-stahl-riesa.de>
To: Johannes Berg <johannes@sipsolutions.net>, 
 linux-wireless@vger.kernel.org
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, linux-kernel@vger.kernel.org, 
 Patrick Fischer <admin@tsv-stahl-riesa.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796599300; l=2907;
 i=admin@tsv-stahl-riesa.de; s=20261020; h=from:subject:message-id;
 bh=eXhbgjAc2AskaFGS79mKfBusqQKhrEX0jKPfBttQMao=;
 b=JS2J+R18gmrWDxDDKgo+BO19DCktN90U6ecl4XOTBxXiyWfl3xkN0VAvmKx589rmkxOUytXD7
 6EGyeDfx/4wB4Q7DOkK+CEbLwbl3oZp77VZqlZGZcptrsh85fgmySes
X-Developer-Key: i=admin@tsv-stahl-riesa.de; a=ed25519;
 pk=D+v6EloYcEY9PIUHFyTM5sqcGIU/fIXzLUdkR8vjAtk=
X-Endpoint-Received: by B4 Relay for admin@tsv-stahl-riesa.de/20261020 with
 auth_id=1251
X-Original-From: Patrick Fischer <admin@tsv-stahl-riesa.de>
Reply-To: admin@tsv-stahl-riesa.de
Content-Transfer-Encoding: 7bit

From: Patrick Fischer <admin@tsv-stahl-riesa.de>

wl1271_debugfs_init() always allocates wl->stats.fw_stats and exposes
it as fw_stats_raw, and the lower drivers query the firmware for it
with ACX_STATISTICS. A lower driver that cannot use ACX_STATISTICS
safely has no way to opt out.

Treat a fw_stats_len of 0 as "no firmware statistics": don't allocate
the buffer, don't create fw_stats_raw, and never send ACX_STATISTICS
from wl1271_debugfs_update_stats(). wl1271_debugfs_exit() already
copes with a NULL buffer. wl1271_debugfs_reset() returned early
without one, so it would no longer clear the host-side retry_count and
excessive_retries counters on stop; only clear the firmware statistics
buffer conditionally there, as wl1251_debugfs_reset() does.

No functional change for wl12xx and wl18xx, which both set
fw_stats_len.

Signed-off-by: Patrick Fischer <admin@tsv-stahl-riesa.de>
---
Tool use: Claude Code wrote this change from my instructions.
---
 drivers/net/wireless/ti/wlcore/debugfs.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ti/wlcore/debugfs.c b/drivers/net/wireless/ti/wlcore/debugfs.c
index bbfd2725215b..952fbd7d1b2a 100644
--- a/drivers/net/wireless/ti/wlcore/debugfs.c
+++ b/drivers/net/wireless/ti/wlcore/debugfs.c
@@ -47,6 +47,9 @@ void wl1271_debugfs_update_stats(struct wl1271 *wl)
 {
 	int ret;
 
+	if (!wl->stats.fw_stats)
+		return;
+
 	mutex_lock(&wl->mutex);
 
 	if (unlikely(wl->state != WLCORE_STATE_ON))
@@ -1274,7 +1277,8 @@ static void wl1271_debugfs_add_files(struct wl1271 *wl,
 	DEBUGFS_ADD(irq_pkt_threshold, rootdir);
 	DEBUGFS_ADD(irq_blk_threshold, rootdir);
 	DEBUGFS_ADD(irq_timeout, rootdir);
-	DEBUGFS_ADD(fw_stats_raw, rootdir);
+	if (wl->stats.fw_stats)
+		DEBUGFS_ADD(fw_stats_raw, rootdir);
 	DEBUGFS_ADD(sleep_auth, rootdir);
 	DEBUGFS_ADD(fw_logger, rootdir);
 
@@ -1288,10 +1292,8 @@ static void wl1271_debugfs_add_files(struct wl1271 *wl,
 
 void wl1271_debugfs_reset(struct wl1271 *wl)
 {
-	if (!wl->stats.fw_stats)
-		return;
-
-	memset(wl->stats.fw_stats, 0, wl->stats.fw_stats_len);
+	if (wl->stats.fw_stats)
+		memset(wl->stats.fw_stats, 0, wl->stats.fw_stats_len);
 	wl->stats.retry_count = 0;
 	wl->stats.excessive_retries = 0;
 }
@@ -1304,10 +1306,14 @@ int wl1271_debugfs_init(struct wl1271 *wl)
 	rootdir = debugfs_create_dir(KBUILD_MODNAME,
 				     wl->hw->wiphy->debugfsdir);
 
-	wl->stats.fw_stats = kzalloc(wl->stats.fw_stats_len, GFP_KERNEL);
-	if (!wl->stats.fw_stats) {
-		ret = -ENOMEM;
-		goto out_remove;
+	/* A lower driver without firmware statistics leaves fw_stats_len 0 */
+	if (wl->stats.fw_stats_len) {
+		wl->stats.fw_stats = kzalloc(wl->stats.fw_stats_len,
+					     GFP_KERNEL);
+		if (!wl->stats.fw_stats) {
+			ret = -ENOMEM;
+			goto out_remove;
+		}
 	}
 
 	wl->stats.fw_stats_update = jiffies;

-- 
2.56.1


