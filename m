Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452588;
	b=wNcYHUuQeuFW8APnPXDrnK48yi7+AyRiUjJI8SCMAF2Z81s8p4jnKgY+08llJD5OfIzN
	 iDnd1XPQ8V12p/znYv1fL3uabQCNYNnKc+qm7OImjNPpkV/qz5vxhV5Y6cVDUG9kXwD1o
	 Ib6ESo18RuTMpxUFqwgo688d4zrTXYHZaeuXizRqspEM97jKZEOacMgLKj7l7iUiGVO35
	 5bfViYwWYfTXJ7V9OPzl4Cx4+eygH8GQxkox3qWrGS7yiuE23z0WDWwGhAk8zpsnyjENU
	 i6WAmRy15pLpVpVC2WUsb8+VEhE7sGy/GriMCQUWXvL+pIXvMJ/ZXIBEMBBrsf8aVMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oD/S2arIGYQrQ2mqOnH+Ce4Qpb5q0Ex3AlEL/N8822w=;
	b=ogUzypFmzDAEC2YTyhEFyLZqQVMco2uQAmsjXlLvlS+ByiYxhFnwLvEIya2v2hNisLrk
	 PPmM2NdAVRFyA5J5bw3PVs5B9ubJIR5DO7dmCXyn4GFDgc1IE287Bi5ROcS66RTsRKFCY
	 pAJI/XN3CnBKV+mziskiDUYl44OsbuQSFfL02UBeTais1yOayzWGA5spECHzRCMDdeM8P
	 6o6N0KOl7niiNAQqjREzSPHuWWO/k2wk25vv/wANZ7lmyfm+Na2qjBJPnD9dnsAyYGzKL
	 BcRxSIM4/8oQJeegm4TBOQIR1273GNpWuarESYHGZ60I6B2NnMaYNmL2XsWZy+bIBrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d62KCc11;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A384A606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A384A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d62KCc11
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-170135e43c7so3935155c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452587; x=1797057387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oD/S2arIGYQrQ2mqOnH+Ce4Qpb5q0Ex3AlEL/N8822w=;
        b=d62KCc11AQY9Z4M8jzzqAGVBQ+bfSUgw/Tj0ODMiPTuBY0Hu1T4YqDSD3WXG6xxvC9
         Ucmzz4hMn8Y5I0eZBEEiESWUqblnh1zVxxT3itCRItrMHm9ipD/N49pNmzJpoQQpbQNf
         06mOH59dM01mdhb4ZamhJTyMFD35b5DU8eSFGhYduGhYB/g9alSIZe5Qe8Wab2LpMKXe
         XJ8xQf4od2WS3l1hz7Mo93D1rGl2yU3/OadXTfwLX74L05T3M7NyM+gCm1OJ9eve4g9A
         XuLmxUcmJTrofLYttQdnvF9jrsuqPrhkO8pI4BXTqs62GOaqZ5JwK7sJJVZ9VOZRn+Lf
         I3sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452587; x=1797057387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oD/S2arIGYQrQ2mqOnH+Ce4Qpb5q0Ex3AlEL/N8822w=;
        b=sYYAd7pdqtQnQHpjl44SluRoELRTqTWlkEjv+WgTTp5lA0niVXEtdu5ioVeSIEi2yu
         muO9wDdBFWXqi+yQVJ2szzvoQVt5l7CH6PGdTS9SNvME0ZbWXTFgIoguRihmvEoGot56
         99XcPMWAfdogWPcQGd+quVy32lUEnMm5Vqw9gfgXKpi4bMm1Qb0NQ5co3TSDTc+dbrKw
         aWIXkZRUI+Wl3MiVDmY1SDJEGrcTwYwe+onxmlXHieda48lxTMnelpWECp6rkjlrTS6y
         csNteRoAzOLAeLf8Sbhtu2lEI1ONiM1tdhAPuE3b3kJaU3mYdLcmiMTCUhlvBLcBnadm
         i2Jg==
X-Forwarded-Encrypted: i=1; AL+hErFvAKv6ro1AvFbD060Uw1PZlpbPbadh5vgj3Ee7741DgnM1yMg7rDPTBvAYPtQ1taCMnaFHjJRHG3pDziU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Sac9DdvuFLlzIr59EgTpCyclm55HBoLlnG6/Up6xPu/jxm0+c
	1sQa8Yj0Iz39OPW19lI+s8CO0vNvyzFcJH0UMg0wAHhZuzGr3J5R8pys
X-Gm-Gg: AZFdTZf+pIV8FpEfrw7Xr7PDW7haqXwGHs/xqix9ZZ2SRLdhosPg+JcXNqZSEa85l/e
	P4YPSYxgCzwvJRPS5JEF/gEw+8WE38qOKFRzTtdxG+q7h2vuauPAaLn5pIRjtzK8ysseddVy3iv
	bMCclaUSflwTIN2RSL80EN0ayYhM2bXKgynPDCFylJxvJxw0N0IWz/TEEECWtNkgXmkIsDrYYpu
	XpJ4G2V6ESzSJhhiwGA/Bg/tpRlPj6WHNOUiQo8uHzoXHZCUjs03zOJ0ZQHutLKKl/qVYTNQA/1
	oBM9TmRzJZufyHsGmSCRD3jRMjvsnBrkohGr4g2soBDP4k7F/5wvlJ5XODdiP0MUrr4IDk8RSuY
	3T+KBy/zphhFDbgT+Gf6TZwVO0GyF9cVfICoamxFnacADj2SxQXUAMaSWxZ6VblsCOuSWmrzVDx
	uiLygBP00nZz5f90WYdlotb5PbZDj+ob19cCR2cEhWlFWp/d6DmOBo3zRTK3wXzAh/szytI9ln1
	Q+AMqMxfOuVX93ZaD/lTpnMKUWbbojisaR3yaUNzPKU5oACZja2Uvw/xEzD8r245rK774gslTUH
	CrxeDkh8YZnBTFT4qXJpvrqEtGef4DgRIvM7rQAV0mjDOtR/JBR2W4Yfl5ZiYUW3jLU=
X-Received: by 2002:a05:7022:7f06:b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b5d711d083mr3646891c88.39.1796452586825;
        Fri, 04 Dec 2026 22:36:26 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm13623915c88.5.2026.12.04.22.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:36:26 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] Bluetooth: fix an ISO skb double free and coredump locking
Date: Fri,  4 Dec 2026 22:36:08 -0800
Message-Id: <20261205063610.2523018-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

These 2 patches fix bugs that an LLM-based audit found. The audit checks
code against the rules stated in kernel comments, such as "the caller
must hold this lock" or "drop the reference when done". Each changelog
explains the rule and the path that breaks it.

The patches are independent of each other, and each one can be applied
on its own. They are against next-20261204 and also apply to mainline
(007722b8211f).

None of them was runtime-tested. There is no reproducer, and I do not
have the hardware. Each one builds without new warnings with W=1, and
checkpatch.pl is clean. Details are below the --- of each patch.

Tools: GLM-5.3 drafted the fixes and changelogs. Claude Opus 5.5 checked
each one against the source and rewrote parts where needed. I reviewed
every patch.

Praneeth Balasubramanian (2):
  Bluetooth: btusb: Fix double free of ISO skb when reset races
    disconnect
  Bluetooth: btintel: hold req_lock when triggering coredump

 drivers/bluetooth/btintel.c    | 3 +++
 drivers/bluetooth/btusb_main.c | 4 +---
 2 files changed, 4 insertions(+), 3 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1

