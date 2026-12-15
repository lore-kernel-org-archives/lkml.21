Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363308;
	b=P+XThAERc142/p13J0RnJ33+LzXCNnnUZSXbcpB+CkZ334TKCGNj0bBcN6B4slvDDvE4
	 zcGUPxVPDuDDU8Sy9EIVxKAv0GbILzq7dAclSWJYclWql7Zuvf9oPs6Nmzps5dDqeZxJD
	 q9vsW0nUxV9PypnM6bOuqqDfmxROvJcoM1IUtcVfSRFl3wPpCldGS6lQLbh1bQwN7L9iN
	 ZQV8rq1HZhcF6a+fJF31nk34EWQkDpbUKBY9GLpql5OG4CeKUiR2pP1q15hu1hsATBVxG
	 isSqxrwaiQs7IxM7EB429JXT185Kz8x5LwUoud3J2YX8ZRGCJDBy/Fnmgbs729o4dZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=d+IDxoVSGYqqrrL4RZOmbeKDICe3o9i2bBcbPsUKLvQ=;
	b=jWjvAYJJFVBHZGQJljZjVB47mwAfsj4DEmI5dIWFZHKLtg2pSqzC5KwG7NTxVsfsZuxD
	 xq4FqUkksjxoB+qEsqpaFSsFdOJc3O97kQK9GCLyxBrNSaEknHba1gU6tGVtCmzjSD64/
	 JlkyWKPNHs8qsqKLdVjCmLLJ7/TgwawjHubCTfTP8M5Wenl7uvxXaP6QRIp1gktq7WPhD
	 29mKv6qM2Vh4g68thRFwFggfMOylqKRqwj2tY+RKOJk0guh5SJe0wxyB2Vc4VKd/ofQA2
	 hKXIAtWQYqSxlQK9ViriojcZy/A2pHq0bgBb1DnuNbHNaeXgd+3+BYI9RtR/reDa01g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RCwpd5vf;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99A8606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A99A8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RCwpd5vf
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so413983a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797363307; x=1797968107; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+IDxoVSGYqqrrL4RZOmbeKDICe3o9i2bBcbPsUKLvQ=;
        b=RCwpd5vffjVcDgVf17u+tQzDr3nv/vVP3ruCb/r2LhEKC5wgG0I9i5UZ/ilZlWTIoO
         IZi+ZBFyASPYSR33dtekapEsLKRt3g22iqesUwqWJZWeQHqNYyKvzF1E/krIxuzfIS6K
         RJGUFI3DmFIZisE7NnDBYRka/Wk3vQrzPYikj2ie3nt9abZcGfmWJf+bRlLKL5Syh2mb
         eTCOiomLoj/2vygDMfn+FaJyotiWSEkyYG+9x9z7zBwFHBVxDrnJYLWdh23ByKlafxav
         pHpqao40cEC6rzCoHQHVXTHWnrDfZrecXoZfOvzEqHuaicfI9H/wQgi6nK7N0ew9Wjw/
         lJ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363307; x=1797968107;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+IDxoVSGYqqrrL4RZOmbeKDICe3o9i2bBcbPsUKLvQ=;
        b=g3mm0sY4+sTjpPcKjjq0xVSZhBxyjgs02q+V4dEOfyCv9yfCBYx1Hzt++cQGqZ2VKj
         bAObRqwos9LtUSFqbPGx41QU5oKOeKFnecrvEdxddVx62JhK3vUM/5q4jl4zfStLvO90
         AtyFiAN67MeiK7gtjVhXhFZugvKZEj058zgf81l2WmFKPpwjDTW/3A8F0vA28f5iTggc
         7RbGYKPeVFjs4OaYvWCKLxHo/jXFXbgo+OSuek4jREr+TTAwqkeUGO5phODQkPQsyi/5
         +ryVuQTuFLrR0n1GitO08wIjsgXaM+Ni5ffAWEYpo5/qVbZgqcJETvwVj7tPTRpXb6FR
         1liQ==
X-Forwarded-Encrypted: i=1; AL+hErHLXUV1ER7eZ9n8qrhybH2EOMchCSqT15yO9l7kfy4uTc3kbBDcWqfv6XPaKOV5zGgPpZJO2xfOsLoc0Ro=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLfOWP03XCh/vonngXsjq9S1rci4u495iydDJR718tNwFEfEg4
	u3SibFe0sqXLCwgDsImX3jO+qGxmydeP7PvLmHhtg/WVS+S1CxvR9fSmlIXbygSKMFg=
