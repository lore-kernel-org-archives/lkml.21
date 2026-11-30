Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057248;
	b=H+UokZdCb2P+ZtyWrEJDkCD9Fm/8AT1oePmgktcuNLLlTGTmB/LJdnl9de9VYGZMX3Rt
	 wZ/PhbOcbVriQdQ5a4oK7wW3K6GPJ6eY0SSvI+XkXpdSvQ+ctEhgwnH0VIGLcaQVbKDhE
	 RnMrTjILumHofsWAz3zfBpTA151StW+/scNpEnoW0AfzILrsW7sD+bx5XPZACpIV4FdNy
	 cBGbaHSbbI6UTXhf2gK2z+PxlwZnzugog49sXvzbO8gd9aAy69kTQSUQX+UToPCVs+4Bj
	 qHiHL1gXikEowrZ/RNY2o6HDEV5hHGnP9S1Lol5K8TGGMImYJDmG3vGALvwSK1TY1kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UNS1fVoP5EU0UfOsDBhJJF5yBNG4cfuTy6qCOdwzv3g=;
	b=0OeRXwVQl9Cw3GBwJzc1aVW+iFR1lLZxjCn6lNZHDKZTXtDHPXRjHpS1VdfZuGzvyZJp
	 wNdlqS3jRvQZnqSD7cQDSgUAZzvV5szptUCCQ1y+fB6G85wRXNdoV1dxjjOTVgG5o7CvW
	 J6iT1H1bgoqPSv0nbLVPHRl8fLD0ZeLuGsWIxFFfRMHzcz1zbb/Dxe9H/2P8Vzv5HARCK
	 CTG/OJHUwjs8ZD6xN0zHeEt7h7tpZyiSa4Ac7SIEXAyC/tO5KojtQexDkOuuDXAfFC6mA
	 PlzdlVXYM7yes91T6Bp/K9SoB5I68AvcmhcNtvs+j7xC/iND39iNLCL7uICK7f/bg7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BNhpDDWu;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A269F606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A269F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BNhpDDWu
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb680f0ac4so76222955e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796057246; x=1796662046; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNS1fVoP5EU0UfOsDBhJJF5yBNG4cfuTy6qCOdwzv3g=;
        b=BNhpDDWulWxIMVm3c2Sgk9qyD0pyXpaqRPkOCK67AA4KuLZDp+/COM+/RNr9G+i69u
         FyXpx6AXAVomz6D/TcHXeM2pLpkAhcQJ+ySXV0LvsN3AoDiO5LyvNczBpUyYw3dTnscL
         wjlydCiORfCbxqHTpeJ6OlUmx29OrPyytUL4bwiRLmAIjEVG8hDSzU4M35NLq8Zw/Ocq
         ptNiMYQvIDtIth5Uod+dGRMftby3ejK5bV+6/B6FAiJiA0vXF86TboVjeQ0QgVoTFoUD
         cbKBKzcjG0Z/k1RleaDQWvHNlB8fw4BfhIJzLWC+yYVPTOrA8Zhdo5hhOi0c9UkrDcRP
         5z1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057246; x=1796662046;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UNS1fVoP5EU0UfOsDBhJJF5yBNG4cfuTy6qCOdwzv3g=;
        b=LYP6pP6PaUpnrO9VQL9TrBGDv7xrdgvZVgnO1Ef8ebKk0u+xjR/KAyHy7GULJs41me
         nlh4XLAPrW2oRvnXdtM1RNIATx1rV4cAvMGPjXkevIsts6PBkUp1BTV5xRgsUi2Bomin
         iiT5PJq46/b4dg9BtsLMdsIPMvbPEUfnbcQcP1YWeCoXNuphyp+UHdScZpFwtqqR9cJZ
         37TnAawZZ8ytSsprtRzkphNBp6892XFwk3eN/7LQRc6M/EcieLSNGMt+0aDnElXEflJg
         3mgGXu1VMnbbMWpQic7TEgRob7E66v8UJiOxI+JeiBAKn6nQq7Ev4FpBBw3h1/QyUYFs
         A2iA==
X-Forwarded-Encrypted: i=1; AL+hErEP2DZfLZpGYHuYt3Nx2JQFd1DyVe2YTCuPFSYqlFatgjqptScKJzDZc3MUb/7Dd71zgTWGI8rJWQbzFXA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9j02vMqMTX0ksUHms05F7WI0oWAV3y32YZfnYLmoh6rg2sLo5J
	/BjGrr0QiodP36efruAupHs9vf7zxW6+fJq0a4xx6zB5BhvQB0n5n+diUcbhhNIuUtj0yLotHeR
	lMNNaYfgki2ydOQ==
X-Received: from wrnx9.prod.google.com ([2002:adf:ec09:0:b0:4a1:10fa:87ba])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3ba5:b0:4b0:a307:46f8 with SMTP id 5b1f17b1804b1-4bb8880f29bmr751333915e9.10.1796057245490;
 Mon, 30 Nov 2026 08:47:25 -0800 (PST)
Date: Mon, 30 Nov 2026 16:46:26 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130164628.3170884-1-smostafa@google.com>
Subject: [PATCH 0/2] iommu: debug-pagealloc: Small fixes for corner cases
From: Mostafa Saleh <smostafa@google.com>
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

Two small fixes for iommu-debug-pagealloc, one for 32 bit kernels with
64 bit addresses and the other for a corner case with physical address
of 0.
The first one flagged by Sashiko in
https://sashiko.dev/#/patchset/20261111185931.94882-1-griffoul%40gmail.com
The second one was found by AI while reviewing the first change.

Mostafa Saleh (2):
  iommu: debug-pagealloc: Check map overflow in a phys_addr_t
  iommu: debug-pagealloc: Fix mappings starting at phys 0

 drivers/iommu/iommu-debug-pagealloc.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

-- 
2.56.1.839.g22a8290db9-goog

