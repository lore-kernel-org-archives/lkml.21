Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678455;
	b=NgYyE6q6eNBgepZ7HghlJw0qOZxwfsD2b2ueKYRPbjdCXcj6gOguq+QRHkRU+nifSxIQ
	 r2hpeyxlgSmTijMuA17IwV2YATtSONIJ/5hNt24fHcEINmJgbqhIVVzekoZQ74AiA5WAP
	 TSu0sdf9JhlCi06ZjJiZjYhclyeqKjAppX4Crs99p5jqxCI9U8zUJEu5Qbr5u1R6Nwx5c
	 7pwJHwUvtOYrdWFYEBTLMWO0qI4gl+LGb3cshJSXLMktBF1EntQkuG65MeqJj0P7eoaQG
	 IytMFTAKbI5vPGeULrctUwk/JmvYopNwhrXg4d9bYws3zX+JgX8cVzJ48TE0qkUAnuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
	b=LEcWnxA9P5TJknHsfsC4639UtfTaU5zVeDM6m6L8XAJ1LppqCHD4wbXWt44FY634NVgR
	 ZHQUPp4LrjlxDNZypilmgp+aTl+yDeB/FvVk1QjfJbdYataWcMC+l2VPTPB2jFsgfyr6O
	 2Uz/wQMt2pTl8KxlNkKnkwj5pkGWiN8zO02u8qa8seYCqrx6lwTXBBU+rkwsRnbU0259Q
	 LmBV+jW9xaVUy8l9dSndz5mBeWY/1vczk0SbW3J8yKLnplBmgYcem3+jg7SjsoLT9todL
	 nZhOhSjQt4ibN9YX2JfvHStQ/CPu4C4kaVLp/8J+nQrh/UIXjNJNM/tDSDbB0/xx5bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2F6kuVU;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0066606A6BA
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0066606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2F6kuVU
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-586dfbe4e2fso4622168b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678453; x=1799283253; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
        b=W2F6kuVUhTCk254vte3ugHgLqIxm5CHMqw/spbvVkh7pMp7mi9M1JwCf62bxm/zwXS
         gjaaEGp33VBGRi9pM+OOSx2dbD2UU2lV4ayMu+DsJRt/6sWVnE5NVGXa3QfejzN1z60L
         5WB8f7GCMcJECqPR44HTtXcuslLGCNrSgkX+F8BDpEKFap1SHmBavsiuMFmaCHAKIfhb
         e2yvA6mq08BTXAm6O8iDDUbebqFPLwse4YrMeq+enblWNLQ3DBNU4uhaUXidGmoeh6uw
         csjbkGbedpDZCAxI85OE5Rnhdm02/Udzo+p9EWjT/nhy7NikeDsVqegLsON3oVY/1Dg5
         VsTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678453; x=1799283253;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
        b=TchbnL3KKGlyu+svkuraq+xqsqtbcAaeUPHn2j7TzGaCZUz6xjhFRE8oZjNRVR3xDH
         IWgn/KWeREcov+RehNSt8u05JU9hhRfazXZEQLu+lSOnfyfD8pJxMUDTCW6Wu7tmeyZx
         x0cOHAUl7Pzpr4pVs0bwjfdJaunXaxBH6IseyUpITv8f84DRFXg5ajaCKpnzFsT+9xr2
         ZX9MefhlcQ1CEb5TWFDOB8pre021DCOTSDEIHMxfLgOAM8rkIMemxXV8lSpqFa5rCBr7
         H72O5kQ1+6vBmczvvdtKyLGwaSqkLS66ShF0Xk7P/5EbUqbk9eAnrXmVbSWtvESPLPCd
         OwOA==
X-Forwarded-Encrypted: i=1; AL+hErFazMX6BJTHw4odQG/5L/EpIXr9QruEeSm5NsI80h7nNZWTGkSVwJBKki5QqPXYnDq7XfnjJGAQKHKZ3hg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/H/qJmTgtkANkBXIHvkV16XDfaGSvAsPn2v9SC0lzeAvwQHnN
	x4Kl8urUc87FFqiYbZyTuAU9GZiBkyJyWh11scxxhz+v0S5fSYdDxA/s
X-Gm-Gg: AZFdTZdT2rzOOVjnAUV0FcSLmi9KAJ5qsHpkq6ZNsGYhbaZg0uo+2trnfcWLC7tYEbO
	2hmUlBk8mgh5VqXeVH0a3sretsORwCnI26NZZu+maC0vYZbLMBwg5gaLwBceTKt5CA6MnGNOfLh
	T+hUHZMKAa9bkaAvuvmlJVF9hG0wPUi05o92wwNkFcAKMRtGo3+7uOTIF9EympJ21b9PpF11Aay
	6dpN7YVkwYe0VGDUt1ONPB7Y3PSdoNAKt/vReU4LC1EsIGen5NDowiFAUbwHZeoFmiGVuGV1xJj
	1Ncvf5jZwEvf64bOiOw+d2Ox5DfgmshVbNhcdqPyufeFaqfP3YNZhuLbWyPtHnKHzhn0iXq/y/7
	ZR/rHXqkDFB8Bxn5QLP633VweXNiKHHqjCeb/Sf/AGMroRiPiZN4DUC3Fv7liuXNPVScaAwphpM
	cJWFv/IdL+Ynm89CVDGEWXZkiBGFREmP9WxtVW/28WIk+u8GCFa7DfGv57jXSwPAwqod4S/bIl4
	VD1wlVa3aAuvHIWAhy5rPULENfqC1HRaeEV1uHHGAZXB6nTI10aSKCCYx1Zbrqmipgs2kI6wOtt
	70Kjql/mNcdREZdyGK+jKOI4DdLh1j/FGMUVCk1e5y96SYZR34fdIC6jULvq+Jdu8jYjVa9ZCk9
	7HsPTbxJksHLm+KygoWX3/f/aKZ0MuC2F9qigsWg1szljdhyzyspCX46TeRYIFCUbiDM20w2g/u
	QGcjfQuD+R0XDjGq+xd+xK0NlgcceRq/HxOQCWJyJ1MZaQR+KjicTw/CFxwPoC+WDJslKQht33I
	Z8=
X-Received: by 2002:a05:6808:1486:b0:573:52b1:bb00 with SMTP id 5614622812f47-5899e5aed63mr24266202b6e.39.1798678452677;
        Wed, 30 Dec 2026 16:54:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:35 -0700
Subject: [PATCH v7 08/25] clk: tegra: Restore the power domain only after a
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-8-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

