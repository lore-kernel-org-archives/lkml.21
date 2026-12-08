Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744533;
	b=jJVPC27cXAgK+naKU2rY0y38+UQXw+3G2eU9UWHzfsaPSn+bJ5iGvKFFyWjRxh3ZZpWq
	 1wgtOWn/2DZG6M0LNVxs6QqlkZm+S9+005CEAHP2suHQJeEgMl/skmryLC++XR3lcCKZH
	 7XnnYHI/ujue/4Pxiz/siSQzJWwJ7Y8sWI/srDjQMJTKWVpUZS/PaiD8yQ4TgUOZDJVND
	 sQxv7Kx1Y2B4P2T4LVZQOPIYAoxwg3EQUwojq07o04z8lQgn270fxQcj6BJiauZwEg0cY
	 9Gugz6eqP52QKF05/pNciKl+gg4XQBiLbBQp631UkFe8beDFaasAiDq37kktDjhXnsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744533;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=h0TAbPaVfZje6+TqI3sww62CU5p5thFk5bB78nubrrM=;
	b=LLaCA098eT1QP9ojNl+9ldAjFo0NQDBhnlfVMHo2DrQ5zD7i4KCJ6HkXj8rxBQc21kLj
	 bvQGOjuw0MVzQf4hGkXmu4BlP4tUsx/o/idkdCgCSKwcwKdrBc5eejxc1+HCS7PjsDrg8
	 cbJyXiURVdtLZ97hHUiUjRKKEpPk2/vALXHWqHeo1q0o9Elzv41a2fqR4pD+R5528NRbx
	 nLE8pYxNfVc55ybIA5KTEavayMFuepZFthhOXtb8TJhAyIILD8udFoVkRAPkBdGQnSkKO
	 08+gPnAP3UCunNY6JB+8JnDaC01TicOlB10lP6KUJFKD+hXPusKPQSVQgd1Sc/fFw2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itTux85F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD28606A692;
	Tue,  8 Dec 2026 15:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itTux85F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744532;
	b=LliNh1/tvoyyXM846ulUHket//1dfVvzAJNXj5rvvS7cwX0EE0VcDX6aLEtpD1yi1PcE
	 Cyt8/0cQkUBOE1BjFQiK3GXmsh91bqnmPt+nc9S7VFv8EbX9sgvCD71NWqPqY9JW+bHTk
	 o7NJQ4rn5GjcJCHozqPM84hO/9pCy7BDhdCmUFyUWdbejD3w44U0GP24ajWR/db6j9Fgm
	 rSgCPxuJgMAe/2Jvsfdwv3oCyMEnTwZlSlOqM9NOKtOBOKRocsXGs2NKgspBzMJqmBj94
	 rL5ftAyvDUFyd7XeQ5kCwRTc8M1hFxtQ2OKnWCPTqsf8qdCtWMKsmhOz+D1yzb9Qv8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744532;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=h0TAbPaVfZje6+TqI3sww62CU5p5thFk5bB78nubrrM=;
	b=OzKb27WvG1FG8QzvAso4ifJbuIo6axRqB3hR9k/RQAbB1o0KRoLPBVUtdj/WUIfKa9La
	 JLMqNkiTV7dP///p06a8eAKHe04uewvj+379O/s5sFvboqPTAkNK+y/rKJF3wWfjhNwFt
	 so+akd0VeN+nrMk1JwADOfZ8eWJySE/vj8Uo1S5gcS44Z3oWpjb3XG8od/S3AE2HFR8BN
	 YJ9w5+jzBlxA3GJWYTSFpBaObuMrXndmVylAMs8zJugWja8t8cnR81qBn6eqW9lHuKq+4
	 8yRjQGayhjfS3iJCx7m2ZIUwxQqawFPBqPHoOKEQrrwyquHzLSKzTlVSmzaa2NYFK/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5BF841F00A06;
	Tue,  8 Dec 2026 15:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744532;
	bh=h0TAbPaVfZje6+TqI3sww62CU5p5thFk5bB78nubrrM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=itTux85F2Xu4oqGvD0Q9oXvMrMMBbcEEBcdNTciKgDhrMmYmxKOM6Kj1lTlFdQyzg
	 LnTzJ0hD8TzLNacaZU/Zz+QSd520ezglN/7zOjepl3iYPm+nMO8SJsL4cMbOc5iG+m
	 w0wExPQQU0+ar/pDMp+syySye1nrYTcEp71DSFiBvGKpXfLkBvia76v+fER0lABA0q
	 YLe0c4MXGQjPbGZMZjFHWOcwuzuqwVRdQxm2V3suI2OwiErcKkGx8ggFx8naDMNIVy
	 oI6BxwIDMqPuZ5ygkkj/FaCPUKOKwWf/zByJsPb4xwGiZfOVrmS71lwFRHzQ9+b2Dh
	 sXR6YeKoZMJaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1EFD513CF;
	Tue,  8 Dec 2026 15:42:10 +0000 (UTC)
