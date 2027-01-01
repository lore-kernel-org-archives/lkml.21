Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806207;
	b=YUiM0zaURfLh2UIhDNdTlTPefkSbm09Gw6xBEOLjdFZU+tNr8rVy62BlCuDq1OUOxYeB
	 3zjzQU5f9tr9RwmyZNkZwxVkm2h5kGLuRnwalHk/dE6TzDS1svtuoYVspwuURBiVW+P5r
	 s0nl/VW6RkJajS7aJ1oEVsG5WLPRlEYKaaBtQOHpwwqeRB44xRqV4Oyfm+plK1n2K2GM+
	 ViLBe9fIYKGjcOtgVaQf7dzxZmK97KLPw+vNFU2EktpRMFmeHxFskL9mz0GIcdkOAqVH8
	 +2vDHtE3pEgPBeMNe5P1kedxDqOESZw0ccFNRFRg6xocoEebThwpvRSmWK279B6vzFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a58U6NwUcuPhXbc5uYlWHdAxFlM/mZAb6EyGHGFPohs=;
	b=QQ4R7RMLcZxi7IzeyapeOZOhm/25rMpDkHv9H+K2tTmic99PnI13GUF94CMHWjjIzRl3
	 xehhIIzesVI5CvmgNGWQU8t/e9lisB5yK2EXD+dkbFBb51iStj6tHcy+srLiVl/epYq9Q
	 YLvSA167dbFow55nbBIbmScshnEC9oskcVX2vjD6UnZRWmvua/QeSXPIqNUaOI8S8Mxth
	 e/Kv3OeIOlL5To5qqfNpsi9hzGpwpZXHF3WVQ5tzd0LElK5CUj2coyUI6FmXqyjawnMRW
	 yYeXhc+V7UPmbGOqRruDe6tqZJUeMpR4bb8vxMPvD4G8eZVONc/E5CBMTmHVYM3w4CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jpp9q4lb;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AB8606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38AB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jpp9q4lb
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso5714639b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 04:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806206; x=1799411006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a58U6NwUcuPhXbc5uYlWHdAxFlM/mZAb6EyGHGFPohs=;
        b=Jpp9q4lb/N2oloQEjh35p/ekqBXR3IeeaW3iLsX+L8aE9Mdo8RJu9Cc7UNtfS6O0Ef
         ubqSjN4rERh0+R+RQXvXmjGeePWcRCvtIRlVOB8xq6v2FDxTO/hWbyFIU7XPiVyemSY+
         M5N7jwGzXHqkBjmfvbIqyRy3JdZCyhhCHylwm3WZqur/U2BEoydYhrPbWMiA/GMsovLP
         hnkLnpwUJCa95Ria7r8v1KzQGpndW1s4yLjp0WnMXcdKXmuBvt6SNbOGSnp6igFkDtHA
         HOKfLbDmcJ0HJvlSNuWNqI0RlOml8ylvtohbU7H+6VCkxZAzDkqFnaRARTJ28h2sdsG2
         305g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806206; x=1799411006;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a58U6NwUcuPhXbc5uYlWHdAxFlM/mZAb6EyGHGFPohs=;
        b=tHVQGVDFjiQahe4gES87NKY7zsxTqTk9PvOdivrtwr2wq/wWq+sR53tTEnKF8FgPLX
         lC/Hd+zNRACTMESYBJnT6+fKv/S04NFR5YGQcHTXaxOzR90ugTN9bZokkm2XoMI5Y3dl
         6KlqNtlt2TBhRR702udwHn3xLnCHoAl1mMTxUE7BiwcD0xSN6AfzUIcxCo4BkwCKmVyM
         TxKMkN49LbNiqFvuydvYyEMtQUbSQSQjGojuA0+I/0CHfsQc54C2eYDYLBcn/qcM4D2g
         AeZ8YQR8lN4uGpmVGHm+NG7XEJBddLxZjA6WxELkX+f0FGq9Bege8mOavPu+ZwPKJqhI
         tiBA==
