Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114392;
	b=psxzxrPNohaFSx1KWmqr/LaFM7wdi+GW/8oW5FGggtN/Xck9gCNdW6dh6QRg5M+zR32B
	 d/xzV1qD4J6R4QuDcBO/PVDrUzxFkiGQsJ2BBi0KzECUneXWNExBND4GQCScHHXErARyi
	 tGfJZhTkUfzgg3jHK5PFwfcXL/ltmlU7HM26jWKrjDgnigan0E4m3gqFrPzV+EwnvPVAd
	 thQVmhB29hVNRy1U4D/+WSeabFspgm7rteMgX6f/7ZOVsFUvZTR9r5eyE3zSgpeQhKBFr
	 5B0/70oXASRvN+JN7Em1Ra5C8bne7B1MqGpkvzsobSAuQ0DcRiH6h4e4BxbJPbiHUew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zXVo5ahKgSjpthxpyYW3ngJ2ERgnz4KCLj92kyU7JJQ=;
	b=xRuKlJQ3tsT/f3O+SnuMjNK8OWf6U6INHMyCYo4/bN+rjln7AASlUu8rARL1SFAf/Ywt
	 OmmzEyPs19xTBUC9YIbm+D8iSSnWC3sdx6TLUAK/KUl3ETS/S+kjNzHc9C4PhSsf9hjQ+
	 u94VFkP3JNAMuIxFCCqTcmJWKQFrrkx6yfGo7LJ1L+/KJKl0OIU1oVZ1QH9C8qYwIVkvI
	 ubrrVHdoOtdYGHuPdtWyPNWXmNbxjVQr0CCBfS9XRU2WIuKpAW2a69EG1ai56QXeKRsND
	 84f3VLd43V7yrHQ+s1D2X1G/GpcSu70ea6+KnNxg4kyAEXXHW4m/RL/kB0+O4E/nnyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gIUDKXnr;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AC4606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AC4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gIUDKXnr
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a357b1c649so6506081f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114390; x=1796719190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zXVo5ahKgSjpthxpyYW3ngJ2ERgnz4KCLj92kyU7JJQ=;
        b=gIUDKXnrg7E1s/fW/zBdxTe2KV9ibLx5uG2ogN860w3J0YgkiMM6lfl6zF0Qn8dsx8
         FKouvOYci3ckMJtfa6m/1Sazr4JWNPO1534ZZakjz6YFdOrK4GBHjNAVRhR1s/rCSTU/
         UFobTxQTprsOpD8xlCzqBhuxblbpx/SydU/uqhmvh0cpee04ndxuwjbEK5Ro18q31Nlc
         Xfh/zFa0+Yyh7LZM/KQhuMT7X9AvgQQj1WmDjzmq9j9KChLr7pc9Ysz+wmdTaW4IjEvV
         JYFcoE1GDS1kBLRsvBBFRadh/ZhwJXVN5F8GtnLc2dp72t1z55ylbfV5NKz+VSz3vhIV
         pYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114390; x=1796719190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zXVo5ahKgSjpthxpyYW3ngJ2ERgnz4KCLj92kyU7JJQ=;
        b=2SDKznCyLDnYaXZsqItSNFp1jpWMNXMOuZe5Ac9wdZ8IIQZpz+Uy8u9Qkm2N2loL4c
         pT/GPypgQHTwq0xaN4auzSfQhysTuJ0OuQuEbvHpvxV2267ax6/LSviwTlrKMLIoF/rX
         HlW/PRqJDanJEcJXnzCqTZG4gp7gzL0cwv4oP8HP/7Swt4P69tXFyd1O63rkzJU81tI0
         x527AWAr12a0zfs5O/UGtfi5G0r/4ExIPkr+6lxpLKr5OcVOT1O5sDWwvVCH4btpsKQj
         9WuxNpG2+Yz3pX9Zfz7+rAMsLoKdpNNrp0nWJcr36kcUuSU2Ud+yU8+F+Xw9zBG7Bq+h
         HMEw==
X-Forwarded-Encrypted: i=1; AL+hErGkpKBH+4JB3fy5aCgP+SOIHxKV7T1M1C8oj00Bnt0akeY8xHnIzc9op7tFIE8S/vp0zenDdfkSTDgydqg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OtdGLahoY+XSD+tpXlKF4dO+ES+Y3PMCF+Vv7DEsd5cU0e5s0
	QkChfxLdzK+K+CwldCgBiynpCv0Hy52BKN4e7Tu4hMXFbhWt4GHAKIEDE94Ovf4iOQs=