From: Sebastian LUCAS via B4 Relay <devnull+gomme600.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 16:41:34 +0100
Subject: [PATCH wireless-next 7/7] wifi: mwifiex: enable host MLME and
 disable ext_scan on SD8887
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
Message-Id: <20261208-mwifiex-host-mlme-fixes-v1-7-ed6d16639549@gmail.com>
References: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
In-Reply-To: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
To: Brian Norris <briannorris@chromium.org>, 
 Francesco Dolcini <francesco@dolcini.it>
Cc: David Lin <yu-hao.lin@nxp.com>, linux-wireless@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sebastian LUCAS <sebastian.lucas@actia.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744525; l=1454;
 i=gomme600@gmail.com; s=b4web; h=from:subject:message-id;
 bh=+2UEPUijI+np7L84juH6TN7Dn03eJWGzFIa0w52MLAQ=;
 b=67yGoHAaCMRqXjy+nmYC8FyicmnCaXseVQB0swfI/mVw2t2Ak9alt7PT+wOHctSRTSY8LuZwH
 T9JpC3uJ3qdDMH+seJcZwFPop4pWbjsVFZCcYYv7279HhzYpdZg5BzJ
X-Developer-Key: i=gomme600@gmail.com; a=ed25519;
 pk=/HiazxZc9wDoTxBDZT9YkSdrk6MXUAFD28cKiEMk0Po=
X-Endpoint-Received: by B4 Relay for gomme600@gmail.com/b4web with
 auth_id=1801
X-Original-From: Sebastian LUCAS <gomme600@gmail.com>
Reply-To: gomme600@gmail.com

From: Sebastian LUCAS <sebastian.lucas@actia.fr>

Enable host MLME on SD8887, which is required for WPA3 (SAE) in
station mode and for WPA3 support with hostapd. As for the other
chips, host MLME is only actually enabled when the firmware reports
key API v2, so it stays disabled with firmwares lacking support for it.

The SD8887 firmware can hang when extended scans run concurrently with
host MLME activity, so stop using extended scans on this chip. Note that
this applies regardless of the firmware version, as scans then use the
legacy scan command.

Tested with the NXP SD8887 firmware W15.68.19.p75 (sd8887_uapsta_a2.bin)
in STA (WPA2/WPA3-Personal/WPA3-Enterprise), AP and P2P modes.

Signed-off-by: Sebastian LUCAS <sebastian.lucas@actia.fr>
---
 drivers/net/wireless/marvell/mwifiex/sdio.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/sdio.c b/drivers/net/wireless/marvell/mwifiex/sdio.c
index 6b18b4b07..97d6a7e0e 100644
--- a/drivers/net/wireless/marvell/mwifiex/sdio.c
+++ b/drivers/net/wireless/marvell/mwifiex/sdio.c
@@ -453,9 +453,9 @@ static const struct mwifiex_sdio_device mwifiex_sdio_sd8887 = {
 	.has_control_mask = false,
 	.can_dump_fw = false,
 	.can_auto_tdls = true,
-	.can_ext_scan = true,
+	.can_ext_scan = false,
 	.fw_ready_extra_delay = false,
-	.host_mlme = false,
+	.host_mlme = true,
 };
 
 static const struct mwifiex_sdio_device mwifiex_sdio_sd8987 = {

-- 
2.39.5