X-Forwarded-Encrypted: i=1; AL+hErGZdH/vDO0OpSJpM/OMN+Te7t4ITpkfu4UL3g/UEXcZ1uZ4cu6F0pA79dcNlenm5E0/TsdMhXOyiolXTdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcUSFXPvdqKqNg4+19an59xVgiburpVRDNcDVghn4erdww1wGT
	FR6u/79iZlXOPxbbGJDHokVoEEfCk8wqYhEoptOKBpnkzOgTuPMWNDE=
X-Gm-Gg: AZFdTZch8POGsrL85HwcIcW9nSsSfpkWEwfZlaKCmGCKKhcAK8qBdcqbkCcfgumHFjw
	0TLvQEU3HvTHTgBuauqUXxjVvUURSAeu28008hc8d+AVrwmJxYbMbdRi+1tnPCuo3cLasSq2VV1
	B2rcpw/dg8YABUDsOUUg/tkmRNUj+wmbGb3jcCP9HreUny0ixEKSxqQ2vr+fBno9bv2t9o+sArE
	UeKEytq+B1aQm9Y8dMuVHPYlPr9BAywlJxlQXLjkbTBsdeoqOzBmU/anU0f5M/SAoa7fQPyqmCa
	v03NbDz6qMmxkM/nhvRwCb7+0hG0sxFIPACIP2NnVm89OMM2UEWPpNrrCMK/jkBB6isEXa9uZFa
	GrTGB6Zijb5OCAPASrEmPtYHFSL3gx7uVZFpxuHmK1b+ETlQcFl1KrYIujb1VUotnl2YSXvv2yu
	mgH+7gf4DX6b6tmhCld2mSffZaUKHZ5BgkuxHWaU5zMXbEQqJRZVph5i3oyJHNH/6akSgUt0A4v
	18gpK/szm9tOl+D+Se7Rpe7X4tpwUy46tzM7mT7A3rEHbtFHFj9yPARro8O2iAiRd8MY0yvIfAB
	a/FPaawTWl8/vaHLjV64T6NNvDsMO6uQTPwK1iQbuPQDRhvHHCjNZ2eFTftbfw==
X-Received: by 2002:a05:6a00:1708:b0:8e0:632:bf4 with SMTP id d2e1a72fcca58-8f274c08aabmr25274978b3a.3.1798806206493;
        Fri, 01 Jan 2027 04:23:26 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm29075211b3a.21.2027.01.01.04.23.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:23:25 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] accel: ethosu: Job timeout fixes
Date: Fri,  1 Jan 2027 19:23:20 +0700
Message-ID: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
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

Two fixes for the job timeout handler, based on drm-misc-fixes.

On i.MX93, 16 of 45 job timeouts hung the board. With the fixes, none of
210 did.

I made the timeout handler wait up to 30 ms for the next job to start. It
cancelled another client's job in 22 of 27 calls without the fixes and in
0 of 29 with them.

Tested on U65 only. The soft reset never failed on the board, so the
fallback in patch 2 was only tested on an emulated NPU.

Patch 8 of Rob's v4 series [1] touches the same function. I can rebase on
it if needed. I can also send a reproducer in private.

[1] https://lore.kernel.org/dri-devel/20261029-ethosu-fixes-v4-8-4aa25e22578e@kernel.org/

Tools: I used Claude (Anthropic) to find the bugs and to write the
patches and tests. I reproduced the hang on my board, reviewed every line
and take full responsibility for the patches.

Nguyen Cong Thanh (2):
  accel: ethosu: Fix race between job timeout and completion
  accel: ethosu: Use a soft reset on job timeout

 drivers/accel/ethosu/ethosu_drv.c |  2 +-
 drivers/accel/ethosu/ethosu_drv.h |  3 +++
 drivers/accel/ethosu/ethosu_job.c | 18 +++++++++++++++---
 3 files changed, 19 insertions(+), 4 deletions(-)

-- 
2.34.1

