Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738749;
	b=Q3GF8UtrVfRTI7g6oj1JGW5NNIp/wU37hGseHCnXbpqzl2mp8AubHYuPoxe7gTR9bBRx
	 bjzHJ+t5QHMHnpBTpkNmdQ3oUXcBJlsUxhW1WayUpuwXHU7ywy6rvh1eEBs0zDyNn6V2r
	 B3d0NrbZPlMu5lHHIbbNa1KPPRhp9nP8bzKejtApNgZR/MVVWWW/TxJQK1U6xt/DNYuUE
	 mD3L98ddeQX+6n5UYHViOb6oVgzDWyIhgBYsiT3eSYCJs1hbI4w9qhTYoHtn70pTq318u
	 fFBUHdF53S5VlRzHjSCCAeGis/J370IZWjKXsH7lS3MVSzOw1zkuMNUOMVhnk9i0ypw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738749;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HwTTQUBeUjZ4nMok6cihlh0nj6Y4lsFlfgjC6WgqNpY=;
	b=kHt92trqVaP/MtY5w0QR8VNtaWGu0LOyRUw0ebFTfZvMsNEBPw9VeYThC2Hl3V8JGGKs
	 amOxfDJwPxTkzf6nJB4b5d5Ug707+ZHaDyRmz81uQK/hiQY+9LcYGUioSKL+WFs6yf58c
	 b+SdglQsMqhchKjsU7T7RG1Fwr5hX1GAzQ3J0CaTC9lSArnfQpWGCaIP+aLmB7hyocmPb
	 AA0E7lpXc+oUA6TderJUDN96n/LO3c5qYM+44YUNFVqEAK7oD00AFz8k80W3bYs36v5d5
	 mXMqR94MaAg65Mo/14CO7EH5iuAFMl//Nzk6/rG3WWKhWwVNbzhcXVlyvkBqrOG2/FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Sdmvgdbm;
	arc=none smtp.remote-ip=91.218.175.242
Received: from out-242.mta0.migadu.com (out-242.mta0.migadu.com [91.218.175.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91AA606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 17:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91AA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Sdmvgdbm
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uudvwFWRxAP1cMV2NIsfdDNGOQBgf/i9Vu5sRxpNpak=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798738745; v=1; x=1799343545;
 b=Sdmvgdbm72Bab86svj6jqqWpC7y2S6qDPNlU4nxD/+j0XmH8GBM43nOaax/hcdrSS1ZmAQgb
 2nk4t+tRYYBQ22/oqUK5TZe0BVtDgWLVwuDcOjfACzkNAqGaSrNKAA4aiKHvXB/M4PkOu7L4KOb
 ks3N/8ZxomveE84SVwXKQqYQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 39cae478ff7b903e;
	Thu, 31 Dec 2026 17:39:05 +0000
X-Mizu-Trace-ID: 39cae478ff7b903e
X-Migadu-Flow: FLOW_OUT
From: Muhammad Bilal <muhammad.bilal@linux.dev>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: jorge.lopez2@hp.com,
	meatuni001@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Muhammad Bilal <muhammad.bilal@linux.dev>
Subject: [PATCH] MAINTAINERS, mailmap: update Muhammad Bilal's email address
Date: Fri,  1 Jan 2027 03:22:58 +0500
Message-ID: <20261231222258.78200-1-muhammad.bilal@linux.dev>
X-Mailer: git-send-email 2.98.0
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

I now use my linux.dev address for kernel work. Update the HP BIOSCFG
entry and map the old address to the new one.

Signed-off-by: Muhammad Bilal <muhammad.bilal@linux.dev>
---
 .mailmap    | 1 +
 MAINTAINERS | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/.mailmap b/.mailmap
index d64d3af09c10..bfa4658f36ab 100644
--- a/.mailmap
+++ b/.mailmap
@@ -776,6 +776,7 @@ Morten Welinder <terra@gnome.org>
 Morten Welinder <welinder@anemone.rentec.com>
 Morten Welinder <welinder@darter.rentec.com>
 Morten Welinder <welinder@troll.com>
+Muhammad Bilal <muhammad.bilal@linux.dev> <meatuni001@gmail.com>
 Muhammad Usama Anjum <usama.anjum@arm.com> <musamaanjum@gmail.com>
 Muhammad Usama Anjum <usama.anjum@arm.com> <usama.anjum@collabora.com>
 Mukesh Ojha <quic_mojha@quicinc.com> <mojha@codeaurora.org>
diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccacbdb..8cc74ce97145 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12327,7 +12327,7 @@ F:	drivers/hwmon/honor-fmi.c
 
 HP BIOSCFG DRIVER
 M:	Jorge Lopez <jorge.lopez2@hp.com>
-R:	Muhammad Bilal <meatuni001@gmail.com>
+R:	Muhammad Bilal <muhammad.bilal@linux.dev>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 F:	drivers/platform/x86/hp/hp-bioscfg/
-- 
2.98.0

