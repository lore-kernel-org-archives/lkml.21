Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127152;
	b=ojltARvEq0lJ4cyyZbULSRuWMY7pgQXaLmn6gGkb8jEv5aIHpWeDwPWW6+3DkNyX2ZC1
	 x450YReH5eqiMaR188kb8TPUTy4ebQVqcGSQaujIpGri6hDAN0/kUp+FsSs38qE9Nd8CA
	 MGfRRlaJOYHn2/JbE30pbtH9pNd+OH7Y07HvO9uli0APeEaZRBaGcb76WDsMy7NXFR8is
	 XhLylQpYu0AFc/k/O2tn7PBezgaAVYKkFdY5X+2ISw2ivLMm6z1isyixUTuJ/0djybkUG
	 w7VXzo9zrWiOaHpXLWpw9Sp1NcUwcSWtarOYse7+fAS/7FPjHhg4pwbm8g15zH8+ajw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mLkTvcd7RMyelBFgdS+Ay6X1UkWZhqonaPEtQfmBfBs=;
	b=TnQzDOUsdGQsequ/7lTxOxFHLQsL9uYeLuk026qgtL4ejH/MVewedcLPt1Sq5kVGfnuu
	 qoxTC8O6n7SjS6kZBDLnxUV7iH1n3jmSon7EWJWX5+A5SdmvbTDY6TozTFZkDPaoTV/90
	 Mi6gPYb7XxgJIic3XD6aEFUac4QVfspfFkDViGxnqOU4chY1fAFNdOufBIQ7cWSeYLVzP
	 dfJrbH+nLu5QWM2vnA7RA2yoQt06NGTV/fBQhI7fR8dZ9AKQ5Ht5UvZpZXvBaXc/bsHg5
	 MRW0s1ywonTTQZY3dXzlQYOjxzizrve+bGlG5PoksUaYkRUD1chbLegru34burHZiYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqZLoUQ4;
	arc=none smtp.remote-ip=209.85.208.70
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F27606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F27606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqZLoUQ4
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b57668479aso5930190a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796127150; x=1796731950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mLkTvcd7RMyelBFgdS+Ay6X1UkWZhqonaPEtQfmBfBs=;
        b=jqZLoUQ4rWZI9xbYSj+htpEw+y7RB2cVmd6HP7LtiQwGZsPSsBlSFOKC127O/SPytf
         PXj1pUbZ23trJ928dlX5i0CF44EE0yUraIQgftFOyFB6KdTT/8hh74aQ36QSw+eAlATm
         LO1mqltUvZHBw2Kfl+ooqdkbRPZYpiqW0YA3tgQIiVPJSHDbtrwxgI5kSPrxhl0oP/jx
         wPSbOKs5IpRtJPgSgbZARc0tekhHVezMDbgeRA72BfLfJp82/sEjCT85RZcNp6imvaYo
         hQCQowTZc0fr6guV/EHYL1GJ1HVGwz8AjroiqQJ8U7/9f0uXQUvsk6Fy6bortIxKZuq9
         0TyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127150; x=1796731950;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mLkTvcd7RMyelBFgdS+Ay6X1UkWZhqonaPEtQfmBfBs=;
        b=xHiCF29n2ln/pFbYXzbdzHOJ5kn6UclLXAIWncHyy2t1CHRKr7K9X4nA0GdOqPePJr
         er3jyn4aKVmn9pBAgOEYBY/JFh5BYFN57bpXCv1JHvxUFRShkliVxVj1WI7H6Kd6OAcA
         epMepmoDBi3X0ajmkW8w8Iim5enjJhqk7vvbdimmTs+4JfMMYNFlePvFlcC5qWAvT2gC
         RDLL+r+XkCByIoc4QoWtXrPb2w1K95rRjI7ieGZyWUDUiY7Udsz7CTXONYdj2TjiS/Ol
         94hJf9+DQ1uVa4b9GpTMcrj/tAWhUxdWYt9a8uhczNT4Xfh3+skzGVlVMs7OZ1LoQBfn
         PmjA==
X-Forwarded-Encrypted: i=1; AL+hErFOKUKDEii4835NVX2tvRt8N41qeHYfVePH1xEGCxYZ79LCt1AAaENu3YbQmSmLspewS2I6PQO9zZVr6A4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9z7TuOwxbLOzYCs7EwZUESDLNEKxqP9HzVWbh1Fp+WF6tE413d
	VNqjlC1F6sT2MX1V074DmCyVHhV8teJEwdzfHP6L6ZQkCnNrKrOOFoq3ZcJLduBuDf2lDPJ/kZw
	zhQ==
X-Received: from ejgy9.prod.google.com ([2002:a17:906:bc9:b0:c2e:8823:1722])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:2445:b0:c51:257b:6c3e
 with SMTP id a640c23a62f3a-c513a84d6dbmr2352026666b.10.1796127149957; Tue, 01
 Dec 2026 04:12:29 -0800 (PST)
Date: Tue, 01 Dec 2026 13:11:49 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAIW5DmsC/x3MMQqAMAxA0atIZgNtB0WvIg61JppBW1IRQXp3i
 +Mb/n8hkwplGJsXlG7JEs8K2zYQdn9uhLJWgzOus85YTKSMSeOFx0VomBceluC491CbpMTy/L9 pLuUDUXrbNl8AAAA=
X-Change-Id: 20261201-perf-prot-mte-0ffbf9bc2f7a
X-Mailer: b4 0.14.3
Message-ID: <20261201-perf-prot-mte-v1-0-4dc4e1da7460@google.com>
Subject: [PATCH 0/4] perf bench mem: Add support for PROT_MTE
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>
Cc: Ankur Arora <ankur.a.arora@oracle.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

This series extend 'perf bench' to measure the overhead of mapping MTE
Tagged Memory to userspace, which is useful when evaluating the impact
of a change to page data and tag clearing within the kernel. It adds a
new --prot flag enabling callers to pass PROT_MTE during mmap().

Note that memcpy/memset are also taught about --prot as a side-effect.

As a result, users can reliably measure page tagging through e.g.

  perf bench mem mmap -f populate --prot write,mte -s 128MB

Tested with arm64 (GCC) and x86-64 (GCC and Clang) builds.

(Applies cleanly to perf-tools-next at commit 4a7008f739a3)

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (4):
      perf bench mem: Report why mmap() failed
      perf bench mem: Pass bench_params to bench_mmap()
      perf bench mem: Add --prot option
      perf bench mem: Support PROT_MTE on arm64

 tools/perf/Documentation/perf-bench.txt |  21 +++++
 tools/perf/bench/mem-functions.c        | 135 ++++++++++++++++++++++++----=
----
 2 files changed, 123 insertions(+), 33 deletions(-)
---
base-commit: 4a7008f739a30ee4c22d9f21af362a5128f2628d
change-id: 20261201-perf-prot-mte-0ffbf9bc2f7a

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

