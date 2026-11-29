Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916479;
	b=xLlepKIsn4Q7pGVqGWl+KnYtSlnxN7Kq6KT07jc/FGHSLXmvbTDVEvnS4GTJEJdDt2x8
	 XQWih8XufR37NQBkKr6PPzbJ400eUf70bznm08k1pCUVdqVV3Inwshs0kVJWT0AplZVEA
	 Lj58cxJpzd8uXcQRHvvkqpfvY3cAh4SulXS+3xi+If3CYm/FV8bVYlwM/nhH4kXV5LXsU
	 5g9pmQRZRRX4DsPDCOkc5cdoxCphdTQMvkL2xRankoCqlRPr1zq3mYNRkKHjPmHZYiUTh
	 ohFTotU/nokNjagAFNzlj8jNw6q/1W5ECtKEqFcpElnE1K8M/iQC9IZXKtgCnvkyrJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zgyrwz1jkWbJNsuJb4NakQ3StXZTSdzB8kd97Mi3zUQ=;
	b=L//jacZUBiGNl7gHDQMtx4U7xYuSOCn13IUh1R+hB+at/wv+ZmvE3byB0eXL0QXHXJEN
	 +txJP8gHa7sIq53nHVxBNq2WQCIjoEU8ll/38u/my1NiSxalMJX5BDsgY+fQ16c0NfkEO
	 c6059l71RsbSiOI/dxy2IqxYmKXSCqzqdWMFQTJr6JfdZ8GiCjBoEmrLVv0DQt9uNnQ1I
	 rMCJuMlSEiksy8vuhPT0y5X7+8Z+rfGk/rZLGDiRNGhDmBawiOWNXDvn/2pH45SkDN4le
	 f92pHrQHEsm+RkHxLFjnBomMObhzT6RJ3pz2W0NyGs68lxR634XUBDIbRWpkHkPMfGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1r+8gIF;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F0D606A6A2
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24F0D606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1r+8gIF
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949680e6d83so853057285a.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916478; x=1796521278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zgyrwz1jkWbJNsuJb4NakQ3StXZTSdzB8kd97Mi3zUQ=;
        b=L1r+8gIFcTncY/TB0Le7eIEuq5/wbQCnK2pD4zWQWTw6Jrnq1klZuXCB2d4XhhPsil
         wiBgjR7yaluF69fg4i/bS23GpMT7P95K6axqOBkQf9hNDK7C2E3+/UC1nkDaI8A3kE0L
         sJBhr8n5F0LfqYNb/pLCS2Asb8akuC/aSL6eM5CfKQKlgp7gGpQJNXToKDOi6MOundyt
         994rs+q1mO3PIDp/sGPpHwrxhJp0vgywnDilJMhXdeHX53GVIsb5E9ee6KPTAfsxE/ww
         lIGgyeldxE4YLTyZyIKnlNlPeBEcXmAQaWSQ0lcQyapZTndcdjh1TfxF/MzjxShdJLyb
         +cQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916478; x=1796521278;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zgyrwz1jkWbJNsuJb4NakQ3StXZTSdzB8kd97Mi3zUQ=;
        b=HsE+Qw7PBU6+i6rfsxt1hDTHm0o/iOdtWD6nAjj3Y6vtGfSSSE8xvKBfxaCCpXb+sB
         2i9oRJ1TzkJPlVq4j+V0MkvgEwVAP1bjRlwpgDB4yki4i7sMdBE0bWmkjSP0p6YzjBRB
         DKZWTbl++TlSU7jmRiqwUKd3EMCbstblQvsU6oSQ8jPFGSBbZikXH7V1XxDUXvQtLr2b
         VCrMGfI2d2h1d4AffrUvC3faDhvYbW73qBh3QPoirBExuHaoepBCIJpPs3FW9xyy1YkO
         8wJM6AroTTVQpuIJsY7tmDJRlO2Gd8tvMK82lsROe6mKv5Y+X52RCyXVRydoo1a7ikG2
         cbVQ==
X-Forwarded-Encrypted: i=1; AL+hErHAdMfvzl8E19TMrsl/D5UU/etOdW/NfWh+WNx8chQxMosNuUGv7xtRuhspX4rnvKGZAXg+onS2XXafOpc=@vger.kernel.org
X-Gm-Message-State: APuU4Z88ZYqqW180Kos0XsdMtnc/C3n1Ai4gcBZdRFncvYRp5HPhkDY9
	pG0prli73lDmXdCcSMHEWXO8jLWYPOTzKN2W1vzkuLQCGdSq+cjh2E2G
