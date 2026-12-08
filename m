Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751174;
	b=1J1Ikr4qTK+ltuC2DveovJC1gbNxJ6nQEWtMAmfx4egVq4IiOfIdRjTTlAAEeKvWO7RL
	 j+Z1LaerpaoyjqwoHPtbLYdJC9tpS604aPZDb7btuiOavR+xXcWWKZMOZB0c3K05qV+zw
	 MQpsErskZIAWlw3VY0sG2LEuYPVcAqJXR6thm6X4G7p4C4gJHrPgqOkIffIwOIbf+H9UQ
	 dEpPRzpUNDA+uuOPYQ+TPrMkODMSo/kYi9HHMs9of/NWAj5BQpyH2mA4Lon7FwDc/JH2P
	 3gVEE1fMtp4EhApgEfP/Y3+pRTD42bmuzj05m86nEBPebexn3IYLsshXkFRb5RWh0TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=wWX1C0Np4IJyM+YLHz5WJfHtxtIkM3F8xH0yKgsTCMI=;
	b=VE0w69nu2jmDc795XY1A9MvdPtp9hxidb7QR1d7aaHB2gQ+AQTtOL7+Wd37+2pHL3GU7
	 5hZLXmr7FJM+H+C6hLS5mzmMmOC653eROzFzPJnEiTey2bJlIEIhEaKnxzj240dz6Dy+B
	 iaWtdxCe8o+7ncaKckRuQsWtEKpvW8YInB54VAmQ+ZKJCVOzJCxiih7len6H0j2bWNU+t
	 TCsL1PybiKcJzbO1AiiKYRo53xqzwRnH/lUz/DOYS85Q9Urq7NK8aPyRlG4XMgC8GNI2j
	 mYN3RhRoph3zJq/kVRz04oilfRWa0tTPCgnAe0iEOxK9aVG2RzytCQq61qVqHSgLkyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QNHWWOOU;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7A3606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD7A3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QNHWWOOU
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5571eb6b11so93954866b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751172; x=1797355972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wWX1C0Np4IJyM+YLHz5WJfHtxtIkM3F8xH0yKgsTCMI=;
        b=QNHWWOOUrOlYYl8gM0qMlwswtxv5Am3oA9Wt9QGauHzpCR0YBZkyWYEEkH9eVrJOI0
         5wDjxquRKi7s+6KLD7ZJQS62QqWyEpxauJprwmAxsKqXG7K6K2T7IfT+pypuvRTJd1YH
         nX9Jri03xC4oYDxYFpNfRF9CljTg3Ux28o0swdkMDKLRazVtesHgqofrHJp3g1MAADkg
         2+ydftnnoloouK2+ood11bKPMM2UBbl+RN497/LyYt13ny3zKepVx/OSupKbczUHJp2U
         3keL0iB6H8H/cnbmlFE0qwN6BYD3lvueUvwM/O/xf/5A+hRSg7GQ3oMnkI5CUoFqoTRY
         SRyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751172; x=1797355972;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wWX1C0Np4IJyM+YLHz5WJfHtxtIkM3F8xH0yKgsTCMI=;
        b=wV/dB64n5PEevKEpjGy0diEFFzy+4nsSOoEcdctyGRWRdMSqjLjPnYQTE58DetD3uO
         53NJgqgwqQkURToGTN3nDaiRN9iXygVbMKq4+WxgiJc3enZ7OEWTb41eF2bCRdyN1V2B
         OzmjaFBBRn9WJvfBQpjoK2dzhpC7EHFeLLqMeV13gpo/RetfjfIEPIzJB7BbjyMAccAR
         i/UlG1TN0ZNe3xiz2SkPtkMxiSnzprppbYdTuU97Wruq6Tx+8WM1gSL1zIVvB+tCI2hB
         v7TIqcUD77ypPlZqlINRhyvQO1kojkLWVzB1Gc+ByKr3zjaqw7sT8OOqL9vDU9IVN9vG
         MBEg==
X-Forwarded-Encrypted: i=1; AL+hErG0kDtGTQVpNDteEbIS1wI/Lt5rG6kGg5KBkeYh4TpLUMSz14xgHARAMSupCTmR+nnJSq1q3AcwR4LOa/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwB+KP7att5kMe7MtdK1JtaLKNe+GWOAVYZerQt2qykUeX7veW
	Vyy3SZVlvopvA3koC2bGLE4H5YOHkryk+SE2Wf4FLR1qmWFjyQWU/D6jth+KtklA/qQKwXywqop
	ekZyJkPZySziJVg==
X-Received: from edl9-n2.prod.google.com ([2002:a05:6402:4249:20b0:6bc:5f82:9cf4])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:404f:20b0:6bb:1f5f:fe2b with SMTP id 4fb4d7f45d1cf-6bd699d92c6mr1988873a12.2.1796751172132;
 Tue, 08 Dec 2026 09:32:52 -0800 (PST)
Date: Tue,  8 Dec 2026 17:32:43 +0000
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
Message-ID: <20261208173247.2014377-1-smostafa@google.com>
Subject: [PATCH v3 0/3] iommu: debug-pagealloc: Small fixes for corner cases
From: Mostafa Saleh <smostafa@google.com>
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Small fixes for iommu-debug-pagealloc, for overflow checks and
a corner case with physical address of 0.

The first one flagged by Sashiko in
https://sashiko.dev/#/patchset/20261111185931.94882-1-griffoul%40gmail.com
The second one was found by AI while reviewing the first change.

The third one is suggested by J=C3=B6rg on v2.

v1: https://lore.kernel.org/all/20261130164628.3170884-1-smostafa@google.co=
m/
v2: https://lore.kernel.org/all/20261202112047.509228-1-smostafa@google.com=
/

Mostafa Saleh (3):
  iommu: debug-pagealloc: Fix overflow checks
  iommu: debug-pagealloc: Fix mappings starting at phys 0
  iommu: debug-pagealloc: Reject unaligned ranges

 drivers/iommu/iommu-debug-pagealloc.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

--=20
2.56.1.987.g2ec0ab4260-goog