X-Gm-Gg: AZFdTZf0WqPAEFnWlIyQUIi6Pm8EgrFnAd1oLUh+3yshOn7i2P444LAzONPkhWEI1Ig
	N+r40SYAI+r0/+ASrDPkcNiWrL9sIEJB6CgZdm+Q9Dr4zm42hDzeBD6jgatMVhCALaDeFzp568O
	7n2tU6pbrx18xnGEUdR80DOHkFKN89u/fnh6HYR55Y6U9n9cPmmw02q7azjQSzol3Exom/0Kel0
	hF7PjOMwtn9lh9UK3MqYdmUUYGoZ2TRMsM65t9w7W6YOU3gW0GSHiIRZSs4S19DazEP1Sgxf/YU
	BsXivV+znY7cUKwj9YM7yZrY9S4AzXPdqrFlOPYU7EnvtPujDxaXUsGsUCeS0+ZS2po5Va7r1DE
	a7YZwBsZ5QMYD9Op8NwOkf0OM7kt8PbhrPw1gLniKqncsbRwHmN9N6HbJi/04wAY5LJ+YMm4oM2
	fR/GTHV9OdnkkhPwoXztw9LyJQw4MnOxd4OgG8qj+cOAcum9KGV8ugMWoXX4AlPRxuJbJ2Iz7Sa
	UgXHKaCaHH+fRROy5l0uJzqPSC3K2/+TsVsg2f/b8kgYlU2p3zRAJ2zbxVN7+D//E6QqR9A4Cp/
	sQjFyWGIz6o15rlRLrIWVCWfHDNoE3VSNgO3I5q/lkU+hvY=
X-Received: by 2002:a17:902:e891:b0:2ed:3eeb:b0db with SMTP id d9443c01a7336-2f51f41693emr2539285ad.17.1797363306891;
        Tue, 15 Dec 2026 11:35:06 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509a288e3sm26817705ad.17.2026.12.15.11.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:35:06 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Tue, 15 Dec 2026 11:34:53 -0800
Subject: [PATCH 1/3] pmdomain: core: Add support for devices suspended in
 retention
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
Message-Id: <20261215-topic-lpm-genpd-retention-v1-1-733b7cdacbd2@baylibre.com>
References: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
In-Reply-To: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 linux-pm@vger.kernel.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8699; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=ckIQLzHM5TZ7C+EohEvah9nS2/oh3+Jd8ye0EqoSjj4=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrIZZpaR2EPz+BhvHZB6np7UYQtt71BokvOPI7U
 JpvLshlyhWJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayGWaQAKCRBZNxia0/vG
 ZWxaD/wNuXTrn3N+WNn34n6Uz5umi1T1Sm2bJdnOk3sweK/fIVhH0GTrl9w3SnbcothNYQJ1hvX
 51odKX/SJRzPsvu69woPZHCS7pRcmGFnb/FnFA9M5Tvbz4LX/3+o7v3BFbqMC7yGfe5auNnxvQj
 aCbsFZoBMmjK6mF/EYyHecZ1II3WyXRGh1wYaAoUplM5D1vGK+8gcdtvPkckj3sUU/GGjjItt4Q
 xwzjTmZGZ2ewR21ufybH5j6k8+jaHNMliZI8pmVYCWy54Ko2i6fTlsbvdHc19m4rsgjUiqQw4Oo
 /3j+Pnn/CjaENTOEepHtk7i/0PNj6p2TCP2Bv1XwwhT1/U1zGmtOFeyfuSeS0aB/GkGRG2mNLdn
 lDeQG1Td8qo7UxD/eakOrNYZPC//DvHhTXEJDwYPSu6v3tCBhFOkTS6ZXqIhJCE3c28c4IfLsN1
 Irej3cQWtsyfV6kiEPzvW3JKV0eby0MQo0S8sQRvxBFQrt8uvrTmHGX+e+/PXGe4IJFEvPlNeuW
 yBk7TVtu9J6XXOhZWrK0Dyuv9xKFkxjI40XwuKkjpvlKwW4wzeAAA3gGZMdp5FGYPP/h3u6D0aH
 LgyNOX5XYdsO+9il8/OSGtpsS0OGucEC7M9PRduqdBJFDQ/TeTN6BUl/y4rtS0KRM+E10lM/e3d
 9vVt/eywr2yrEag==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

A device suspended with dev_pm_genpd_suspend() counts as off for genpd,
even if it only entered a retention state, as a CPU in s2idle may do.
genpd may then select a power-off state for the domain or its parents,
which the firmware can't enter while a device below still has power.

