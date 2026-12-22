Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906885;
	b=UIXv4AUwTkDv4vnjryq1kgk4n3gmOmvJv2ya10lDvD4zQ+4foFPHsSIYgMIFB5aSq9oE
	 p4q5Hn1alRBRLzJSbEwIq6pRVncuRRKmT4ldF+dpw12s9bfHhaRGyeitlZFi9hSpiafux
	 oFQFv2SJLn+QtRbrFa4jGcVPeg1yH86K7503GF5i4zvtopqjK1ZCMhjy8HKCRh2FUHZk5
	 ldsa+bfNrk9loBcK3Kn1XR1h8S0t2s7hXxv2u3CU8zbFprCJ2UMRF4mVX1YJbT2pox5P4
	 9hz1dmoT5KmEgivdcLGxDi03G6IUlfy5HJVPRsihuvqtKsv+DzmmV1NE+RmngUh0juA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0xdKBUJDeEUCvQxAk2VjdvRP0uQg6dC+PcjRC4wQWCU=;
	b=OTJKab8lQ+xzfZF8Pqfi8ikdlIlboHz4D91q9pdRKWUPfFC+O+9F9ym8kih/RO0CLMXb
	 GUQIwYjstXJLHDNUoG6jYFmJWQLHMwY/ZkbYt9JfAA6vIynj19JJNXdkrk+feI+5N2V1Q
	 zOzaJG0tS/Td634CrEjroCt737gkFPs9RTDijaWLNaO+WLqxS85ViVR5GHuq9IOx9M27p
	 ++NpYnY6qC3u5/RHJ+4/d78tzpV5UnsM3J3WjSisREX+vw3R+xx1K4gD6OR0MvRJU1Bsg
	 LzetqTO25WiVvNqLv1RmAvctguJSF8tmi8Ay7cV3joTygVmbniLFxxCnyYrPOBF1pUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBj6dZz0;
	arc=none smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D05A606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D05A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBj6dZz0
Received: by mail-oo2-f3.google.com with SMTP id 006d021491bc7-731620c118cso130331eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906884; x=1798511684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0xdKBUJDeEUCvQxAk2VjdvRP0uQg6dC+PcjRC4wQWCU=;
        b=oBj6dZz0MuZcMX6QLq1sQyHjmCyp2uryrjTsIRj10q364SiVlqTAtmQBefxUAVRl7S
         oTpl3CaoV0ZXEafbWoN4YzBArKccwcvbyubw8tBzWUmz75XwmcfQ2xlVcP9iGoU6anFZ
         ws//wLnUYP7+cI0z+zU/EN5U57v3aBCdZyWu6gZTLkP6Pv4ot4/6EwLk3zTvih4fdS8j
         5hbDn14iGafTvaPIrIPxjpsYqcayjDYOL7ua1KO2AHa8TNWJ8kkuqJ8cPaBRAXk/ZF4U
         EX527dpJx/iuvmgUiSLD7IVS8g7y8VQruzDwKR0CBAwQ3d28brm0VnMSXt6pWVRa00SC
         xh5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906884; x=1798511684;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0xdKBUJDeEUCvQxAk2VjdvRP0uQg6dC+PcjRC4wQWCU=;
        b=vg9QX/ghPgodfnIe3J+w1TsFYzp5Js3aqhXx1mKzEYqWemL+aaGz2Hiqs3CWABi8km
         hYz9H6MXKFC/EII8b6MeN+VUz0tInSVPmbMClFd8OGVzZv0F5DJ3uxMW8cjg9r86Sfd1
         7rOiO7W1HV2RVp3t0PtJfSTw//DWCNlfF4gWFn4c3S1j/3ghdIsfwsjgVREHgbQXSNWu
         BtlH/F0Mm5ZuTG8cc+TZbf2VS40bce+MmUN/RiTTnzWfD0mnGwfHPPS6qoxtTIjRMhv5
         Vn3rvTzmOmTf+puvCHMThuPQWCSPfxWgVb6lxt/NMgpISSczTKkInJbxkJYyDQZywBzz
         NSlA==
