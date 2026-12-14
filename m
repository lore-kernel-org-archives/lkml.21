Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214654;
	b=D31G55brUIZfC7NgOuZSmDZJ/LqXA6ZVdIvttrkrQlVemNSjbepZ3K6zUyLYoXm5hjkl
	 BKPVoVyoY6d6wQn7+mmPOfGEGDbrKqdRgTpfFYORP8pT7zsJOPtO3ot4hV8ooX6A1UiZ4
	 vK4dynI7C/S17MVFFHNxIqkRWNNFEr/94mRBjRSPLY+AdzdgZNlB3KDX3OqMn2u32Lf3a
	 B3YrlsyrPPR7SZHcYQB8dv6gRWzY6xrCVHuDydgDTm8ThESkZh0a+og+L/rakSRJYYt2x
	 o7qw2gLz1l0ZYLHlJTyV15NVizttaaqkvTMtoShP+3XwydNo89IuJ6XtI1OQTJDCoDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
	b=JWXl5u/fHAk83aAsu4K7y82YP7fWSJKgXofKbRgweX8PD5rB9Ov98S6+cIMQ8XPA31C1
	 yCt41yxwmOGG/8fizZfNMWlTwylH7b/fc6I2gnleg1H/eavXMrMEm+mO8IBuOa+RwsjRH
	 P363LdK8UHqr8LGhxagdsDH17UZC5PUQUEz36b1qsrRzgNaz8VgRsZVVNb0po7F1TMO3i
	 Kd6I3vNDEbEqTYcq6G686Xeu/P5KF8fwr56TQne3sp3P5OVMOQ3L6DL/4mo1KGH/H+C99
	 RsoxRLsrO7STqjSdCtTQKPpi6R4O0Nw+0KdPvhyUV8n+rUZ6UH5RtyY+Ql9UlC8AIng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msGwRJvY;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C074F606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C074F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msGwRJvY
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-57e47de950fso1473911b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214653; x=1797819453; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=msGwRJvY8F1Ppl9XSmc/8aVH2ozSsQ8jOMPzweDpxuv18nTZBPimj9CtzbfxBZuj+d
         q0TXbn/Lk+jXhQy2NMjGpnqy+c1lE7dIznPUcIL4F6wg64SXxaKCw5lY1fgXi//sJtl4
         EWAhrXDpGbl/a4z5E05LJovarHERd6J24lkmpSfHUWgVi2evNkfSniCKLUpmeNcJHOGX
         rDDj8j373xPV2JQ8Gho+tXvg6xRM50sMuAdV/MNhr2zjJbhnNvuNMxsNKu5MyvsMCFa2
         GPwM1sw6H7a7gGEuSUZ2GP/mQ/VG6jIT4kpkyIWetC+cPSy4E6yXrLAUY3hXgCDPhav4
         KKRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214653; x=1797819453;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=AiVZl7PutgW8jVym6HPPHbxQDIDMaqJsBPDnBSX2hgPTTbB33UnbvZP11vx94S3cAF
         IoO6X0QUo2AmDG/BUuS6zo7Zb01vSoFbyjeAEYaHngfhLLFjMltJJd4jqROiauX6jK4Y
         OYSN1Jx0DiftzYXEzTbPPhNEQPwKvgFVWXAf2djgjzeD8/stsKXPk+vXBNQ7bqD0tJA9
         G+IKGYTTq5dodqHTGkl0kh2OPESZpyhQWpyI6RtzjjEzf000o+PNknl0i7d3abtL4njf
         SeQP5lec/yfi7OK0Xsz6w+L1W0A2gmhlEDjxBX4UpX2MRykc88K8lhX/ac00hFKZ34nA
         lwTw==
X-Forwarded-Encrypted: i=1; AL+hErE8HZ6OWYUm0oiIK0kqfHJNgz8irVdVhsOc453lPhakkHhrJMPO/3U9bowNC8gBLbZZjLsDWX5DzWx2E0s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lkpJegyf0U6n8Apnm/lG62CVFjMd2Md/ao3jW2BBAnz5YCTGJ
	InFxnwdS72n+F1MVOVXBFprqcI8tHmXd/7HzLYH9r02ZXOiUYi4biNLq