Add GENPD_STATE_FLAG_RETENTION for domain states that keep the power,
and dev_pm_genpd_suspend_retention() for a device that suspends in
retention. While such a device is suspended below a domain,
genpd_sync_power_off() limits the domain to its retention states, or
keeps it on if it has none. Domains record this when powering off, so
their parents follow it too.

Existing users are not affected: states without the flag are power-off
states, and dev_pm_genpd_suspend() is unchanged.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 drivers/pmdomain/core.c   | 64 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++----
 include/linux/pm_domain.h | 17 +++++++++++++++++
 2 files changed, 77 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 964e44c2f78f..9a4609f522ab 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -1511,6 +1511,11 @@ late_initcall_sync(genpd_power_off_unused);
  * Check if the given PM domain can be powered off (during system suspend or
  * hibernation) and do that if so.  Also, in that case propagate to its parents.
  *
+ * If a device of the domain, or of a domain below it, is suspended in retention
+ * (dev_pm_genpd_suspend_retention()), the domain may only enter a retention
+ * state: a power-off state can't be entered while a device below it still has
+ * its power.
+ *
  * This function is only called in "noirq" and "syscore" stages of system power
  * transitions. The "noirq" callbacks may be executed asynchronously, thus in
  * these cases the lock must be held.
@@ -1518,7 +1523,9 @@ late_initcall_sync(genpd_power_off_unused);
 static void genpd_sync_power_off(struct generic_pm_domain *genpd, bool use_lock,
 				 unsigned int depth)
 {
+	bool retention = genpd->retention_count > 0;
 	struct gpd_link *link;
+	int state_idx;
 
 	if (!genpd_status_on_unlocked(genpd) || genpd_is_always_on(genpd))
 		return;
@@ -1527,11 +1534,16 @@ static void genpd_sync_power_off(struct generic_pm_domain *genpd, bool use_lock,
 	    || atomic_read(&genpd->sd_count) > 0)
 		return;
 
-	/* Check that the children are in their deepest (powered-off) state. */
+	/*
+	 * Check that the children are in their deepest state, and whether any
+	 * has a device in retention below it.
+	 */
 	list_for_each_entry(link, &genpd->parent_links, parent_node) {
 		struct generic_pm_domain *child = link->child;
 		if (child->state_idx < child->state_count - 1)
 			return;
+		if (child->retention_below)
+			retention = true;
 	}
 
 	if (genpd->gov && genpd->gov->system_power_down_ok) {
@@ -1542,6 +1554,20 @@ static void genpd_sync_power_off(struct generic_pm_domain *genpd, bool use_lock,
 		genpd->state_idx = genpd->state_count - 1;
 	}
 
+	/*
+	 * Above a device in retention, use the deepest retention state that is
+	 * no deeper than the selected one, or stay on if there is none.
+	 */
+	if (retention) {
+		for (state_idx = genpd->state_idx; state_idx >= 0; state_idx--)
+			if (genpd->states[state_idx].flags &
+			    GENPD_STATE_FLAG_RETENTION)
+				break;
+		if (state_idx < 0)
+			return;
+		genpd->state_idx = state_idx;
+	}
+
 	if (_genpd_power_off(genpd, false)) {
 		genpd->states[genpd->state_idx].rejected++;
 		return;
@@ -1557,6 +1583,7 @@ static void genpd_sync_power_off(struct generic_pm_domain *genpd, bool use_lock,
 	}
 
 	genpd->status = GENPD_STATE_OFF;
+	genpd->retention_below = retention;
 
 	list_for_each_entry(link, &genpd->child_links, child_node) {
 		genpd_sd_counter_dec(link->parent);
@@ -1603,6 +1630,7 @@ static void genpd_sync_power_on(struct generic_pm_domain *genpd, bool use_lock,
 
 	_genpd_power_on(genpd, false);
 	genpd->status = GENPD_STATE_ON;
+	genpd->retention_below = false;
 }
 
 /**
@@ -1848,8 +1876,10 @@ static void genpd_complete(struct device *dev)
 	genpd_unlock(genpd);
 }
 
-static void genpd_switch_state(struct device *dev, bool suspend)
+static void genpd_switch_state(struct device *dev, bool suspend,
+			       bool retention)
 {
+	struct generic_pm_domain_data *gpd_data;
 	struct generic_pm_domain *genpd;
 	bool use_lock;
 
@@ -1857,6 +1887,7 @@ static void genpd_switch_state(struct device *dev, bool suspend)
 	if (!genpd)
 		return;
 
+	gpd_data = dev_gpd_data(dev);
 	use_lock = genpd_is_irq_safe(genpd);
 
 	if (use_lock)
@@ -1864,10 +1895,18 @@ static void genpd_switch_state(struct device *dev, bool suspend)
 
 	if (suspend) {
 		genpd->suspended_count++;
+		if (retention) {
+			gpd_data->suspended_retention = true;
+			genpd->retention_count++;
+		}
 		genpd_sync_power_off(genpd, use_lock, 0);
 	} else {
 		genpd_sync_power_on(genpd, use_lock, 0);
 		genpd->suspended_count--;
+		if (gpd_data->suspended_retention) {
+			gpd_data->suspended_retention = false;
+			genpd->retention_count--;
+		}
 	}
 
 	if (use_lock)
@@ -1885,10 +1924,27 @@ static void genpd_switch_state(struct device *dev, bool suspend)
  */
 void dev_pm_genpd_suspend(struct device *dev)
 {
-	genpd_switch_state(dev, true);
+	genpd_switch_state(dev, true, false);
 }
 EXPORT_SYMBOL_GPL(dev_pm_genpd_suspend);
 
+/**
+ * dev_pm_genpd_suspend_retention - Synchronously try to suspend the genpd for
+ *				    @dev, which keeps its power
+ * @dev: The device that is attached to the genpd, that can be suspended.
+ *
+ * Like dev_pm_genpd_suspend(), for a device that enters a retention state: it
+ * is idle but keeps its power and context, as a CPU in a retention idle state
+ * during suspend-to-idle. Until the device is resumed, its genpd, and through
+ * it the genpd's parents, may then only enter a state flagged with
+ * GENPD_STATE_FLAG_RETENTION.
+ */
+void dev_pm_genpd_suspend_retention(struct device *dev)
+{
+	genpd_switch_state(dev, true, true);
+}
+EXPORT_SYMBOL_GPL(dev_pm_genpd_suspend_retention);
+
 /**
  * dev_pm_genpd_resume - Synchronously try to resume the genpd for @dev
  * @dev: The device that is attached to the genpd, which needs to be resumed.
@@ -1899,7 +1955,7 @@ EXPORT_SYMBOL_GPL(dev_pm_genpd_suspend);
  */
 void dev_pm_genpd_resume(struct device *dev)
 {
-	genpd_switch_state(dev, false);
+	genpd_switch_state(dev, false, false);
 }
 EXPORT_SYMBOL_GPL(dev_pm_genpd_resume);
 
diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
index 14e0e346c610..3767ade60b77 100644
--- a/include/linux/pm_domain.h
+++ b/include/linux/pm_domain.h
@@ -183,8 +183,20 @@ struct genpd_governor_data {
 	bool cached_power_down_state_idx;
 };
 
+/*
+ * Flags for a genpd_power_state:
+ *
+ * GENPD_STATE_FLAG_RETENTION:	The domain keeps its power and context in this
+ *				state: it may be entered while a device below
+ *				it is only in retention. States without the
+ *				flag are power-off states, which need the
+ *				devices below them off.
+ */
+#define GENPD_STATE_FLAG_RETENTION	(1U << 0)
+
 struct genpd_power_state {
 	const char *name;
+	unsigned int flags;
 	s64 power_off_latency_ns;
 	s64 power_on_latency_ns;
 	s64 residency_ns;
@@ -219,6 +231,8 @@ struct generic_pm_domain {
 	unsigned int device_count;	/* Number of devices */
 	unsigned int device_id;		/* unique device id */
 	unsigned int suspended_count;	/* System suspend device counter */
+	unsigned int retention_count;	/* Of those, suspended in retention */
+	bool retention_below;		/* Off, with a device in retention below */
 	unsigned int prepared_count;	/* Suspend counter of prepared devices */
 	unsigned int performance_state;	/* Aggregated max performance state */
 	cpumask_var_t cpus;		/* A cpumask of the attached CPUs */
@@ -304,6 +318,7 @@ struct generic_pm_domain_data {
 	unsigned int opp_token;
 	bool hw_mode;
 	bool rpm_always_on;
+	bool suspended_retention;
 	void *data;
 };
 
@@ -443,9 +458,11 @@ static inline bool dev_pm_genpd_is_on(struct device *dev)
 
 #ifdef CONFIG_PM_GENERIC_DOMAINS_SLEEP
 void dev_pm_genpd_suspend(struct device *dev);
+void dev_pm_genpd_suspend_retention(struct device *dev);
 void dev_pm_genpd_resume(struct device *dev);
 #else
 static inline void dev_pm_genpd_suspend(struct device *dev) {}
+static inline void dev_pm_genpd_suspend_retention(struct device *dev) {}
 static inline void dev_pm_genpd_resume(struct device *dev) {}
 #endif
 

-- 
2.47.3

