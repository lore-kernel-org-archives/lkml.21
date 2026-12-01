Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098996;
	b=CpJtE0HIc4QrnnYH+x/6FxTYBod85vNuEfiXtOGAkuuIK0pQqC1FMPVv8+6qOfC9bg3P
	 JYA9yfbyQtpPb3AJzNZWZu0rC9UHxGNiL8wzIP8adAm12PSuMldR3apuu8UNQiCmc5oR0
	 cAcrtyDuuPweDoufbVTT3uvl0rdUR8dF7t5dXbs4347kvr1C6YoLXAhZWnnhJwq3GzhIg
	 lTcY+Ljujm612Rku617TsA03AYNtz7voofqAH05uEd3banT0ZOzCLXVGOBXEPkkLIiCMZ
	 QRlKcwOzBTIxBMJcl4Y/0G5PYebNtsr7pkL7ceIcAoM2DNRyjViTYOcrFCbzeqlJYCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mO4ken+CeNtyAaCxQLwfiR7VYeB6Nq+w8Lyf7TaM+XU=;
	b=h2i2ZupdmHnQHgmnBBLncquh+bobc62SytbpTpEr6mDT1a9e6g1pDyxFoCREjLqxWX/R
	 aKfBt4O8OEhsLw+Gv3D7S9TfwyRINFubvVg6M4zKZ6kHV57VoA3LxlFvVmqtx6N4HlxJ+
	 Z+yAgZukXwEsQwcbk+hdbao5vLrm3//P8WtaJan/GIQHmYYIIHkwPlOtZmSvlWio1bALS
	 ugLxgAAEh6L/EK5QtYKivWOSrGDz5LQy3Z9X11O1ZEro+u1xs/2iAbey9+lUetTC6VfzT
	 qgolcmlmkp4wmExny66YLiQwmg4iZrWfUedJyTOvPxxkmov46ImG4C8X+oBO/iCpfdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKqEcC7s;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABF1606A339
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ABF1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKqEcC7s
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so8692500f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098995; x=1796703795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mO4ken+CeNtyAaCxQLwfiR7VYeB6Nq+w8Lyf7TaM+XU=;
        b=oKqEcC7ssxhOqPbDUz6ZKKM4MnbCrm31MqBvG2fQPsTiMD7a3VmTyBfMO+RWN8iQP3
         wGUlgM+TAt66ZQBmn4WJN6TBZYFa8vxSRtKEvS2Cgpq58lBcIjbRLNJSgDB+aKQzCLIS
         LF3rxB4WFYDF0cZTcl3Nw5XVTheNM+O8o6VDgVmPzTRqof8pL2Mde1WF065m2h1vkZoX
         j6Ed00LUIllhQZyp7yeQ4ihilsrJrY+LONCqIgxPjqmn0RZAVU586LSjqtHXegCgP83N
         48ajws9Md2CDd4Iz2zbEalWucZBhm9YB5w4zet631SvKNRsHT4dN/DDPREuu6dQ8Ra55
         mdYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098995; x=1796703795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mO4ken+CeNtyAaCxQLwfiR7VYeB6Nq+w8Lyf7TaM+XU=;
        b=MWg3LkDc/ctV3i5oJ5BPWJcLesUGGVZt27eWWqXVOU00hj2OyjqVmPkFTA5b0vimHO
         2T41tJv0k3hn64rpNjU3v3kQwQKtV0VOoJEhJdvIlD7hYAsEuw8OAH4YH+XtH26aInJp
         jO9XPg43CDlERiP81HHbhkok7A6gYcB9erjIy5aJhimZF9KY/m2UOeut9op+UVllIuqi
         Oj5JV3hz7WuNGB5+KN5/1sYQRLLDPNLAZQALA7/bCFDR3GpuAZsfvd+V/ukidoTVyZ0U
         7WkCPs7d0Fqh4lWxY9G2D5/FBFVOFokK/XxVJJdb5jJq5jKNiZ1VEQoz7yBmN+MX5Rhe
         298Q==
X-Forwarded-Encrypted: i=1; AL+hErEmNuvQ5n8E3Nrwtc2xMoO7TBW47kKOfGpWGwWBJbktUEwksPoaxL5D5eLIOPzEROPdJRJWNTzDMsHycE4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NXHGG2to/WqCkTT5JJalneL6Nyc8ZFI2yU0fv2+agNGuV3Ow6
	PFPuCvc/eDy1X9jOHcvSIe1/zmBNYoHrHkg9ZV3/oqsy+M+L760XpJMPe+hqMw==
X-Gm-Gg: AZFdTZcD8Lcwm786kXUvS2UypQAildBQzHrkVJQC5inYuoCw2k9jhIBkeZp09cvwchk
	7CaU0mGCAF5RDD9l7BQXcl6S/DROKicCICklIAD+RUGFd/pcPz202dM+R7yy5H9AnH4GXjWSn7Y
	oZyN58PKfX3PHGZVBM6eyr59Vb0uQ7r/yHIYNBFhnxSiptzgvhQ4I93UhPH1x4OQIf+V3xhVTC2
	nRna/xc3hnjDweVn5b/4Y8XUgX0FvmcuHpYEn4fp6i9MsBka6fqI8UO8Ul2rTXnA+cWa4ZuDHuo
	RGWr2CgLSQlCEYb+QU6tkoHaKTsuUAbcR5j8ZFjbQKdS24gy4I2Y8Hs5eZlDe7Rcx5P1arSb5dc
	2/GUS/dBjvn8ky21OC/yVPBbWOZtglAhBw+mqQIE7v6yUn3ZgQab9J3C3Zu95Pk96xvC0dGufPj
	qrA+sMxjJpoQ0uLnSgzqq+kgbuRgeSDtaftdVzHlt5853V/hmQMUP13TF3IgANjyXnF98vd5D8F
	Rk1ruVAKs5Pu3t5Nvog/mpNSstPTpk4Uy/N7aQro6n3zwlcpkDXotzhy+9zgTs2OJhPVgwdgIFW
	L6i5aE2/0T+7nWrTdHUeK0Vqt8YBvxJAKqitYIJIIYAy+b+7ecLbXQ==
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr651192315e9.9.1796098994489;
        Mon, 30 Nov 2026 20:23:14 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm266360845e9.13.2026.11.30.20.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:23:13 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH 0/2] MIPS: OCTEON: two CN66XX model checks
Date: Tue,  1 Dec 2026 04:23:10 +0000
Message-ID: <20261201042313.3010724-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Two places in arch/mips/cavium-octeon check for CN63XX but not for
CN66XX, which has the same units. The Cavium SDK that this code comes
from includes CN66XX in both.

1/2 sets PKO_REG_QUEUE_MODE on CN63XX and CN66XX. Without it, the PKO
on a CN66XX stopped sending under heavy load.

2/2 keeps the second MIX, TWSI and SMI in the built-in device tree on
CN66XX. Without it, /dev/i2c-1 is missing.

Both were found on a CN6635 board.

Orgad Shaneh (2):
  MIPS: OCTEON: set PKO_REG_QUEUE_MODE on CN63XX and CN66XX
  MIPS: OCTEON: keep the second MIX, TWSI and SMI on CN66XX

 arch/mips/cavium-octeon/executive/cvmx-pko.c | 4 +++-
 arch/mips/cavium-octeon/octeon-platform.c    | 5 ++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

--
2.47.0

