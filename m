Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379585;
	b=mzF1+HStOzPZKuBI+nNN74P6oxQJzs/gd7vJTG9wQX6pCGQQ6ttiwRa3lY7JLi58CIqv
	 dg0E/2AkB0AzhOwUtdtetB8EkeBUlnVV0++R9DWHYlITkvBokFkpAl/hpITL8doigQ5Sp
	 1/xFppjxI20u8vuAdX3z2SQ0yUskh5QFZTz3LxknfRwlFNX4nveg1tUE6gI2UmKPRgHF4
	 5xgblHZTs9mfHdybUO3kW8GIT6bZBO0FhSu4f31AIJ5apYzbwZBosdlvlixKVRdLsebuX
	 bk1fehs5IGQiOCoUTM/bqLvc8mOYvIPJUrpx4YU8e7ciNfyXj2jUlKTO8el9DqWuY3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dPDWQyMOWnyng2zpGwFcDv+FNDEhiO+TtcEkuUQSW3U=;
	b=AEcd8AkR+2NHrgtb2PxWc0F+u6HSAAcwWIiKsuTpWjus/vOZNAShyaRe+HLxWuaIS+dc
	 C8c4CFZeaQnY9O4qN/Hiw73gn5W3lYakRjEDLPmju/IjNrfvV1pka8iDWfHgPmNp9bMDK
	 MEExCe1hHfQtGUoMrTLD/XkLIQ4oGkYrM/vDvpl57/n9J15TXIvk/DdL83bt456NtL416
	 yZMaQNTSUNcm0CmYtvAuIkvVFgPsA+yT3KDTJrsXpmnzyXuNh08z4uBt1W0XWXB5DnEeI
	 09RVsYQWfyuocpJZrC2UNkOAy+Xe4U5//+HB7xnLmevmRT4moN5D2NxrDbQ6i+OQ/0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVJCXVHg;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1848606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1848606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVJCXVHg
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b53c453402so646828a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379584; x=1798984384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dPDWQyMOWnyng2zpGwFcDv+FNDEhiO+TtcEkuUQSW3U=;
        b=yVJCXVHgdNUG0SoSx0e1SmBsdaOoJTcX4onQMOzdM+oCRInSnttNEiYbedrFPJet4X
         i+gmeNs5N5V4esXE4U2OU6a2PrE9/faU89uIktzzKxDhnlA9L+qsFxdEFC50TevahS/p
         LDLS7iq8iEpiouQrHHJSojGjmFUezYJ9MPlqwIjRFHAflsHIj9UJWabwSgxJfo2kPDiK
         eKobOo63OoO42bScd2zbWLFEGpDTMTmTnZG0BlbpSVHq7ypmb3lm8DfmS73pCiivW+3T
         /qREU89WCsjMmhrajYmORUdswuG0gDbN4UdO2iCui49Xxz+oXoLLZGXhHK2e9lWbuSSw
         NKfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379584; x=1798984384;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dPDWQyMOWnyng2zpGwFcDv+FNDEhiO+TtcEkuUQSW3U=;
        b=W858UZkg3A6W4r+QmBB6Wo6SS/ish+IFBlzjgKpwui3xohqw6iS6iXX3NHUd40NK4S
         AcsTB6LyIpsCnqCbSqiqms0b+jnbvmn1Y+hXOPIxyvxzmpVq4lCHgSwqyK5aCEeDL3C3
         z6JyTPKrEmDgwV9Tv1cSW0w/fcXHoWrccevUsui2FNDQUmh9IPMHuBvIdTGIX8KICxCr
         gMnHQmOw5Rk9p4FIlwODVfastGnbVJrPUyB9cdxGZiTUipo9mBUbrdq2RT9/zTaLBVtP
         /zClYcdOgE7nX38mWWm8c802DkAKaX86qJaqy/GJ4UF/shCYLhAL8GRozlYhU/npSw5P
         fnPA==
X-Forwarded-Encrypted: i=1; AL+hErGxZQqqP2VbCTz8tWI+SflDtYfw0tCONdhpKzz+4QJycZK55Nr/7xM2kOjLJbiIuHWwN/oE05hEbKsfZXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+LP8ImRuyiFGfe5kHioxX6+8jIf95LLWBFTiM9jO9dvcgqspu
	TaKWWgFHxQqwnY2O/lTL0QJP8aZBFIuDvVrUGw+p+q2MrD/B8YqgFemA6CRyv001Wvg=
