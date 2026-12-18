Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554973;
	b=t2y56zyq81ZVhs1EPvKzdNUYWWp2m7ShUpqNvXZnxtusDRK0+zp7e0B6btDCD6yWLjXh
	 aZRsZMhPv+XVmrssyvKSXePr7y8MOjZY8V7eXXVuf/Ksz/1sbt4uNbVVKENQ/zh7DV7Cw
	 3TewQ+lOPsrUlwQJAebPqdFmkmp7KyqRvjqk6pRG2zRRVPZcxAV01b6CC1EGTgGU54w+3
	 DhtbWeG+qV4c4VbV/r7gBHlxzBNrIUf/cel/QzvpPFMbYGCYj/VwzozspWsGnwhWt8wJo
	 JWhHTW3uHDAJXHn5rvyVJTN4ZsucIPK8hlMdXxXDQ31HKTHIm9IDGY5RK5q9hJhI3yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pMuTQn47oQzOC9mkGG5XATKzTGrGCOaQL54kLrc6LDU=;
	b=ba9jynA/WHutCgACtRMEahqVjGs7qQ880wBjg1e1ACTGI0PROpMb2z6F6JbQBBrx2i/l
	 nvdV77Ix8SXPbau3Wb1HL5qTtucPIvYgA1nM6in96AEv6Ulpjaim1AsDUW9IaQcgD42+G
	 TYMM0d46sxKxAnlKsNCANWWaa8bFHhe/d18wEHOOMPWBzD9LbiB8jIa0D/aXY2CKE+HiY
	 mIrx9VTXdNF6BDpT6UQE3g4BIiGRGTjQPbujpDkmWmX9GSmN/XPomOovq2jy7QcORTRXN
	 C5yMdaYI1Agv/Aw52YHo9Ew2e8B4lPtzuYd+Jj1PMZm1txogH+oq7cmJfnw7w2YhPjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iwRck/Xg";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A06606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A06606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwRck/Xg
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a2dca7d39so2128749eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554972; x=1798159772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pMuTQn47oQzOC9mkGG5XATKzTGrGCOaQL54kLrc6LDU=;
        b=iwRck/Xg/zurox+uzhOyY5T5U+Ecvo56WjAxntmJYg+lSTcaqLFgn8H0Yp1hZxsCMT
         FNCeOd9761oIMK+9Hk4DYtx0YYg6ugEBmwNvxIK7zHxCUaJcB1RnELFiIWNMqi7FPQMM
         dfx7z0vgWz0WZuGr8UZuJtmX6+TVKO2qsZJdv11TIz9NFk7h/IwHjbGVY+BMPXA4sgaL
         kIQDLD6KHGEHjOqS6bjhxk/ju3anFdLyDf/bt3DdFCGg2OV+GGVKsA5xSC4bgAeI30cd
         H28sBwzVr1zG3ZiMGjsPZG+PtbRpAClLo7bcmLLZHs0BWPJomab/tKA0UyjBftAvzT1o
         clGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554972; x=1798159772;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pMuTQn47oQzOC9mkGG5XATKzTGrGCOaQL54kLrc6LDU=;
        b=fYxEEqeUYShHsORZdVPcMdUE3fIl4NEuzVNFmk3nZWb2ERTn0bZGu04APYd/C8ohbT
         EY5NZa7PDuKINK0BxcG3cSCF36sr2g8B0qGR+44TzvfFmZL76cBM8695rcGOr1PaZUak
         Z8HtRr4vc3VMInqRkfchK5pe3VMyRzc+RQSLtKeY7IkfAD8LJf6Bs9hRYxcCul9yy6FV
         AnoMBMAC6su3q61indQPSEK+KIvvpB3qHY5k8cPgPzBzC0gzabt4pCMFxwhbi0nbNSpZ
         QoGKY5Mubqfs7BbolXAXzQjjeCQYirtcsB8aTMIiPXa3RUNnP7lKeF/vXgbNf8h85f9t
         Fv7A==
X-Forwarded-Encrypted: i=1; AL+hErEerww9WucQHT5775Sqs/eWvdmuCr01zl8b8xrVi9UZLPYG/mTtZxoz9RoxQXgA7OHdobeOFbPKz67tkcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHBSdPw6eox1WASjIuQgfclJfHL6kUvzkccz5Jpx944klBGpyR
	Cu1jUGihff4CL7m1JEeBi7Q1VT1k5/4lwTpyTJIiEKcomUR3mpMK4Utw
