Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197451;
	b=ynk/zaso8I/C845+w1yUdytU2QjLHJV42GFzkYsb9otHkhMSDaR2S6d9i81YsoqncEsr
	 66YhAcT1SiBg4aaCLyJfk3kX/ZnGKsgVCld4dfXYtaAid1IEeAFw1ArROV0rQ5anqbvma
	 i4Z3cnpGjZpufs5EnF4eTKHvDpGsUxUbG2Ga+cOze6r5VJrOP7lLSbB42R047GbLOOnAe
	 Flayc0d9UxA17tWvHutKe7zA13nVUDtwf62640ledvr9VaUYmTAEXJEgwh0gt3wIE8nje
	 F7Qq0zhAFDqaBgj0DlIS0V/wbTwIqJUsf4peDgbXhlYu0YfYfMmQsAITvM5ha8vuYgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197451;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3kqw8VCZUhSxvCkDuKK85aoyKI4gMAONz4L+YTLhmVE=;
	b=i/1Z9h1OhHFhutrDs5phNVc76kqHywVfHolpKnKtDF1Ax9MGHadBs4P3LW9d5Qv84X15
	 tM5pfbCaWQbIP+/TdjAoNRvdAvQ1l9VZgpSPr/9/SV6iBUIGNY4cNH9kgr0rSsz06gDew
	 KQJHGGnoVYOYVMVrYZF6L94lfWwQsu/CmFNQBc1LXFSN+gu4YHVivy3pQGWRacoB1K9Sv
	 pfiKtsgGTXQM/UjKIoMJDjc1/zucP+tdNif6ueLV/zawYmwB0r01ctsHrRWKbWJgQKftO
	 aQieP5MZ21wvktvSwn+aKQtxqlOX//TFuKAPAcXOHFH4bYXCLZsznJAHRcemlN+ZcXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g7sKs87p;
	arc=none smtp.remote-ip=95.215.58.114
Received: from mta1.migadu.com (out-114.mta1.migadu.com [95.215.58.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70E4606A334
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E70E4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g7sKs87p
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Yk6Rlf6dKkXDOlQrGamaNQHiLjRIBOjRwSUemPq/mj8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797197448; v=1; x=1797802248;
 b=g7sKs87pGHFp4xFkwiel5INK1P5/5jIb/SklUpI1+CasM21VTdvomJj1U24SmLRW/gd5x1s9
 b16UqRQKUc2Eay2OuHykQh5SFyPbjLHEmIt3yolDoxXX1Pslj8bz3bLZ+ZGAykufRPw/dK6dXiZ
 cYGad0JYD4NpTGqcfILaGbGw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 482be601adf537ca;
	Sun, 13 Dec 2026 21:30:48 +0000
X-Mizu-Trace-ID: 482be601adf537ca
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
Subject: [PATCH v18 20/20] MAINTAINERS: add maintainer for the ASUS HID driver
Date: Sun, 13 Dec 2026 21:29:22 +0000
Message-ID: <20261213212922.68817-21-denis.benato@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213212922.68817-1-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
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
index a6474e59d1e5..6b42d7738684 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4311,6 +4311,13 @@ L:	linux-hwmon@vger.kernel.org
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

