Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958307;
	b=aw18NedO0V8tm8ig4MDb1Vloq0k0ypg5oE/4i8yn4RbAcGs5g7vD63C6MiR+4Ca9CbY4
	 ttmF6A8igY4cc0XNgGP9+o+EmGJj2kbhXqzi/NzDZBdRS+P6VK+za4kcLHwExuq8F+X1j
	 S8AHFNQ0opGEZsvAs+GoYWIP9d0iqjShk1qVjcazMCh1PXHFaMBGMA1GG0coGp/mjYiZf
	 9ztS7v6TqNn96roI0bVjWOHPCt+PHm8yLrwq6q6yQliBD3YCeGG08m9+R+C4pFvl9irRQ
	 eJLmtS959uENQrZLjplEV2myjNxY0LJtlrw+lUPhnfqOZ6JtilXl6YIPRErBdRhzFCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Yt6h73zJpWBk627ZzVuUr5lCbmZNxxbSQMi9Vxbrdw=;
	b=FaSghJyug7oOGQcCFSRoD5onbbizgHLlwZmxSiRP7s3TzPuC7O0men3kGG0Dbfc2LBcN
	 WSXXFftBK3UPmeQHQri9Vbck8Pzvs/+HrROcpBkXlCwmNKSf6QhOveVfQU3DeWo5M4Mnd
	 oxF+V55JAbvLBZaXRNKdvcnHHv/nxitsd9KhSNa0nALvn8U2ZBAtFR4cv+XvrrtmB6E34
	 VsPXd/yCo4+EKucFhhEaKXkMtz+lKBNffbUtk8p9WiAyPTQ/Eu6caW9/jC9FKrguW7SHQ
	 tWoqWY2xhtT3mR2N3HNI8H0YeMuC6Dr5ti4CE8x64zVb/MZF+4KGznlNuqVKVaZGwpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDQ8vYDB;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82082606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82082606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDQ8vYDB
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso779294a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958306; x=1798563106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Yt6h73zJpWBk627ZzVuUr5lCbmZNxxbSQMi9Vxbrdw=;
        b=XDQ8vYDBBa/DDjUzBM+C+BzQYkv/Jf2ZQPBJTcro3rjDYoxE6xOqShrC+/ltbMsxDo
         plJULBixNljdQ28Avls3cScR3SAWr2TTUTLP7XlMzOGiRefytAS4NdRXmYBXDWafZdRQ
         C6eyqL17V/aGGhR/q5JpHHsqumzAwbvCvQJmHmFLzeSVOs4Oxm7DiVdcL2//Yf8Tnhml
         hK9ndPn2B/dTRrTlXVvnpsXtaLWPFqq4ITang9XKsFwBfLSSWRvDe5skFW0ahGFZFsy4
         PB1i+C20pV8LCChrVBLwKMbBwpuCAKrxCY4gT026s/O4JL++W1tdzltOQLELYsKx2Qfw
         rrGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958306; x=1798563106;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Yt6h73zJpWBk627ZzVuUr5lCbmZNxxbSQMi9Vxbrdw=;
        b=ozDas9VIktt6FOASAT6d6Z8m5TNqQR8BVK8aXJBoWofST7HPq7F9FTylggRCSji2A2
         hzhUByZDBTK7IWtPthDeRsjFYYmPP7XNW0BlM4s9mQakk5nFKQHZKfpCjlMInJUW2MoZ
         HpkSkgfCFpJ8rb3EG3Z59fnC9YoVzjRw0onxvFdkzK0OSp535cN1CPmudYwdqM77wuLa
         Lvg1m/dG2eT86kh1378c4hUwA1oHRSPACrxvM5BCEgorXJUAUcC0AsYPSaxY2FHQv0BD
         gq2Zl4JhnABIRVXmXsBCFkopK4Errqsr4Yy2oo/7dmTe4c4vP+ydS7y8o9Dr7+9zD7Bk
         Sjqw==