X-Gm-Gg: AZFdTZcAV8KYr+Tp+fQCO4ZHJjVLghJs1cCbcCx3tiuvhkxJYHC/bcFzTSLXPZFDdF9
	5tPjSqet5m/FjhwYAxDR+yF37E+lAisZevbVWTERPoOdiajjo6SK3Lu/4ALxd7Ks67Khbj9fZkX
	aW904a8vFwcq9lXey54hKnBIntmSMriA2PDNSGo4wru0h2HVP7X9P6qGkLKEIUslMFhTpKNdNyF
	YhLyeYwI4pWzdTRivpa/Sqo1iEZryj9+/UN2PNlGoj4yzFPBSbB3xrWm0NelFYkiJTcl6d7qG9a
	4jAVmovleXX585tl0/Z0dDfil0Hraif14k7K0zkdekZPtyTgzpVqrluGqYhk8JiEvopI2aEd4HQ
	zDbH6iS2PTuvo35gQ46hqhsLiTH39jWXGhGttZ1kMPA/tq59JQKOoAKGfKUZGgOCgDhnJxiRNR4
	ZCNw8EaiPMjBk+/6UYRtdSUPGRVoeEXsQra5nNRGsVTzQL+C44mI7vLq9YJksmjO9uagczb3RDE
	hXHPtmO1tXQuiaX6ZeAP786+FO+4Nj5zdOt0Vdx+hLthTg6Wzz12/XBKETGlfVw01S/SUeqRt6+
	0aXbV7EYn7waiz+34MyDt53TGEKBILc0VLJge2vegDEyrFK8BA1s8PxrezqW9SdIpfuWK+rxYpy
	3NSWg3b+ApN1nzWyFOwYHSLC3p27/oF8/8/Er
X-Received: by 2002:a05:7300:a286:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a7266503fmr4085572eec.30.1797554972376;
        Thu, 17 Dec 2026 16:49:32 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:49:31 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/3] media: rcar-isp: Fix ConfigDMA buffer overflow
Date: Fri, 18 Dec 2026 09:49:11 +0900
Message-Id: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Hi,

The bounds check that protects the ConfigDMA buffer of the R-Car ISP
core does not account for the 8 byte header, so one address/value pair
can be written past the end of the 16384 byte buffer. The number of
pairs depends on the parameters buffer queued by userspace on the
params video node.

Patch 1/3 fixes the check. Patch 2/3 makes the check in
risp_core_job_prepare() use the same pair size. Patch 3/3 makes buffer
preparation fail when the buffer is full, as the result of the write
callback is not checked by the rppx1 block handlers.

How this was found and tested:

- Found by reading the callers of the v4l2-isp helpers side by side,
  with the help of an LLM (Claude). The v2 changes were also prepared
  with its help.
- I do not have R-Car hardware. Checked only in a userspace model that
  compiles the function bodies of risp_conf_dma_prepare(),
  rppx1_params(), the CCOR block handler and the v4l2-isp validation
  helpers, built with AddressSanitizer. The new check in
  risp_io_params_buffer_prepare() is mirrored by hand in the model.
  Without the series, 171 header-only, disabled CCOR_POST blocks:
  heap-buffer-overflow in risp_conf_dma_prepare().
  With 1/3 only: 2047 pairs stored, rppx1_params() returns 0.
  With the series: 170 blocks (2041 pairs) return 0; 171 blocks (2053
  pairs counted) and 756 blocks (9073 pairs counted) return -ENOMEM,
  no report. Calling the writer directly 2047, 2048 and 100000 times
  stores 2047 pairs each time.
- Compile tested for arm64 with W=1 (rppx1 and rcar-isp).
- Not tested on hardware.

Changes in v2:
- 1/3: Use named defines for the header size, the pair size and the
  number of pairs that fit (Niklas).
- 2/3: New. Use the same define in risp_core_job_prepare(); a pair is
  8 bytes, not 16.
- 3/3: Drop the overflow flag. Keep counting in the writer, check the
  count in risp_io_params_buffer_prepare() and change rppx1_reg_write
  to return void (Niklas).

v1: https://lore.kernel.org/all/20261202151718.694973-1-hyeonjunhong330@gmail.com/

Hyeonjun Hong (3):
  media: rcar-isp: Account for the header in the ConfigDMA bounds check
  media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
  media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is
    full

 .../media/platform/renesas/rcar-isp/core-io.c | 19 +++++++++++--------
 .../media/platform/renesas/rcar-isp/core.c    |  8 ++------
 .../platform/renesas/rcar-isp/risp-core.h     | 12 ++++++++++--
 include/media/rppx1.h                         |  2 +-
 4 files changed, 24 insertions(+), 17 deletions(-)


base-commit: 62dfd7c0e599b6f02392b117ee77a070796ad765
-- 
2.34.1

