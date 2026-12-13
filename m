Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148294;
	b=wVVwhOLjhDkUcPRqKyUMLuOeaOn3qEvM4prHiMX3QasAfnLHl9tyQ0Ou4aMNGtMC/XnJ
	 D6WFqi5jHXAMcepKIZeSfm6doO0ylndsMy2T3YMvvtBk/5P9LshsJLHsid9FH54dxnI8Y
	 skQF+vrWa/SvdpkZZY6IUXJjDajnN1PLLdofUWcTls+5sAFkXlAHF3XUVEWx0NK1wwugj
	 F5eKYU9wXuXHUb8MS20MZJ+2oVQJ98+3CnEv1rEVDzmpmEeZ5dxjrFdzTob8k07wnT/9R
	 CZVX6MqtJ21rm70xL4SsLlgE0XPopgQQMsAs2DzXqIts9paHqLkMUVft8PaHWNSNQwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148294;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=5RcN7cnh3tyM7fXWBRcDMoBCFtjGlKncdRfU2JnD140=;
	b=EdY9lSxjHjG9xsuDCPYh9DcBc15/uz5LvZQW2OrioUF6fKMQEe1KsV8wO128/iA8h0qz
	 4DgRUrDHkURinZdfRWLH+H+064JS/SNXDctFDucg8hPcgKMM4ALqjfYn1l9JNeOC+uE5y
	 JxfZ2mVW+ova1YoBRjWFck3iD7Z4nMGN8vxiD5r+HsYt9WrdT69M0zfGPk68Rf/88xFER
	 xsmmXP2J1b31DaborpXZqkeJ6cTCe8q6er8xS5ka+aJzXmdpu6sDX0laXrYwps3d6/wpu
	 DAgJVBwHYFq24vyonSq4gaAKmUXVWJTcUsMYwQ+VsEOblXN/47GBNZvGyEEuU0X3VvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=LD8Wikkp;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A70606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=LD8Wikkp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797148285; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=5RcN7cnh3tyM7fXWBRcDMoBCFtjGlKncdRfU2JnD140=;
 b=LD8WikkpAOJQKbPW7tIXuW9+NfePXZjRUGsjfja8UUM1A47vCIvqNXwTVcoTYZApo2EgW
 03Ktw8KrTFdJ5A8xxqyM+IxpicoRwQBXuS551SZz8IQcKUmalCi9x7YgJdKymbr10aeLuKN
 tWbU6Gi0p0j72dfsS/YJcLZGopMSIZNX28ESkz9va/IJilJ2qi48f139ATaUca5ySzik/wf
 dLWP4p/tNSY8igfsYJW77r415PN2Tc4xbJ1GJziBmhNR0j7kO9urc0JietLninbstdulGuA
 O8ir/Ek431v083jNpMg29mvbDujcBQBUTiQyZgHVRryfsvaYtoJwkesnUTPQ==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xceMb-4o5NDgrr47U-nGjj;
	Sun, 13 Dec 2026 07:51:22 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH 0/3] HID: hp: Battery naming, validation, and suspend/resume fixes
Date: Sun, 13 Dec 2026 04:51:12 -0300
Message-ID: <20261213075115.553207-1-sofia@schn.dev>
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
Feedback-ID: 1293540m:1293540aeMqBQq:1293540s1iCsoGowL
X-smtpcorp-track: 9uanTgGxQ-Vn.XK-krxleHMJg.zHd4_Qmy1O3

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

Sofia Schneider (3):
  HID: hp: Use hdev->id for battery power supply name
  HID: hp: Ignore out-of-range battery level reports
  HID: hp: Pause polling across suspend and resume

 drivers/hid/hid-hp.c | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

-- 
2.56.1

