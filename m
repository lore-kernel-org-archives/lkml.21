Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795898909;
	b=q+ujMlaSxrW9o5gm9rSJKRHw9gc9LVqpPXwpSOCdD4culSmaFvoTPWPMBej9Oiwl2RiN
	 IFduwrebfnzTd+2FKasddeE921aNqrVgwpOWaLcqQFr2EIgY4aI8kfFmrd+ojierYO7ro
	 wT2n75lCcTpbkMP8bemy0Raxn81iJwcW1eue1Gk9bLqlD9ZpGb9I2Bi8Yg0ttKwuAsqXG
	 qbdnyQvGQiNcBfQGmhu1FNmpw3GheUzSrkNSGvcUcHKduNV5hwgGXZWoiS/VvviLmSGzu
	 XS9TcNCj6Fi0DMRpHSDh3TmwhauM9Qromv3jBZYqy1hRukx6EhIZ0drhL/wSyHQ0NRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8uFkCouADvv/PwrDiLIDkEmbHzshEe6Pf7KjecclxlQ=;
	b=bpeq/HUd+vEBwlKqe45JwbVj6tFELIjvbDrbYL2X1QLJNo8JQSyeUSP++nkGD9NtvwM1
	 br/jMWeviKIxbnqEO5JxbHMVumdXQyv+557qRdkPqi3VA/jyjohrdNBuZruLfkexYFDOW
	 tagvPK3P1OBFxenKJ8fTC7BH/9iBS9uEQMb1I6kOglNfbmdWWlO2zgMa5mIDeUeS7Um29
	 WJJYjpo/xOwvYHMupCU4Jasusy/K2vX9XvTpc8MAClLtslTqWuJ4xEV8lhY6Kcy17KWY/
	 YZVFEy2O0abhAMwBobNRbBmGHeNKyiuQya0m7rznheyDu57tfDTFNAnPOGlcKXcVNtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t4M1pwap;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05662606A325
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05662606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t4M1pwap
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9495c633eb5so511556985a.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 12:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795898908; x=1796503708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8uFkCouADvv/PwrDiLIDkEmbHzshEe6Pf7KjecclxlQ=;
        b=t4M1pwapxfAgUnRnEqi9OcFsZ++pOoMi6lKKIhQ6THgk24+u0bFobvMrDTHD44gQ9T
         AZSB96Oja1nxsGEBYqgjA8cr+AJZYNbPyj4PcS95ICnsi5Dh3fAKdWBvz5uSTU0smdm0
         dSZA5oeBXzSzagSzv9ZZbmsAR1kvgLfAFOEbd1AYqXqR/qMT/2vNd/nETC4TFSDNGvFQ
         M0V1sQvrix9Vi2djuXC0zQIvJQerBuU1kut0oCOltXyuSQMpk00ItnLqYYxZ103Rmj1n
         F8K08Tx/1tZ6C3h1L4Z7k/kPetdeD33PJTgzs0x+2GF9WVj7rsRia2dCg22rUyOyGiVI
         fGcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795898908; x=1796503708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8uFkCouADvv/PwrDiLIDkEmbHzshEe6Pf7KjecclxlQ=;
        b=c+qJMO30gHWG2mNUtV/0Ok6ym4H342auXJoL9DgWxfJc7qWc5AFBBoyt4jtqHDM8/F
         be9bL7Y2gyXpifeYHDo/ctPyCYUJyIpZWoekvw+mz2bFhYB8tUps6M0jNZhbpsNdFmyE
         TkfSzmDhcz6wvfe0Za9K10OUyoyxwje6UeC0E9zP2L0NMFKXimwmLLji5zn3Aq7Ir8pY
         YHKT8T9tlKCiTxIKrkUPgJJjrRGyG5OXbI2RZULaui9ff6zCIs0MRvLMVu7TNFhoOGbt
         BN5q222kpK176QNsLHTw/tkm8Rkezky2CDY2i1iZbDLkAaU3ULNdXrjOSNgm33v5W5lz
         7qFQ==
X-Forwarded-Encrypted: i=1; AL+hErFVLHuydthAVi33R2I+sUtIFaXbxDJp0G1Zvtni9FgDMS42xOtLO9wsB95bOD6Ux17aUFJ3ivYu2gZn5mI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3KOqz3pHC5qKbbHRYcWsvzFcPZcMRtKOEG56E3u6fzQXObU67
	ozXCcY7TgqBP+4wts9goHw0TCI7ieQSsSe9stcUTwjxKa2deXpVJ9S9U