X-Gm-Gg: AZFdTZe2TzpTrmNZJOjJ/h+uR7Zh+8VBEyd+SGxbZ1/kS5l20yQOf39uqSZrkE1hUoA
	EjS+anUzpBAg9PYtAdrgBwgyi7qP2otiu6nRdqJ2q6B4jB+7/8PfnOyhizUTbiDDwCBgbWnWG6S
	1dIYg5rEmdpPjTbf1LV5LGWyeB5LlgjZhZtl97/E2GSl6YRNd0xOz4Z+R4hI+upBrsx5WBbeJ87
	+mbQ0pcCJ8sE1YJnea+w9DBJP3J5HsamBqlhvftZ0n1mb+Izfy7wQgJ4vShKlB8jVYANQJihj98
	GfHpORYdDqX+CK6DHBQPe9zaTmC4pryARVvps1XIwRK70d1OFtrook67pWgk/DcVE/t0x1D8vzP
	8vcXRsNjVo7s9DiuIezVtA8XrdXU0oW791QxfGBmbiTBXpK7eq0QY+Km1UEceQTu8xd1puKJs03
	IAxMA68nhxu4WB6Nd2LvVaIyZY6B/oxBSkzM3F8GVmfRsSSPmlQLN79cOPrj3c9W8n6QZ3lDjfF
	in84XJ882JDRuApKWGXUBd4iWfw/aQdtFAwSY1lYnH55HAEGqpQNfC68n7y4e/Ul40ZbYP/MBLy
	vPMFNR3YfH5QzniZcHZB5xC+vIIbqKmSVtOrA2hjzi+ASTlhdC4oqiQTek2pPU/lKgctNzwPelZ
	Oi4H4Z9Niwnz9ocZC7Pda3lhg1HLD6UsifX2jlxY2BJeb0maW3f735DD3WN27xMzvdUvv7ZUSyM
	G6in8uS5i3Votbm0l0R0ZyGGk4sCJxJV9crmVf+7Q4n9zYjOEVbZ6/NRc3NkFbpmfDKA==
X-Received: by 2002:a05:6000:2382:b0:4c6:5d10:b9f0 with SMTP id ffacd0b85a97d-4c8dd42313amr5059218f8f.14.1796114390130;
        Tue, 01 Dec 2026 00:39:50 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm68859767f8f.1.2026.12.01.00.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:49 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 01/12] wifi: cw1200: avoid removing the debugfs directory twice
Date: Tue,  1 Dec 2026 09:39:37 +0100
Message-ID: <20261201083948.2283803-2-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

Unregistering the wiphy removes its cw1200 debugfs directory. On SDIO
unbind, cw1200_debug_release() then tries to remove the stale dentry.
Leave directory removal to the wiphy and free the counters as before.

Fixes: fa8eeae10257 ("cw1200: Remove "ITP" debug subsystem.")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/debug.c | 19 ++++++++-----------
 drivers/net/wireless/st/cw1200/debug.h |  1 -
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/debug.c b/drivers/net/wireless/st/cw1200/debug.c
index 7dad6d3ba239..6b8b6ca35103 100644
--- a/drivers/net/wireless/st/cw1200/debug.c
+++ b/drivers/net/wireless/st/cw1200/debug.c
@@ -359,19 +359,20 @@ static const struct file_operations fops_wsm_dumps = {
 
 int cw1200_debug_init(struct cw1200_common *priv)
 {
+	struct dentry *dir;
 	int ret = -ENOMEM;
 	struct cw1200_debug_priv *d = kzalloc_obj(struct cw1200_debug_priv);
 	priv->debug = d;
 	if (!d)
 		return ret;
 
-	d->debugfs_phy = debugfs_create_dir("cw1200",
-					    priv->hw->wiphy->debugfsdir);
-	debugfs_create_file("status", 0400, d->debugfs_phy, priv,
+	/* wiphy_unregister() removes the whole subtree. */
+	dir = debugfs_create_dir("cw1200", priv->hw->wiphy->debugfsdir);
+	debugfs_create_file("status", 0400, dir, priv,
 			    &cw1200_status_fops);
-	debugfs_create_file("counters", 0400, d->debugfs_phy, priv,
+	debugfs_create_file("counters", 0400, dir, priv,
 			    &cw1200_counters_fops);
-	debugfs_create_file("wsm_dumps", 0200, d->debugfs_phy, priv,
+	debugfs_create_file("wsm_dumps", 0200, dir, priv,
 			    &fops_wsm_dumps);
 
 	return 0;
@@ -379,10 +380,6 @@ int cw1200_debug_init(struct cw1200_common *priv)
 
 void cw1200_debug_release(struct cw1200_common *priv)
 {
-	struct cw1200_debug_priv *d = priv->debug;
-	if (d) {
-		debugfs_remove_recursive(d->debugfs_phy);
-		priv->debug = NULL;
-		kfree(d);
-	}
+	kfree(priv->debug);
+	priv->debug = NULL;
 }
diff --git a/drivers/net/wireless/st/cw1200/debug.h b/drivers/net/wireless/st/cw1200/debug.h
index 80bc1567533a..339a375b4c18 100644
--- a/drivers/net/wireless/st/cw1200/debug.h
+++ b/drivers/net/wireless/st/cw1200/debug.h
@@ -10,7 +10,6 @@
 #define CW1200_DEBUG_H_INCLUDED
 
 struct cw1200_debug_priv {
-	struct dentry *debugfs_phy;
 	int tx;
 	int tx_agg;
 	int rx;
-- 
2.56.0