X-Gm-Gg: AZFdTZc+VgVPPu4RLTL6kdVK31ALpFfCvwI9cUAnqCNpqrqsHeLN86o0UcEtzhYYhSy
	WNSv/3b7D41lnz0ZglRAXir10gf0VtgoML/pnsqef9cp7gkt4LduFr+T4pgHhvymCG+l4FkAWn/
	5b4rnm3y096b+dTvooyJ4txQY8U2adEqMwpVuTsN0FzoOzUx1PI3P3xYAWkhgHOamGOk4/dLGni
	BHQa9IfjwJyC1BEtw+gplf7Ujcc9a8BBdYeg+24Hfhzqt2xQLUSqABQA67oq1FiqtW8xTDj479r
	5yQs2NcoP8X7oRHGxrC2exAkbg7okkxn++BsTRo4IJ2ZA4lS7RWHHKbEYLLO7a7zO+BlYcbQdDh
	HLVeQjmI5Z9lZgH0odf2hFIgx/5JR/MBT6bt2go/Drfjdv+pMqTW7aAwUxfo5HW9FRDOVDaW1oU
	pKI2TumWJy9U4Yz5eS6ovthh7H30+ckFN80cLruFky0Bcjvre/X0Siy6eMmK+V841i1uiVa0hR1
	TiKnfCNv8QXF/gZHc+TPGADAtBI0Za2ybxI5Uhfptfa2IoOib4OzvdSYqw5cmvwAHr1JeRALpmp
	HnQYRoR38UIoWc15d0KAXJPc5SVsdbVrZlisTV9FvuR5Lyb6UG0F7Ek/t65H5TXtButBvua1T3C
	upg==
X-Received: by 2002:a17:90b:3c02:b0:3bb:7067:14ba with SMTP id 98e67ed59e1d1-3bbbadf4261mr23016861a91.0.1798379584127;
        Sun, 27 Dec 2026 05:53:04 -0800 (PST)
Received: from [10.142.229.87] ([101.82.142.16])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm36047043a91.15.2026.12.27.05.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:53:03 -0800 (PST)
From: Anfernee Cao <anferneemelokc5@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, syzbot+f18b93e4d877e6a4cae8@syzkaller.appspotmail.com
Subject: [PATCH] media: dvb-frontend: fix double put of dvb_device on failed open
Date: Sun, 27 Dec 2026 21:52:52 +0800
Message-ID: <179837957219.61024.16630601865365822876@gmail.com>
In-Reply-To: <6b309af9.cb0b2b3a.6cf20.006b.GAE@google.com>
References: <6b309af9.cb0b2b3a.6cf20.006b.GAE@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

When __dvb_frontend_open() fails after dvb_generic_open() succeeded, it
calls dvb_generic_release() to restore the readers, writers and users
counters. That helper also calls dvb_device_put(), but dvb_device_open()
already drops the reference it took when ->open() returns an error.

Each failed O_RDWR open therefore drops two references instead of one.
Repeated failed opens, for example when dvb_frontend_start() returns
-EINTR, can drive the refcount to zero and free the dvb_device while it
is still reachable through dvb_minors[] and fepriv->dvbdev, leading to a
use-after-free.

Restore the counters in the error path without calling
dvb_device_put(); leave dropping the reference to dvb_device_open().

Fixes: a2dd235df435 ("media: dvbdev: drop refcount on error path in dvb_device_open()")
Reported-by: syzbot+f18b93e4d877e6a4cae8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f18b93e4d877e6a4cae8
Cc: stable@vger.kernel.org # v6.8+
Signed-off-by: Anfernee Cao <anferneemelokc5@gmail.com>
---
 drivers/media/dvb-core/dvb_frontend.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/media/dvb-core/dvb_frontend.c b/drivers/media/dvb-core/dvb_frontend.c
index 0286da57f382..427c52b825c7 100644
--- a/drivers/media/dvb-core/dvb_frontend.c
+++ b/drivers/media/dvb-core/dvb_frontend.c
@@ -2834,7 +2834,15 @@ static int __dvb_frontend_open(struct inode *inode, struct file *file)
 	mutex_unlock(&fe->dvb->mdev_lock);
 err2:
 #endif
-	dvb_generic_release(inode, file);
+	/*
+	 * Undo dvb_generic_open() without dropping the dvb_device reference;
+	 * dvb_device_open() drops it when open fails.
+	 */
+	if ((file->f_flags & O_ACCMODE) == O_RDONLY)
+		dvbdev->readers++;
+	else
+		dvbdev->writers++;
+	dvbdev->users++;
 err1:
 	if (dvbdev->users == -1 && fe->ops.ts_bus_ctrl)
 		fe->ops.ts_bus_ctrl(fe, 0);
-- 
2.34.1

