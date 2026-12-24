Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149469;
	b=xUZyrfg8CwRZOUoczYPVyQiLyttTBL1Cihu5lxWZWwvVZmVyLGj8/v8x9F+FJBQYq+5k
	 GAcnL6KUkRJpPHld8peNIelTsMdC0fIgf8i9YMuCovnS62Yys6ReogE9/gVyhY4ynnhke
	 T/1UhTmcOqs0VQxQ8U/spHVhcPAQ0v6hk1MNw2IKriTdj+fgzqO67JGxnfeSP9HwnW8Kk
	 5UDNnP/X6ealMznWri+eJRZr+NjeKRg03mjWHcNR3k1qSysvp+h7XT+dC9tJzb/yMhhVA
	 vxXySLM66gFhGmsqeYAFHuANcX7yLXIfXgYwTAn8c5owxu/On3rmzLTQQxZRgTS860Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yswavoemGcswV3Em2ZwMDHycBN5RoJoz/k9vZ0HnYg0=;
	b=Sr5y5jWXyxcLBkx06ag0TE5KJFSfuDLZ7juCTH5WvsXJzmw1cQThg75nLzbXY7zWH+EB
	 pk30WBR6/Jp/dJdNkOFew3MJKx4lpaInod3e3GFz3KvdavLaVRPdkItVhunUd4NzZPo7K
	 h55hxmP6L0/OP6EsYbPuKBoQ0J63KQV5z7IC0uLFQiYpiHM77W7OSko/ZXybGV0LHyksp
	 hxTd4T119wxiGx6cHoxu7t5JmRv4msswpVsM9WP6NwVR4wKY4zKJwZnaUQFeRB2IzGVgQ
	 EXIjP95NSLsClTw9MC3jkvpSYmGixNs3MVkp/KlCwyXrFz8AvSEmtMIX6/IspF3zJTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNadEsEd;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19681606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19681606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNadEsEd
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so24235165e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149467; x=1798754267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yswavoemGcswV3Em2ZwMDHycBN5RoJoz/k9vZ0HnYg0=;
        b=mNadEsEdcSzRE0pHvga20nabbYyw7wXDzNsG0mtyUA2rGPcPHj+/wyVvf9ahEf6Utw
         QD4tOp0pRYPAF/0RKsjdvPFC+sRtblAcM20Uf35wMqs/9VxPVng1x+N0JID6d3RHOYYk
         tzSSqc5dqk6ZCJsqwBOCW/3c14Aor8C8YHjnNrYnfj7d9FGFeMiFeGBS/YkQbztlPum7
         uv905j4R1aVcFMEvSeGFs837H2l61GqwVfudE2ayflqh4e3nm+wL0JlvsSo16SjhA3QF
         TgLPOF1LYkuRTrl5/T5jYvtqrKXQFR4aq9xBLmsfCiVJ7RABVK0AfSqOejQKHIZQiHf3
         PCEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149467; x=1798754267;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yswavoemGcswV3Em2ZwMDHycBN5RoJoz/k9vZ0HnYg0=;
        b=iHQVW9YEip4XFMAKf4IPEwJiIAm0U1jprcv33YjJYjbhicLFSeanNxwtObSsp6xjY2
         mqZpLsDMuHclTO8ax17mT0mjdQU689vM2tJI0diwkqiEUai4tLik04z2LrL7/EZTOd6f
         PVT1NObX850E93EqqXJaHrmUMIIRlgkUB3FEMfzSikB5T6h9T6MLkbVmmiiYVTtorw7o
         TwwKRW7LrQcVn2I1/DLwcHb+Dn25sbNfYJmKgSVEZhClJbGanYJqPFHIUHF050d4QVW1
         BOCKEhFDtc9zHUZzoPK4uY2R/o8Ehwi7FhUco8x8GysdxG2rqy36bG1X58lPcK+dhXcZ
         cP/g==
