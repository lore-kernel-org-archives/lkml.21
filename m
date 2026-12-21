Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839116;
	b=qJ4N71SgjL/iuRLfVbwhITASRNiI8vZVQvsD7lVi7ivj45kavY7CR2gsvVEPlt7FBCV0
	 m/WVs1ODBb45SkMrUwZn1MZbxTZ+wPgPQGbNH8NCJ0bd1naxuxM6I54Jylc+yWSIQ3qgW
	 ntsJbkBtA+pJJGkt0fRAHQ4ocJe2oSCcTIaSR+zTJLBImCb6LBdj2tOmWS6LNYGmRi383
	 NZxMd3dUf2P3PFQtELXnO4t8OEMGtJJpB57hWKHE7cJxDEhx9l+QzjQv1pdkUuED22XGb
	 CmrZPjLGZnv7bo5oEUzsNKJfV3K7P/yFIEvWohXZGZYTLKN1c4TiD+qqq99PJGGaHXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IrdPl2mqYEa0AYBTJS5nArMKOh7kw+nYrUxwfX67rC8=;
	b=LKYGaFfjmbOc5otcrA0eYXOsCnRRhmEyFw11U2EOAKmGk8vLD2hLVQs4daPr3CoqJ+ys
	 dZDU4z6nU/AlIb07Lq8PMWIOc4S1TJ5aWZwFsonfZEbWio7u7g6otCs5mqnEO8FyB1Hz8
	 KHMiZA7WoKfMCQRXmZxg0w0h1XWsko3KDs2RXnqwL5JX8G5okmqYcBIMSleGcZFmkCNYc
	 KyokU7/zYYSXO5gVF88KS29JDP1GFN5FMCy+ZX6ih27ep8xAF7eDj0pYEDg3qpTUP2eNV
	 5ZYGYIx8eW+tSiJLhdaogh43K3GKk/Ltx6CNsMV0fYSWuAu0H5mpBVz5G4ZGRq5jAOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDBqrLS3;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FBE606A68F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72FBE606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDBqrLS3
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec07a5ecf1so427412f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839115; x=1798443915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IrdPl2mqYEa0AYBTJS5nArMKOh7kw+nYrUxwfX67rC8=;
        b=CDBqrLS3QtJdgdoXpejmBkpWUhZdTuJXuCbJREJghm6/EDIgCe1l9vb8wx508GRY2w
         MGB1regh8bDgR6M+wpht74wMY5q2+lw4XAk27vFFutZKChWQRbSJ4PgOm5duIkrLFA1C
         9dAIjd/D19qoSLYn+neLfZQTcXxzaEyJJfpCL/PFBKa85FfFpqODiaD+PrqQhw4wQWNL
         XehZqJiJM8ZuOBju5AZW8blBvnyFLWvKAa/jexEhNGLHXi80HW+BmCHP4LrSIQ7EF2zR
         puFSnO7AEBZcoSURSWtBIR2qlzBj2ZasqYZ/9U1+jrt9FxfZLkXQiZzdLHBnjgnPWkcb
         tZQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839115; x=1798443915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IrdPl2mqYEa0AYBTJS5nArMKOh7kw+nYrUxwfX67rC8=;
        b=e+J0IBbAn8lMaZ0G/auH4iqsWRDEkT5X3X2+Ab8QsmWRuGTJZQtgUEgSt+vC+dpcYH
         HCn/3NYfrmqfaCi7xzGRLk/T3LOegO2u63WfMprCpz7nkbUMfGU5+/SzY0lAut7slQbZ
         CwLjjfUF3XUcvYzoCsCsGeltr82/x5LiOU+MXGh0bYUaKdAIUo3mN9CkrJja65uh1k5Q
         L1+q+y/6N40vHnhAtVujnrliq/IcdgTsuLwS4Y95Cze7LILZkArAVjTFuJBiSu4yyfjh
         UWBF9MrU/NzODbJjR3XGkKR921q2su3sqlizmuVmV9E6nTgcDjZj+HMtzC9/ajOAl/OR
         Mb+A==
X-Forwarded-Encrypted: i=1; AL+hErE9CaV4h7afpX+ClqnCvjGFCaD9R4p+4ikdUum0ooGqMG6UjkFrS6VyBNvW3F9ipUJaTaDfSv/RVwU6FhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiKf0gCpEPJTfwgiPqF5aN7YGk2ve9iPK93oZ28Cib5qG2OkmA
	IoRnGi+ejfnjr61n4vMEE/cYvUHuNWvpYCfyfle/LzND5gx6od7k//1N
