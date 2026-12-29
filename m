Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506106;
	b=zWAQQLFFCEl9dIthX6bfdHEEjEj8BSLmDEujv8qqqPufUgItvFE16DiyIEp7+4WBoZUu
	 Gk442G2guMD06EthbLMF+/4JqUIb8o53j87uOBNqh/130+8+bdCkq20VVVdf4J92cgYkP
	 m1Ylc6rlukWJ4TRVXbSPuF0/IKiKogPhKMFBpQ3OpntR6/tbGcWfq3GzJ6zep8Av/9wPO
	 HGTqpnilZ3fiGHBrvLU9hv13SWkgNodYq8rd/uz36ihiN9HLQhNVoc2jBR4RgNfxZ78su
	 NIG3nPX16TARuP0PUYKQdoVK4GuZhPugHLxN24Z/JXlmOKcMoV/uJd62K/pLwwpLaFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
	b=CwDCUFHqI5QzPH2qRAuiMY6+C/qWJrkpQwdEHkTpL3fjzFtxDfaA6sVqypX9EylQQmve
	 4I9H8rFFEqaapfV+G4P9FS6bkGV4eZOeGxrgzIl28RTPmM/iyum4nK8xmcFnvk/8Lzuom
	 h3vVUkXu60TPTPS4HaSiU5FZ0oMSjd/h2jPhL12VlF4fPpbGcrKDEM9r5dVjKON06tnv0
	 YHJOAmqlEk5nRuODp4VvT16D1LI/jKLtph9AaqlWJX1uW7Mzax2A9B80dpoXlZhsw8ULo
	 Idp8JEVJhppDi88oDXp6nW7EqHPDSsiW1c5myIHEBVMerv9098BcCOZ0Haf8dSnnT/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBF627k9;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE88660A2609
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE88660A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBF627k9
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-70059e4dab6so2928556eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506105; x=1799110905; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
        b=YBF627k9YLVwA9HjALebZkUS6sqbbDE+BUMZ6qhQUt4D0wwJenS+oa8Zs6ZnIS3Jl2
         kekHZu1eE3BJdFHjYaH3yQt6QbvCHBjNb7i34BgErk38mvWrwijnVD3R8wnRWaJ/sd/q
         vc6QeJwu177DelGg7drQjaCYHtmf1wCth5CvD5fAda7gqBOwLJtQnI9NBB7FwK3y5DFk
         R8apThJD769SI7J4PZloX8TG317qKMKpEjue08p4aZzf3ABYNshNtdc1Sq9GRqPoDhHH
         Yp+K6vLoirI8GI6VjwQhoAPrUfLAbIKXqjE86SqYIjDKcx1pO/vRcfQdjBXWscurVo3u
         lEcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506105; x=1799110905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
        b=odS/RsRhvsxRllu5/LgFsgSJ+Qdessxat38Y34l6bGaz+UFt3SmMqnvPXZp4TJIk6D
         xlC6Fd0H3cC4Y5o2SogobHz6YnSbWcUs3u0Vo4ztfbzH7//fgFFLUAKWF57TN23A1GDl
         ZPlDoO+mqFxByEW+AKf3n28+x+FGjjEWBmK+FJLyOhnmgOwbBrzyz8NPkxQPOhxm0ziK
         3mQYZdrHMhVufZm/sHEPJaPrBN4tRP0yi9838IeSeTLqM+atJb0Kp+NjgJ6j6R6sGrLO
         vK4ubDI6w6GHXguR9K7dd4CO40HrxT+kPDugnZhKMzqcT8a3dCKqF0KazDwUPyL4Y80Q
         9oFA==
X-Forwarded-Encrypted: i=1; AL+hErHORr65688tJiDi8u7tafHpEjPcQtRQXJBSHUk0NJXOjXKsqOZf0M9FdaSkeHUsIesNDOtNuWLhrrBBMSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKCj1ob7CiAcR0aoFPvfxum/YD4XYhxkLgThg7MtysdikOMLUx
	o81AhAVpfQcxFiGFb67qC1lq6Iu0H5GWB8SAalvzsJTQYqdKUbD7rMCX
