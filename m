Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214659;
	b=E18ZkdOo0BN03zl7I7p5bXGjow0wV63ZcTBS0Zw1/mX8+cxHLBpZIPS31MWXon5oWziU
	 TfZF81pvP1vRPTlWcwNlxV5aIsAfH+aE+abcg1Kv31i7hrbaVuZ05lwWq1hN60MD8sCxr
	 nok7AMJC32dYckpLWBRFqopNLCsEKuRd86A/yvQKrYu62b6kVqpSj/ynCX17h836siEyN
	 5PsS6hzTkHxf5Rzm9kNr80Lv7g/L0hl/aLyKoZzs4C65v+mjEpFYaIXMzrB2JMxyAza7N
	 6qouHNtumdPvnIfXFeDla0iXsq6Mkekf+cMnj+KbTH5Sijyghg21IeAeFA037cMS6bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
	b=WWlleZmGDdWqscZCpPEvFHkz+IUDxkWRhlB+99yJ+psCoG0y/GseqLT4qFAieA3ph8Lb
	 HuEYCXt6bbaDcfNr7UyL9bNWFTOQGaRQnGsPOKnyXw3zglxGz4pjrUcOGPH1O272TEZAx
	 210wMFC2fsVMvZmgHobxH+PGk5hi+kzE89URq6VZJ/0K4DUZkSBvX0BzVYa2N0Kmv7ITc
	 60C/CvGmP6D+E48rrdsKFJ/OZv92jr+8aS3f+DIDk7NREWGVL6wc5yvBS//ocZfo19962
	 r1aTudAjYomimuBvSc2shGUzWPzjtwyXCcKNy+/kXLPQ+wwCu18Tagr1nQnN8ulvZvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kp542h30;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56CE606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B56CE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kp542h30
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-53dda625f63so1950427b6e.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214658; x=1797819458; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
        b=kp542h30MF88lrF7sUkyo+roLoVX4TZVSIKjqAGqAjTJM1cujnqEfDztli11g5bCug
         Aqrv5tkboBCCVkuABPpbG5rHt7hAbXLEG3VOu8ItMGtN1Z4X344YXzZb2aXgs3m//JE4
         PPoylZ/WcaqhzDZtmjpHzDord30PJhP8cOcmGg3+5dCPnxZsZLuqcQYKW4+v0w+jW4E6
         e40eyXy3QYVDKDa/LpugfdtFXPJUqQSfeDYMNhoc/OnsnXAnO7P4FrMZPhbL1zrnZI9y
         T1KmYj2PSOyLny9tpAriAh3Q0tw6SmVKVvgIoeJ9K+bu0umVBVHE0s3bmFXke8kmRJSR
         bfMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214658; x=1797819458;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
        b=LA0FIGKvdOQCRQTZhxWsHhTfGLYAG/DIWdqtVWh6rM8Wnyq7E+F0I33qB6H9uTtIEU
         R7UHWK58OFFmLYTtl4JvhI9x0c6LIZvHBUrEnQImJ7auvJg3VMkczww8T+hSt4hUhw+Z
         epHBFyHwcTbxV6FAn0kUoE6AquG8Ci1gRGFxtZVWUFWoD66Npe28yRzPT+591Iu5rG4m
         mGh8kna2NnfgxfF4F2Fg9K34wRsPb/tkS0jFIN/7qS85wLaPz2IYjH+NTKiKn4xtvDPL
         UDAGGyYq8M/ddG8BcZgpGllV887QD4rOQRgp708fXtmF5sEIwnf3P5w2gG1SBwsASikH
         ctfQ==
X-Forwarded-Encrypted: i=1; AL+hErGZLgEQeDAwmYQFyB/3XOcn+mD+/V/qNNF09UyRDmQ0mPSMP97DLIx0OsiNBCEv3LwbXWHshrvOS1ITYE8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VDsZhglNasjgc6401xYCk5KG16G5Cfer4gm3Phq0KX+wRRySE
	BRsUK66paj3X4T6xs2gtjFrDUob3vtDWMcT5LB1eVsJrC+qE6xAsvcyK