X-Gm-Gg: AZFdTZfK7XJOGRAwhcYCg6PLSQJ6KHZUsFBwNE+O0rq38FN5tSGk0qXnBZ3eX3YOX+K
	T64SCWhtfbHnargcBq2UTfvlIxkniPFX1eQMY1DGujeHWB33GsAyKC7dA00yLBZWLMNHpjZgN+G
	itRC+GzoMgXQJm7Jw8htJMBTPHaPHxTByDxtrF6Btx+otgfdYCa6sxae/V+6+W2ckSZ8vHTYdfX
	cnrc5fd7YOr3SnEknx30KCSGvUMnzm64OwfNC8uky9jjlotF7QG3F6v993bVPkvlMYvAOrq/dIB
	TvzNyRg217yIqQk+xerJ780W062lUQO60drmSvTlh4MGXNbfB82ERrnYgr7SQx4B9wdq6bEFFr1
	+JpoVnAOkBJGVSkommvYxqQr4Wfs0ELM46Coyz5byvoC4Y7mINVIiUo8b7P+V3cfpUD3G0Fw7vu
	+1h6zVB+f1rWPwz4ld+J5Qr6cMfAJjvDU/Kdnf0vB7MvX9GMk5K8RWtDwUenBdxY6lv1MVDOWtc
	exk9IzDLdSTAO+dxlLqy9CHoUj2wPHiXcXjbTWryQzIFFgBqQErbwMd6bAaD5Ue6Fh/h5dPfz7F
	9FATiAzegHbDdlk3saRGAwJvakgxX2GAKm9svPG8s2F1slpXVb5o4Xk56fdnWiFgLo7//FavLm0
	5rBYGTooD80rAiBgIYSFTc5V55KFj8BGlskxA8zZDjUezqtxOaJfc6o68uFKw13m8pXq6JMC/Aa
	Gyqp29lf1UljkZiCdSOdKjb11fgtPYFweP7l0s5+avTNxpLhWRTZMo3K2CuvZlqrgo+UXNWXyVA
	8a6
X-Received: by 2002:a05:6808:c2aa:b0:571:a186:d6bb with SMTP id 5614622812f47-57fedd7a9d0mr6226591b6e.57.1797214652736;
        Sun, 13 Dec 2026 18:17:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:03 -0700
Subject: [PATCH v3 04/19] soc/tegra: pmc: unlock only for a prepared PCLK
 change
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-4-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If an earlier notifier vetoes a PCLK change, the PMC receives ABORT
without having taken powergates_lock. Unlocking it can release a mutex
owned by another task. A nested change must not release the lock held
for its caller either.

Reserve the change before locking and only unlock on its matching
completion. Keep the rate cache up to date under the same mutex when
the provider reports a reparent without a preceding PRE.

Fixes: e57a243f5d89 ("soc/tegra: pmc: Query PCLK clock rate at probe time")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/soc/tegra/pmc.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/tegra/pmc.c b/drivers/soc/tegra/pmc.c
index 721e9596b07d..87f2ca6cb720 100644
--- a/drivers/soc/tegra/pmc.c
+++ b/drivers/soc/tegra/pmc.c
@@ -451,6 +451,7 @@ struct tegra_pmc_soc {
  * @domain: IRQ domain provided by the PMC
  * @irq: chip implementation for the IRQ domain
  * @clk_nb: pclk clock changes handler
+ * @clk_guard: identifies the clock change holding powergates_lock
  * @core_domain_state_synced: flag marking the core domain's state as synced
  * @wake_type_level_map: Bitmap indicating level type for non-dual edge wakes
  * @wake_type_dual_edge_map: Bitmap indicating if a wake is dual-edge or not
@@ -499,6 +500,7 @@ struct tegra_pmc {
 	struct irq_chip irq;
 
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
 
 	bool core_domain_state_synced;
 
@@ -2593,15 +2595,25 @@ static int tegra_pmc_clk_notify_cb(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&pmc->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&pmc->powergates_lock);
 		break;
 
 	case POST_RATE_CHANGE:
+		/* A provider can also report a reparent without a PRE. */
+		if (!clk_notifier_is_prepared(&pmc->clk_guard, data)) {
+			guard(mutex)(&pmc->powergates_lock);
+			pmc->rate = data->new_rate;
+			break;
+		}
 		pmc->rate = data->new_rate;
 		fallthrough;
 
 	case ABORT_RATE_CHANGE:
-		mutex_unlock(&pmc->powergates_lock);
+		if (clk_notifier_complete(&pmc->clk_guard, data))
+			mutex_unlock(&pmc->powergates_lock);
 		break;
 
 	default:

-- 
2.53.0

