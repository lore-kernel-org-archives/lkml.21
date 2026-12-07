Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651791;
	b=BCEqv6ITD6ExknXRGYq8PFBd2FzuyYIElxfzeLd/i7j89QM5svEojA1buCA77qGJspeJ
	 IdiLYyda4PIBnfaZM4hSjtWifniDDtCM+TvONGvWYC50Ag3Bo36vvVxNLd9m0ezrfIH4H
	 j6zZDQhEhYSfwmcM9tWHWHXVUrKJcgnd0E9ypqtDOYD5kn8s49GwEjhjl+EtDEFSCa2Kq
	 xeiHDJ7l8MSqryiq2I4O6Dog4VfJc2GTaTs6Sd8CRzLtPyaugGD4qGSOAUSXrSOVDWmBt
	 S9+MFijekNdHcXX5kkbd5kCeColXAjdYk1xAE+gcaYJmmog3t+cCaOwdDJ3swhzdGnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=2oD7tWS20iiOE1c0sIT8FK8v6EjyQTHHNx890WV6Zrc=;
	b=aOOk3aBxsRobT10wZEkKck0D489eA9Y8zPa/e2IW+bHq4rQiH80zmmSHzliN0LnOtJvj
	 y2OGPemhTIhoxV5jGhakjPX7RDUx7KaLyBVxEMJO6b+WEpHrQNGODUB5hnAouHaJqAIIs
	 pDvobgvBCDdGLm/ypOUcYcRQwoEfNCnTPI4+khojJi8lOqAj8SxW7wrw8/O/AX4eN8eGx
	 b5srZ9UW3YbSB5bVpasY5KhPrqP/MsR+8fubSmf9yazdeP6YPtXyGV3FDxpdMX0kGTyT2
	 x+V97yncUBEVnOqHMdQseEmZ58XHjMhvRKUpvQFV42B6rw/eBCchPpvvo/sPDmBBBTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJQzw7NH;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CC7606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJQzw7NH
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04b676219so21366145ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651791; x=1797256591; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oD7tWS20iiOE1c0sIT8FK8v6EjyQTHHNx890WV6Zrc=;
        b=gJQzw7NH3GTsU1mi6XgE5xXIuPbj/PxTUo9kSRDKLgjppN6FcXR6RjZgMtF/Wte09v
         ydAwec6Rv44UTBFfzBpFdQF5KDzmBKr9ct7ZEysciz1aFUjyiIQ4FCgChNBgv7Wpdcpu
         X+V+/a5QMXr2nkm8oFOhYv+9H7jUhKkSJ0RikTLDpd8agdacJe2VjNn3YoUVSxWxVdrY
         NuXY0oeeAv/n6k4fGvZPctdfMzoioQ9SSx6D7tQ5TNXTlXbg00zNdzz0rSexl+z2ZiDD
         8LRDz36HSoLW6RKs2zQXQ7sgMVYt8NfbrQcG7b/oI4qzsvuQCoXe2Bf5ehASuoYXcsZ+
         ohSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651791; x=1797256591;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2oD7tWS20iiOE1c0sIT8FK8v6EjyQTHHNx890WV6Zrc=;
        b=ShnGjs+ANHsIEMHz37KUN6S/yYeQsi9qaJhRoiwAv4Z5KWQhoyK5gBY8zwen4jEFQT
         QTQcPFLbKQtD9kcvH81H7bs06BPzQ2RHXPF7qb/Hp9bgn1ok3KCMnc4gze5TWfFDTm3n
         IEpfEAqpy+MWOm3CE7i7oiZKKXQa+yRhCrrhv6dUX3JCUFGkw8DlCgppkAj15msuhDWK
         XksGuCduLptrN5Tmtm1JJU8QKH8jFC1P/jiiDMLZ0zdra7UE5lgZfVRkx+/KY0OUJU8N
         jnwh9k/XOP8jwCJlHF1T+nn+ztUU3ppX3JS6XgF6tZ4s+pZaAWBPspVn00lycTU65m2v
         Ykdg==
X-Forwarded-Encrypted: i=1; AL+hErHCmOhOgEyaejNJxg6lvQOfoFJHMc8LbNLNfOijOSvOBArxiZvoG206BJ7fNuKrHYR2W5Hgf6Xy0zKFQJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaYF1Ok+z4hLP2ZNfcaoCyPPyHg3suHtU7RfSIdcXeTOLguo/6
	JjlJZAGV1iIWuJZfZSMV71Plv5/1FBH4Qs5V6wiCuNkzIuHNUbEZl+3e
