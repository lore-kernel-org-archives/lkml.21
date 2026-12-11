Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009816;
	b=bUgw261ReXUq+zAyFXbL1EIlp9ducvEOhE14dduZ/cG8YYKOFHEAE/ztwSsTCLcnWct4
	 Qky9Ohak7g31OhfYBgzCReXJT/iN9bmfOPxClbPiTnnkVqznmEjPOFHvVGVP1zjmlBpIG
	 Btji2cUyia1NIdXoDx6FDvoyki1+aF48YbhorroWS89pujHrlpPccGPkodBT4oAzZXXTH
	 lxQjk5JvVrvXUnXyVgnBvUUZ5cofjKDj3RJpAdEIo9IownlmKGrf/5CUkXXj2Di1Yfe8B
	 RpKg1sVtHfg9v0VG6u6wFGB5+UhDGF5mv1KPV8Bw9BFTc0yFBk8F/PZ2uXnAwzK8qgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=M7ZKSW09ACIShEK/vdzkjmhhyFw/WqfV82bLk+KRmek=;
	b=16aE4Mdzk/cgNVTGEnL7EBsfrQIWuSHbq3JhiqzgFoIr2S3rF52zqsJOU8W2kjG33sQ+
	 Y4zNGtTUJkEPKEiU5gMzxYyYHy7tAWAI78TpdZzLhruwiWKcVuR1ZtPc8V5ngfpzpgLCV
	 mWSDMHmRl4Sw4CEvlmTtIjje/0vtcadvmKlcH9cBAa+v3kqHubh3Kk4OOniu1oteB0sx6
	 O53oa9Vxz4CikV4ABAJ1E6rf0htDRPFSjq1OGlbdZlGyUkF4xMhyGIO4soU4FItd/uZaX
	 w2yzgAUnSiAmAjZdYsXoTEEX59mJA2tJvrRWajgdX0cUT12/T7f60YKdYQY2E58U+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Imffp6uQ;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A83F606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A83F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Imffp6uQ
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f3fd180b58so16077655ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009815; x=1797614615; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7ZKSW09ACIShEK/vdzkjmhhyFw/WqfV82bLk+KRmek=;
        b=Imffp6uQA0MrcqkAZRsCRBq/4grHGA3kMM7t3iFv37COaxLhOuMyPB2TTnJIFYB+I6
         +bv/2e5kzkeUu+N4eSR3bEhBSLjJHGnHPEQ3p1odL6J2CvHjR+gDjftx/mwusVPwlxiA
         PlJvOdxXJZLo86bNah4wRxdMRGhhybDDxpNUPtw2iqvxR2AeWJy0LVpBOJTUTYnQcuL/
         ZeyzgbfMbGRg3iaoW5OtCsx/8cu0PwOlzSH4j5Gcs3QufirdmytBMeB3vZ842sdWx/4B
         2+ubn+2lXvsSCGEyV1POF8bB9hoGQxV99XAVApsg1/zdUgISArG8QfUuuCH9H2FAy8UW
         uYiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009815; x=1797614615;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M7ZKSW09ACIShEK/vdzkjmhhyFw/WqfV82bLk+KRmek=;
        b=OW8s4hzt6QbLMoT6cPruS8Y5lxgD3t6wkKsl3YE8t+NZcHiVzqwgBgciMAYbeX2KS+
         QVqtBM0abNGV0xQuecGYN1v7jmm9UGMT625eFxeANgnPCPzMAE1MiRwlxeD2F0M5I8dJ
         wpFAQQ10kDNlhnm2ALilR8RGqXMZIdDrnyHS8r9uF3zIO/5njsiNeldB4RyHvPRa970j
         j8KyHVvjt7OE4qJbsK79RkhgshnMwz42xDaaLcI7g3Y4mv8yZ4sD9UdmbVq+LKqkkmOO
         gVWST1ruLHbNHo0PnZVe/Cih1OQqj10/Ni+SMzH+SGsFhuEuMgSARZQnwq/g14GnP/eQ
         jmUA==
X-Forwarded-Encrypted: i=1; AL+hErGXrc4r76ER+eAOWdjMlJevsj11wIJNDjUGUSwMKzz7fFxG49e7w8/dHcgz8dIWNSHgVQJ+Sjljm41moKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5m2rgw8pgccf8WACCLDDlKoHLJQemTQz2q7xvdUXf12FyqEMu
	Ox2ReprR2RPN188Z/TLlNqS/TvjwfHFqWMZFPwK1ub5wa2ETw/4wVdCXaroZS5oERZk5/12e0Xi
	4DQljoHTNt4sd+B9/Ge08Hg==
X-Received: from pll17.prod.google.com ([2002:a17:902:c211:b0:2f4:e6:f52d])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:c94d:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f47b9ff6c3mr36098755ad.43.1797009815232;
 Fri, 11 Dec 2026 09:23:35 -0800 (PST)
Date: Fri, 11 Dec 2026 17:23:30 +0000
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
Message-ID: <20261211172333.888319-1-ericchancf@google.com>
Subject: [PATCH v3 0/3] coresight: Add missing dev_pm_ops to AMBA drivers
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@linaro.org>, 
	James Clark <james.clark@linaro.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Leo Yan <leo.yan@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

This series hooks up the missing dev_pm_ops pointers on the TMC, CATU,
and ETM4x AMBA drivers. When these devices are probed via the AMBA bus,
the AMBA bus already disables/enables apb_pclk during runtime PM, but
atclk is left enabled because the AMBA drivers do not set .pm.

Changes since v2 [1]:
- Split into 3 separate patches (one per driver) to simplify stable
  backports (Leo Yan, James Clark).
- Updated Fixes tags to the corresponding "Support atclk" commits and
  focused commit messages on atclk, since the AMBA bus already manages
  apb_pclk (James Clark).
- Added James Clark's Reviewed-by to all 3 patches.
- Audited all remaining AMBA drivers under drivers/hwtracing/coresight/
  (Leo Yan): coresight-cpu-debug and coresight-tnoc only call
  coresight_get_enable_clocks(dev, &drvdata->pclk, NULL) (no atclk), and
  coresight_get_enable_clocks() skips pclk when dev_is_amba(dev), so
  their runtime PM callbacks would be no-ops on AMBA devices. All other
  AMBA drivers with atclk (etb10, etm3x, funnel, replicator, stm, tpiu)
  already set .pm.

[1] https://lore.kernel.org/all/20261211155614.730489-1-ericchancf@google.com/

Eric Chan (3):
  coresight: tmc: Add missing dev_pm_ops to AMBA driver
  coresight: catu: Add missing dev_pm_ops to AMBA driver
  coresight: etm4x: Add missing dev_pm_ops to AMBA driver

 drivers/hwtracing/coresight/coresight-catu.c  | 21 +++++++++--------
 .../coresight/coresight-etm4x-core.c          | 21 +++++++++--------
 .../hwtracing/coresight/coresight-tmc-core.c  | 23 ++++++++++---------
 3 files changed, 34 insertions(+), 31 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

