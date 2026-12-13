Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170961;
	b=MUTFAUstSQxkPflc/gqeCpddBhVHYsD6YU/YjNXAYCcaBJ9I3xXGklfeNYNIkHYsMjRl
	 EdGNzbtDfZ0hEmVkZIxplshu0SMlM6CTY/Pt0bP0GAGgxcBk4m/ckFwta1Q3eywazUm5P
	 LzpRTeWcnhO5ZeXYexmzTvsmMuONlCyQuBz8KB55FLeq1O/2EXZ3/HVfXkIR1VOoh1oaq
	 yE56zlRQRc/tn4Xc3WNgOxcSV+NjCeUJNHYzZXTZrdGvi6MmL2JbC+Zhsow55uMWbiSRH
	 ggXqIOAq/cP8Z3uHChuG24f52Oa+7hSqQ3T0GVpKk+elJafpcWMcLUC97XR9j30Ywpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xIRxOm2eWExviF2DRwFflLrSVaxeJw+rOIBY655Ut+Y=;
	b=Za+GZxU64v0n9UpeUrCckd7P2zsX18638CyvhYFFzyTenIM1BBdPXWR3XjpksHXyuSVy
	 w7bi5B4LV3OZ4lKUbo3dhdv9L0bidIcwtPvZyJWgXBTcXHD7NXEiEZoPsVif47TG8Z4Ow
	 QLjbrDnS1ujGic4le6oDRlzaZpoi8slwjGyVJHv3oCwyR2aKBpJWVErtd06Z6k5vjuKSR
	 WCrtzv8YSgrPLFS2Mt6i2ofviTo+t+zIz5by90mZt3gKWqmx3px0IXx1ol97lvOMHZ72v
	 zLa+etvIu4rfnEzeip0i9f8r5ya2T0MYnXxk7FCv83NkJF23W/ZIh9nLJd+sWbDyoJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjHT49g0;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD47606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD47606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjHT49g0
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f2049ea7aso188931885a.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170960; x=1797775760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIRxOm2eWExviF2DRwFflLrSVaxeJw+rOIBY655Ut+Y=;
        b=TjHT49g0woO4l+zbOBGkUrXNIBRqIVkp9Wg3WScuafEfLSuzf5zpoA07kYwDJw1aAr
         VZMcow3PQ3ru0Fyw+zmvVBgfoCF2CP9yThl8ttkP4WEILAGqkKHH31GCaAudEnKSVzxU
         CuDPSHhAQjcU7h3vU6AdX4u4wTRFUKsOdzDTBoeUI3J/WJ2bE2W7lFFd2s5gwETEVaSL
         pZdc+2zDRTENQFgxv7QwdRvhpvTtbMPGI3KM+QGmkCVh3MsCgD7Hyt9hDYlv4StzpUbr
         1+3FNHAKRUrGI0d0tuvIjQ8j/VCrwegzHxiDstXWAhZWWvt0pPIsIXm9O/61alfjvhl0
         Ov5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170960; x=1797775760;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xIRxOm2eWExviF2DRwFflLrSVaxeJw+rOIBY655Ut+Y=;
        b=oNEtlJVqiAMWHg9RR6b3786uSjHF/+Awaj/UnGfGwnFLmX20qSSxhZliMRsgYbbjDl
         ioZqzMKYxtZbXswOL7fLyUuu7BUL0ql5n+z0oXpT6Z91RkjjpmIhVt7giCWxOo/T+ck/
         DcM8oOwutwqbWxVhb/Zj4jbiaO0VG6mOPPzOE53Uyo+4Mr21TCvso2UVgqBGSY88EeKe
         wmL4PEezc56Ju3JZ1j6nvAMlgLGG708mnzImz/PuJumbZ6L97ce5VLHWeuX6mdy3AfzI
         pz4xM0/rZfMWTDsEBp77NQ3KoWiV5m+RIAR5cBqG9kWDSYfPRMfW6ZhnwhnbCrpsT7EC
         Tcew==
