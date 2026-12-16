Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383555;
	b=nholqtCUkGJ1Lcsg6u9IqqIpb8CQmiHjHAYSFJAFF20owTGeOANWo1WOZxPyvTpbb1eH
	 pojsPSVO5Fgru7VAF0ynPFBNGGDHd5+0L4L/QhjfzAk5CYEqUyCuyYaf7cS9XEpxr3lvW
	 fOpbbrEFY0YtJSx9WZJDslR9zQcJ1PoN+1p7XvhKvdlIkLPrxYsn9MZcTur4trgggOktl
	 ogcrIMcIfFJTCFZU20ICk+Ef0O2RHJtpD3KLWwKsQeyqVQRRk8Iw85b2/9H203YmKdX+s
	 Fp8Ll1Jx4Nig370oSsnimXb64uU2+IR+EATL2VN9v8e4XZdvybPMfcsGj4j4vRYI7jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
	b=I8K7OcpSHa2spoNKS7nNTGHlybmhz9cQkp+wbiQEeuni8xSH2HDuA2X00wIoQDrgLdvO
	 RUrCXXAqDfQVMZY8++pcAwrkVlZRhE+uTMrM5gDopkk+4qgOr1FqTN85Ncbgr7Yhy8JJn
	 qrDgTCPOQtX1/7sCNmsimeFtxjab9xP0MeCLjftKvXYJj9IXizszlR4wZN2bxZcoHdWlU
	 HYaHvybltIigX+X4U4iDNtaQFNO4BBXo+Osjh9pxUjQ9lzWrkmNJ9cKzc60SzissZWNNY
	 HMWFyzDsNzhFFT/Wm9i7uGdnUSxBhcLiDNcaOKoEpe1JnB2ufyPWEh4td/auJmavayA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4phbtHo;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA60C606A32E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA60C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4phbtHo
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4a85c656c58so861885fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383554; x=1797988354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=x4phbtHo3rCg/nlTqNpb6Co8XXnb3TpduBrcjOme91uqxKO1exXBmUIAtV0i4fbD64
         ttDiDzD1Cg5jcMSNYqQIBqWdF1nf6uIHkN9mJnk/b8DqmefwKnFwlJcZERg0iDbwNTGj
         cmEk3Pwmvakwx1PSWFAJZ7yOkx7A38lahxkBUSH2Mljl8qJ4ZUnsfnHr2+g1HwT1N+6K
         ujakbSvYgw7k2Idg0QeNHhsYsDkNjOLFKPe+9mA6nk7dbdmCRD9fZG5hMgytyv/qgZqq
         Ol2TOt0SMhzz4PWiuUgZUfUi/oZSbzJhd9D+gn435pikI49Cl/5qQXP2NdgP7KMrSjV5
         1wEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383554; x=1797988354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=uwIKABDB1qfltMOZx5rds2QV2K0RMSkncE5+BJkg1utGt/9+TM6JJ4FJM2Rpc1XXN1
         wjwf37NA7RdKWxUp0uKqMxTYWGNy6JwBj9f+Nt9l2tWZ4w2HdqPs5GoopnPgSfgjbYi/
         Ik1DsJRxazHrp8RYdgFqUTvdo/lShsk4jM2nyPHs/p6AWxm/S84m45ds+aBkVopLNr0H
         yMBr/gtVDUvWy8il0cbDCLvF8zREV2Yu0NL/IGuKrOD8YMk49tCmTk9ByGNQ3mA5jOt4
         9vOD5rkAFjryHrhAIjnPi2ClhmjD7qx1xRzw88LW6gTgpAA61KY+3FVTJxt9TPXxpzSz
         Z3Rw==
X-Forwarded-Encrypted: i=1; AL+hErH54o661/h43pDFaj9aLzza62MJbro1MlUGaBJDCV42gnNU5AcNtmIg6zK3qUrv/oQpj/jm+TUoQQ6qxHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLe9aqO36oleaDgY58LY0HIyXQPu3RuAs5oluuRo8jlcpAEFdq
	FX0bC9oJcFylu05/xY8aV/2zBB8H/vQlHQWCO+FT79biIRsAiM8Y6e0G
X-Gm-Gg: AZFdTZe4OhmUVXoWvEKClO7p6YJFdKClpGTQXw7YBhcIomzC4yiu8CTZ+IGJUwvM2tr
	nljSoe1jNc1+APBjGALXFWdWKP1Tjtl/Q64WaUQw3rHgMB+KukxL+gClunf32XytXYf/0A3m6Cv
	Z+jVRyYs60YN22YCaPJxWMJcVi9sLtfAVKDv4hilFXDtOBleM0kXeAAeCTeqVMeYIqva+JiRffo
	RcEVzlcQAWZfCyv2g+dBScDbZNzjfcCu05cKux+GKacIIu5XvtfX/ydUv1nhHxHyfxqXQTjkiIc
	9l/S9yLgMzcHMzXn7zOO21y0jm/YoKgOKWtqWrEPTbDIGFMPRuq65w3mtRxTgED34Qj1zgdK2lU
	zRqfWACMMp/b/6BY/1uhArFhnnhpe3i2vtRN8Tkr7k8nu76xiV8NDFDnbnBSzTNVgbUh+IP8k4C
	T8Y02O0wfqxKhd3bgCSfviZWKAOm6/LT0WoodUoLA5MqaLiXeNvlVmtEpPhq7ib/6fO/dl5tVA9
	K1NDODLhEAQHfzD75GIdnfGonXBMsczCZ2BVCU7APXlye00wbgYpSaPFBui3McKD15CNvugzb5H
	RRMNDKmIYSyzeiQSqt0rseG+UJIQSI0Fc/XZKoo41o738BhbTfiTElhBhn7w6JOkv+H12kjvxHN
	s6XjSul4KQgHTAAWAXd3RBZNK2e4KftnW/HaqXuBTvcbMF1JalX61zTupwtyLo0dJAAJnR5rdmN
	TUJvNWJDlZbJ2wcg4DdrC/N7Nc9an8uirw9xY0s7XVKxJZnQLzaFq/Miy1aYHwpH1cfAt0d9Bk3
	QM=
X-Received: by 2002:a05:6871:5293:b0:4b7:1343:cf37 with SMTP id 586e51a60fabf-508c217e880mr1368926fac.18.1797383553763;
        Tue, 15 Dec 2026 17:12:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:32 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:15 -0700
Subject: [PATCH v4 04/20] soc/tegra: pmc: unlock only for a prepared PCLK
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-4-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

