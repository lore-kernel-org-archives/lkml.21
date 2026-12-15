Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363309;
	b=Kebks4bsEz7Vzvb1K7APJ3ZvdgqaLIlP9GJg7SUGJ3cUBp5Gg62z2gshIRcsz4OKo5Mw
	 rYIQVYj7Hza7rVfOmOHWUZFT0gap1nm+xun3Z5IZ9tazU1d9c0inX2h4HzaphWUxYLKmM
	 ZdA867h55ukpe/lXFv6i9+o+qgWCBQIRqPT1fqUpRcL+5PNGucv45YDyNqF2afHKUgpur
	 MUC41CSHImKJb5BBpvdnh3wee70ZyiwVrStAUcgIlWu2OMblC6//if2J4HEvnBxGi9rfu
	 JV7JnawicgY5JLUhH8AlSt0nMBXSAI0xcQz6VRAglKF6BZzvWLLKJcTw3ZEBRgP/cAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lOZFlRLZZt3TqAoQSyGZlsciBu1NzLHjCy0eLRio5c4=;
	b=o73NDSBObHjHbUA0HYkzvztg9JVOivuxCuQ0WJD3oVAvWDAdsUEH2tO8SStLWEe2/RGy
	 KVl6kUYQM8Kx8IeFimQh841mxfy7jaxSeaxfBQ/YnX2YCGRXOrZ/y8POU/ZNZY+tZq3vX
	 Y3NcaFjeWQEHjujrVBBcqPgkk/P9nvDeb7rkqi7hlN0uEWAFOPL3JsIDkCs8fXRbihKSG
	 ycVorwEv8PfR5giNK7T1s344seNefkSvt+1Hm6DS8ol4vN4vjGonpfLSVM/oJiUHuSF+T
	 3rdx17fDKwhk38+QtnoqQ1oYcsQTT/jbalKH2JTt/V3VHI6DibZq4e7dTsG46nxWsbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mGi7Lr1e;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AB4606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62AB4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mGi7Lr1e
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1b324c772so610894a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797363309; x=1797968109; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lOZFlRLZZt3TqAoQSyGZlsciBu1NzLHjCy0eLRio5c4=;
        b=mGi7Lr1eM8bDrKdn7fwuyl9AFZuZDkJgqPURx+UPdrn9bzgbtKvWleyhifa2WWQL5r
         e7VhDidrOBg0wLODUtxmqfUmePWqHgwP6qQBdEhdLVBOid2JqYsX/JOC+g1hxrr+I1sl
         s7UKqz19ttNDBrR1jUX8xD1fRlQ/OYWI1MHryV/VJ1cu9Bl+VsaLOsFCwyUSUhahGtQ0
         AxHd3RtfiGtPmj4pdYutSzPQRSpuDqqH35GyCCDzHxSCGnuTHBb43kMsVqczkoi+AJTn
         uLJ2pvw+9spZJNKr1l/modvxWHr+RovHF9ZRBuzbrxuQpy/6UIWMGDV+YlmjMRBSSAsR
         HpdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363309; x=1797968109;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lOZFlRLZZt3TqAoQSyGZlsciBu1NzLHjCy0eLRio5c4=;
        b=SYj3Xldr7a/CyrU8QvnBtG2bPGaJKedrN/2hLJMlgyzmwT6IwjKeDusa4DAGS4NZOi
         8CpnOz7c/XgLg4UeAjHPFgTJz4+LYZZz+mxZ0G53VxquaVJXuuDCOK/lrpcH5bovt9qc
         JhU8kvAOyp1mP1tYbFFTBOPY+x/ctijSuxuSBmIE2IZWkKHziSCaHtQE95IUazejpBIu
         zwTr6xtE/gUTY615HNMaMVP6cMs37hOT0Lv7y/+N5X2rSRhMVNifd+9ARBKpmNv4xUpa
         OFstPIn7c7dNDBxQDDPyRvsa9/JbcSPhzZECdekZsmf1u9FCv4yd7/IMLXyHILbsMHIE
         rAXA==
