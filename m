Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207675;
	b=1A64fn6HiaE0PRNE6WHyVovNTYnVjQmFVNlSBStl2iG+OxgKj79TK4P6JjPsC/GQ6nvO
	 EUrBY5N58Z1DoseDiPNJyzLnTwjq/slMsCl8JnzgDTYrDg5wiEJiirXQkTBRxGFyR4a37
	 +J0x4QGyNlhm8/gLeYKktj0BiRoY2QfoxuV7lEMkjXJXJYqHjWWvzbmPaRVhCv70fEixJ
	 wgeDaJxmN+uoUR7UVAWWk+ZUyzuDTBxKJOPj65lFkz0hivLFgV/6aMj1A2bojH1eveZYN
	 d8BGD3Vze0UUGWZdP5R6ebQdT+AHE2359qCfIbZl0V0+GTySAOR+ZoRY+4slCfTAydw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/pk8gehlkHYGNqmtL+BBoZD0BVewyLLvaM4lVQ2Rz+g=;
	b=YvSWPoiY9rB8fF32WX263LKsMaPmltGrAcDHq1znBLwp8/8rgoQPOVPDvwRRfZ7UNIqt
	 6+eAfySKS/vrjFbJ5j2wMcPoo+dUdxT4BiMGB/iP/d8MxKa+NHpeAOuZJ3SlpqBNZ8FZY
	 29dUk3egoLt8GDFUzX3btfooM/TI9UdoVlpjU0a3+kne04Wnwsn80B+Ucuzmjp4xc088x
	 Up3uNgjIfdKkDsI/sKpRIGdZ6GReSVPNQzkWSTk+QuHWsy76jx8CzJMAmor9ta248X1AP
	 js4KpAPYWhoL885/W8HhoSt3EEjF/XkvHaRzt12rInXT4eu9sFcD4OEn9Plk5FZlXUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="kx/yM5uP";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FC4606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6FC4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kx/yM5uP
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so8200891f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207673; x=1796812473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/pk8gehlkHYGNqmtL+BBoZD0BVewyLLvaM4lVQ2Rz+g=;
        b=kx/yM5uPMuYwU7y6+noji2gigOZBcaLMKOIAPRAlybdHx3f8aRm5NRQ4ZXme5O6+ok
         IqPetv1RYAz8LduRg6CWDDYkv/0Ci64UwGV0rs/6rsquhjLROdMt3FhxLd5Ia7QBKrXc
         3BKPw7Xr/AVhRjgPRnftiguUxbvEVShlY9lCKXLkSRH79KWN0qY+uGMWXowgUYyk8ph9
         CKJn1SxYEf+HZSm2HdLUOrpmchIVrfVHbfC5itnZnj8EN+sY3IncSDyVRJiV3hKotwDO
         i4nvNFS5ATNu90BNdojNSRaa41ozNZwdP5zjHNxSjkTKAYzhn1MaNiGpM7SXm/CLbFCE
         1G4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207673; x=1796812473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/pk8gehlkHYGNqmtL+BBoZD0BVewyLLvaM4lVQ2Rz+g=;
        b=sjajB58ok56r6u/YgeYrFqmv9ByHALTq+qsVFuQJoLPHNwu4KZWGX8NPhBUjMfD6j3
         pHK6BxmPBt8903wfwtU9a0zdXKN2iZ+aTxRODvPCoZgC0Ws6MN3wZFJNJ/hJBXof9UIq
         uuisXoKsg7BaecHWfDFBN2qxHCZsmMvj0veQikjcqPHPjBreBoXmrwkmpZHBE3OIytTr
         MA5K2MkXoZcEk9bU1AJELqJxztHScUq61UZkb9TcYs9aSRYpZK0ZNTNUlJGQTGfcFBI8
         OSaU0PEEkVjVX5vCq3y1nVJE3vfSiyEuWJPJqP5k9icqmLOYBAhyNYInRYCYV9Nn43PM
         fUug==
X-Forwarded-Encrypted: i=1; AL+hErGqleJlpeqm2hAQdOsTu0nOOZbctNfrKDr25rIV7Mrj37bZpChbgeUTJIYA8v2bEr4yCJmPlnW5nmqEf/Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IleBlKTUy+CNkWCDintzY5jztc+rP/oldaYaO+Ka8wB+mrarH
	RQdfwPXXbFf9MJQUwQzxx7nqcnyvHEFlRren1DC1XIl3E4G/SpUJ1EHMytpa+DMWer+VliGxUup
	r1GmbSeI=
X-Gm-Gg: AZFdTZd9DL9IN11+zFhL9z+NqxxyoDWOG9BMXUWDHzj8QRHZhWA3rEAZtTHOZtjF1mr
	xjayVGEYSTnvEGgZUIf/tR2kuJ1ukdGk8wlO6Meq5LhHOCLjH8JlPE4qZgL2SsWfnsCEa2Dl8mr
	KlgCP47BXpC3lSr9PvOjYpljjVm6vamLfi+nMhoOhKYBj7SDqXnEQSWPQZ/yzs2ABYd5V78jrYW
	UG3vsG5OjFfZlRA7LHjqwUQZa6mPlUHHSWZNY43bs9FfAsiNAMkHYmtvLCy2WtbuZL8Xc4swmOR
	zOov1l+UASLfyKcnSfx8NT6SS1JBGRA89LNTDk6p/92fpn6fzmefUHpc+fLs5Et9ZcdNqBZBeul
	WlsMbVoPkyRRN5yT8BbPma7UB58y6ZqPy+vl9taAyIxu1BgFHSJTXuKM5EQaxxxXUK9jvPJWU8o
	gqOGBa9hIdqZeemsJAwkYgbqe2U/7g2Rha6mtjXOA5Fs+wW8hFO26/NCprPRxS8WIEifaab+Di1
	NzEhsaB4EYrifwzDC3DsxUIPo4uIz0ebTf4usrmliCsqMp0APEh7li3/bTlz9SJkgYoOSLPMxCE
	zvDrsyLAPE1RRqHNnMrQMcqFxZaEMMM+dN9Dz/AysDROPyBgBVAUvNGTqT7Z3y2vkdTLaKZfWgJ
	Srnar9MyCA4AYX70oR4wkXNFd1uSj/k2Ps2KCMBLndUUOBg9AXg5YTY26cWrK1lbL1WufnD1BcF
	bi0Q6vHGsKRQ1398IyvSPB/Vq+CJQO8jQn3nVqqFmTRFRbTjE0p/InysTOgQfj9Z9sTA==
X-Received: by 2002:adf:e010:0:20b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4abb348dae1mr57635288f8f.41.1796207673006;
        Wed, 02 Dec 2026 02:34:33 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm78474793f8f.58.2026.12.02.02.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:32 -0800 (PST)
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
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 01/12] wifi: cw1200: avoid removing the debugfs directory twice
Date: Wed,  2 Dec 2026 11:34:20 +0100
Message-ID: <20261202103431.3727508-2-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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
2.56.1

