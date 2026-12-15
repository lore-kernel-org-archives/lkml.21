Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354456;
	b=Og9qNfKdoCPMnsRvZtLm0t7U0XVBUnY5RZM4kHYYawjU4KO9FCErr6d5oPhGo7M9pdyn
	 9BFKjWkKCzcQZ+oJ8zWLMgGPOK4EjqvNzey7rw2fnGxMoIpkLmCAR62900YgUZVSA4wkf
	 1QaOnw2JyJ3lsXGhY0XP1xx8bZlykxkoh7vpchdKXC6YaN/piTEdAjPzgZ7GbFyxqIkD0
	 ciVthNZAZijrC6RhFytqtQkEqZL8/YPi+k4uCVnSFEDKchTf4pDMIgE4uUqZN/Ev5KfaR
	 G8/b21mx1/Uwdff2Ai2pNo4qXC0Mvrn8DSkzfheG+B8hO7DgyGYoTxFLeOJvMdAJX8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wUn6+g625OpQ1g4jXlmJZqIrn9g1HXHrjfhiMXWW+Q4=;
	b=qA3cXaimuVYSjEwi4Wb7mFK81OYrSre74Pa8jDNTE5XiNCEDAkUy9/xyM3VSzOC8K9Z0
	 5tUVZXP96DMBJibUUM9z/E6XQdcx/UxE3IS/Xsx4oKO1GOrO4TLxkaHVsnU3PwfwwCblg
	 NgxI4UHO0fFW3ADI6JFs9P41SvZbn9mP3ccsVzSO2OKNui0TP23xb7aAMFqUMZsabFUOG
	 9yITcUZWGL717xJAEnzK2LKPJwDj+DFhbWu07ArZRsYzuMkesL/OULb8RIIFODvLtbIlI
	 3ZzO1mXCnDj8da8ESNJ1nO1IaCF0FSQnAad3Zz0KhPKmkWJamJnzGt+vzn3s0pSLTfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FQ7JeYF1;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83969606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83969606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FQ7JeYF1
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-47cfa971c9eso1366861fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797354455; x=1797959255; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wUn6+g625OpQ1g4jXlmJZqIrn9g1HXHrjfhiMXWW+Q4=;
        b=FQ7JeYF1F5R9wFLSBgBACVI6Gmmpe396xWze5BqtMFaiJvgMnm6PhD+p6r5njU+liT
         D1NyzDRUHHq2G7GQQkyMALo+3KKsi3VQ6NlLc2zQZ3v8CyD4qyj1FEFeuj8ZoDvVM2x3
         2PEpY6U2aiAJ/v4U6Y2NkhaRlzGRRmegII3xWYO5+ZNW7mIOGLQx8waV+JtxTXoJeA2P
         b7DwWGW6xlFxqaemlA9dBp6PBMakdYDyjUeosuphpTyFWQS+RGaSXXqsq/Wg+BMna9Ne
         1A6v/+gxrul5D1c9GL/ssxmnUQYqf3seIPJ9s5WcXsgazVn+Dzn4BYomNeQefVgCmeVf
         wgcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354455; x=1797959255;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wUn6+g625OpQ1g4jXlmJZqIrn9g1HXHrjfhiMXWW+Q4=;
        b=snWYxluR0H4FyKj1Y/W8GBvdDFzriWwW/azbgK8TCkb0fdJgG7v0UcQ5OmrMdEiGSw
         lFBvfjpHSATJZ9tc6uAbO+2k2sf9DEF+pUcZDimPzCUA3bgmjvK1+b2eaWGLDUf5KU5q
         BprVV2adhQtwXzQxpbkm3gviMzefdIhoOUhgcqOXHdI4O3S6wkYUKMNbu+oJGQNoTSwI
         qrMUpfk6RhLxGJp1zZMUX5wbpp8Y13Q6/sChq2shLMW7HgwyZpDSEy9D72/mgHr3JmIl
         v8luBvbYkr9zO/gcZevsbV7f16c1CZaqR5lvehjitZDh2iSLQOBPNWxD1UF+rQUaIlda
         L04g==
