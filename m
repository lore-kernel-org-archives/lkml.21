Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958350;
	b=i0n7qI8zmZv+07SJK82KGeYnXRGu2sJbRBs6Hn6sVnSTYkg4ueCYuGt3iO/a8FruXOYM
	 LzfNaQxiTPMXUzb1gY9bm72nB68YDnZNEs56lht9RxbDKKfn7Cjj+4q6k+paxZPoyaUps
	 YTE8XVp7yBuxK7U81xpPjVtW5+vp+49gfCVU7Hr7mCriLnAvJnYQtb0oiz/E6CmrGXSvu
	 1BkXVTNc2ceJu1lQy7vyX3BRgIL01Qt27r5AZ8XNmKvxG0bxvD+T2pZMiADPSaea+LoXA
	 bHNBv/vXPQ/Kj64orKQmXo9VEFVhYgaStrZU5aMC2LkB+ZHgCLflWWZ4SyMX+LT3QwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CBMkHTygaUzJ9AaNegpkU2I/ulXSAvLBAMo+YqUvCZs=;
	b=DBQbF/J9IKAM0S9UB71rItszhB0ksKaPq8qIpbgRAeAG9/1QK+eo4iE3wsIFszpLROIO
	 4YHuQ+9kyXUmaE01p5wzXaOqYl5KC3bQmc0cluIxnKCP4kxcs3jjhC6zhvfv9QPcUN1yq
	 lZ2eAYRni7s7ZRv/AQsrvq5HCH/bh/nXAytObbbrzRoHOktzslWOOYwGAUPWJ/4GDenfW
	 vCq2GGCh6+8D0izftYMo3RteurXYW8CufEjpzZhvKinbzC8jZq6u5Vtjv3KH6E6RyoMYo
	 ZFZPrH9GhRPgnnkb7cEaUVMAz9pBzyhBS8FXixXD9k4cuuOMSWzqrQG0Pfq2C0gjLQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVrv+LIB;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1284606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1284606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVrv+LIB
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7309e15a4so8735925ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958349; x=1798563149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBMkHTygaUzJ9AaNegpkU2I/ulXSAvLBAMo+YqUvCZs=;
        b=rVrv+LIBPsLhfJrDlE4St9wMjftF6d4NsaQMihuW7JyuLgF5pw1PxKO0WZnE2sEaH7
         Znz8KhE4w3fDAeSCRbx+1FAwW8eqhIsvMiywZ7wBvRTDiRYkOIMJkJMvawcpq2y6xwsE
         THrj5z9Qy3tKrcuFYmBtihTf6iGsMHdGIAZtz738DTuvNrSo5kBpi63Wzs+EEmeJ61oN
         y4zrGM/Uv4Erf6RXsr+fHF27nA4aSSWCY2hPV/Bm/3HOnzbhIJrO1KWGrCAa/9fr3UgV
         y0krcHkqmHt11TEloZwsh98Q3VRUWMFlJtDzHoJ8rn6CmgQU8nUptXdiVk2KjMBx/iwM
         dTrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958349; x=1798563149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBMkHTygaUzJ9AaNegpkU2I/ulXSAvLBAMo+YqUvCZs=;
        b=Mdw4+AFUiQOL+b5xW/ss96hC5GB0WjwdaEvPGvD+eUJK8W0qZJXpZynlNsnH4pKPAm
         cmGwoG+BA+GxQu5BSsjW63dG5HScS+oM7HvcTVO4E44Op69Saaqn3qgswgd2xE/BlS1/
         fyI7MMMBLWvm4tDft1puvvWWJgb48auxAEJhtv9Yoxy2RoU1WYWogipxEdNcqXSoAYOR
         ejbI1qP7g9Gf01wQ6KKrerkYE1cfD1vQYyFfMtVSt4Mk+DTuIWnKqyEHvVgw6sICZw9Z
         BnB+woAe7YIj8n0FMzwKjqHLYR0+iB9EYbI3qxCoP18V7zOAOReClvbN8lDF3efCBrDt
         ruPw==
X-Forwarded-Encrypted: i=1; AL+hErETCkRQKe3KIWl1kPOj6TIkRRr0Y18dFZb3huZBdEvXatYj4lO+gLz+Xj+iNmOAKnuhJoocMuDbA/ajy+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGL8OD1ybuIrejUVPzMEKQZM1VQxEAreBbRylg77P/p8AAgS2CD
	3o4+kwbFq9+esmod1DblX+1qskORyj065vHFDhH+PzZnO32YnxNacpYhkbjL6w==
