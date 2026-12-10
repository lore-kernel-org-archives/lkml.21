Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925585;
	b=zrtuD+xxPHSuaCKJX0Rj32bcEjDy9SVi382DPgTiiSCYi2qWG3iUliAFSbrQQsUzzoBa
	 drAy1JQEZ8OkJwGm9KB5b2DBFN6YINHZynlQoBSYzAX2R3X4Cs/Gnl+TfCqrLKZIAnI7k
	 QuFSDcqv1FQVLyAA/xgG4llLdOVlZbqUuTaSIbSvna91NvToIEUhK7RT++z5IHpE2XKNW
	 kw4FGwWClEQRm7FcC9IxqiXYaR9sU/GusiAU/Er7bF4eLJo6GiZefpAs/mpO3GfQFFZww
	 dj+fzAOp1mSQQb1KoFXNtRVC1v/VSJgi5ShkndBAnGzdInwngoK0EdB2dt58mskNxww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925585;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R7RDLxT8grDsM5TubaD9FWHaZ3Pb3P72lTBLaa/jDgg=;
	b=A9PhlpduZQ8wN2Uh3R9YpI6Be+KbCMhsWO7bZclH3XM5XOO2LCcBDEmXx9ieK8yLgQqV
	 4mYBQIR7Q3Vf2ZgINZyB4OmGYzBy5PPNsEvNMitLnRe4PNOjqnwU3bUq3HzWktTwojRVU
	 2Z8LO0w/hDrNp1BvXcfC68hPOaT+O4crEicOF/vSM7CTgV7UE6Or/us+Bvf5Cj7mRjqJX
	 5zYn179Q8Nep+ver1ZryvAspt8YrGoY6WgPArHzNyX3gfO84aqR5CxSKIMXLxUPFlhAV9
	 5ja/G79E0SI9X9eE4A/i4dgguie016sGT1Q6RVxbVgkKMBVf7LL/v9zhufOqUwMT6Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="bHQ+60/3";
	arc=none smtp.remote-ip=95.215.58.6
Received: from mta1.migadu.com (out-6.mta1.migadu.com [95.215.58.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4029606A6B7
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4029606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bHQ+60/3
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=20mhnqFcjxuK3aQvbRhaf1lAftJirzg2YJQ2zCAKp9Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796925582; v=1; x=1797530382;
 b=bHQ+60/3/VJsXacC9wQ2bx0Wf+t7P7PHj1EDkRMkhKc/ZMxuQlVeo1CjO+FIJiDYLJClZlmr
 xJyk/ctntELm6cEGV2gTlcJjC2PgwtMHtRKdNdJfpBCh7coJiOXGCRpJQQsWfAQVWsBaL+FHO8L
 MJjc/lxx5bns6tUlkbrD4EJY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f43996277c309e9f;
	Thu, 10 Dec 2026 17:59:25 +0000
X-Mizu-Trace-ID: f43996277c309e9f
X-Migadu-Flow: FLOW_OUT
From: Denis Benato <denis.benato@linux.dev>
To: linux-kernel@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org,
	linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	"Benjamin Tissoires" <bentiss@kernel.org>,
	"Jiri Kosina" <jikos@kernel.org>,
	"Luke D . Jones" <luke@ljones.dev>,
	"Mateusz Schwartz" <matthew.schwartz@linux.dev>,
	"Denis Benato" <benato.denis96@gmail.com>,
	"Jonathan LoBue" <jlobue10@gmail.com>,
	"Khamunetri Clark" <khamunetriclark@gmail.com>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	"Joshua Leivenzon" <hacker1024@users.sourceforge.net>,
	"Nathan Chancellor" <nathan@kernel.org>,
	=?UTF-8?q?Rebecca=20Mara=20M=C3=BCller?= <rebecca.mara@posteo.de>,
	"Ivan Levchenko" <me@livan.pro>,
	"Corentin Chary" <corentin.chary@gmail.com>,
	"Hans de Goede" <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Denis Benato <denis.benato@linux.dev>
Subject: [PATCH v17 19/19] MAINTAINERS: add maintainer for the ASUS HID driver
Date: Thu, 10 Dec 2026 17:58:58 +0000
Message-ID: <20261210175858.68422-20-denis.benato@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210175858.68422-1-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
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

I already maintain the ASUS drivers in platform/x86, know these
devices well, have contributed in reviewing and bugfixing and have a
lot more work pending so I volunteer on helping making this driver
better: give hid-asus.c and its sysfs ABI file a dedicated entry
and list me as its maintainer.

Signed-off-by: Denis Benato <denis.benato@linux.dev>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 8eaabe2747c5..3db68f13f347 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4316,6 +4316,13 @@ L:	linux-hwmon@vger.kernel.org
 S:	Maintained
 F:	drivers/hwmon/asus-ec-sensors.c
 
+ASUS HID DRIVER
+M:	Denis Benato <denis.benato@linux.dev>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/ABI/testing/sysfs-driver-hid-asus
+F:	drivers/hid/hid-asus.c
+
 ASUS NOTEBOOKS AND EEEPC ACPI/WMI EXTRAS DRIVERS
 M:	Corentin Chary <corentin.chary@gmail.com>
 M:	Luke D. Jones <luke@ljones.dev>
-- 
2.47.3