X-Forwarded-Encrypted: i=1; AL+hErHNdNOX4y104MWURz+r+lVRZwJfQ0EpMfzk7JTsgzac2l7tlPKrUYQFJwTJknLaLluEj3BqyomLk3rJeCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2L2poPTvtE9bFtQqdiTkSGQcbACZzbz1PkuJkZkremzxU1ovQ
	7dwmoylcaT4T+B7OztWyQTcz9ik0I15A514mWvP8GdvPfBOOJotXSfZv1yMqD2O6h58=
X-Gm-Gg: AZFdTZeT1QSKAiqSNiPfdzJ6LMUhPTkSJXj5FW57AVYf8T+Ez5FHOYezO2agnWGjXwE
	Nc2S8tteJAlV1y/Qn8qTimoBelNspJs6m1ZkBdtUhNItl+pi2e0avvGxW2tTqeRqlG1Xl/7e/E7
	xkCh8Q0FbZGOEhqpkvgtT3IccoBoaDcEQQoFrHnNCryjvMmC0yszAyrArhQkDmJEQ/rjn6L+Edz
	63oS/9KTug0OO/P09oNdwcooqGIARbJNr31qwlEv8sGxGrVghzwuYSqpPQPSHJyccW2giEmxpaY
	omy2YHVUK0aUZq2NYt4jp7D+qvvjwzV1q5fl0sPWi0nLM7kTNLbTfvp+YRn5tgdRCUPG1UCPcfF
	WdgD3VAfMhzmWgbjOx9+vmAWaYgYOunuq4ziI6hVc7ZBgNNsCeFfhmnYoMztRUDXJIo/RBdyJVn
	t1N2V0GaJEHmuiF2tE6Bh1v2j1RiEkIPBBVnwThW7Y59t/VxjwG/B7v+jAC8SRutWs4RkcPQXJs
	YKIK5DMUjMdZLFxEq6ZuJ2LJYmWAH0S4reb+mukwK1v5HSCYVK1/FB/85GHSMU0M/0ZYNKEXI7V
	NHophQDkClFrMY1QotrnHqsUY6NcogT6bQ1LbEoh6ywiaww=
X-Received: by 2002:a05:6a20:430a:b0:40a:4a90:8c2f with SMTP id adf61e73a8af0-4282fe0b8d2mr326787637.19.1797363308671;
        Tue, 15 Dec 2026 11:35:08 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce3daf9a112sm149296a12.29.2026.12.15.11.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:35:08 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Tue, 15 Dec 2026 11:34:55 -0800
Subject: [PATCH 3/3] cpuidle: psci: Tell genpd when a CPU suspends in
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
Message-Id: <20261215-topic-lpm-genpd-retention-v1-3-733b7cdacbd2@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2920; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=kRCbjPM7qEEh7t0mwDNAlKg1ljR6VyAxVc67QdhSvg4=;
 b=owEBbAKT/ZANAwAIAVk3GJrT+8ZlAcsmYgBrIZZp8UOynEE4X5oNshj5K/2QqwrAjrfg+R9+Z
 H+TfZv2BzuJAjIEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayGWaQAKCRBZNxia0/vG
 ZRCzD/dmaoViZMy4YqqjjWzsQDGqkldKjFAqg/Lp3oKNhY045JolRKGQpB/yGzmQe0AI4JW9tgN
 KwmCz/iDBUSXojshDq1DnspgiYQOytIbVTh8RZUNLy5pBD2n6bUlEqpJCUapo/DOV9hrGDKbtBI
 BHNyCSYGrOgkGXs0ZI5QpLRS+zE1AYd6DSLIh/5WjzgEI8VmKIS2ibg7Obrm2ZRIlP3tJnXAKiF
 TXNf0y3b8ORuSCDSHDrlFu4blUvDn8Qid0FE3+Cbr2/Kd4eRD2pQTuSOjaaCyM6uewYC2VllwI5
 0Y8g5RmNNVpcZ9ANFSLRb8d3B+gRUzrPGJH6S8ZLyIXYyroVtS0kbDnkFijmkb4o7ZvwEOiFrQ3
 P1l1oXymbMn/TRD67fJPRk43VdCHbICiivt5u476ifb53qFdYdDwajpbNY4v2cHqIsnz4EBoA2V
 vaVMUSQ5vOP0k37pS4I2PT9Qp3/yt5WqTg1WKjfzauc0j++xB4KdyBLyRXrR5hag7dveBQcQ3QH
 OoGrTdzFHvHw0grVoNvrAhWP/552ahlRyJsSdjjbH/MuDoe/OAH+crxrRbkUlLaVP3iX5/X7lZI
 q+sntNpErSf7Ze99JUS7DLpLW2LqcDxOIfODmDh0tVHWoPGI9b4NGXgY/2pfJToxBIM6jWjuTi5
 RyE7XVq8IDIax
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

