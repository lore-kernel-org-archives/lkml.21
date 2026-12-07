Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621523;
	b=HFQtEAYRf2Qf9tJKqTiwEL5W/sGsxa8DI4QjZhLtK6KMEcT01JknwzHrsKS5jt9vaoIT
	 WjahxNhB/hniab7ETiRk5hlxltrAl2bdtwEqscn2IdqBG4IJmXLo6SInDiKRuLmfMZBgm
	 eX6eN9yTYAxq+bUirF8+jCpVPzvVDrTXxn6pH911Y5W6byDds6Z/wHbUDbcZpn4+SkxBC
	 Egnm8HAW4x0ONWsNOj3N+cas7LLimKp+3Mb04Okwzy1nG6kTWoFE2OIVEqFFT3VzNVbt+
	 Df907CANPochaRN/unnzGIEmcUgpgNtzchGVXlzuF7NJIBiZB8fMgp00Z8WG6SLEUpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y6D9A/4wC5zIcRA/DQMSLAcnn4OgsugUXTsRTGixJ2c=;
	b=q9bPE9cdkfjStYJmMI5D93MAbKqiNBiJx3EieQo6QkZVgxlj2Zv/F3C40kF4WlZvOBsP
	 KgYJpn6NDY8gD3eT/4iBUJIZd4FAxbjH+dmdCTbvy7eq7Mu8nmyiGuavaX5jS44Catuv9
	 J+k4tNu7lXBK2307ZoYE0GUPuaXBmqGXAlOw84oaFiWVmmjvGDvBI+y1Idhoo05XqAi1w
	 8ZDS8p3dvc7TESBNf2/ZR6QZOw21WLX+Ayhih9mdJhUxvqr3wnRUNk4bnEB9hVUxOBg0z
	 5H+jrZcSVlwF5+ED6cBeAFaugzkUaF2dhfmMv0W3h6YGw1vQt4R1aUTDf3GRNYKOfnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPwI29zO;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBEE606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBEE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPwI29zO
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso19185155ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621522; x=1797226322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6D9A/4wC5zIcRA/DQMSLAcnn4OgsugUXTsRTGixJ2c=;
        b=cPwI29zOSDMY0wYlnIXmgDgqSQwaBZzHsVRDGNst28WMEFtSYSiChx5m2k9CifS+MM
         veZeLpuX+m+UwvpIW8sgFiOtx83ljy2cTuGtHO2J1RJuOywKA4zonHYomamLNItG/XGG
         XOj/APipoiYcTUgcbU9FOijuwKx26vWCi6GPrfevBZwzJEBUlOmwnLvaB9h9KHasZtZ0
         LQjYacFRgT5+wL61Ixgf0A3ZieB3jVRmXDVKHRr5Q+ed6duRokgxqHOx9T/O2Ym5DJDO
         ICXUBlXTr91QDajLDhDVqEpXKl769iNaqgGXzObpUTWV2QLOBc/4b77IEeZQcH/kzrhg
         hUiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621522; x=1797226322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6D9A/4wC5zIcRA/DQMSLAcnn4OgsugUXTsRTGixJ2c=;
        b=uT5JtuKWCTOzc4YIJFv42XYYHRYlxW9HXN3T3PlDgxUCbXH7+R/Q2YNh5Ffhf1wGDp
         PCIqWgdxPLEKPdeRPKKxF0YB96KJO5uKfEHs+7JZ3FQVonHbdpgeNUIr4C7L31bgHi7D
         k6WrdaSs2+cKU/H1DNkl4GNFyMG/z5qRmieaJY/m11KLkE1yGTq3AmvDNDqoH7VTVPsc
         QkpIovuoU1padRxvA9JPcdEGSejQLrUHuj5dxYZzQdcqDTTVDw4jqDaNzHGdGVJwYy+5
         TWlMxh6m9+QeZ0apaKsCe+fnhYvhzyPTWU8kju723uObWlYE+QjRXI1vPPweBkA+TXUG
         JvQg==
X-Forwarded-Encrypted: i=1; AL+hErHa3IqG4jg36208fRywbOBIrf3pG7n8Y8w7ZSap3DCKYGhuKEDPq+jErBJRtoASa/VYv388x5LYEnRXczg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfl4OAUq8rS648DbRSsjyUFWnswVb2GWKutCNwPt0L103xQatD
	/Zd7y9avFbLoETVgEIOuVUEzdkGjzMGC1CE712V0fEQgwKGMJS8ABAOttc47c2u5