X-Gm-Gg: AZFdTZfePudc6avv9AcIbm7TWXIjh9/zxGyJYovdOn9wdMdG4QksUSb1DI6jdJ/r8i6
	rV6zgCCvMz2Skqx32YoobZzBRyoKIGeiIGecn5l3AhyU8GJ58kOfajECn171fPAYaD+HHIhHYBL
	qEP3YZd4VBWTD3NQWQ++iZILjDji6BqnFY8Jey+f27suA5fBBWCklnbSuZ5Hh0x6CzfESgHJpDm
	1FUh5RXsnMF2opgmnQMRsURtvEHeZ3L+9YrcpBdn5DmAQ/l4gL0flTSz8/s4OzF/2ilMrBEuyIa
	d/b1bKgSc9mGYnYY8otT2yjFPULGWBVcE2PwAqW5Ryp5x5O42YfYH7qiHU4yQ6m9MR4o2T9RDw4
	FroxTa2KJZkseEuJC7WlzKqRW65rlM6M0q8zY/6dhOWgkiPvetugF/TK6I3G+jUJJ0BpBV4gH9Z
	uYgkuUGDBBDxzmYyozgKoG765p0RvT3zWTiv/zZ5JUlTkswAP1YnJ4qwcDYBHl389nCoCYaH0+C
	e4aHOrsWXCTOhiy5xhZDjYDJX3BUsOXXoV9dDNYnS24fC2gJ6Q25b8NMJuW/awMS3GVGnQpvDuP
	4GQQfhPi09wVPNofcJXYLWWomVN8gib7+WSzruAsuw==
X-Received: by 2002:a17:903:41cc:b0:2ed:fdb:b37a with SMTP id d9443c01a7336-2f1b9e65cc5mr108812935ad.4.1796651790491;
        Mon, 07 Dec 2026 05:56:30 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0f1sm51797255ad.30.2026.12.07.05.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:56:30 -0800 (PST)
Subject: [PATCH RESEND] wifi: mwifiex: Fix leaks in mwifiex_add_virtual_intf()
 error paths
From: Alex Guo <alexguo1023@gmail.com>
To: briannorris@chromium.org, francesco@dolcini.it
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 13:56:17 +0000
Message-ID: <179665177777.1160286.4794545314522921409@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

mwifiex_add_virtual_intf() calls mwifiex_init_priv_params(), which
allocates priv->hist_data for station and AP interfaces. The buffer is
freed only in mwifiex_del_virtual_intf(), which does not run when
adding the interface fails, so every error exit after
mwifiex_init_priv_params() leaks it. In addition, the err_sta_init and
err_set_bss_mode labels sit below free_netdev(), so a failure of the
SET_BSS_MODE command or of mwifiex_sta_init_cmd() also leaks the
net_device allocated by alloc_netdev_mqs().

The leaks are easy to hit: dev_alloc_name() fails with -ENFILE when
the requested interface name is already in use, e.g.
"iw phy phy0 interface add eth0 type managed" while eth0 exists, and
each attempt leaks another histogram buffer because the next add
overwrites priv->hist_data. Firmware command failures additionally leak
the whole net_device.

Move the err_sta_init and err_set_bss_mode labels above free_netdev()
and free priv->hist_data in the common unwind path, so that it is
released on all error exits after it was allocated.

Fixes: cbf6e05527a7 ("mwifiex: add rx histogram statistics support")
Fixes: 7311ea850079 ("mwifiex: fix AP start problem for newly added interface")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

 drivers/net/wireless/marvell/mwifiex/cfg80211.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/cfg80211.c b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
index a30fd0c936e1..64f43c35e0c3 100644
--- a/drivers/net/wireless/marvell/mwifiex/cfg80211.c
+++ b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
@@ -3207,10 +3207,12 @@ struct wireless_dev *mwifiex_add_virtual_intf(struct wiphy *wiphy,
 	priv->dfs_cac_workqueue = NULL;
 err_alloc_cac:
 err_alloc_name:
-	free_netdev(dev);
-	priv->netdev = NULL;
 err_sta_init:
 err_set_bss_mode:
+	free_netdev(dev);
+	priv->netdev = NULL;
+	kfree(priv->hist_data);
+	priv->hist_data = NULL;
 err_alloc_netdev:
 	memset(&priv->wdev, 0, sizeof(priv->wdev));
 	priv->wdev.iftype = NL80211_IFTYPE_UNSPECIFIED;
-- 
2.43.0

