Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043194;
	b=Ayvz3q9/DH/1W2+O6jfuL2AFPScSuHAP6CJSMry2GBS+1mzqTiSxLWlFF0Ocg7oX2Q+m
	 HumEDHLiAgufq0rSJyuYlDog16upN01iLI0PYUBSc0oochY40ZMRFKGtPQdCqRXaozH2P
	 F+iGD4aU1ba5kIxOS4dZwrxPnZ3LVTh1rHN1Xeqjt9LOgcXQTzA1jDmz5k0hbYum8raST
	 I82UhaJIlnhMgCh0Og33SlXvl5+O1GX7uA1jpYwOHzhQ8+1kB9W5wWsVaexK3KXHRsr97
	 lIQKrk5IrsE1gzu5KNdlXlq/KYjwjyk47V1xevzARuodqPNNrNhu6ZFsTVdT/xv+DXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=rTFqe3OM/HQmLjC5t9DeRVpqh4lqH/nSE+VddPxEjt0=;
	b=TftQkakm/W/8wtXfZ2GJSTWasTA5h4kav2sJpqc/S+8rSI/suKpkaL+RLHFQFvlYAO/a
	 WIh9iDqVHNbIM7Tmf+MtZjpZ7DS7P/dw2PDIAPvc/oJuy/2ld5sJHevZdD9Fwn9gaQzA5
	 EkzcyKb96JJ8YKL3+XoDLc+F6ICbQtL/kK6oc9R48NZE+bef6tOC9XPFGBXjf3o6+5Ly2
	 HTA12YEItl10nPxu6/NZdi9ShsLvB8XPHGa8WvzcI3fXW4QP2z+X+yTE0pzkPSRSSsb78
	 mpMtGpYAp61dlfNCMuHxBHdeAhknITtOL+memvc4VnKnspZJg6ibMkmIrDc7YxYUaBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6y5DFtg;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46EBB606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46EBB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6y5DFtg
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so830979a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796043194; x=1796647994; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rTFqe3OM/HQmLjC5t9DeRVpqh4lqH/nSE+VddPxEjt0=;
        b=G6y5DFtgS8KPjI+tSVG/YDtT7sWXqZEzq4svdynBXrK8jUdqJZT2MrDGB6Y6BRJS2c
         CNZNd5NoPhYS/lbnA+0DSy2wraIfZpWZs9i4yfOUAXPxHVc7wcoqVVOeOSbf3hDON3dV
         VHfZG4yFLQD41GP6LAnMg+11Lf3RmoKZZf51pKj/ASD9qeAmlf79q8a8dTt2w67jFyMg
         bCStY+2McoMNg0kTqAkHlr/ZEix2txAopPdJxfPS2EgBdM8yyIOY1MXv4fWz4gRouga5
         VnkFctUy6ADvn5XfZIrwzkrkgnGmNcOgyR7jsH8ncD32mHYmnYcQ7q33l/3tGIUqPcKs
         cdbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043194; x=1796647994;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rTFqe3OM/HQmLjC5t9DeRVpqh4lqH/nSE+VddPxEjt0=;
        b=fkNO0CnsfdIyVj7r7z87uYeU8rtWXTj9O52FTAwuK6uBsGFt0nRHAGuYAK+JZX3Npp
         BNXQcoeyR1p4P0stxDDHwhDtyQr8ILmYGjayBh1mH6tn5uy7d+poT6xF15wlzprrPUqK
         1FTwq2ukiCSEAI9Ocej4ZUMJvubI/tZCHBJ6YL2ca+yQNvGqb9s5hvylcV7oF2cCnvty
         jsmAm9P2W4mIO0h/z8LmvjcvWaL9jDNyB2DsBy50rdiS0edu2fAVoz9IRPVSzDCrysuJ
         joXqdiuB7HDYnM7B9i3e4GYG0hqGQp6PvINyEmhsaee6OkpTpSYPp3TjcUrHRtGLL4+/
         6ftg==
X-Forwarded-Encrypted: i=1; AL+hErHALQMuHvsz69RywPxcdNmEUVlq3nyD8NUK9VoW91FFGDo4nGw7rD8xjxyQxBPo0w6vTkOTNrEZluqHWjY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KhYM54XkTpzXZByr356DwSgBiMQlULoRRL9s8xwJbYhsI0VvA
	vnUlWHwoszoieagFDbv9jzwVLvlZai15dvRljrVSc3mxyQbd8MFAP3Hb