X-Forwarded-Encrypted: i=1; AL+hErG12v3WBFzdPOLzdc14PwOq+thBwLUgC13XK6yLSkqhB4J0nNbLAkGJ/IOPI2myCZwqXWK82X9ZiFtWBSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzZDqtF/BRoVsXUZ9xllw8gF3asTqC5UcXLu1QG9RnRBONKiiZ
	o2oSQSW4UpiAoLNRaNuzkMMAwvgOAVVeMP8428ZQUiU1Liv/hq89lokq
X-Gm-Gg: AZFdTZflyChlHrAGQnyfrZAI9G+fZr3AkdWF842IPhHpAHJTujqhQar+zgYxFJe2SKg
	XGS2F3yXBEuSjRUxKpkz1sXAAmfWk1Ac19Vzf1SGiE3DNsXfizOikk6mxluMhnY1zTeIxSwAVCB
	rQ3uuWH6Uq4CqdvKQ733nrbi+g5JGI2y3pH/NQLxcBDHTWhgK/0idfNmCbm+a8um5yZNnp4EJEL
	WgH0sAwvrdxLc0Cy0CAZ6V5TFtM2Gd6ak9BVutA5LQuJ9RzPVg0HGJQ4tq+t296KoQbnOu0kRQz
	or6Q9eh+bbAekYb4+2va0PrCnRGZlLcu2AvLM30EO+Sccc5O2sb98G2wrX8faQCtxTMa+k1lR2W
	DEYeARwk1m5ddDCrl3XjthHAm31tvk0fXTXbyzHnZMusI8v4u9RbvigwALO3mSFi7TwTUjkp5Ee
	Ep8/RzPw75o+NjoaJJckg3RdYnf6pWbyqOe2ATwCLfr8L0gMGyTpo716NBNhTck520rUuzGE2pK
	ryerxJ9AAaG35/m03fjN9h/Nufr8qREYtzkZ3xPjQdPSk/pai1ZFLRcQBeFLt32ha0bLh+ce4w1
	wT3lOMVv3IkttbYscmLRcs9RC+XasikSx+kCvIni1gMmVdpo+u+cKeKqmB2wrdCMIqUo1fPnCNZ
	qFLgm9zuvRim8PhDWBbDr8KnmJlTEk2hecRVM0EBbY/Y3ubF8s9jVmCiOwQ==
X-Received: by 2002:a05:6820:a65f:10b0:71a:e96b:d51a with SMTP id 006d021491bc7-73ac45c6239mr400676eaf.21.1797906884287;
        Mon, 21 Dec 2026 18:34:44 -0800 (PST)
Received: from seth-starch.home.local ([199.244.54.128])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6ba05220sm7288132eaf.14.2026.12.21.18.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:34:42 -0800 (PST)
From: Seth Langer <langerseth15@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: masahiroy@kernel.org,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Seth Langer <langerseth15@gmail.com>
Subject: [PATCH] kbuild: quote variable expansions in scripts/build-version
Date: Mon, 21 Dec 2026 20:34:07 -0600
Message-ID: <20261222023407.41401-1-langerseth15@gmail.com>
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

The script increments the build number stored in .version and
falls back to 1 when the existing value cannot be incremented.

If .version contains the literal string '40 + 1', the unquoted
expansion of prev_ver causes expr to interpret it as an arithmetic
expression, producing 42 instead of falling back to 1.

Quote the variable expansions to prevent unintended word splitting
and pathname expansion.

Testing confirmed that valid build numbers are incremented as
expected and malformed inputs trigger the existing fallback.

The script was identified using shellcheck-batch (scbatch).
ShellCheck reported the unquoted expansions (SC2086).
Codex assisted with automated regression testing, and ChatGPT
assisted with the commit message.

Signed-off-by: Seth Langer <langerseth15@gmail.com>
---
 scripts/build-version | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/scripts/build-version b/scripts/build-version
index 537d45815083..69bb7104fa80 100755
--- a/scripts/build-version
+++ b/scripts/build-version
@@ -2,9 +2,9 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
 prev_ver=$(cat .version 2>/dev/null) &&
-ver=$(expr ${prev_ver} + 1 2>/dev/null) ||
+ver=$(expr "${prev_ver}" + 1 2>/dev/null) ||
 ver=1
 
-echo ${ver} > .version
+echo "${ver}" > .version
 
-echo ${ver}
+echo "${ver}"
-- 
2.56.1

