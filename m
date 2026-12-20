Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776535;
	b=P4gqMhN2qx1k8qg8355Kw9kZKs1VgJ5G/TB6tnYgDzQQAI1RzRyndCDR6nipm4k7L803
	 8BehZanGVvxN0UCngbnOtrbk8WOl1HxrCEz46PRwErukBy+wivB1CfncMYS4KvKrpScgq
	 YRuvWtI+2xF/arnMCwdFezTOEAOaPeuxuxLor4JKHggmjcuGlaV2J5sZclO/vXqIbJ/sM
	 eLFy+iyMiS3ReHQQUhxO8d3m9TxxireUVDRnhV/FGreyQFl/kWY0QO/HTXnbh3kjF2AAd
	 oqTA8UXFQHAQjq7vRwUQLUohyV5Wp/k1ujpftj4De6IELa8OQbSBm2JbaVsPE1p4YbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yY2I7ZK6j/lnz1kzFTdUbz0/UT6efIrx5ej3/czhGow=;
	b=cH7DN4QOHDRc1hQcifhgOXyVSlRSO6gV9BQyzZ8NW6sVUMk6uABuJR3+nV49RrFJI5hf
	 UuDz8qdN4cMW5kiMDaT6XJqj1RFZrj28vUT3zTOm2s5vU7Xb84vetub0TBgNQVMqh5wCj
	 QVf8z2aCiu/dCV66vtmJ+eWZeKmKzzF9fSz9KJcNUtdxbRErLr3Bq7zGcetSlnJSzMxFQ
	 PiwthmSABytO0u2oSNvYK6SlrBU4rVF7FMP4Jmg4px/K2pFeVFgn13wiKR1TMv7hSSD87
	 pIwNIchJIHMyWMLnslesoGqrORW0ANJDwISBDCDDHCu7HiHN8zj+bLAhaVNTJNdJT/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LZRaLbjh;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535E6606A339
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535E6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LZRaLbjh
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9247e3a4c23so5543466d6.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797776534; x=1798381334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yY2I7ZK6j/lnz1kzFTdUbz0/UT6efIrx5ej3/czhGow=;
        b=LZRaLbjhs9yqvTBqcAJKdE15K2UUshQAX0S91RH9r14cJt43ShtsCbmsL2GXDfpTET
         nG655B4/9jvVQBUUuxpjtFZMmBAraJCsmxwbGm6uIJYi+Y0+7kxCK4wENf3gqGvh2r7I
         hxgv/MJzNJMIruf4gVC4IhMopuC05w3AUO90dSvtLmYw3+iSkSyPKhn7ad8jEGB1Ayxt
         GII1yfAzZbQpXryhQD4RR8pWJnMroUxpxrbItAnvF4NJWiUNA/uriA1v++1y65EnR6vj
         +tbgfER3gkgclsWDzYcrUmHYZ5j73hmA7oHnb/QXX5hiTW3j5I7GRtM68Q7FWHRE/XjV
         o1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776534; x=1798381334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yY2I7ZK6j/lnz1kzFTdUbz0/UT6efIrx5ej3/czhGow=;
        b=LcJ19A+RhEwpMWIhfLaqg78tNL9pEm9pTIU+ucxu3A4+JLF8o2RLcpBSbT1OiGG+yS
         k54Z+E4NdebQTHwoRwPoHKDOJILitJYQeoyxvGMOfj8e2yzqu0mRUgHzdfMTAyvXm2Wo
         vt1tzYj6xkGSMX2yO6T20PEcCT6zzv4X5CA8qWSDoz2YFFVk8a9lzgmyeE6ga0xp6RTW
         cRJzLs9KToHP6dGajiifV9DcjBc3UCLFjHAZCyU+jSBVDSpMbOTSpyH6jw9co/kVSi5e
         1czAxpQRpeZhcUVpW5ki3ZpwZaD5s1IdEPzTKILOzzRpn1536hghtPTHKnFC5DAKBUGS
         y8CA==