X-Gm-Gg: AZFdTZdkYd2IXvV1RzqshaQsH48OXORDHLoswqqHnHxicb8y2WibCcNJ0T6RXOmbsTV
	GrfnteuV5+X+t8I7d2Jtso+bCug9jjxZEK/+IfeZFf/easIIBFQwBN5kjrepSjUPIDKhvbTU0tb
	DnTS/uDCYiaH7XqVAwhgAzof5FeHIe1IUIqqUQ/f08KiiI4XfyM3HDZ3uSr0ymtFse5hBj1FsXo
	W35Dn6CzkPtxTjoaoEK5bIglHt2pkA5FtxgW8fgqHa+w3ScXqknU6SRMpLf3pqOpb2IiQb3hHzN
	S8HmROYLC0F0dt4+9VhIIh4xR0ZVhMyhVmCTSpt23g2jRVl2bsOuoz8Xgcg/zeRovjipIOepeF7
	+l+R3oGypsdV5y1CT+7DlWXpVBmWo18E1Zh9iQXYS7fZs4mg94gtQydzQW4RSYA/HB5yK42SDBD
	3treOCFlUzVXLyEtTcSLVMun07LfqNCtaUPxzRur5z/JxmELQfARIKoolBW+o8tCJzcbaimRgWJ
	daHxCww61mpdUadnCr25zlmrb9UB4l72bAzrl+XXShH7UE4w7lM8hJUllMFw8UouHDcDCpeVmCV
	DaUwP/tNipC4KU1CTpJd2kSpbLd09nM2CPUX1JAOC33A8lS73s/ML5dyIuSu9V7cveM5oLMcGTG
	2p0Vt39ihml+qGoeI3mHNUtHcrJOMRRm8t35VX4xXL931FWtH9ldZOs5g3tYBVi6kL7RM9OvnzN
	+NpmfV5YZwZ6lvFop/BpjCHU6GySk79eW0PogvVPOg670plQALQ4AHOA+h0i8L7uV4vtX2FnyV0
	lQ=
X-Received: by 2002:a05:6808:c2fa:b0:578:f283:2471 with SMTP id 5614622812f47-57fedc59be5mr5864441b6e.46.1797214657730;
        Sun, 13 Dec 2026 18:17:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:07 -0700
Subject: [PATCH v3 08/19] clk: tegra: Restore the power domain only after a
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-8-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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

Reserve the change in PRE and remember whether the power domain was
raised. Only restore it for the matching abort. Continue to handle
a provider-reported decrease unless an enclosing change owns the state.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/tegra/clk-device.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index cef0361aaedd..43bfad350306 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -21,6 +21,8 @@
 
 struct tegra_clk_device {
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
+	bool raised_pstate;
 	struct device *dev;
 	struct clk_hw *hw;
 	struct mutex lock;
@@ -70,15 +72,27 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	mutex_lock(&clk_dev->lock);
 	switch (msg) {
 	case PRE_RATE_CHANGE:
-		if (cnd->new_rate > cnd->old_rate)
+		if (!clk_notifier_prepare(&clk_dev->clk_guard, cnd)) {
+			err = -EBUSY;
+			break;
+		}
+		clk_dev->raised_pstate = cnd->new_rate > cnd->old_rate;
+		if (clk_dev->raised_pstate) {
 			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
+			if (err)
+				clk_notifier_complete(&clk_dev->clk_guard, cnd);
+		}
 		break;
 
 	case ABORT_RATE_CHANGE:
-		err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
+		if (clk_notifier_complete(&clk_dev->clk_guard, cnd) && clk_dev->raised_pstate)
+			err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
 		break;
 
 	case POST_RATE_CHANGE:
+		clk_notifier_complete(&clk_dev->clk_guard, cnd);
+		if (clk_notifier_is_prepared(&clk_dev->clk_guard, cnd))
+			break;
 		if (cnd->new_rate < cnd->old_rate)
 			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
 		break;

-- 
2.53.0

