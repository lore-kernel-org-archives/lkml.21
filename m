Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664467;
	b=HPFPi8WZeLCqRY90VL9xsyFJPPQPCMr1pPxjX1MgmghJh6Nv5fFJrjE3QzTke/lsy6tS
	 ZEvp/aCAUuw3NHEyePvMS0e85a5on3swn9vWa99qljkOGKy8rLiY/CAJKtXEFwirWmVjT
	 pcpEnhUHtdtHrjnTT1UxSTT0cfTj8CqBaLTQJT5Z5PrTWfVVKHhPhkMboPnuBvM4b1o3l
	 SlTvmtk15YejmffsHXLnX0mbG8cbaVwQnIFvmnBf3CTZLfK07jaBC8R3/qNbR4L1njeYK
	 CWqIYq+JrLBAU9oHJwb0HoublpcmyaVpDi67KNe8Wt3+VCz69UOXn1H7BNhgkcGfYLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WaBTSnj1psp8hJvjXd/OfPWqTYQ2pUy+ufL2znxl+Bo=;
	b=oyuSIn7PeD04EE1bfIbyGeJoZLwBgV9kolHsNsoG2m8URZUIkqZz7+UIgfRb+/uca5mf
	 Z+s90D7WdILPeNLjLzXrl11FYEqBjBO1IbHFB2tVgR95T5VInnDASTHxM3UrpfxqTJAyb
	 czPzbJvHZOjkmkizeA+qXUP+VT+akhv3je1mIPGWWdVpFd7+UJic7RT+nFW0i2QdWbaAM
	 B6NIxuveTtZDdaPOci5hCmm6J+vNFHD/VGdgORFPokQ1z2EX5/r5d73bJV7WeSdyJn3qJ
	 Qqzq59tMs+7ycwNxR37zlo9VZ2Ibm/4usFA7pdZHbr7tIG/x6Q4Tw55Nk0nGyy8fUcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=edera.dev;
	spf=pass smtp.mailfrom=edera.dev;
	dkim=pass header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=YuZ9DrW8;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E48606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E48606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=edera.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=edera.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=YuZ9DrW8
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56070770cafso60517011cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798664466; x=1799269266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WaBTSnj1psp8hJvjXd/OfPWqTYQ2pUy+ufL2znxl+Bo=;
        b=YuZ9DrW8bjY1EWPKtZDVJxj/7X1gj2Xm/plV8J016t6UpE/kwhpdxnSYkIWzqvocph
         GJXHVH6Qec2b5NyBdriu6vSVX7KzmV+oU3Fv92j7dqp4gFwAcfJlAhHikiWGBXAl/UcD
         GfFQykUu/L3P140tTJ80w4OjyRZZLWkvAljnZZDepFE6esN/k4GtjrpoEt5SFm0Tqnqa
         0VCPBzRt30NR2WbfLYYnWOhPU/btCZ9im5qwZVmR0hOSNGGMO16DPPNW4DEV88athLtt
         k+paGKmHtoRnfne6SXn/RcwSflG4npo/AO3xcY3AFkMi2o/lun18SAsP1c628iDf5S6Z
         tIgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798664466; x=1799269266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WaBTSnj1psp8hJvjXd/OfPWqTYQ2pUy+ufL2znxl+Bo=;
        b=nYlq6aedT3abSgxHEmFjtk15FqjUy0dcKVmTqPvOyy7pAkPNzNBBTAS4R/Bx3t/X6a
         Hgu3kH4/O+AFD08OMy9RcWEENX6q+QUwJWR45PcnEfZqOp9rrGWcNMCGQ88buZ+BX/8e
         ODQCo2uwlIX3ga8reek7yR7nhT6HFZ4fzRQOB0pwywG61HTqZU7/6WPhuvtvC+otzKNt
         ne2kZItd/coBC3rmEs8wVP9qQ3VHlKXDgF6WstlL/5dBOiP1HYCdn9+02qmH3cLowkt8
         ukuBUKpTIpffKA5OphMxhGfCRWIJoRby3NxKZ7OtdyAygntiKBThM7y9h+gwXKLCbpSS
         gmJw==
X-Forwarded-Encrypted: i=1; AL+hErGm3N7gwlwJatGtvgrM4IE/8Kit5jy/WchNJrCcvUX+f2r60YlwBdXkeRVk2smlR0fpEIUWdb20n/Zu+TU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOv9qwdV6y5kFCYXTVBwiv5p5Zf2xvPPgjt7nWdSc52FMKPnFB
	x0BqJgLsoxPqrfVMrxrpO4kJ7eMAtwubvopPb6Upo6Hv3LTEfrGUsf694RRzqXAqtyQ=
