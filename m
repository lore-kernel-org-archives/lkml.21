Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680298;
	b=eL1U6+bloVGaPIPpoycxRD6zKDhEqhd/XNkVtWdzUFCKSNQMxrqjiOGdVxbKQTLQQ/Ac
	 R9Qd/IaV1bYoXpnQyt+KdEkO4XRSlVyiHgPoPx+1o7CTQZpAEG2eg1nNiWLB0H0IxLuT0
	 TN+NYHXdqSjhPxS9Lhmtc+vHqq48cjTGjoLN23WONjUJQpdSLqTvliicLa8hvBfxbnP6p
	 vk4uxnPLoNq254nwQJVyOQQ6Drf2l1qh6pXzujmOJVfOhUrMt3A1Xrk+zak6IGGXc9grY
	 QtzRYiYxI3Wq0b+Pahd/RnnFEMYVTzJB15YAIZhh06fJW9VK8olps2DmxKK4dBTj5oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Nyhf6TScoq3kowAOHo1c8YGgpCXa1WOg28wvpQSP6kE=;
	b=qSMLoYYfp9Qe+KppSypz4xUBDJIvB+7OFY5F7rVl+CPM3sW1NdjgxgUzebJoxkvW1lVV
	 Vv6FlHU2j+Oh/dS9ZEtxs+bmF8GulwLEKYFd4SLkUTBHwRfLACHGjOATSj7QVxMsBG60A
	 wV33YJ/kB5aLTqgH561wYRMpDH9PXxSOz7VWLqdTrqKouErMX9A2FzZicVbSGnHJ93Ocv
	 ohYNjb8Qu7TIVMD4ltotAWdz5GjgnCPPdVhsKjRJJsPyXd6WDveruJoZeYgdXTAw4S8Rc
	 qMYQUMkgoeaYyY71YIcgOqxzOPIGkts5O6nFxyL42qQsim3vpKZolyIdyABoRAlI3Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kgguoCFR;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4DF606A33E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F4DF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kgguoCFR
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3425098ae4bso242356eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796680298; x=1797285098; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nyhf6TScoq3kowAOHo1c8YGgpCXa1WOg28wvpQSP6kE=;
        b=kgguoCFR9DnngiKEXqIn16oWX0M1NwDhSEc9fBzBmSBf3CbMyWzZhD0Ro+cCU//sA/
         HnNmgPXCX+337Cl7DW7aF4Zk4K6DuboEaOttIXFEhlzFc2XyL2J38ffCR+Nizg5Ifipr
         HZJTb1tPZ9ndKBKiWTL0loP2pobNbM2eU/0XemqNSkMhnWIiuxdR+LkA2EZIiXI6G8We
         Mlukiel/qOAabMZ/DYX5xP1BY1w/+nUs1U88iF3AwyftFqtp7UwXVYZ+tBczMlLmjgHp
         QM6gZ1/TA/+ZpJcYMzCcqENLIov4MJRfEhpP+UKLuYqZsnp7Ak8f/+CNvgh7QaPzSaAt
         JHaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680298; x=1797285098;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nyhf6TScoq3kowAOHo1c8YGgpCXa1WOg28wvpQSP6kE=;
        b=S5/6jgBGLBSKRKSmA+Kt+IMFhQALAJil/1RyrruNhc6Q1xsYIj0JRnWwuLA0NdakW3
         lEOnGdj9UqeHyb4b+pibUjS+IlAJoYZmkrFWTKfVVq0Mn/QfmyagcGjZRekvj2z3hy6+
         WExpSwOhOo3Qj+h+J5/nftlPUnDN+Z4XyuzQHBAVrNWdpxiqhRCrkW8utKhpIhrUxjDz
         48BA+fdDBcH3nNu9rCPlh9qS4XlQ2tTvLhp7ebmpqIUyo6Mn9vTutMWnPWkvXd9yKEuw
         /ihn2pg2diJOwjqum7m8XTJyZRzYzY48oaSw1AAWkh/WHtLLkpcXYnUwor5eSuG+EQbv
         1Ipg==
X-Forwarded-Encrypted: i=1; AL+hErGu2oEWMIQEjI1LtmDuskqL/1JtuIxSEVZSXAGL3Wo2fjk6dVRxBILef2BLKxSr5kQt5GVtuiwpUkXpSqc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QmHx3t86YUWmXCIjMYUkX+K5vvYgp4Cyq6uYZ7TMrlR2jvEqR
	NYC6pu1djpbdsf8O835P8Q26ZHsurm46Zd3IxKuU9Uqawk282pAulwITCHmWRmIuJMkmtTQ+97w
	51lrglqskmA==
X-Received: from dlgp4-n2.prod.google.com ([2002:a05:7022:b144:20b0:1a7:58c6:c957])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:296:10b0:1b4:facd:5311
 with SMTP id a92af1059eb24-1b5f37ff8e1mr672761c88.8.1796680297283; Mon, 07
 Dec 2026 13:51:37 -0800 (PST)
Date: Mon,  7 Dec 2026 13:51:31 -0800
In-Reply-To: <20261207215132.1626163-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207215132.1626163-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207215132.1626163-2-irogers@google.com>
Subject: [PATCH 1/2] perf test: Install tests/shell/lib/*.json in install-tests
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

The install-tests target in Makefile.perf installs tests/shell/lib/*.sh
and tests/shell/lib/*.py, but omits
tests/shell/lib/perf_metric_validation_rules.json.

When running stat_metrics_values.sh via 'perf test' from an installed
perf tree on an Intel system, perf_metric_validation.py tries to open
lib/perf_metric_validation_rules.json and fails with exit status 1.

Install tests/shell/lib/*.json with mode 644 alongside the other helper
files in tests/shell/lib/.

Fixes: 3ad7092f5145 ("perf test: Add metric value validation test")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Makefile.perf | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 1b2592e7f880..c8acaefb0c16 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -1000,6 +1000,7 @@ install-tests: all install-gtk
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/lib'; \
 		$(INSTALL) tests/shell/lib/*.sh -m 644 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/lib'; \
 		$(INSTALL) tests/shell/lib/*.py -m 644 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/lib'; \
+		$(INSTALL) -m 644 tests/shell/lib/*.json '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/lib'; \
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
 		$(INSTALL) -m 644 tests/shell/common/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
 		$(INSTALL) tests/shell/common/*.pl '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
-- 
2.56.1.987.g2ec0ab4260-goog