X-Gm-Gg: AZFdTZfKOdFeHPOHQGD7mDgbqVKFEKkpgV04hyH/Kt6Uvja0eMIHjNob4pOaWDl9dYt
	w8HBb7bCxtfW7E6tP4QoncR9wTSypVXotd8ZnrP/nxNeAc32l31N0zsm5+Ad5JyM4/ZiuZHAbvz
	K3z7zU2HPlpH4GN+aDrYMGgKVuJhxubQDQ+xo2AqiE1PoiWB6i44qD5tbnMFOE8jMB1UkMBCfQ8
	ftIWfDhp15wGNNMt0TmpcZQntjnCZFSKq6Oq82Rrgxv/OhV2pMNDfwIMm4coO9uydBOQ0pqFnYT
	x0rjX2WPOYIv0LRwBOC7k9CzstHgFa1YLJ0fHhfHh2ZN7tFUseX4aG6M63I4C47lLgxoMSDCLW0
	DQiTebEJwW6kF6J7ZZyKEqJpzdBbgPKTZM/b37XJ/OKGXV5ndrOr+xLJR9XEpkAIS/CH3TtVHtM
	ahhsRVl4AhE5h+XpZwGFzRi6gH4GX4KwyyOMFCOVtEoT1VaII20WEQGdRaphWI/zQ2rCGuaOqfT
	fzjy6foyQaeboCXqWlQWjP4Cvvo8mZJVKWqTt36W60x3f2DCxZpLWJsNu4jBmlyyIlCn83pgpTx
	9dcLF4f32rFYk5M4n3rUOeqNVSS7Zep14lDFglrDYPLk1Ce+pwWfTAthAH7hq71nPPqwmLojl1U
	L/kcOSRWooEcEfbAOca9lugF1/yAEim6rbPxL
X-Received: by 2002:a05:620a:838a:b0:949:6f9f:34fe with SMTP id af79cd13be357-949ba9fe0acmr4910187985a.36.1795898907994;
        Sat, 28 Nov 2026 12:48:27 -0800 (PST)
Received: from BOOST-MACHINE.localdomain ([163.252.152.153])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb349db3sm2129739885a.7.2026.11.28.12.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:48:27 -0800 (PST)
From: Timur Kussainov <kusainov.timur@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Corentin Labbe <clabbe@baylibre.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-crypto@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Timur Kussainov <kusainov.timur@gmail.com>
Subject: [PATCH 2/2] crypto: rockchip - fix debugfs leak when stats are disabled
Date: Sat, 28 Nov 2026 15:47:45 -0500
Message-ID: <20261128204745.1044083-3-kusainov.timur@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128204745.1044083-1-kusainov.timur@gmail.com>
References: <20261128204745.1044083-1-kusainov.timur@gmail.com>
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

Since commit 1a15d26c3131 ("crypto: rk3288 - Use new crypto_engine_op
interface") register_debugfs() creates /sys/kernel/debug/rk3288_crypto
unconditionally, but the dentry is only stored in rocklist, and only
removed in rk_crypto_remove(), when CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG is
enabled.

With the option disabled the directory is leaked on module removal.
Reading the stale "stats" file afterwards dereferences the freed module
and oopses, and a re-probe fails to create the directory again.

Create the debugfs entries only when CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG is
enabled, as the Kconfig help text describes, and remove them
unconditionally (debugfs_remove_recursive() handles NULL).

Fixes: 1a15d26c3131 ("crypto: rk3288 - Use new crypto_engine_op interface")
Signed-off-by: Timur Kussainov <kusainov.timur@gmail.com>
---
 drivers/crypto/rockchip/rk3288_crypto.c | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/drivers/crypto/rockchip/rk3288_crypto.c b/drivers/crypto/rockchip/rk3288_crypto.c
index b2b629fff..b600ef8b0 100644
--- a/drivers/crypto/rockchip/rk3288_crypto.c
+++ b/drivers/crypto/rockchip/rk3288_crypto.c
@@ -235,18 +235,15 @@ DEFINE_SHOW_ATTRIBUTE(rk_crypto_debugfs);
 
 static void register_debugfs(struct rk_crypto_info *crypto_info)
 {
-	struct dentry *dbgfs_dir __maybe_unused;
-	struct dentry *dbgfs_stats __maybe_unused;
+	if (!IS_ENABLED(CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG))
+		return;
 
 	/* Ignore error of debugfs */
-	dbgfs_dir = debugfs_create_dir("rk3288_crypto", NULL);
-	dbgfs_stats = debugfs_create_file("stats", 0444, dbgfs_dir, &rocklist,
-					  &rk_crypto_debugfs_fops);
-
-#ifdef CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG
-	rocklist.dbgfs_dir = dbgfs_dir;
-	rocklist.dbgfs_stats = dbgfs_stats;
-#endif
+	rocklist.dbgfs_dir = debugfs_create_dir("rk3288_crypto", NULL);
+	rocklist.dbgfs_stats = debugfs_create_file("stats", 0444,
+						   rocklist.dbgfs_dir,
+						   &rocklist,
+						   &rk_crypto_debugfs_fops);
 }
 
 static int rk_crypto_register(struct rk_crypto_info *crypto_info)
@@ -420,9 +417,7 @@ static void rk_crypto_remove(struct platform_device *pdev)
 	spin_unlock_bh(&rocklist.lock);
 
 	if (!first) {
-#ifdef CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG
 		debugfs_remove_recursive(rocklist.dbgfs_dir);
-#endif
 		rk_crypto_unregister();
 	}
 	rk_crypto_pm_exit(crypto_tmp);
-- 
2.47.3