X-Forwarded-Encrypted: i=1; AL+hErFw76aaqizdf63rKDOcGW3T4h0pc5TcE6/Iqj7U+/iZ3YEVqF9qHFX9g4N/T4oWOaOGI//KGpE2V8feEOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzqYFK9TcExq9bKUXHjMk0dRWz1IFR3eYergJA7UfR+nFpqWnd
	Zv8gKvvE/7Pkrg+ePBhAq4+vw9dP3vCfZKbp7d78MD0WtdmUAzGBU1JkyYHPiHrWPKeT00g59My
	CBSyCbxbGsGf7cVRAv/JNPg==
X-Received: from ioid3.prod.google.com ([2002:a05:6602:1843:b0:9c7:5697:9ad7])
 (user=asemjonovs job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1f13:b0:6dd:c600:ec2e with SMTP id 006d021491bc7-71dbada022emr2194507eaf.19.1797354455216;
 Tue, 15 Dec 2026 09:07:35 -0800 (PST)
Date: Tue, 15 Dec 2026 10:07:28 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215170731.1515649-1-asemjonovs@google.com>
Subject: [PATCH 0/3] ACPI: EC / cros_ec_lpc: Drain EC work on S0ix resume
From: Al Semjonovs <asemjonovs@google.com>
To: rafael@kernel.org, lenb@kernel.org, bleung@chromium.org, 
	tzungbi@kernel.org
Cc: groeck@chromium.org, linux-acpi@vger.kernel.org, 
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Al Semjonovs <asemjonovs@google.com>
Content-Type: text/plain; charset="UTF-8"

On x86 ChromeOS platforms, the ChromeOS EC masks LPC_HOST_EVENT_SCI
during S0ix and only restores it when cros_ec_lpc_complete() sends
HOST_SLEEP_EVENT_S0IX_RESUME at the end of dpm_complete(). Because
acpi_s2idle_restore() has already run earlier in the resume path, any
EC-backed ACPI wake events (such as _Q1D for tablet mode or _Q02 for
lid open) are dispatched asynchronously to ec_wq, ec_query_wq, and
kacpi_notify_wq with no subsequent flush before userspace is thawed.

As a result, userspace can read sysfs wakeup_source event counts before
the corresponding ACPI Notify() handler calls acpi_pm_wakeup_event(),
causing user-triggered wakes to be misclassified as dark resumes.

This series:
1. Adds and exports acpi_ec_drain_work() in drivers/acpi/ec.c to kick
   pending EC SCI detection and drain ec_wq/ec_query_wq until
   events_in_progress + queries_in_progress reaches zero.
2. Mirrors acpi_s2idle_restore() in cros_ec_lpc_complete() on
   non-firmware-assisted (!pm_suspend_via_firmware()) resume right after
   cros_ec_resume_complete() unmasks EC SCIs.
3. Adds KUnit tests (CONFIG_ACPI_EC_KUNIT_TEST) covering
   acpi_ec_drain_work() (3/3 passed under x86_64 QEMU).

Al Semjonovs (3):
  ACPI: EC: Add acpi_ec_drain_work() helper
  platform/chrome: cros_ec_lpc: Drain ACPI EC work on S0ix resume
  ACPI: EC: Add KUnit tests for acpi_ec_drain_work()

 drivers/acpi/Kconfig                  |  10 +++
 drivers/acpi/ec.c                     |  30 +++++++
 drivers/acpi/ec_test.c                | 116 ++++++++++++++++++++++++++
 drivers/platform/chrome/cros_ec_lpc.c |   6 ++
 include/linux/acpi.h                  |   2 +
 5 files changed, 164 insertions(+)
 create mode 100644 drivers/acpi/ec_test.c

-- 
2.56.1.987.g2ec0ab4260-goog

