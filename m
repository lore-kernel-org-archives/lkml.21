Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207315;
	b=Z1l7JfFgbwOk7KjLPgy8K94SZ0vUWRhJgX/KLZwuwB8BO+E1fA7YeUJ+fIAnAR+Ub/By
	 +7iWIUq2/IeA4RfCEkW3PUx19XhGj4AfB2PxCpBhsl5cjO8NfxVxxJYkZAs32CEei2hG3
	 Y5XMEd0RmPX1iK28ANwjTe0tXpV4wRzf3ntdUTHDeVwFyfvHtQWcPRD6HofDWrhcHhQPs
	 hXMLP/glY556xPXPw4pU+uf/hWdoOCMwN+5zRBfgDzCug9F/HMYNnye40aftenaMjX091
	 H5/QRrt+5JbWauINDLQHCcwwtEUTMR5xn+hY2XC9fNhbSLnzdlPu7IvWWFKjMsIbmpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DymbUCu0vYmcKuwzlMIIvhVWQGK5NlJy6YiLGx3vUos=;
	b=h6B4eyPRlpehC9Mb1rkS/3ELQ5jjI+Xgoirq+OwefbeobV3KpjCo6P7vLOVEP3P7cHA0
	 oG5ll5jlVpt3+s3QUVG2UAbmCtyDGkOSNQJ3EFy79JzLPnuoUPhBki9qUqQKGDT3oC3oO
	 f85QiZwThICbWTqv64QvT8xZyglQdess3+0QGGAsIAq6fLfYdfjtpx4lilc5AcORfm7UP
	 ybTORZT3A24HOmCLB2PmbZ5UhWZsXWaWyOTN/mR+kE5KDoyQI5nSTS85iXU3xN6Y1InaM
	 8AkMi97pNWiN2kuaeL/VlxNrVyQ/E7u+Owy87a7UkuTt9Uy5XOudqKjtnrdx25l388w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjpxSUjO;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A46606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjpxSUjO
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso24936955ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207314; x=1798812114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DymbUCu0vYmcKuwzlMIIvhVWQGK5NlJy6YiLGx3vUos=;
        b=MjpxSUjOv1TDXY/BZzsxnR9qhqqVu5GO97Db2VPYa20aMVvngW/zCM5EIjzAOoPGbg
         zGYZvffVS4hvo9jlu30W4dDXMd+wTakFAbByq12202y/kRA1k2+FZq/Z7Qy6qLRwYazI
         tE04uIJoH9H1emNsmbo4n2R7dFHF0g7G1GYU9YwzqTlVNcNO6JpaH5sSYjiktLddPEYP
         ENW5quzoraWIxIMtJgyUqyBiaog0K4GVGQlLsGYwT+37uVlfbPStrN++avN6RafvIyep
         puEOiruFSmwYvwAvY5BTrMOr493WAhkRyC+P0m7u5dvjvhXRYv6LLR4vpYCXpFBQTC9+
         Oo7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207314; x=1798812114;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DymbUCu0vYmcKuwzlMIIvhVWQGK5NlJy6YiLGx3vUos=;
        b=yI1xPrARPVIaqkVW9x4PU8zArDl67cg+eqlYYm0nbcBgCHC/QxLSFiMmr1eqYZdAe9
         g5+aVuvBJFt/ouMx63NwiROAkDVAX/M7+nlRZLCEiGSJDTx93VTW8gqtOKfmeRcnCWlx
         GB33vFqnnhrZeo5t9Rd9VagQ5czjN4/qPFsCCPX7xY2k8HnoXglHarRELsu/6aVmCdN9
         8ZsBTGS/kLq36YDNZDdw+tw4t8qKrAVmQTqYaJAcimyfea5skUW290M2+qIaFcSvqGes
         ocVux+RaggyO3Ui1IWh2TfXf7MQrPGdlGNzbDN5m/yrIwXAW5tOF/2iKgDm5gn2HwKuy
         00mw==
X-Gm-Message-State: AB4q+uG6qY2N4hBTC2n+J2ZjZWAuHV6vDBEq7HaN/HFSKAUkzLVrYGGy
	EL6QF8m5SGKd+nv/RK85qCa2hN9BMLfXB7LoRrU5a5d2u0enqwk0PkFcQoWZq4Be
