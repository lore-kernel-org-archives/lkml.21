Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143538;
	b=qv9GjNhluTJTYG4HbGUZhBdm9Q2McJntA9ojSWem8HMIhn3OhfyhAAAYyQpEvhCr77L+
	 VLKB19OqKZakagH98mhwVBjN9ajog62oVGhCr94CAAj25mP4lZLIlKv6lFv3mJWFP8Lr3
	 WQUnTNRpIjje1Zb/KSGj9z7Hs9pWU2YLaAqgUrPO6tesUEhnlAogTe1OiQEhdd58GO/lc
	 4B7rEH9pNIUdhqybuZr7I8iUahP2MLC4u5RP1SCECL+G0ksRX440/Cjt0UvTCubLBbovo
	 B2rMzvzPCYQnB6TsDKcP9XYHf8Tps57dqgjo5Xua5iWABvzEivXQ8PkEU5d/+YLcK3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iNJ9b+sxLJ5E+/q8AVB+jECvN6WIxFc8WjmXt0cuG5M=;
	b=re8E7eTNsR4UQLYIZ6sv25XL4UqwWmy0WwnvXL8Y28S4miz6VMxO0p/hFTziUvfKitfv
	 g4wUxFFbhxJ1c5ERGnJ2fhIz5lxhRhLYt4TaDhdDrY16GLeYeCYYB/J3VI0ASQqSx8eO6
	 n03aOgApBBwsaValSt0WG7ljUbQFEr+Hk78rzXhScIP6aSu3TiZj6iwgBuyUPQKeSpSVf
	 kdcYJ2LetgjfjjVgh7P/PggxEHTUZtS2jA1+Rahkg9RsfCjunGM3ybhG9NhJ+AZmIufWl
	 qzHrgB1qKKE3H9scCdkxZshAFzz6VxnRNU/PggklalmgyKaHcNvse/3bNiTGmiQ0nRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HBeTS/ej";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7D3606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D7D3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HBeTS/ej
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f154008758so351963f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143536; x=1798748336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iNJ9b+sxLJ5E+/q8AVB+jECvN6WIxFc8WjmXt0cuG5M=;
        b=HBeTS/ejRJtY6qMs30vCThTM7vcE0XHWUFhUkWBuoslw15ak9THSLKdPmSAuEWIeEy
         Qx00i/t1dGkTqX7ynbXz30D+1NLNctxiKMBuzysX205B+10rFRwN2eZQSxxf6Oi/5rIQ
         apFsr0Zf2AiB7XgLC7dCtYtaZ9ijgUbZfmN+Ng30fTjmn6oabbUl1Qa/gfTAQ6/hbSdj
         tCE8IjyWWNcv871oVzygDFEO8rAmFVw4zojn29whiRrqhSRQ8pfmr1UYFXKJGJbcRuHG
         l1Z4kV06+1LF14QWqGQcozjn0tYMwli54yLFvWHdB/G6CGf5mHIKxpvyp3vKS7o0g1y6
         EHzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143536; x=1798748336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iNJ9b+sxLJ5E+/q8AVB+jECvN6WIxFc8WjmXt0cuG5M=;
        b=YCrWweBZMsueoBxGbu14vT475SjygkghfBbGLdiaSGNGewEcHZ5Xzw2A+UWuEQ944N
         jReMOq0Q0CKBTGJyGZlkMalFSXaDUAl7MsEHgGo0DFjZzuI30/91/iKl9Mzpu97uuIdh
         MFv/XVSEsQYlMDuAIG6cEymx6f2pNnjV7g8AjyijNIMwIoHm268tAn7rphC6FzCPaWpA
         DMben2urbubFvVE969Wk3/Gl4/lS+usH/INhsMgNg5rfZiNHPk/cAh+fSnvApUOwFevz
         pprs5b1rj5CeOvX0MeBralVIletyIFHnT79cdj5PB2pfY2GVLmPR/sYz20GiyvU6DtFJ
         ecRw==
X-Forwarded-Encrypted: i=1; AL+hErHtVmw4rWtRdM0Z4eyr8qPAIXhHIgQth3GOw8iC6R6J8jIKQnIDFDPXk7NCcXCq+pHciLwfv+mxuYrvpVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFL4vo+PC+udjBapVcdWneacTAJEi2K5k54D3TEeNr+gTFL4BUk
	GhslieyZPEWSRw/VBYloJLZHfbAVc/TKygH9CaxfY+hd0UiKRhbzb5Q=
X-Gm-Gg: AZFdTZdcJTbCRVpptneWVbhSS3kEN0PNEHuoDBoGykWgyReV9uYPxcaEDeSALwri7BP
	D2zvOijdGCw2gGF0gryHCWugkTDp2v3azwcRzxvO11aBvTE0hR2Fc3HEcmOMz92XTsicLAZhpiO
	8i7rq7HTsdjthf0lf2nvBTMAO3ND7G9Mgh1weF7KtaTEuxN73Cqi90cAmfPArenhKpEUenQcr6b
	g/xmvqGe0IF8VDU8sJ07RTNYUsbKlnVc6aQiAaPHe50OepL7W/gdiJot0DCIr/cHG0dzcTBOebT
	p2hcAF3GqQOnTCuirOALzkH+0owfbvOtXsmN0s8oipi2191ecra1A0xDtl0YREesnWeXK6qWwAl
	booT/yVWVwiTyRIMeeadnBkiXDKvDE9uuxN9znVD4rU4TYg0faC5ceHPM85Xw5RaWplM5Msb4pn
	FxmFHOTqzbLgTCkdWoOCpK1D4y3CU1RUqJvAkmTuzaMmuwv1w1avauYS3dVVWnXXISB3Yk2OX24
	F/YlA/f4ZYqvZwwBU+yaE/AC0u5541Lx3MVSYIySp5EXiCCg9slS219MRng6GN+Tdbf/o2hWFg3
	j8zioga5r/Mg5lAe40nrPcMAukJGPm+tMKrD
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr16431821f8f.39.1798143535866;
        Thu, 24 Dec 2026 12:18:55 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm37489017f8f.30.2026.12.24.12.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:18:55 -0800 (PST)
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
Subject: [PATCH v2 0/2] perf: Fix use-after-free of ctx->task
Date: Thu, 24 Dec 2026 20:18:44 +0000
Message-ID: <20261224201846.3749435-1-tristmd@gmail.com>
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