X-Gm-Gg: AZFdTZfGJjV95yrfyGi27iAZsSVqnMWB/HO1Bw2nZvydBFiiQWuWHhWUbIpvz3UiZDS
	rQ+2nYnLkS8DMVJkJmXi7TtgpTNhWUzeYq3SD2qp+mbcAPnuRrAnKxcL2c6d4n0NotojWumUwp9
	hJMROmpbIda2DlO72B/fzoEhWbrPWcdz+9qJj3yklhOmRO9BqT9CyAL6aDnt7dyrn4jj18DncS0
	UGbIWqdGmpo2kaDpuHSr4NXsY715S5IN+FlDF+iDGzs/Obq10kk42t7lPEDgtAMR+oSmkBDuHXp
	m1Ksjr8Q14EbO2SHHyVOBejV7hiAYXHsqiIipCfoL2H88xiKDongOzrR4MoZN8nGm2Mq1JL8o40
	t7xMo+PA0e2QDFx9nfVySah3O9dxsL+28ZXpayEYgrM3yVUCSgy/mMycsxTYT2pY1+aSRoSSYd5
	p3cNMzIGh6oHUbjxIqm69BO7JsXbmgwxxblhfdsLlYtkYMkII8uGRIMY/FHxt2rW/wHyFF5bqBF
	fqYpp9Vh09FAwGx2Pt6hF8YeS5/xApksBNjTjZJkpmT9q5pzwRFjqxr+htzHxmTs7NkfF3I9STB
	nn6fzetJqrH89qsh+/KNp0+wVDzXKe8fAVj4oXPHHzuCBOyWCkXyQhYwbxMqnKke+48w46Nu1hN
	/H6Mv33o9TeHW4qKbRB3pR8k9//2VJpLCHKUWmrPEzJh1T4y9H99i6lpg05acP6o4iRCCNE+bhh
	XFRQgzwld38W2h18kC+Th+o77/Qv3mq23d67tbJYuFhJ61Th8fhux092l0CH7PK8Lv4LUw5pPRK
	aoQWo4S7FBY0aDD2VY0
X-Received: by 2002:a05:600c:3e16:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdb2539ea0mr105345235e9.1.1797839114876;
        Sun, 20 Dec 2026 23:45:14 -0800 (PST)
Received: from esteban.home ([2a01:e0a:acb:e8a0:85ee:7fb6:d37:aa58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm146264315e9.12.2026.12.20.23.45.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:45:14 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>
Cc: Antoine Pichot <antoine.pichot@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	David Lin <yu-hao.lin@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: [PATCH wireless-next 2/6] wifi: mwifiex: leave the current AP before authenticating with a new one
Date: Mon, 21 Dec 2026 16:45:05 +0900
Message-ID: <20261221074510.27297-3-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221074510.27297-1-antoine.pichot@gmail.com>
References: <20261221074510.27297-1-antoine.pichot@gmail.com>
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

When a laptop moves from one access point of a network to another, the
switch sometimes fails or leaves it offline for several seconds.

With host MLME, userspace can authenticate with a new AP while the
station is still connected to the old one, and mwifiex keeps the old
connection's state: its RX reorder tables drop the new AP's first EAPOL
frames as already received, and the port stays open before the new keys
are set. This patch disconnects from the old AP first, as mac80211 does
in ieee80211_mgd_auth().

Tested on a PCIe 88W8897, 80 switches with traffic: 4 failed and 18 with
dropped EAPOL frames before, none after.

Found, written and tested with an AI coding assistant (Claude Code with
Claude Opus 5.5 and Claude Fable 5.2) under my direction; I reviewed the
patch and the test results.

Fixes: 36995892c271 ("wifi: mwifiex: add host mlme for client mode")
Signed-off-by: Antoine Pichot <antoine.pichot@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/cfg80211.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/cfg80211.c b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
index 8004401d6086..61ef682a3fd0 100644
--- a/drivers/net/wireless/marvell/mwifiex/cfg80211.c
+++ b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
@@ -4317,6 +4317,13 @@ mwifiex_cfg80211_authenticate(struct wiphy *wiphy,
 		return -EBUSY;
 	}
 
+	/* Leave the current AP first, as mac80211 does. Otherwise its receive
+	 * reorder state drops the first EAPOL frames of the new AP, and data
+	 * is sent to the new AP before the keys are set.
+	 */
+	if (priv->media_connected && mwifiex_deauthenticate(priv, NULL))
+		return -EFAULT;
+
 	if (!priv->host_mlme_reg) {
 		priv->host_mlme_reg = true;
 		priv->mgmt_frame_mask |= HOST_MLME_MGMT_MASK;
-- 
2.56.1