X-Forwarded-Encrypted: i=1; AL+hErFcj8wZanIGHSdC67woikEQwtQJdh+rqVFpcZxFJ0B5A3m4uML/cvZKcHBZYSq67iEKCGKJ4QWmiyTW6sg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cT4ROkL3wCEIt5bXIFWD2gKRkckWA/QmCTsk6kCDDCVsdJwB7
	RCzSwGoMos8MKOHdkkvCDzso/qBFrWFVC7fDkSeZTCJ9vv5PjCLhpOnc
X-Gm-Gg: AZFdTZeyhz5eDk4sAVCqMvRamqMpUb/qMfqhJdaGpfsBCP5/ThkaBNWuy/jrVWwrq1m
	HeqhN6N9MmYLGrfk/UNdPFLNq6WiCSjPB+QbHnFpI++GJWlwAe/vCgqdCD33bEdTluF5KLvptZs
	Z8m187mOIjeHT7pEk7/TGW6FcxmnwqEkoYwIV/MPMuyWytMl4h+DdMqZxqXweebUEEHpfHA7NCQ
	KHtTzrjnLZyY/rFWThOfZNHVIv+caLUxJfRgd65lHqc4IDv1cU78eVMFGFnxP1IcyoCdIe8q8U2
	BHS8qENxbwYG8Itm5GiBy/qgNNRpK89KB19AydwluvPlt6d3N8AhV9eU0PjL/WR+jlbdHtMsBKf
	XBzLAtPANW96mppTED4ZSf+KTXaNdfUoIXV7kESU3to5VK5nXrp5AjKuHsjpX28+WKSKqNitZ08
	iUSz5aNyRCWyT6LcUwOQ6TTBwicAQufDFwea1HoofJPYFqF65i6//UGCFqSyEJkS7RbFTqqXfeZ
	jLSd94S7cVT7l+ZPdhdWXs67x8Mx4t0g7E3+eH5hYdq2YJxNW/FeCmnacXlw25mtzhXJZDu5mnh
	uXQ44aDlTcOeqcfBu49eZ2IMKiAlkmzFyr8=
X-Received: by 2002:a05:620a:3944:b0:949:5872:be1b with SMTP id af79cd13be357-94b003b1b95mr644840185a.39.1797170959878;
        Sun, 13 Dec 2026 06:09:19 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c229b7133sm160444385a.4.2026.12.13.06.09.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:09:19 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: [PATCH v2 0/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 09:05:24 -0500
Message-ID: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ming, Jens,

With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, matching shmem
zero-copy writes trigger UBLK_IO_RES_NEED_GET_DATA and clobber iod->addr
while UBLK_IO_F_SHMEM_ZC stays set, failing with -EINVAL or silently
writing wrong data if the bogus index hits a registered buffer.

v2 (per Ming's review):
- Clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev(), note silent wrong
  data in the commit log, and document this in Documentation/block/ublk.rst.
- Add test_shmemzc_05.sh (loop target with -g, ZC and fallback fio verify).
- Fixes: now 08677040a911, which enabled UBLK_F_SHMEM_ZC in ADD_DEV.

v1: https://lore.kernel.org/linux-block/20261212135407.39d9568643f774ff@gmail.com/
Review: https://lore.kernel.org/linux-block/ax6KXbBCvkezCJIq@fedora-laptop/

Tested on axboe/for-next (181ecfccae89) in arm64 QEMU with LOCKDEP:
test_shmemzc_05.sh fails (-EINVAL) on base and passes patched
(test_shmemzc_01/02/04 pass); standalone repro confirms silent wrong data.

Thanks,
Peter

Peter Graham (2):
  ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
  selftests: ublk: test shmem zero copy with NEED_GET_DATA

 Documentation/block/ublk.rst                  |   4 +
 drivers/block/ublk_drv.c                      |   2 +-
 tools/testing/selftests/ublk/Makefile         |   1 +
 .../testing/selftests/ublk/test_shmemzc_05.sh | 145 ++++++++++++++++++
 4 files changed, 151 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/ublk/test_shmemzc_05.sh


base-commit: 181ecfccae89a50d97cb56ff263bc89a30507c4d
-- 
2.53.0
