Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.35.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842594;
	b=C1oXrT9Pj3YVK8uHIBDvbCeypso1yow0z9CNMPEt2sa2726pzx85aJ1kTmQpHPkH2RGC
	 WyiUe+8JBzxpIyB9AB5waZAAUPtczXXJvS9R+qIkpQJu/M1ThRomSr/YES0DmEwNMJ3Fq
	 /pFzwkUHXSX4uwsUP8IWNvCUOZel5F+DVLZqf2Bk3I1QCXNfbV4pVyM8VvN9OmcLkPuAS
	 xbeVxnd3QPno/7AREtOo+eIs/235sQpVXcF/vFweQAFTirwD4HaIpx7/vie0UINW++dN2
	 AW40uYJz2FXn5R+CI7VtTBeP7fFC89onppzfN+pGXzmiS3PjOgnOp4ULd/hQ//efapg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842594;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=WZXTNJ/6xJFWK2WHbrhEIGjKjCnINUuZudunvMCvJ2w=;
	b=imoiV1fe7pB6b8FtycmFDscYTgqZi2wJxHl6QgxpsU0ct3tetQQk+aGuoP/jyVV7DYXJ
	 Z4HarkxNkgO6mqA3xwvQzxAEa1dSIwcuVv/F86UlAQw+T4pLH5Ok2quCvC9oU5hJmDqx0
	 ZXuq8ddnS8H3/tJ7gSAWCThijyQnp/gjAplzLHdhx4bp/AI8USzOZZ+3rA8KFfUT4nUiQ
	 MMJMAZ55BPTou9kCA059GUanGXGR9ei85Td9/1Wbbsdnd4NOILDiyzgBE+4spdbr/Kd5R
	 DHFXgwr17ZsZup0dtAcAO2K6ZU1QvbRPj1LoguaHj8k21NjXvSzmye8lHNNhhiQ4hoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.35.78
Received: from 19.mo583.mail-out.ovh.net (19.mo583.mail-out.ovh.net [46.105.35.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9312A606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9312A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director1.ghost.mail-out.ovh.net (unknown [10.110.0.231])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4jl4n61xsgz5xfm
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:56:26 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-gnqgp (unknown [10.109.231.55])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 94DD0C0F66;
	Wed,  9 Dec 2026 18:56:25 +0000 (UTC)
Received: from axos-project.com ([37.59.142.114])
	by ghost-submission-7ccd8bbbb6-gnqgp with ESMTPSA
	id S6ofG1mkGWurRi0A/cY0UA
	(envelope-from <ardox@axos-project.com>); Wed, 09 Dec 2026 18:56:25 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S00858a2b16f-6bfb-46ee-aed4-ad519b67c3de,
                    6BD4AAD100884CACF8FCF518D06D915DCB440ED9) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
From: LeVraiArdox <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	LeVraiArdox <ardox@axos-project.com>
Subject: [PATCH 0/5] HID/IIO: Support Shinetech ASUS HPD sensor and harden hid-sensor-prox
Date: Wed,  9 Dec 2026 19:56:29 +0100
Message-ID: <20261209185634.144123-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 11842778172773559018
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGaXpdwXk7peA8U9d4fdwJria3fj57JaVUdnh4mu+OfHGzs0TByTxKfulfNPp0txosyqX/JajvfUF/1binnYhp3TfyjyFP3ThtAYDNIO66bT8gnlNWkyMwnGGb8lNj0T4+BORBw8SM05fTV9/U0xYuzPilIyd4Z/FZ1kipPPGtigtOeLdJLufnIPE/brtmFtw/CDUXEc2K+U+Ewzamsr3IVwEVqOikDvah184J8YPEncI4YEPM2ORNqSKzo60A0rD8qO/PrKE3eklP36XN8l2QhmeLuD0ozIHGz1mSKHXH48/DWeDNHOcNCTkjoymNOabbNi7TlbaCOqAWfsnkFHV4nZqk6PwR0Nhl4OUZzFIK1hen1GkqxMzmTD6xFaZiLPHrMvLNtVubKeYwDtSFcB0qnl5NYZtOc6cdOaTrVqn2FzFfxrXGa8weCgpeOtSYT9Ox6sJhOzkB05drIvDYmU/GvNnQ1TrGVT49tilwPo+OwmBbIodNCHOolzKWNdSqic2mdRyA53mFboxAa7yQRnBq4Z6FGuKX6aliIemY1opTx/FAYOi17ENvN61TR8eaXavXzdPUziBKhp9B7Xg9FFTgQKs6UV7SyAi/68TLTdWls+fHJp95vUJNDURFk5BXLXw05g1p//Ni5ppk7OKWZe9/XOR4Rd4o0RCo+rkEQfpRzFg
DKIM-Signature: a=rsa-sha256; bh=WZXTNJ/6xJFWK2WHbrhEIGjKjCnINUuZudunvMCvJ2w=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796842586; v=1;
 b=PL/0fkdxuc7Z7tAuAYl4rHY/1MIcmmzuBgNk55RlwOq5IgzzZf+p7XNFBgxe7ZtBCuFteYYB
 H6j290swAnRewwk9y8hrKTVMZCHVNdZ8HjCLLO6P+AXsr0csDJJgZzDV17mHTHMZftQc5eeq2rH
 95lZM0TZn3BPIwZO0ODU7f7qoP9t7tNkSwH4OVOj6AToDOu03kC936i40qq2tfj50DLjZzKmNwj
 ZOsbpWbkm/3PmBo73ES1kqkNAmdgz9pVw13E8lLUoglUAZGUSA0MS710wBOtrNhivnZLdHd/Raz
 QVkylTZL9ltUUwrIOb4pTUTSJ3nIoUuMOmqXo42w9n3kg==

This series enables out-of-the-box Human Presence Detection (HPD) on
laptops equipped with the Shinetech ASUS FHD webcam sensor hub
(3277:0059), such as the ASUS Zenbook S 16 (UM5606GA), and fixes several
general issues in hid-sensor-hub and hid-sensor-prox uncovered during
bring-up:

1. Fix a race condition and unaligned memory accesses when reading raw
   synchronous attributes in hid-sensor-hub.
2. Filter HID NullState out-of-range sentinels and fall back to Ordinal 1
   fields when top-level fields report zero/invalid values.
3. Patch the 0-based enum logical bounds in the Shinetech 3277:0059 report
   descriptor to match its 1-based firmware values.
4. Validate logical bounds, signedness, and alignment in hid-sensor-prox.
5. Initialize a default low presence threshold (1200 mm) on probe and
   system resume when firmware leaves it at 0.

Tested on an ASUS Zenbook S 16 (UM5606GA) by verifying presence state and
distance readings via /sys/bus/iio/devices/iio:device* across cold boots
and s2idle suspend/resume cycles.

LeVraiArdox (5):
  HID: hid-sensor-hub: Fix pending buffer race and unaligned access
  HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState
    values
  HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD
    sensor
  iio: light: hid-sensor-prox: Validate logical bounds and handle
    signedness
  iio: light: hid-sensor-prox: Initialize default low presence threshold

 drivers/hid/hid-sensor-hub.c        | 438 +++++++++++++++++++++++-----
 drivers/iio/light/hid-sensor-prox.c | 272 +++++++++++++++--
 2 files changed, 620 insertions(+), 90 deletions(-)

-- 
2.56.1