X-Forwarded-Encrypted: i=1; AL+hErHWsxSV38se0Cm9BGm6nukVhv/dUcfIjRlUEShNbXRTLwhUh6S6kGiS5JxjUmnDo4XDkl63IEsChcIP8DQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbNn51Bz8t4NA5As56wJaGuVWRYuhklyOdZ53fW+ZeOKxc0kAQ
	H1b5dW2h1lTScZQQx3xOssXGAeef0LksOagKenTDrZLu4sUkmLXklGjS
X-Gm-Gg: AZFdTZc61nR1DmDS/xBBiuEpIxRM7Wee8SgsjqXnl5QXhuIjcrpHsuu8LFCbaW5So7B
	ocmPDs2Vqw5Qft4KltJQALCe9WlUI5VFqnC2j0G5vQdso66M6K9+laasdFvP7hR+KR0aBewvsSC
	6/nNgE3hfiQeN95HiXFg5daF3+MebFVU5G/n/FOtl5aeCfMNIA9ug10HPG6Gv3QznsoSG5FKGH2
	nRf21We9XIeoy3ZfAU5YAmH0C02XbhMOr+wx/PM8+mb7k1gZsmbMS5m03Q78bnqXRlFJ+sl0Wsi
	+qXZAkk0+4dvaxOTr01+kFa26YWZ1d8VNaiDF+g41dNwjYWuU951I9ia3S8bdWKnOK/iCapb/4S
	XZaqaG5ojOsTC2xkWjzmFszCewG3o7y8c6AON+BszsrlAoUYFVDu2k7z8Biw7B/svEpm27fnuVV
	kOiPZ4qTcvX9qBIwjvgB2TtQXssnXq+DfVanR0E9gN5VUJn2UeKv+b+0EG4VyqQ4PST9ez7Pcjw
	y0Xvxkq1TNIoR5ot23g3EebbtWtNbfQ9ZlynDZY8gIEi/ygFHWV0Kt16L161jXpIr7HvXvv/HGO
	IIRF9Rq0JYwTZ3n7F+dDTikMttruSrWmQZFxEc9RS8A03CO8RUQ+EykMn23xpJK8S7D0v7GEigk
	cSAL5fgy7sxwd0oAEDg==
X-Received: by 2002:a05:6a21:78c:b0:3e1:4fbc:5ce9 with SMTP id adf61e73a8af0-4306c3788bdmr2797647637.20.1797958305848;
        Tue, 22 Dec 2026 08:51:45 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.51.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:51:45 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	endrigo.pinheiro@hp.com,
	filipe.rodrigues@hp.com
Cc: zhenwenliang@google.com,
	meatuni001@gmail.com,
	linux@weissschuh.net,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/4] platform/x86: hp-bioscfg: Fix memory bugs and a hang on unload
Date: Tue, 22 Dec 2026 22:20:36 +0530
Message-ID: <20261222165040.276740-1-punnaysharma805@gmail.com>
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

There are three memory bugs in the Secure Platform Management and password
attributes of hp-bioscfg. The auth token can leak or be used after it is
freed, the password can overflow a buffer, and the sk and kek keys can be
used after they are freed. Most of this happens when two writes run at the
same time. Module unload can also hang if a current_value file is being
written. Only root can write these files.

Patch 1 fixes the hang. It has to come first, because patch 2 takes the
same mutex in more places.

Patch 2 fixes the races on the auth token and the password.

Patch 3 fixes the auth token leak.

Patch 4 fixes sk and kek, which Zhenwen Liang reported.

All of this was tested in QEMU with a fake ACPI device, KASAN, kmemleak
and lockdep. Without the patches, the tests show every bug that they fix.
With the patches, those bugs are gone. It was not tested on HP hardware.

Report: https://lore.kernel.org/20261126023542.4161884-1-zhenwenliang@google.com

Punnay Sharma (4):
  platform/x86: hp-bioscfg: Fix deadlock on module unload
  platform/x86: hp-bioscfg: Fix races on auth token and password
  platform/x86: hp-bioscfg: Fix auth token leak
  platform/x86: hp-bioscfg: Fix use-after-free in sk_store() and
    kek_store()

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  3 -
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  2 -
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  6 ++
 .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 61 +++++++------------
 4 files changed, 28 insertions(+), 44 deletions(-)


base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
-- 
2.56.1

