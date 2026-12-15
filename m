Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363366;
	b=dXDfLjp4Pl+2GVpRAKGBDmhkC0m+EVQchjcRNVo4xUV6BYFOQ6dvqj/EXLzyYlo6ljN4
	 oMV6TjOZDQR9xHsWDUOL6UlRfRkppXRQb8WSoHq7GuGUkBS7X99NzkTwcoo8a1NUJumxe
	 SRclyVLs0/5FoAtUfTQi5Wf9pWcJMvoy5n0Dq+KJNszrI5w4SADO88L76h96beHh2SsN4
	 IXsNjhNAFK3IcL6LUfaoO1pU/vzcAmsiLnfrTZ+tGYR5uWEQScgDWNOzNWoZu5zgjk4gm
	 HiBLRDpc5ZOzPgS49QtQWMXNCO07iXDk9UqTiZdliURaWVAVFO7DIYsMGjaa6XcZw/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363366;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=6cUVwMxfMiTk+Z0H61uspgvDIAGv8k+LBWesoGmKlTg=;
	b=vseTpQUq+/gg4munFAc9Klp8NksjV9mfJZ3TvZXlBas72sIK1B8Y4OdJygbommOoc4iJ
	 UV1GXyrSaRrTcSUD3yIXFfdGmIXRbEhZMrUt6Se4Ka5sJIY/w/G2nSIsAdIZ6PhMQLOoa
	 Yu1ZsF7XbqHjlJUU54L1rMfbKWXWXHjP3O0qWBH6fBtr6J5wrlZw4/TPr7bqmiOG43+vC
	 C/jEuCTzeKs3RCZNmdQ3RUAUM8/+NRCGNuVgeRoBdIT4JIu6QUhYoybHsMfEH5YJP57CQ
	 XjZA170ROMjbk9RYjLHbGBq1ARSOy540hJ4L3cp9E/xVoZ6vrSb8PdUt2dgDq4D/Q2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=S+bmUAAp;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E316606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E316606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=S+bmUAAp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797363363; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=6cUVwMxfMiTk+Z0H61uspgvDIAGv8k+LBWesoGmKlTg=;
 b=S+bmUAApvX1Yyty7+PIf+yBMcxVVnxjmfDX7e3p/+5aHn96e0y+a9Z6NhhUtCHOzs92vP
 cwgO45RA6P3IA0HVTJKvtbnrV0PHDOnzJZn80vNLBnBIEHxtX6g2Ye7dgplloESFtMLPIYt
 Rq4IzUoWsbze3ZtLEbsXWneoAtKphDcBWDLI1pYVbomw9CMCjaN6K12RrmVBm1zZGlAFfDJ
 OZOKNWT8YQ+VIs26hq9lHakM82GCoz1UpHQG/x0vvHK3+DJLODeA9ZiodrQ8E4v9MHHUVho
 J5ukTyTnnZJMBO2yHG9O2QJgvd7vmCabZCU0KtipcZDQAikNSKL/HLN/lmDA==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xdYJT-4o5NDgrvgcK-fPOb;
	Tue, 15 Dec 2026 19:35:52 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH v2 0/3] HID: hp: Battery naming, validation, and suspend/resume fixes
Date: Tue, 15 Dec 2026 16:35:43 -0300
Message-ID: <20261215193546.134076-1-sofia@schn.dev>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sq4AwncGwO
X-smtpcorp-track: J3Z6qVT2HucH.o0Y0T9ZX1PPG.YTyCvwQWOel

This series addresses three issues in the hid-hp driver on top of
hid/for-7.5/hp:

1. Use hdev->id instead of hdev->uniq for the battery power_supply name,
   since the HyperX Cloud III Wireless dongle reports a hardcoded
   all-zero serial number ("0000000000000000").
2. Ignore out-of-range (> 100) battery level reports.
3. Pause periodic polling across suspend/resume and disable work items
   on removal to avoid failed raw requests during suspend and races
   with concurrent resume/reset_resume during unbind.

Tested on a HyperX Cloud III Wireless headset across system
suspend/resume cycles.

v1 -> v2:
- Patches 1 and 2 are unchanged.
- Patch 3: Address Sashiko AI review feedback on probe/PM races by
  calling hid_set_drvdata() after hid_hw_open() succeeds and checking
  for NULL drvdata in hp_suspend() and hp_resume().
- Patch 3: Regarding Sashiko's remaining report about hp_suspend() /
  hp_resume() racing with devres_release_group() in hid_device_remove(),
  I am still fairly new to kernel development so I may be mistaken, but
  from looking at hid-core.c and other devm-based HID drivers it seems
  like serializing HID PM callbacks against driver removal would be
  better addressed in hid-core rather than in individual drivers. Please
  let me know if I misunderstood and this should be handled differently
  in hid-hp.

v1: https://lore.kernel.org/linux-input/20261213075115.553207-1-sofia@schn.dev/

Sofia Schneider (3):
  HID: hp: Use hdev->id for battery power supply name
  HID: hp: Ignore out-of-range battery level reports
  HID: hp: Pause polling across suspend and resume

 drivers/hid/hid-hp.c | 43 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 37 insertions(+), 6 deletions(-)

-- 
2.56.1