X-Gm-Gg: AZFdTZcvtJSCi1/iGdICuDXbXwuZApSG1hA/kOujk2eEsHWTb7dK+osx47m7USHVFPH
	SIUAxrlR7MgaV/alHh6nkMWsH/eznsfwzEW2GbwJK6m2NlC1a+uhkj+Ozuk0Cvq5GdVEc8saUYG
	bcWDnHUsXWyALjWlIz9B8znoIOAJzj3QGtk8EwRGLG0mdl/u61uo560rfLlJxBqWZk7D3WcPdtt
	hg/1nBjZ9C3EHiuBB3wbMpdy7VQ8nktSncNuOBuAY43HdNOC/Z2HStrbqCymxSgGGB1NgywcxKu
	zODIBhiOznsKTvihtMnn6FWdiU2d55PpBx7t+v/5OlEs3QRGfnHhbKI4f5tugFbT3UFEetpO1Fg
	lUB0qwzgOhRvy6R1ZDnsxoTH8WLuTQaM7eUKBNFFwDE0xSBV2mgUV3sJGgcAIzLfBRhvnwuSJCF
	AxWrXiCsq+0LQ/n6zHippGee4CXy8TTJ6wVq6ccaE6hbQcgH3ZQw8xRsfojVI5YAxWbKIbfOtoC
	WBXKWtji6UrUn1py4n0BYwF9simxXa5JQt9+JwIpeIZlhNKpJLYieV0mhVGk8Nb0Nj115DRedvp
	XwDeX4Cc8IwQrEZA5/ir6NbS956BdBKzDzfxeALJkgFHHtsQWSZe3jU6CJkf5YNlLfsKQgN2os1
	qLHvxoFBeZA5yzNQSYB/gl+nwjIhTtSLa5CgZvwjrq1BL3qP4AY+68FKSuL5p7ZUNmiRcFwJaiJ
	V4uXXoEIhI
X-Received: by 2002:a17:90a:d2cf:b0:3aa:f2c4:12e9 with SMTP id 98e67ed59e1d1-3b41c7c22b4mr30168811a91.3.1796043193507;
        Mon, 30 Nov 2026 04:53:13 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7d36bcsm23525863a91.3.2026.11.30.04.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:53:13 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 30 Nov 2026 23:25:42 +1100
Subject: [PATCH RFC] mm/damon/core: preserve region age differences during
 merging
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-damon-preserve-region-age-v1-1-8701093ad356@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1Jm7WDTiqhbwQO4FReTdNJGMJFJL
 YXSuzupy/957y2QWQJnuFQLCE8hhxR1mF0FbqDYM4ZONzR1czSmrbGjd4r4EVZxYhTu1UBS0Nk
 zGToY608tqK+MD/PWfsD9doXn/8xf+2I3lmrBLGVGKxTdUK6tv/dJMPI8wrr+AMjq5LGjAAAA
X-Change-ID: 20261130-damon-preserve-region-age-cb9a1a41bf83
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0

DAMOS can split a region to fit the remaining quota and reset the age of
the part it acts on. If the two parts still have similar access
frequencies, a merge can bring the size-weighted age below the scheme's
minimum age and delay work on the untouched part.

On the first merge pass, keep adjacent regions separate if either has no
accesses and their ages differ by more than both ten aggregation
intervals and the younger region's age. Leave the retry passes free to
merge them when the region count exceeds the configured limit.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Hi all,

I'm not sure how this change would behave in production. I ran an
eight-range SQLite workload for 900 seconds per run with PADDR, a
120-second minimum age, and THP=never. Started with the default limit of
1000 regions. In three exploratory pairs with tracing enabled, the patch
saved 164 to 203 MiB, but SELECT throughput fell by 3.60% to 4.04%.
Including reclaim and tracing, kdamond used 32.88 to 42.54 ms more CPU
per monitoring second. Swap-ins increased by roughly 65,000 to 96,000
pages.

So I then tried lower limits. In this case, 300 regions looks like a
reasonable trade-off. In six fresh pairs with tracing disabled, the
median memory saving was 84.45 MiB (76.89 to 97.12 MiB). Median SELECT
throughput loss was 0.72% (0.28% to 1.03%). The median increase in
kdamond CPU time, including reclaim, was 10.64 ms per monitoring second
(8.18 to 11.94 ms/s). Swap-ins increased by a median of about 35,800
pages.

Those measurements used the same merge rule on a v7.4-rc2-based kernel.
All 56 DAMON KUnit tests passed with this patch on damon/for-next in
x86-64 QEMU. I may also experiment with different age difference
thresholds later.

I'd be interested to hear from you guys :)

GPT-6 Astra helped through these tests.
---
 mm/damon/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index b791a2621bd6..70545b3e16ff 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3745,6 +3745,11 @@ static void damon_merge_regions_of(struct damon_target *t, unsigned int thres,
 			goto set_prev_continue;
 		if (damon_sz_region(prev) + damon_sz_region(r) > sz_limit)
 			goto set_prev_continue;
+		/* Preserve age differences for DAMOS on the first pass. */
+		if (count_age && (!r->nr_accesses || !prev->nr_accesses) &&
+		    abs_diff(prev->age, r->age) >
+		    max(10U, min(prev->age, r->age)))
+			goto set_prev_continue;
 		damon_merge_two_regions(ctx, t, prev, r);
 		continue;
 set_prev_continue:

---
base-commit: cb30f5a374c534a3d12879d85f73599489172eb6
change-id: 20261130-damon-preserve-region-age-cb9a1a41bf83

