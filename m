Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101229;
	b=Yj4Icf9V0kY/ZpQGJENfRVgsRsH8ucKNECrAKaZL6Xs8xP0DQE5hU8piiQygP6XgYzaA
	 A64/YRgDwiw1apEHVkwp3jX+0Iesl+W6b+LI+uOJ8bEsQ7/kjbQHP3mKy/NyCy9Ux6xXi
	 2TDSOAXRNlUPjpaewcyJfoV1E2nQGYQFcRtA3xjakFJVW03oRY4Gpw/DzGrqzibVgo5bi
	 Stvw2fmBguTbRDsgMnupxd9UoQDLrcPQbzjtkkSP9UlwCZ1tb9S6v1nnMQitsHYT4LUsH
	 WDTVAlWM0WsV+jCZYXsV2o7zAn/5illfMJQDlXm/MDZuCzjofs9rCbvoFRQP+GzhGXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=HibXX0Ie7LdG466KMKL9L0Ds7YzOUTnWDcGL8h+gaBc=;
	b=Gzz5v9neVl46wbfMS2UNyHX8o1p+M2uAbTO1LMJKO5aT61ge4Og8wyKoNvpkROth112f
	 V2hRJ72MV1LSZixgoNLnMNAAwgc/LLPLpeD808ykbuWwMaJcCMrf7Pcxr+aqNy+I7XcNC
	 PGfwoTzr7yMsBkZoGCFkr6lZauaXmzFZ5Kkn2rmqj4rHos5cMNvQIZqQQxGhRAYKp0sEX
	 aNMa5twAJc2eO8zxPlPcsh5R/5FCPWqD94pbHI2s2JBI3YVfizu1WQ/WyV0HdktxT528s
	 O7M4gBPH6iBQFi3tiZnuXYZr+TriKW1htUsQbFU/myGNEgUvClkVx9OV5sE0cgnTfYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e9/trfiS";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EFD606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57EFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9/trfiS
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb73499772so1637627a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101229; x=1798706029; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HibXX0Ie7LdG466KMKL9L0Ds7YzOUTnWDcGL8h+gaBc=;
        b=e9/trfiSBFnMVah2sIz1cvFvd5zWxrhWNfDTEX6xNtaRd8Sr4lG7NMJDTlWBzEJIZh
         ZF6/I/bwSdFcFeytmZfJeKpbGNFNRFiaME3jjAVW2zUze7iIYDBeIeEWQ5/RC30lszu1
         aF/Lhc5hyfHnZFLiB4sIi9JEyQXmCPTBhjuBZRUnpxlCGz3H2/WEYPMGEVvXLzyr3CYK
         wQAjc6mzYaDhQvMa40Bux+89JKS95aaeApFZSs9IyOH5t0w+BQtzPflZBf328n6QQ9LB
         GSH1s6809pV2Fbi8r5ERjjNvTDq8Q08319y2tgIne9wMan01E2zd+kHiS62dhQm8qR28
         fRlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101229; x=1798706029;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HibXX0Ie7LdG466KMKL9L0Ds7YzOUTnWDcGL8h+gaBc=;
        b=CQ8WgbclrkWzX0+bA9MHWpJc6tQhWdrzfvQLw2gtAxPzHlMJFqh05YwixRCay8FLnz
         zn1F+4J2yGhm0bK2lDV2alKfCkjORuUGlDMs3Bdfs2rgd3YMeXjMgEEKr2+TEBiTaPDd
         memt7zTOY5p07FBZUb5rALOAXPOQP95eX1eXlcBii+NuoMxdHzKBREPa5kMkXT+LjyDS
         GbB33CU0Jh+/zMUabbwRscfZ4MZtRi2dl9g3g6kqe+WHEKWp4sq6e7RPOZ21DoUdaIWa
         KRmBFJHTo4+MDZUC1VMW57am9cRPn+I+dXgE8xIFLyYLR6rhp5qVgjZKMsP2oGFiOjRX
         dnWw==
X-Forwarded-Encrypted: i=1; AL+hErFxN1APESmhblgO82P4yJ7q5QVl9uz9qqleXRQmPFmfkJ/M7UsyZ6dk4DmpS3lzkpCNKrZB3+y2O2OLOYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr9PCJ5P1N0dld97dXGCjj8YQIcYPYGlywXn5CrI179JxZwwUz
	md79Rga6fR0ntSxE5KhX2wVy4N2Nf6tNrZoNzYV4XdOxGYEqvRLjtq4T1nkHFylt
