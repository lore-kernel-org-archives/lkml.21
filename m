Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619600;
	b=MIj/cuNjXi1B/DzOx1yUBOKtMZY2mKHtYlVYJRORCclaXtFcM2IirSuzmHmWYhLs+oeJ
	 8NTOR6JHW7IMN2tzj8zH1OSgxSjFIgpYWmo/cpQlEXHzxDQet7c8ECKwT3iklvov2oBnx
	 MCF7LAIfFACU2z41BOhf/MWNVBN53sartPVSutbPv/LPQMnFDz4xQPYijwYzK4WUq+np0
	 5ys8w1cg2H11dOyvj/cQ8aZwu7yuFatC4aHUy8y0g6cuIsBug5bJi74ZIFUmSVUN4prsv
	 8+w7zLjLyxSHolwUWn6qaOhB/fng1897EO/rgXYJjLFdFtY/fsCglhWsiCGOStiJF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619600;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=QRjqH5xSR+IyFVGF5MG+xQxfy4Me79B4aKaD6IFlr2g=;
	b=5tQytz6b87G+3FMtOLdXf/H3tF129c2XF7WWQ/myv/5kffLrWL6RttVWdTwibVwV3SFN
	 R6DhoivLpbuIHWTJ337XaJt7N0Wcxi7OlbSY9CkXWhcZfbZBFeAb/XdWM1/XvoQGqF7ta
	 6vYh+phgRrnDl6xfElnP/DGUou03SwCkY0JNmYTPkoW145eMBHYp6ALWpfBcblzO5/OeF
	 7p4Hzoguzi1VYX/VRvlntdwk3baDKkpMObDPWe3LBsJiAgEMY//sUffvbDvcIisBQt3Ut
	 +iBu+pabArEoRgLkRaUy87mVygK+wRgMWMEDxWfW/8I3KNdJ059/ro9beKPd4Rp8Z1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=WjKNv52n;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22195606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22195606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=WjKNv52n
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id eRwixghQ3OOJnecyVxczum; Fri, 18 Dec 2026 18:46:39 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ecySx88VIPGlCecyTx0biV; Fri, 18 Dec 2026 18:46:37 +0000
X-Authority-Analysis: v=2.4 cv=Re2QC0tv c=1 sm=1 tr=0 ts=6b257f8e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8 a=XetowuiUrZ1UoAC2ahgA:9
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=QRjqH5xSR+IyFVGF5MG+xQxfy4Me79B4aKaD6IFlr2g=; b=WjKNv52nE3uV
	RF0IdWwt1Sh3zTLWazBDCBduvBEpcrYC4ohYkodVHIdyH9PK0NdQDH0iQSh4wRBYoUP5O2Yffddjs
	4fb1azkYoOCYKPPHqIYwRQ7KED+pWOO8vZo7B/gXMdlOPOA7qONBeNAcMiAEmcGdOQJoiLqIk4VVT
	QAtI9cX38Q7w1PWgiD0UeUQWdDSNbKO9lE0Qpj2HhP/GOHYVa0D1TDep9Quymkvvt2KrUYIdUsp6K
	5Su0yFUks5rIGhOtA10J7Iexi2AsRI8Izh6RHRlxaPziYP2yxR5mQWCSrc9WhQoXHKdkdwh3O/dXX
	naYeHmbmv03b5PxozyrXIw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56562 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xecyS-00000001aKN-1x8Q;
	Sat, 19 Dec 2026 00:16:36 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>
Subject: [RFC/RFT PATCH 2/3] hwmon: (core) Rename hwmon.c to hwmon_core.c
Date: Fri, 18 Dec 2026 10:46:29 -0800
Message-ID: <20261218184630.3957362-3-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261218184630.3957362-1-linux@roeck-us.net>
References: <20261218184630.3957362-1-linux@roeck-us.net>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xecyS-00000001aKN-1x8Q
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:56562
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 35
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfNUZ1MiDzbVOzKGBjN8aS/nUXFE+5z5518O0oipmkhtrR3H3QgTgMMzfYtALJEOIOZkmsh00phYHeyTNi0MaS3pmbovzBTpdb1HpyuIgQbbdvNZVIYd2
 vCLuunKG0PV/9hRKaolLJnG4ZjB5n1tH48pKBvZ0+oKMw8n3pKFP12adBWdmXyfaEwgjWbTVRM7jleHE46CHOlOjUIXah5U6MFJQ/zH0aLve6GTs6N1NI59t

Rename drivers/hwmon/hwmon.c to drivers/hwmon/hwmon_core.c and build
hwmon.o as a composite target so additional optional source files can be
linked into the hwmon module.

No functional change.

Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/Makefile                  | 1 +
 drivers/hwmon/{hwmon.c => hwmon_core.c} | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)
 rename drivers/hwmon/{hwmon.c => hwmon_core.c} (99%)

diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index eb63a0a3fe20..94ebd59a92fd 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -4,6 +4,7 @@
 #
 
 obj-$(CONFIG_HWMON)		+= hwmon.o
+hwmon-y				:= hwmon_core.o
 obj-$(CONFIG_HWMON_VID)		+= hwmon-vid.o
 
 # ACPI drivers
diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon_core.c
similarity index 99%
rename from drivers/hwmon/hwmon.c
rename to drivers/hwmon/hwmon_core.c
index 7131b96b4b7c..39b3f64f8dfc 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon_core.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * hwmon.c - part of lm_sensors, Linux kernel modules for hardware monitoring
+ * hwmon_core.c - part of lm_sensors, Linux kernel modules for hardware monitoring
  *
  * This file defines the sysfs class "hwmon", for use by sensors drivers.
  *
-- 
2.45.2