X-Gm-Gg: AZFdTZeQoWaDmhs5JauovKNX82Fs40wuROa1HKuAdt72pT/Q8VWLZOC3VVerM9+c8R7
	PZeNJtEdgqva5HFtv6xWfXsk7pGLDZKliuNNDBAWgYQGLqQXyRG5IhfH/jpVsTUJtHQGDoiHUs9
	JUbPbr7SyAuWfv1O08eR1B6Bo+C38CMj/CgUJP8oZnTGBCJ7nCMX4d3rCniAxlwq3ZAwUiu7G6c
	C7AuW2EucFhI97Y/lOAE+L+8RKjpVdyg4dUTutRDQtFd46dWIzaErdzgQzTbPJQ4Ijf/EaijF5L
	Pm5Xo0tslRIvarvRRjXBPxcYr/o6bVJrWSLFH/T/Xji2Hn4ejecVl4z5D22wNwZjD0mJ6rydaEO
	XE1cE4ER8/bfrVMm7gtUX0Jt1JQfvzR1Y6XEvU2jCubBEhNUOemNf4xn0WwD3A9QYi+7nv1VXxD
	ltE94txeh1uuSeGaQ69Y78eJ7zkt7vE7jwV1irczzMFQaVea2DOa44VbzYPL151GQC9feYR4h1Y
	ODluX9CDrbuPOJOknrUSIi2oe4tIJ+ehJsAo2/GanQkvjHWnByyfskxpeu9JtvhCxc6+NyvfiXF
	Tz6XNke9fLKK0CnZzppQkKMS8mNuiw6x+rCUUM3D2ZY66S1gAcLiplzVj5UudkQZgCu1yoIRTls
	VzuhenYMlAI6uNvIUeSalT+LdTtffK1If6Toge1j1y+OvQQzpY1o/3datmgrDjsRY4yqe5rZ/Rw
	pryWl9pjmYtg0xNWaQmZbXYN2EYZ4kWGo1mwx0Oh6ItZJ4qYb5I7UWQd500mm0oltP
X-Received: by 2002:a17:90b:264d:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3bbbb4a1550mr8948390a91.13.1798207314100;
        Fri, 25 Dec 2026 06:01:54 -0800 (PST)
Received: from bishnuneup4ne.worldlink.com.np ([2400:1a00:3b66:2f78:a1d0:905:1552:36a1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm16266835a91.4.2026.12.25.06.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:01:53 -0800 (PST)
From: Bishnu Neupane <bishnuneup4ne@gmail.com>
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	visitorckw@gmail.com,
	Bishnu Neupane <bishnuneup4ne@gmail.com>
Subject: [PATCH v2] lib/math: handle x < 2 in slow_is_prime_number()
Date: Fri, 25 Dec 2026 19:38:52 +0545
Message-ID: <20261225135352.78621-1-bishnuneup4ne@gmail.com>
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

slow_is_prime_number(1) currently returns true: int_sqrt(1) is 1, the
trial-division loop does not run, and the final check sees y == 1.

Return false for inputs smaller than 2 before computing the square root,
matching the definition of a prime number as an integer greater than 1.

The public is_prime_number() and next_prime_number() API serves small
values from the cached bitmap and only enters the slow paths for
x >= p->sz or x >= p->last, so this is not reachable through those
interfaces.  It is a correctness cleanup of the helper; extend the KUnit
test loop to cover inputs below 2.

Signed-off-by: Bishnu Neupane <bishnuneup4ne@gmail.com>
---
I used an AI coding assistant to help write this patch. I reviewed the
change, build-tested it with defconfig (lib/math/prime_numbers.o), and
the math-prime_numbers KUnit suite passes under UML.
---
 lib/math/prime_numbers.c             | 6 +++++-
 lib/math/tests/prime_numbers_kunit.c | 2 +-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/math/prime_numbers.c b/lib/math/prime_numbers.c
index 95a6f7960..204edce1d 100644
--- a/lib/math/prime_numbers.c
+++ b/lib/math/prime_numbers.c
@@ -77,8 +77,12 @@ static
 #endif
 bool slow_is_prime_number(unsigned long x)
 {
-	unsigned long y = int_sqrt(x);
+	unsigned long y;
 
+	if (x < 2)
+		return false;
+
+	y = int_sqrt(x);
 	while (y > 1) {
 		if ((x % y) == 0)
 			break;
diff --git a/lib/math/tests/prime_numbers_kunit.c b/lib/math/tests/prime_numbers_kunit.c
index 55ac160c6..d24016834 100644
--- a/lib/math/tests/prime_numbers_kunit.c
+++ b/lib/math/tests/prime_numbers_kunit.c
@@ -19,7 +19,7 @@ static void prime_numbers_test(struct kunit *test)
 	const unsigned long max = 65536;
 	unsigned long x, last, next;
 
-	for (last = 0, x = 2; x < max; x++) {
+	for (last = 0, x = 0; x < max; x++) {
 		const bool slow = slow_is_prime_number(x);
 		const bool fast = is_prime_number(x);
 
-- 
2.53.0