X-Forwarded-Encrypted: i=1; AL+hErEni+OTXzhJ9C3U8nwYQYtMzqd6SOUPvQmgJkHna9EWzmCLvT3MN+qtCBuv/7dAVJ8EV/AsYlGw3Hx4eCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoXCTP55mPNfsdaAsGlpCIZpBaex4+BBwFmnL0oK3Rf1AjzwxI
	x/ofKu+7J/WKRUDfYBa19JCnm+SFOCX0TNU0jdk0sTKfo3jcOMjr7PUkf0uizvPUO2I=
X-Gm-Gg: AZFdTZe97SIChR/UHifX+LttjTKp9qfnEEFti5T0v9o0h/h519Ipu6rxHIksnuVjJdR
	F9fC6CY8hTumudLhv79e+XoRV71myeOXDqg3v13mdhRQ+KvrpUhEHw3OeAByP7CfrRmNaSN7pU2
	49Sdp81xT6Iu/KCVgvolobkLG19qOigAYh2aRd7MmTUFFeUqVoDIJlCg8FzE6IAkO5Mm+XB4iPY
	Cq4T/w3PEeyvwmHtk451WF5F2s581IvNtdW+nwG/q6EFSw5Sp8cKoaj2dUMMkvxx8zHA8ky+pjR
	q5HwNWitUi0NUQEmkpO6aWjOWIoEyNOIf95Xk3ShvEm+1vYF2xorIX2to+Ne5e0thC8NWCUf7rN
	zjqSMY6tLecJchrHQm+eUtTysKDwY2YMewigihO4Zz8Id+eP0FTE/bcBN8x3Ms/PT0r/PYrt2X/
	WcQ9WCWpyv6VoR5eYg6JzhiKq8qwB2jxOGzQnvt0VCVD0hR15On4THTh0JxaGCSo+cH/f5j18at
	62g8HS9CpSqOvTSd43p+12x6D+wkr2lMj1RmIWuSyfPGntM+Ykv24Ly5nyLUiHVV88XOqoMm3WD
	ESZludiHlhiw/jfhRKymMobbm+JN2xsaNFAfGb2fpjr1dwuiLnhAsmChUmr9Yk+VqjH+D5bwb0N
	XPMp/x0FVA74lT62kpMrXkOwI+SmoQrEjSIDmJVEri1ILVw==
X-Received: by 2002:a05:6214:1254:b0:923:be93:1905 with SMTP id 6a1803df08f44-9246eb98d5cmr83741006d6.18.1797776534127;
        Sun, 20 Dec 2026 06:22:14 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:ec24:7c0c:7828:2fe9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef40781sm33582236d6.38.2026.12.20.06.22.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 06:22:13 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Hannes Reinecke <hare@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-keyring: anchor the TLS PSK identity match
Date: Sun, 20 Dec 2026 09:22:13 -0500
Message-ID: <20261220142213.17729-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

nvme_tls_psk_match() compares only the first strlen(match_id) bytes of
the key description. This allows nvme_tls_psk_default() to return a key
for subsystem NQN "X-two" when looking for "X". Require the match to be
followed by either the end of the description or a space.

The issue was found by Claude Opus 5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with Claude Sonnet 5.5; I wrote this changelog.

Fixes: 79559c753324 ("nvme-keyring: restrict match length for version '1' identifiers")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline f9a8dc781b30 in arm64 QEMU with KASAN, as root: with
keys for "subsys" and "subsys-two", a test module's lookup for "subsys"
returned the "subsys-two" key before the patch and the "subsys" key after.
A reproducer is available on request.

 drivers/nvme/common/keyring.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index 87cb51e1f5a7..ee9c5d5e1ad4 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -66,7 +66,14 @@ static bool nvme_tls_psk_match(const struct key *key,
 	match_len = strlen(match_id);
 	pr_debug("%s: match '%s' '%s' len %zd\n",
 		 __func__, match_id, key->description, match_len);
-	return !memcmp(key->description, match_id, match_len);
+	if (memcmp(key->description, match_id, match_len))
+		return false;
+	/*
+	 * A version 1 identity continues with " <digest>"; anything else
+	 * after the match is a different NQN that merely starts the same way.
+	 */
+	return key->description[match_len] == '\0' ||
+	       key->description[match_len] == ' ';
 }
 
 static int nvme_tls_psk_match_preparse(struct key_match_data *match_data)
-- 
2.53.0

