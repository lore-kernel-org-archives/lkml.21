Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223048;
	b=L3CKJzq8jm5FhYyYd8LEsKANJ10pFj6yT24cX8kQmzWrL5cqSNzyKVQHix3PRNmsjD0X
	 SNercp6wxZPpAZen90gU1f/Tfr7cagudvV9K4jf8LUHH6qEEpUc4Z6+Bzk2B6o/jTaqkf
	 Qtmy9kqa74+uhRUaRuBhjqyFs8molaJPBkHFtu8SksTvpk+t/SWhMOzRX68JTBMqTYpv3
	 UD2qz3ZUZVGbWjkGmEOuBceoeXfSwy6dKqFILjlRILAs3gqIivO5FGew0NHrB3ooFBWks
	 EE91jtMam+tbSgkhnwrhvvlIxgCP7svS5oWKppB/+7OcAj2R6aibgO4Z+ZHBUSjUkdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lXCZLAyB7E9SquBLkcOtt/V4aEaMoAA0YCtTg7d95/E=;
	b=K0X7Gi8BvgN0h0XTaF+TD98pVRZO3AHZWoRgB8Sre1YoRC3dO9JXB7+g+XAJjWjUlN5l
	 KNmr4X4NAZIwxdRggE2s3RNzbxzSJg4yyKcuanV7pB4tqGCAHbg005hv8mI/jNBQX7R4b
	 zivhbKpYXEK7lJp9joIn/krQp2pT3tt5jinD1RSwmXeOXuzNeQkMsqZvcI2QknRkz+KSu
	 m6+oZrFJSaYYMAksxBOCT8Yz3+IkNuWiQo/0HgnTZ4a9644FKcUPNsirhdCFoLQSFTfbs
	 1IRU3dsPhURXRecG1kHiMJyLnegnXuCVIp6SfiyT7nuB/aoG6g/wh9+jaBG5plBntKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTKNGsxx;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6734B606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6734B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTKNGsxx
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b271e573adso1186245b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797223048; x=1797827848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lXCZLAyB7E9SquBLkcOtt/V4aEaMoAA0YCtTg7d95/E=;
        b=lTKNGsxxRq3bqVz5jaNwxeXB8H1WuLu/Kl0w9hBYCTsYxgob0B4gQNXH/O5kMTBclX
         Kefw2O2N3SjVi/v5s2V12p596t38FhYG1GKa7JuzR6CWTrJYiX6EKtVsNwkLzfAVVWEp
         UB/gqRT86CFMFjyLmCQctSRQu0iU4KiSqcbQFVaYkON24HPetH9m9kQXwzYW2H3uJYJ1
         8gDtsfBcXZ/VAHCXRIe8hQ1RKlS3SdJ8UacGgJXAzI/gZXbpq5RjB/CA5ZBERfoGnYC6
         uEHJ851yilS510Kzt+cfJhIMR7I6uZPkOys2efShBmv37A0ah19R2woQ5rIit0i0OQIT
         fXHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797223048; x=1797827848;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lXCZLAyB7E9SquBLkcOtt/V4aEaMoAA0YCtTg7d95/E=;
        b=0Jqfv6YmkZRozMJ3a+KQA6FvpuvAq8svCFwdAGCi01DbWMAs51VISind42epQo1hAU
         fi86+Dd0u8KUxpPSPrQLq3SxUZj9hvBf15/oXYwy8OQ3uhIjUIrEH+OAVfmJunUMr3G0
         PjH14T+MDX2wA23rbA8qc00c+Uki1Rd7mvduiVFJyoBEu6mHXNMSN1Ptg4MW2ZCEvYY6
         AC7VxOZmSgsgZIxL6QimG0wc4oTnQPx2o2LU7NVoDvhcliysyG7lPixDdwPA+RL85HZE
         AszThb3td0MKsXdz4vZlrjWEgOTHqFEZ4PwuCiDEEqAbrM7xsnW8zQoNYWXa1eXqlcOM
         M44Q==
