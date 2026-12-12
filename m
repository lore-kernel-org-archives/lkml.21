Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100281;
	b=dZ+6CIln69fVNRMX1QYYxDEeo+08igWW88mYYuD3PsRuIYysJFc/VsON0h2pvor+E1Op
	 TSYxvvDMVFTF0rtq0q7/TPSuTXdl+CHjnLrTgCrHlxovFefcPCS3h/SaFHXI6AyqEcT1A
	 Lj+CQKkZRACKkXnqJcEQ5Haqr5uqFvlB1QmZPPtAN+9SpFGHxw60YoWzNcIR2atMHk67N
	 +zKiffdfn7YnyvDnaOPVFTjfNoS5mgRmZrI7ZeWmtBrEE8ROW3pI32BuNAXXNqmcrrTKi
	 YWkWVePeqiH/8Q7JXKh4bSKLh7p3ZpWHuwvbVKM32dWUUBvxGHKBpUucvZVAXTBV8Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100281;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=4GxlBg1iDevyiW4w2uA4f9kLiLsjt7oTO55Z+XAqQ7I=;
	b=0vR3d/J0f2reVPVryddbh7Zr0WvAombLtt7XVu3qLdj/7M9jo0tLujc2JBQOKaRwcDAN
	 tE7W7MHKLItbdeMfE052fooI+mKP9lKrXad6+FO3XPFPkvOZkZa0JKUlEOgRKImvN07rk
	 Is+OnnWanG/lfRoagXp2oOQ4ezM6gfttviJMPQ5jP/EiYQBuPe3kRKO1PjAttwHoS6N7q
	 y3f+DC/8UtcHsOuV6Wre6bm8+2CDc5BL3J/pc1b3ejdW89Iq9APONuhzyWCtAor2fP5lp
	 6GZL9vV7Gjhl0yJoQDUkbq4IMgGHrx91QR7pcUOlzZByRX0irRVTOQ1TWP/vYXepXUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=MtKG2RBx;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E37606A31A;
	Sat, 12 Dec 2026 18:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=MtKG2RBx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797100281; x=1828636281;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=4GxlBg1iDevyiW4w2uA4f9kLiLsjt7oTO55Z+XAqQ7I=;
  b=MtKG2RBxu/CDvtcQwMwQ0vxOk83RWdr3V7IR3A/wO4MfVmeRGcik22Gu
   0+Deud61WvKFyyo6j/5ncQ5jgH/q4h9jSotNVjwm6lt7pB1AAkxNpn4GZ
   UhQ7MtNEeLlow99ALv5TYQojpF8XilVktc/Mu0UXYP9Q+9Fg3scaAltuX
   6pip1y/TBmLqzUNIg24U4PRaZlbLVaApfqFwJNV8AaQPem8PIYRxSVS5n
   pNpJLcTwS6/Kk574KQ3xyWmVp/X8GrmzvFdz6EHC8Sl3AJSR4+Tu4rZ04
   pBG9WICqp1b4FLCacwXRY3Ognwmb/pczAxBVCixLSbuMCxdc2WTHSCm0k
   Q==;
X-CSE-ConnectionGUID: sQhNjVWFQtCQ3wJm5mVtUw==
X-CSE-MsgGUID: /0XFyIJQSZqLp3dVuJIMog==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36699765"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 18:31:19 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:16826]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id 675d965e-b6de-4a08-8cc6-e20785e72bca; Sat, 12 Dec 2026 18:31:18 +0000 (UTC)
X-Farcaster-Flow-ID: 675d965e-b6de-4a08-8cc6-e20785e72bca
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 18:31:17 +0000
Received: from dev-dsk-farbere-1a-46ecabed.eu-west-1.amazon.com
 (172.19.116.181) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Sat, 12 Dec 2026
 18:31:17 +0000
From: Eliav Farber <farbere@amazon.com>
To: Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, "Talel
 Shenhar" <talel@amazon.com>
CC: <linux-edac@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Eliav Farber
	<farbere@amazon.com>
Subject: [PATCH 0/2] EDAC/mc: Add device-managed edac_mc_alloc() and edac_mc_add_mc()
Date: Sat, 12 Dec 2026 18:31:10 +0000
Message-ID: <20261212183112.11059-1-farbere@amazon.com>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

This series adds devm_edac_mc_alloc() and devm_edac_mc_add_mc(), the
device-managed versions of edac_mc_alloc() and edac_mc_add_mc(), and
uses them in al_mc_edac.

al_mc_edac registers two devres actions of its own for this, one to free
the mem_ctl_info and one to remove it from the EDAC core. It is the only
driver that does, so it is the only one converted here. The other
drivers still call edac_mc_del_mc() and edac_mc_free() from remove() and
from their error paths. I did not touch them.

Eliav Farber (2):
  EDAC/mc: Add device-managed edac_mc_alloc() and edac_mc_add_mc()
  EDAC/al_mc: Use devm_edac_mc_alloc() and devm_edac_mc_add_mc()

 drivers/edac/al_mc_edac.c | 24 ++-------------
 drivers/edac/edac_mc.c    | 63 +++++++++++++++++++++++++++++++++++++++
 drivers/edac/edac_mc.h    | 29 ++++++++++++++++++
 3 files changed, 95 insertions(+), 21 deletions(-)


base-commit: 03b7d7c0643bfc79f56f3b94ba170b808d483b79
-- 
2.47.3