X-Gm-Gg: AZFdTZdxXguKAA6SMjFBhLouLkKmaCrahqmHqex5flKGMxA9sdTG3ceEcNbO/syUbp+
	rWAg3EL79QwYA1ciiVVMctg1d1Fg2WF0hxD4CMXn0/3AIY1N7rJ/bI0yKBnsU2oFLujcgb6sUT4
	rvJo0zJ8yrc97CC9bTwFTaYGeyq7gPvXxLH9SommjMpAyEvMJ4kaaB66sb9b2M/q9hjV7EEGRRU
	6Tn8Tr6mJYCz7v/47MQ28oZAVyZh2j32cZmjan33iz52cUzHcGEB9iUVey6LK1O5gv8UVJgBFAJ
	GT6FJFNG0FtgyaM0brZzf4VUK9hTcOme1IN/gXPcI1f9CgcrpmTXE40fAuOaAseCqEXacsgLdRN
	yS/1DTvyXXdbTtaczcAic66OkV1dstVN4DhOcMpUAbfhNktlmYxOh5ez4F7YhGitcjqPrVWOR+9
	ozZs7z/Qvwmobb6bf+esOf6/2KOdoDCTcjf/56PBD860sGejsA32uvgW5girXpOFGp0PKVBh+cG
	RdMdAwiLNpAfIFGf0egrLtTwrJlz/yaiAat2W81VDKzncd80vxw35tKuXCw748Tl5cvpF7iPeZl
	yFVxMxconI8NkIgRW21jcq2C+8uGHRL1GqYcmBaTfxZEFQDmjOPIjCrpvx0p6f/oAqZhRZqbEgB
	Z+sV76fqZisfH
X-Received: by 2002:a05:620a:a78f:b0:954:bfab:f24e with SMTP id af79cd13be357-9562d93af8fmr3874213385a.40.1798664465944;
        Wed, 30 Dec 2026 13:01:05 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm2638140985a.18.2026.12.30.13.01.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 13:01:05 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>
Subject: [PATCH] xen/gntdev: initialize the writeable flag of a copy batch
Date: Wed, 30 Dec 2026 16:01:01 -0500
Message-ID: <20261230210101.51389-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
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

gntdev_ioctl_grant_copy() resets nr_ops and nr_pages of the batch it uses,
but not writeable, and a newly allocated batch isn't zeroed. If
gntdev_put_pages() is called before gntdev_grant_copy_seg() has set the
flag, e.g. because the first segment is rejected, it reads the flag
uninitialized:

  UBSAN: invalid-load in drivers/xen/gntdev.c:833:66
  load of value 107 is not a valid value for type '_Bool'
  Call Trace:
   <TASK>
   dump_stack_lvl+0x64/0x80
   __ubsan_handle_load_invalid_value+0xde/0x110
   gntdev_ioctl.cold+0x10/0x29
   __x64_sys_ioctl+0x80/0xd0

This is harmless otherwise, as no pages are pinned at that point.

Reset writeable together with the counters.

Fixes: d6bbc2ff68fd ("xen/gntdev.c: Convert get_user_pages*() to pin_user_pages*()")
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested on f69035c81d74 with UBSAN_BOOL, as a PV dom0 under Edera's Xen
    4.22 tree (in QEMU), by passing a segment without any grant reference to
    IOCTL_GNTDEV_GRANT_COPY. Booted with slab_debug=P, so that new batches
    contain poison, UBSAN reports the load without this patch and stays
    silent with it. The ioctl returns -EINVAL in both cases.

 drivers/xen/gntdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/xen/gntdev.c b/drivers/xen/gntdev.c
index 385ba47d0..c1bbcc2e8 100644
--- a/drivers/xen/gntdev.c
+++ b/drivers/xen/gntdev.c
@@ -985,6 +985,7 @@ static long gntdev_ioctl_grant_copy(struct gntdev_priv *priv, void __user *u)
 
 	batch->nr_ops = 0;
 	batch->nr_pages = 0;
+	batch->writeable = false;
 
 	for (i = 0; i < copy.count; i++) {
 		struct gntdev_grant_copy_segment seg;

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)