X-Gm-Gg: AZFdTZf7mReO1rjNB73dpItWQRLirIGvWvEGjVtfBuzTO2W82KyaYkA9219PR3ARJid
	wemYdVMoGUHuftlM3WLhEDhk2Wr+73YAo2uyMAEUwsldnmwuITL+zcA8TSOYj/x6sXGq5i1lzbT
	p9h4VIPXzaiutBe6520v9xjXXbiugDXgKCyPfLuqaFff56UZk8RcpacJQxXPuZCQP2q3E/DcTle
	z56e6zfCI4PNAtdZ4zt+C71Yx6YJK6ivPG/BrLWMPjAviOcyFp+PV6RB6E6sj6PIk0YISN5ob22
	B2WwXcysff0hKRJVmEZDYm96iEy76w4YbTo5lvTaCSbt+R30Fl/jeLbNT4fr/YcW7w2ldpKn/G/
	Pv9XRH0XS6cXFBSnrlIwzddbAGG88Sgl3VW7Fow7VwSxhoUpADRzfX+6CmiB1PURry5atG2ADMd
	4gMsFNH0XFDYRv3uM186AevHZ72WfiqCl5Fd4ohbNGJ6cntH5Z61+ueyXe67q+ZRzvzoqLWaZlQ
	YuY20JS6rHoRkwGVzxqTnd1acmC4q7lomt4x13n0v3aQzSsQ3/9Hs5QM7wL2NPUwMYDWS1BaoMV
	DI50FB51Myht+Mk1x4NFuO6NrQEep/Z/8iTJBSZFCcSfCbzJzw==
X-Received: by 2002:a17:902:ce01:b0:2f7:5d3d:43c2 with SMTP id d9443c01a7336-2f7722ffbf7mr24942355ad.13.1797958349141;
        Tue, 22 Dec 2026 08:52:29 -0800 (PST)
Received: from hs-server ([125.251.198.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72aa4b2aesm50757535ad.36.2026.12.22.08.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:52:28 -0800 (PST)
From: Hyeonseok Seong <gustjr7297@gmail.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org
Cc: djbw@kernel.org,
	andriy.shevchenko@linux.intel.com,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hyeonseok Seong <gustjr7297@gmail.com>
Subject: [PATCH] dmaengine: dmatest: Fix rate calculation for long runtimes
Date: Tue, 22 Dec 2026 16:52:13 +0000
Message-ID: <20261222165213.534173-1-gustjr7297@gmail.com>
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

When runtime exceeds UINT_MAX microseconds, dmatest_persec()
halves the runtime while doubling the numerator, inflating the
calculated rate by approximately a factor of four per iteration.

For example, 4300000 tests over 4300000000 microseconds are
reported as 4000 IOPS instead of 1000 IOPS.

Remove the scaling loop and use div64_u64() with the original
64-bit runtime. The fixed-point numerator fits in u64 for all
possible unsigned int values.

The calculation is performed only when reporting the test
summary, rather than for each DMA transfer.

Verified the arithmetic with 14 userspace test cases and
compiled dmatest.o for both arm64 and arm. No DMA hardware
runtime testing was performed.

Fixes: 86727443a04f ("dmatest: add basic performance metrics")

Signed-off-by: Hyeonseok Seong <gustjr7297@gmail.com>
---
 drivers/dma/dmatest.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/dmatest.c b/drivers/dma/dmatest.c
index 59001e833aa2..b6059f437a44 100644
--- a/drivers/dma/dmatest.c
+++ b/drivers/dma/dmatest.c
@@ -20,6 +20,7 @@
 #include <linux/random.h>
 #include <linux/slab.h>
 #include <linux/wait.h>
+#include <linux/math64.h>
 
 static bool nobounce;
 module_param(nobounce, bool, 0644);
@@ -494,17 +495,10 @@ static unsigned long long dmatest_persec(s64 runtime, unsigned int val)
 	if (runtime <= 0)
 		return 0;
 
-	/* drop precision until runtime is 32-bits */
-	while (runtime > UINT_MAX) {
-		runtime >>= 1;
-		per_sec <<= 1;
-	}
-
 	per_sec *= val;
 	per_sec = INT_TO_FIXPT(per_sec);
-	do_div(per_sec, (u32)runtime);
 
-	return per_sec;
+	return div64_u64(per_sec, runtime);
 }
 
 static unsigned long long dmatest_KBs(s64 runtime, unsigned long long len)
-- 
2.53.0