In OSI mode, the firmware should reject a power-off domain state while
a CPU below it is in a retention state (and it does on TI SoCs). In
s2idle the CPU then returns from idle immediately and retries the same
request until wakeup.

Suspend the CPU's genpd with dev_pm_genpd_suspend_retention() when its
idle state keeps the power, and flag the domain idle states that keep
the power with GENPD_STATE_FLAG_RETENTION. States without a PSCI
parameter, such as the default state of a domain without domain idle
states, ask nothing of the firmware and are flagged too.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 drivers/cpuidle/cpuidle-psci-domain.c | 14 +++++++++++++-
 drivers/cpuidle/cpuidle-psci.c        | 16 ++++++++++++----
 2 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/cpuidle/cpuidle-psci-domain.c b/drivers/cpuidle/cpuidle-psci-domain.c
index 5722365b943e..93fd6632210f 100644
--- a/drivers/cpuidle/cpuidle-psci-domain.c
+++ b/drivers/cpuidle/cpuidle-psci-domain.c
@@ -49,7 +49,7 @@ static int psci_pd_init(struct device_node *np, bool use_osi)
 	struct generic_pm_domain *pd;
 	struct psci_pd_provider *pd_provider;
 	struct dev_power_governor *pd_gov;
-	int ret = -ENOMEM;
+	int i, ret = -ENOMEM;
 
 	pd = dt_idle_pd_alloc(np, psci_dt_parse_state_node);
 	if (!pd)
@@ -81,6 +81,18 @@ static int psci_pd_init(struct device_node *np, bool use_osi)
 	if (ret)
 		goto free_pd_prov;
 
+	/*
+	 * Tell genpd which domain idle states keep the power: those whose PSCI
+	 * parameter does, and those without one, such as the default state of
+	 * a domain without domain idle states, which don't ask for anything.
+	 */
+	for (i = 0; i < pd->state_count; i++) {
+		u32 *pd_state = pd->states[i].data;
+
+		if (!pd_state || !psci_power_state_loses_context(*pd_state))
+			pd->states[i].flags |= GENPD_STATE_FLAG_RETENTION;
+	}
+
 	ret = of_genpd_add_provider_simple(np, pd);
 	if (ret)
 		goto remove_pd;
diff --git a/drivers/cpuidle/cpuidle-psci.c b/drivers/cpuidle/cpuidle-psci.c
index 0187d6a9096a..048fc9585dbc 100644
--- a/drivers/cpuidle/cpuidle-psci.c
+++ b/drivers/cpuidle/cpuidle-psci.c
@@ -76,11 +76,19 @@ static __cpuidle int __psci_enter_domain_idle_state(struct cpuidle_device *dev,
 	if (ret)
 		return -1;
 
-	/* Do runtime PM to manage a hierarchical CPU toplogy. */
-	if (s2idle)
-		dev_pm_genpd_suspend(pd_dev);
-	else
+	/*
+	 * Do runtime PM to manage a hierarchical CPU toplogy. In s2idle, tell
+	 * genpd if the CPU keeps its power, so it doesn't select a power-off
+	 * domain state above it.
+	 */
+	if (s2idle) {
+		if (psci_power_state_loses_context(state))
+			dev_pm_genpd_suspend(pd_dev);
+		else
+			dev_pm_genpd_suspend_retention(pd_dev);
+	} else {
 		pm_runtime_put_sync_suspend(pd_dev);
+	}
 
 	ds = this_cpu_ptr(&psci_domain_state);
 	if (ds->state)

-- 
2.47.3

