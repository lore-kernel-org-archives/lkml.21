Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648535;
	b=3LTK/SkLc5zpCalLBFo+d9ISkWjPyaZ22yGGdobDsK9Zux3dlSqOf0R+91sLKOjVvN1Y
	 XjrCmwQl24vECceg9zSGglXy5mibmGDUoiXfGw00uanlrmbe7hW2VpRV/snkiD4v8v1z/
	 vYckytwXkx54tonnytega6e1qXb/z00qHIWNhoMcMHq7o3ln2WSO9BQL8PRS/MeL5MC+t
	 lrKPsxINs7XDLI+GbY3zXJGygwuPfaBltZNiQ2MOjjfJJXKd4oh9EDB7sBV+qhIH5pO5j
	 r2zHqp71bBDAwzlLzYe3bljq0EbVXbSBwfnznp2Os4HzY26mucjmzQhJuxZWp1p/aXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648535;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vOnTJKwwpfp1kj3gCWij/eAS29cfB4azV5mXjnWB1hM=;
	b=H0f4XXRyMrhETeexQ9l2kwBRbOdegnrf0OoaWwapRJM6w3PJmR+MKzkLJZqLAzvVGx2V
	 u0D1W+4+uqGhFomi6Bec4657pCR05UZD2pqgctytdJ/vCTjwh1YwWJvXG7Cz88xGwN1yy
	 NpOQW07AMILi21bS9jW0d4Fk5D+vQAq4WwDK4ukZgwwooQUYQi1VqCBkKfUA+cqzj8EqC
	 2Ld1x4n7L9r5KueOHwFsTX0dXV2TlJ5x1scKTGn/C2mt1JUrmeJsy7Amex32Gs6rv3m++
	 K+kbkMOb/ER56hweGAu9/cYFMclFYmaK+2Kyyp4f5LmwGAAMKrWZYS5wCeW9QYJ3DuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=FMZDHhgt;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F62A606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F62A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=FMZDHhgt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798648531;
	bh=eR2Mzvc4/u5MzzWTr36OtvcqQVdW7ZXn1ezs4m+Zmgw=;
	h=From:Subject:Date:To:Cc:From;
	b=FMZDHhgtMsBopfW8Ia5QRtGBSn/GvPfR1DlzvjoAZzbi0kdawlL5RCsZ+k/MjNxjY
	 18GySplnvAPA7L2H5bgN4GHUQdH5XcZl3+mldulsrh7g7qssVXW8VFXMYXkOgCB4pK
	 QbZGab9YqMCEJLRuATU38HaR2aTdY8MdpdCMyEOE=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Subject: [PATCH v2 0/5] tools/nolibc: fix the multiplication overflow check
 in strol()
Date: Wed, 30 Dec 2026 17:35:25 +0100
Message-Id: <20261230-nolibc-strtox-overflow-v2-0-5567bec69a72@weissschuh.net>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBREr0K6toZWBHHlPQwLaD/2G9KS/lIwh
 Ltb8ABmVi+ZmbcyAo9A7J6tzENEQmcTyFPGlGntCzjqxEzmshRS1Ny6ATvFKfjgFu4i+H5wM6/
 k5apuuipy3bI0Hj30uBzHz+bHNHVvUGF/2xsGKTj/OcxR7L2/kih4StGLosyruu70YwYkImUmc
 7YQWLNt2xdiB1NY0wAAAA==
X-Change-ID: 20261219-nolibc-strtox-overflow-7235c8d740da
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798648531; l=1173;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=eR2Mzvc4/u5MzzWTr36OtvcqQVdW7ZXn1ezs4m+Zmgw=;
 b=krjb848RxGhwMmFzWDVXJ6d25GkfL8cLm4+pBNtT7lAbZUWjpKQnHFreK9uiLvOE3Db8wClQs
 crgJzWqnd1ADZuZ/WPxMVBLnM2Hh4mTcjBR25T41Fub/v/S5iBDgQfz
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

The 'val < old_val' overflow check does not properly handle
multiplication overflows. Depending on the multiplied value, the
overflowed value can still be larger then the previous one.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
Changes in v2:
- Use the overflow logic from David.
- Add more tests.
- Link to v1: https://patch.msgid.link/20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net

---
Thomas Weißschuh (5):
      tools/nolibc/nolibc: detect multiplication overflows
      selftests/nolibc/strtox: print unsigned values correctly
      selftests/nolibc/strtox: add support for strtoll() and strtoull()
      selftests/nolibc/strtox: test around the overflow boundaries
      tools/nolibc/strtox: finish the loop faster after an overflow

 tools/include/nolibc/stdlib.h                | 18 +++++++++++++++++-
 tools/testing/selftests/nolibc/nolibc-test.c | 18 +++++++++++++++++-
 2 files changed, 34 insertions(+), 2 deletions(-)
---
base-commit: ff5c5313ffa294c21ca3a1ccdb00ee41baf9f68b
change-id: 20261219-nolibc-strtox-overflow-7235c8d740da

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