X-Forwarded-Encrypted: i=1; AL+hErHB/pHt+PhNjpYyk1kOa6RAm2CezXInRyvsMImvAh7dF0VCMEPvwiIDQquLbQx7Ef7r/eILWMXbEohBrcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyZ8Ci2Uh26tm4+K3IYV4HqAHN7hv5vsE4xnFKS7CkSRA5C8Ht
	HTh3DQd3GaGS5Va9NwOrKQkxTsCFKcQj8jNqwmAuM16JMmPhbO0evzrm
X-Gm-Gg: AZFdTZeyP4DyQZhqL0NrT+INCaUiV0BoHdPlYwDvKKD87AwWg9axiGPvQ/vYglavQol
	GjUI+XrGwlrlkGoQvoTnXlvCTZVqZUDzv/M7Al936AcE/aRX7LHt9NRuGEdAX0dZFitv0tON1dW
	ME8woyqKpXtM0sxDZBE+JqbXwy1yNdQH1cK8bJYpQKFQIiZHTpPdn3FLSWstTNNhVpzvUCmyxGC
	1CQWF6WWkMmL2x9CTH1YB27Vy7KxAiRWbjE1LGjOlabEc6kyoWhFWoqOXHZ8J+y0X9cbZBFaqqJ
	Wqr6IOI/pnu/7OUf/aBRJmRnUnmICc5NxX//p72awFl83pgKRhuMn/RIhFyx6RNU9oxIttCDG9Z
	QCfQCMIrsLTkF+aY5ExIrr85aaBsWKlSR0sIGInU3i961RpIfnP2WgDwmd0ChQHr43leSBAQRUw
	/p6qK639NLl++q7D/WY9Rbo+gt+XsLYfuxoY0FmU0sh2NLVoTQf1se0+4PQVxZ4eEaTuwOQrrBB
	UyEi37SxScpc5+bpd+7DGYRVNMnm4NvfPJIP4Y3qXFxrFitypKqAgn2Wk6PtT36a+XmcIardVum
	hobNjmbcsuC2g0GJX+3dTUzx2/uTaYdiioFWTkV1sztJJymBX7DyP5H4afyJQWa8O52CFgCOo7b
	EtA==
X-Received: by 2002:a05:6a00:22ce:b0:8e2:32d4:7327 with SMTP id d2e1a72fcca58-8e9e809c99emr3808248b3a.7.1797223047527;
        Sun, 13 Dec 2026 20:37:27 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea45a3cadesm2369044b3a.57.2026.12.13.20.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:37:26 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>
Subject: [PATCH v3 0/2] perf/core: Fix kernel page size leak and espfix hang
Date: Mon, 14 Dec 2026 13:37:20 +0900
Message-ID: <20261214043722.109440-1-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Patch 1 stops exclude_kernel events from getting a kernel IP, which
PERF_SAMPLE_CODE_PAGE_SIZE turned into a KASLR leak. Patch 2 fixes the
endless page table walk on a bad pmd (espfix), which events allowed to
profile the kernel can still hit.

v2: https://lore.kernel.org/all/20261202115902.586760-1-ljyoung04@gmail.com/
v1: https://lore.kernel.org/all/20261202063433.279947-1-ljyoung04@gmail.com/

Changes in v3:
- Patch 1 also filters guest IPs (Sashiko AI review). A guest in user
  mode can use a host kernel address as its IP; I confirmed the leak
  with v2 through nested KVM, and v3 closes it.

Changes in v2:
- Filter the kernel IP in perf_instruction_pointer(), where data->ip is
  set, instead of in perf_get_page_size() (Peter).
- Split the bad pmd fix into its own patch (Peter).
- Shorter changelogs.

On data->addr: I found no way on x86 to get a kernel address into an
exclude_kernel sample. Breakpoint addresses are checked when the event
is created, and user mode faults on kernel addresses don't emit the
page-fault software event. On riscv and powerpc that event seems to be
emitted before the kernel address check, so a kernel data->addr may be
possible there. I haven't tested this. Should it be fixed in those
fault handlers, or with a generic check?

JunYoung Lee (2):
  perf/core: Don't report a kernel IP for exclude_kernel events
  perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()

 kernel/events/core.c | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1
