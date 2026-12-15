Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303088;
	b=q8OLu39UUc/OFlwWfC/qC8ZM6M4q0ibgard87Qpl+T4fT0//ipgTysFwetCNdBHjnVIg
	 CjxEEq8qFezqAEYIRgvkadZLARh7yqk+caBPyOtVzYHdTkaKbcwQesPJPC3GyqsOVQBcO
	 TzFcbEKoJj0qU550w/4U6qFIP0+iQQT6jhwmANJ6eY5eG9T+pOh0icbnKnKLJ74uI4sCN
	 VnpEWa1V6ksUo4vV55MH++yTWCSEJsFBtN//pOSEc+RNuNgmPz3K0zDyTHWYqfauRiTaf
	 z20oEriCvIhIR97c0Xs8nzgCm+MVh9wV4Sk3qApnoQtqWbgDmmukUKJpvq1xbCj3miA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303088;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/X+Sf7sRcDUMbgyTFAKTr7r3Nj2n5++gegzShY4H4UM=;
	b=q6pJjNkHVivI4Wf7vgUqA7FG8MwHN00z3Q947n3/6YWleqpdZ+CB5wLJhm721hN8oDZR
	 Sl6I6fRCJnwf9SvjxBGjMVR6WrUU6OAv1MARHCsiKlQmyyP7mV3MpwaQgrR04OL+Lnptu
	 OIyLlQ1L9pMXuPo3ov1KcwNdFG8djSEJLUGISNH3fUiUBkIge9w2LTv0Seuw3ZDBx00Vb
	 8IcdkfYC9fl7r3WMpruHHwuKwLUI5wpogTuYWsIB2YCwSGZH7jJziQrrKOOjjH4AMi2O2
	 Ox7YrsqSYey/Jmg3/h9l6D8ss50F3jmamOmiXhq6ck8mmml+3hMvnE83mbq3GD73Jdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iwchgU6+;
	arc=none smtp.remote-ip=91.218.175.151
Received: from mta0.migadu.com (out-151.mta0.migadu.com [91.218.175.151])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD05606A69C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD05606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iwchgU6+
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qi12q9E/gSscmKh+jRIYEu2vr5INqzZssRSGVbsGgs0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797303086; v=1; x=1797907886;
 b=iwchgU6+4wGcWLeCL31GKOfW2qY9W78YirAzDkV3HnUL1SHhrwVDQXsT4nv+4XwXkLUML799
 g0dwimVbUz8ezG354JxefjP+IGRR06FhZaa5sMAMr3XWIU9SYWXOPEwV8AtOnBexahrXheEv+b+
 TfXeJmPFZni/FOd4Sc5kQU7A=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 03601271bae47ff9;
	Tue, 15 Dec 2026 02:51:18 +0000
X-Mizu-Trace-ID: 03601271bae47ff9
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
Subject: [PATCH v19 20/20] MAINTAINERS: add maintainer for the ASUS HID driver
Date: Tue, 15 Dec 2026 02:50:46 +0000
Message-ID: <20261215025046.275202-21-denis.benato@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215025046.275202-1-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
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
index 20f89db25d5d..00b8913a79d6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4318,6 +4318,13 @@ L:	linux-hwmon@vger.kernel.org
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