X-Gm-Gg: AZFdTZfrzTWY2YqP7bF4w5U5+IDRbRHTrxynEkxcV98PNnshaZl1aDpLQFnJwT4gVT3
	rkbmEv10FSqL7xMms3JDKJWUQ9LX+VP6ZSBNOgTneYR5pybbGDI+FkNvpeEHoPb9m+GeWO8umOA
	4zu0QjjqQL0q4OsWLUPJOSWaKS4U3OhU7iEalF6G85YtLwceGeBQK4Svp3zaqjibdk22lwzRw0U
	f2gMVueq7b1MhCBehtOLnCACTR27NeU8+B3Xeiosh3+GrSetXoHGY69XgiQVw8/cvvYqYFTiHJD
	edQlvwYKoY2EuOhSOp5gYb48j8KDmjmAzu1zKgS+2E/iruG105euaIBIZ5LPo9wZ1/5Clh3X92y
	kbHs9pShi1k7KLgQqQHun2OH8m8inl4U2Vpm1N+I8Xfp8KASL6ihtqcqHkwMKhMCAcH4CjAv9jK
	l398OJX+eVY2SsLy4iZAD8rrh1EJgm4xSlMVjKWfeMSyoVNmV4AVpCmfNp+QesKxlRrRmT/LvpT
	wUKL4DbNyL5pEvChsqTD0XBqBaMXgFQSnk6GMfkRJJ1eGasGHnwsHa8wLI3sae7oEVTSAfZfMMz
	LiX3DoDigto0094bqEdF9aCED6aDItylH59fgvT9lVD7M8pholaCCdypwH+baQFnsavXjA==
X-Received: by 2002:a17:902:ec86:b0:2e9:5e06:3345 with SMTP id d9443c01a7336-2f197076780mr94883635ad.2.1796621521746;
        Sun, 06 Dec 2026 21:32:01 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ef28sm43193975ad.74.2026.12.06.21.31.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 21:32:01 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: stable@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH 6.1.y] wifi: mac80211: fix use-after-free when MLO link setup is rolled back
Date: Mon,  7 Dec 2026 13:31:41 +0800
Message-ID: <20261207053141.53959-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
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

commit a155ef2ef79531c139244289c5b8f15c05d16a0e upstream.

Rolling back an MLO link addition can free link containers while RCU
readers still hold pointers to them. ieee80211_vif_update_links()
publishes new links before checking for duplicate addresses and calling
drv_change_vif_links(). If either fails, it restores the old pointers
and frees the new containers without waiting for readers.

On this branch, readers such as __ieee80211_beacon_get() can acquire a
newly published link and dereference link->conf. Wait for those readers
after restoring the old pointers and before freeing the new links.

This is adapted from upstream because 6.1 lacks the later per-link
rollback cleanup added by commit 952c02b33f56 ("wifi: mac80211: tear
down new links on vif update error path"). Its CSA and OBSS completion
paths also queue work on deflink rather than the newly allocated link.

Fixes: d3e2439b0f33 ("wifi: mac80211: fix link manipulation")
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
This is a 6.1.y adaptation. The branch predates the per-link rollback
cleanup that follows the grace period upstream.

Validated with W=1, sparse, smatch and instrumented hwsim/KASAN; both
runtime arms used the same test-only beacon-reader hold.

AI assistance was used.

 net/mac80211/link.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mac80211/link.c b/net/mac80211/link.c
index abca9d627cfc..1bac539608c6 100644
--- a/net/mac80211/link.c
+++ b/net/mac80211/link.c
@@ -257,6 +257,8 @@ static int ieee80211_vif_update_links(struct ieee80211_sub_if_data *sdata,
 		memcpy(sdata->link, old_data, sizeof(old_data));
 		memcpy(sdata->vif.link_conf, old, sizeof(old));
 		ieee80211_set_vif_links_bitmaps(sdata, old_links);
+		/* drain readers before freeing the newly published links */
+		synchronize_rcu();
 		/* and free (only) the newly allocated links */
 		memset(to_free, 0, sizeof(links));
 		goto free;

base-commit: 1ca1436ccc68275d0b43b6a730b3940fcc46b7c2
-- 
2.56.1