X-Gm-Gg: AZFdTZfM3UL9JwVD+3KysxxwinS+RGwzAMBvgIeJw6Uf8UjGzpjJS4GgGM9u+mZ7d6t
	ZJSQp5LaP0lt2/kUWND5MJUF5OGuJNIRts8Uz0PQrYLMCF0aYdmAgYrip1XklJr0ywsTGs+RU0E
	oWtlx16I0Gmbag7Bft4Iv5iGKeXMJr3B/R5jb55w/0ams7vitNgSE1M+BgHoVzt3VVF9D7PQVqO
	eOX/54nhuTUHa46ZMNwFjt2y5Qa2SIQJ7C4a1N3FZoShe0wRNP08VcQ+42JSDfUnV966ky0Werl
	qC9sh2meXEg3N7SHFlUjmtubvstcs4X/XHwG3ONo5j6dm37ji2C/TV94gzWsRnpIqQPMq9O3HyL
	mhSBXEh8WO01X8TMCAde3jHce2bSL+Oj7AaYzbkEOsh/iXfM7mMVFAf0B39xtVi7jMTKdMrYlxY
	2xPnbLuxatKi1xT33NWWV6iyDovo2782dzp476SfwYtJTvvkdYxV6VcSIf9h9uG78ZVlN7+xnmo
	zYX3dqabgLvIHNJ/jV7OsVd3GlqWqFQG2IGLYGnN+LqsbZDhjxxxfpNOmcltxc2qh9qf1akHbuL
	dw/oGuNfmJb8t5XVbg1nbpz/sbHjirAXPZ27FCxue+35cIE6F7m7+89+JmLG7kqxVHnA8aX6JHb
	VDxft
X-Received: by 2002:a05:620a:6c18:b0:949:6841:2ba2 with SMTP id af79cd13be357-949ba96e544mr5360269185a.22.1795916478081;
        Sat, 28 Nov 2026 17:41:18 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb4481c2sm2166721185a.43.2026.11.28.17.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:17 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] uapi/pidfd: correct the coredump signal and code comments
Date: Sun, 29 Nov 2026 04:41:15 +0300
Message-ID: <20261129014115.57332-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

PIDFD_INFO_COREDUMP_SIGNAL and PIDFD_INFO_COREDUMP_CODE are documented
as "always returned if PIDFD_INFO_COREDUMP is requested", but pidfs
only raises them when a coredump has actually been recorded for the
task.  Requesting PIDFD_INFO_COREDUMP for a live task returns
PIDFD_INFO_COREDUMP and coredump_mask without the signal and code bits,
because nothing was dumped:

    mask=0x17 COREDUMP=1 SIGNAL=0 CODE=0 coredump_mask=0x4

Describe what the kernel does.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/pidfd.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/pidfd.h b/include/uapi/linux/pidfd.h
index 0919246a1611..17df4711656e 100644
--- a/include/uapi/linux/pidfd.h
+++ b/include/uapi/linux/pidfd.h
@@ -28,8 +28,8 @@
 #define PIDFD_INFO_EXIT			(1UL << 3) /* Only returned if requested. */
 #define PIDFD_INFO_COREDUMP		(1UL << 4) /* Only returned if requested. */
 #define PIDFD_INFO_SUPPORTED_MASK	(1UL << 5) /* Want/got supported mask flags */
-#define PIDFD_INFO_COREDUMP_SIGNAL	(1UL << 6) /* Always returned if PIDFD_INFO_COREDUMP is requested. */
-#define PIDFD_INFO_COREDUMP_CODE	(1UL << 7) /* Always returned if PIDFD_INFO_COREDUMP is requested. */
+#define PIDFD_INFO_COREDUMP_SIGNAL	(1UL << 6) /* If requested and a coredump was recorded. */
+#define PIDFD_INFO_COREDUMP_CODE	(1UL << 7) /* If requested and a coredump was recorded. */
 
 #define PIDFD_INFO_SIZE_VER0		64 /* sizeof first published struct */
 #define PIDFD_INFO_SIZE_VER1		72 /* sizeof second published struct */
-- 
2.43.0