X-Forwarded-Encrypted: i=1; AL+hErFoo1kgQOAi4Ozoe8e4Z59DjdSFoSfnhYezINk4hEUpxByDTqhnqIgnMYUxqNJfmer26+GCwqEPTdIfH7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlH40q+h9BssMRBo1exZKcgokrEDNt17pBVvcn+7HSNmv/SBAi
	JIs9VEU21UyPN5wsh8SIslwllqTNmix1RX2IERzhymwIBjfygV5cxGc=
X-Gm-Gg: AZFdTZfoMuFYmT2vnGFDvH5beoUXaydKghNwQ5XZWXLAjCczt4SJDfXtGutZhWrLc1g
	Rt7m0V4s5wRMBVKO0Jk15XkFik0cfYq6ZVS0FVAkIf0v6RMAsNe680x1yBprNpN3ljbmuIqcPrJ
	49KE5+o9VyDppKbiG+AwgypWXb+0ZBOzDvGgp31M2YdGAwRN8osmmoKXSe6bu+j+J5nTtrF4dhq
	jvTHv3QwlRwkmhSFz7ZEIwCBE+DBiz7Ns9/oSTYDEnDul2zk5Ip4D7Ksx3g7P++eud9zASI6ge7
	qkjscFqxJDt8F8vBXi9heiPyyxVsIr+iazkQ/wf8mqD1zunLCHjmZ31deEtX5xFAUc0Y8XrjURy
	n90NGaAuQXUhdSBtY0kPf8BLe/4snWh/pB4gfMfYbT2KyDOBuXoB0zE2Ufb5DtYEVMCKFq6abMG
	RQ+y+l6I4WPFSI89Aa8THER0ZbhBRLt5WCDigLKviwdVpOwit/+4vuIsRR6tSk8D1GbJI6vr2C3
	gJVCjMTUGZHdBTex07/QMrKoo5FuvR1bn22I8UFl330YufkozKJmVwfuv+J3qVxAtpXtfuFNhTA
	yYzN/WBqIYUKQTtfPuk8C1pAZhyYjwVu2oa1
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdcf8d69edmr170455565e9.20.1798149467252;
        Thu, 24 Dec 2026 13:57:47 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm420444395e9.4.2026.12.24.13.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:57:46 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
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
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v3 0/2] perf: Fix use-after-free of ctx->task
Date: Thu, 24 Dec 2026 21:57:36 +0000
Message-ID: <20261224215738.418632-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

perf_install_in_context() and perf_event_addr_filters_apply() both
read ctx->task without holding a reference.  The clone-context-swap
race fixed by commit 6f85bca6e8f03 for event_function_call() affects
these two sites as well.

Patch 1 fixes perf_install_in_context().
Patch 2 fixes perf_event_addr_filters_apply(), including a guard for
CPU-wide events where ctx->task is NULL.

Changes since v2:
  - Patch 1: Corrected Fixes tag from 0017960f38a2 (which removed
    the loop) to 63cae12bce98 (which reintroduced the
    task_function_call() retry loop).  Reworked commit message and
    code comment to acknowledge that pin_count currently prevents
    the clone-context swap via context_equiv(), framing the fix as
    matching the established safety pattern from 6f85bca6e8f03
    rather than claiming an active race.
  - Patch 2: unchanged.

Changes since v1:
  - Patch 1: Added note about pin_count being a performance
    optimization, not a lifetime guarantee
  - Patch 2: Added NULL task guard for CPU-wide events where
    ctx->task == NULL (not TASK_TOMBSTONE).  Without this, the
    unconditional get_task_struct() would oops on CPU-wide events.

Tristan Madani (2):
  perf: Fix use-after-free of ctx->task in perf_install_in_context()
  perf: Fix use-after-free of ctx->task in
    perf_event_addr_filters_apply()

 kernel/events/core.c | 53 +++++++++++++++++++++++++++++++++++---------
 1 file changed, 42 insertions(+), 11 deletions(-)

-- 
2.47.3