X-Gm-Gg: AZFdTZc2bMd07d9yb2EJzl870+tsNmkZN5QFj2Cx8qOHuDLWN2BE6YLEEpM6ykrWLok
	/qfDxD4YSaA3Ji6506RWfgMo0nx84gmPVcWmvZCJvR/tox4SMti2PwhXTVyxsB+5Fz5d1MNK351
	rxeeqtLuxs9+AjbCUxIdiGNxTMhl8o7fDmlFW6S6bscADTsp4ScDw5oOHkgE/lMm1LzRSCPYjp9
	EepDphWR8Lv2cecsVskjw21p7+nyL88b+/2Dp+8G66GQaGH/tqxk1bzXaiTNGz/ZKpW1ktuXjam
	Vx8hsYYBA51cGwmVylUEH4hdoqsDBPjDPJotteCfX8e3AbVm9k2D5wg2cWe/25VSR4pwNDyQIcw
	ivCI5kBTHP+8TkIhj5UQY8duOLesElMFmtL1FGDKhPODQvdLhQTBK5lWJEdK9Vm0kahv67MCuyo
	Ox1YVbIgVWuK0cibN2Gd8x84Wm07utkd1yvM4BP5Gbr7mmejOrnxqvxuDGW0Ysg2jl/OqgQwQe6
	8sK+KF96s3b0lLKnSnzHk6X3ytTQExE7cy7ldcMsZWYfUAkZulyUKCBifyDBFP69hEAd14/NYSe
	uUjM9Ov6HvhmDhe4+TkqoDFgJvrS5zys073pYuQFe53BRmq9TVpgbyDLvHy/NHzUL9zL1cY2NXp
	ZR7ATw7Nq+S1GMeC4cw83zIgddPdVWI9NkC7mIOcYg742SXi6nVyuh8UyUrTGAxOumRDwTyx+2E
	mw1s7XA0H+/hnRa+4SlHxB6AYzd5BuZOkjnC+7ZyphUE9cR+/3osvrNZsM6zZSZjjgRHWRAVx1o
	4rU3QYV7UHTgHIPuYdo064tng==
X-Received: by 2002:a05:6820:198b:b0:72a:6c2f:e525 with SMTP id 006d021491bc7-73ac8a166eemr15761965eaf.80.1798506104706;
        Mon, 28 Dec 2026 17:01:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:15 -0700
Subject: [PATCH v6 08/25] clk: tegra: Restore the power domain only after a
 prepared increase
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-8-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If PRE was skipped or failed to raise the performance state, ABORT can
still change it. In particular a nested abort can lower the state
reserved for an outstanding rate increase.

Reserve the change in PRE and track the rate covered by the power
domain. Undo an increase only for the matching abort. If another
notifier compensates for a faster parent, POST can report the old
rate. Update the vote whenever the actual rate differs from the one
covered by PRE, even if the clock did not slow down.

Continue to handle a provider-reported decrease without PRE unless
an enclosing change owns the state.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
---
 drivers/clk/tegra/clk-device.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index cef0361aaedd..af218b54e0be 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -21,6 +21,8 @@
 
 struct tegra_clk_device {
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
+	unsigned long pstate_rate;
 	struct device *dev;
 	struct clk_hw *hw;
 	struct mutex lock;
@@ -70,17 +72,33 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	mutex_lock(&clk_dev->lock);
 	switch (msg) {
 	case PRE_RATE_CHANGE:
-		if (cnd->new_rate > cnd->old_rate)
+		if (!clk_notifier_prepare(&clk_dev->clk_guard, cnd)) {
+			err = -EBUSY;
+			break;
+		}
+		clk_dev->pstate_rate = max(cnd->old_rate, cnd->new_rate);
+		if (cnd->new_rate > cnd->old_rate) {
 			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
+			if (err)
+				clk_notifier_complete(&clk_dev->clk_guard, cnd);
+		}
 		break;
 
 	case ABORT_RATE_CHANGE:
-		err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
+		if (clk_notifier_complete(&clk_dev->clk_guard, cnd) &&
+		    clk_dev->pstate_rate > cnd->old_rate)
+			err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
 		break;
 
 	case POST_RATE_CHANGE:
-		if (cnd->new_rate < cnd->old_rate)
-			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
+		if (clk_notifier_complete(&clk_dev->clk_guard, cnd)) {
+			if (cnd->new_rate == clk_dev->pstate_rate)
+				break;
+		} else if (clk_notifier_is_prepared(&clk_dev->clk_guard, cnd) ||
+			   cnd->new_rate >= cnd->old_rate) {
+			break;
+		}
+		err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
 		break;
 
 	default:

-- 
2.53.0