X-Gm-Gg: AZFdTZcXjVsWoKS7a6nSTS9wxjAqChnUwZSPfAIxJrtWUDrnH0INHtWCYfyq+QhRndN
	3vyq+1k+xP+g9RrOEbZP024WgbsrXCXknsYPaA32jcZGRfc9h4iUusZtkDBlXCPZnc4/MHnr35s
	R3JhdgTkTXEbjKw3opYbDrriZX2yO142vKLMabZUhJYtpTN6A31gPO+e0G7b2aJooh1KOji9OKL
	gDFDS6XAzH3QQTzt/ewk9OnvqE+vapN9rBoYunCVD2hwWX/jhGF3nmQdCGE9Zi5FMg7ULpGeF5n
	+I7QQ4v/6GtnIBL1dOPx3wi9MqPBtBJgXIDvIyTR/T6EKuVH/vIfCoWZM9pY9wU0/ziJjmVmly2
	ySIO0znpxuojs86oT84Vyv5Ggy/fjIdOtc/WzHgZ1OKjzhB8cQyvDPjyL6+meDXjoESVm2d9K9g
	EkplPwe1qAv3P271fO6SIZKXwOh7Kh4vahdj7MfqMxxHMy5Rv5aah9Y0kwGfEo6gY/+lWii9sa9
	FvOY2chiCB5B1gmw6Nst1FaWE7WIQ8biv0Ako5a80nA1uGYOsdq4ndnoC2LT2gpVsM0fP1Wh7R6
	BUB3FZpjWyLbcFth4GT0jPLRjyH+ne1vnv5jhoOnxJ+awTBLDJy89Ec1n23PAQ==
X-Received: by 2002:a17:90b:52d0:b0:3bb:72b1:2445 with SMTP id 98e67ed59e1d1-3bbbb7d61demr7422390a91.46.1798101228412;
        Thu, 24 Dec 2026 00:33:48 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm12013528a91.0.2026.12.24.00.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:33:48 -0800 (PST)
Subject: [PATCH] md/raid10: Lower the barriers when reshape finds no readable
 copy
From: Alex Guo <alexguo1023@gmail.com>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>,
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>
Cc: linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:33:42 +0000
Message-ID: <179810122258.3849884.1373853974229660794@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

reshape_request() raises the barrier twice before reading a chunk:
raise_barrier(conf, 0) for the whole section and raise_barrier(conf, 1)
for the r10bio. On the normal path the r10bio's barrier is lowered by
put_buf() when the read completes, and the section barrier by the
lower_barrier() at the end of the function.

If read_balance() returns NULL (no readable in-sync copy, for example after
device failures or bad blocks during the reshape), the function frees the
r10bio with mempool_free(), which skips the barrier release, and returns
early without the final lower_barrier(). conf->barrier stays raised by 2,
all regular I/O blocks in wait_barrier(), and the sync thread hangs in
close_sync() instead of just aborting the reshape.

Free the r10bio with put_buf() and lower the section barrier before
returning.

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
      md_do_sync() -> raid10_sync_request (drivers/md/raid10.c:3193) ->
      reshape_request (:4689/:4694) -> read_balance() == NULL (:4703-4711) when every
      copy of the range is Faulty/missing or has bad blocks. The barrier stays at +2;
      close_sync() (:2022-2028) then calls wait_barrier() and hangs.
    
    Similar fixes:
      393d687131d8 md/raid10: fix writes_pending and barrier reference leaks on
        discard failures
      The other reshape exit (MD_RECOVERY_INTR after the metadata wait, :4679-4682)
      releases its barrier; the normal path releases both (put_buf and :4806).
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/md/raid10.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/md/raid10.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 066c43154497..c6ae13374e74 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -4705,7 +4705,8 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr,
 		 * on all the target devices.
 		 */
 		// FIXME
-		mempool_free(r10_bio, &conf->r10buf_pool);
+		put_buf(r10_bio);
+		lower_barrier(conf);
 		set_bit(MD_RECOVERY_INTR, &mddev->recovery);
 		return sectors_done;
 	}
-- 
2.43.0

