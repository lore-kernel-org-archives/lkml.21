Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425330;
	b=KqdHVV1NPIsriqz2xrb+LK6Ny3hFOUHaXzfTFyAhLO4NcaMRap4V+V0KwftNBq0iYq3l
	 nbFwfCGX5opImCWkAQhY5lfcz8VOqo9v3rq+/OPtUOa4r/QueI9Zi8t0uZry7f8emTzbE
	 WM3SaDkrcaDlzeBZ2AoMo/eWcgOz5qHicRNcPM6P1zjbfld4p3mm3H8Xt6bPEbRWWyslN
	 qC69lGbmL+eJxGZlwfQ9r3n3gsQfzisN8dP492HbY6uv+hkifKlDq4foYHA+mbykVckN9
	 FPvR9ROigzOMWehIw1gT6acMD2lAwfUaSXBRckVYnQka/JIHRoN7cdqDLZ13XR5awsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=dJUbH/CuX6r4zjSu+zv9ma8buUxxxB+verXRwGHtehc=;
	b=TBvaIY1HGXgEf0sHMCejJi3KsMoW43e3HBIJFKKV1G+Xj3ArontlsbbIwGv2gQXupqXm
	 Oa2YWs1AUFKRUN5zKbcmqomk5x8bn3I1YSJppr6kORllywoputExEtmQMwwQsEPzASJQZ
	 a4cpUIxmB4ds6NSkPTmHmqMQM0JpXOnHHAwO9p2XW8pKRTGMpFouAS0WZc6kGLUVKOXS/
	 GKVjKH4rwLRw11AjJJKo/ZX4AiS2bMIBOH0xkorn24HSeAqYcSXfmBtzgZb+qvAhFWnSd
	 GwRvB1QAmri1stiqr2D3U0Sj7Z6l+YpLJYvGpBY3HsKgQyCt58BsIvNUIpYFJ74NWrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQR0f1sh;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6058A606A686
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6058A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQR0f1sh
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-716c0217635so1411594eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425326; x=1797030126; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dJUbH/CuX6r4zjSu+zv9ma8buUxxxB+verXRwGHtehc=;
        b=DQR0f1shJUDmt7yZvMGOZv8WgSZtJlDFseOK35KZdBJnz+rxGtH8l8066dq10CdHBy
         zZjj1RCpUeMWgNfz+zzeblRury7aooSxUBsvcm/MajZQSNDUN2KCd6vYwiIC4s9nJmcm
         JfrtqeFablVA6cGbJ4flLQEm+/EcgbNkXoeZTXVPoB+RSIL5dVnpS63YFGXvwPcDBRlJ
         ntd1e6p6Vc7uUlirLEOx859cGsV/jZUCLMf41DETJSEUrX6eIC1r3UaRS96DTMO81yBz
         5V07xYgwtldWsMKyAF9h4pHs9w0utVPUQW3CHNvJeEdcpiZoTi4272IEg8CvB6CmrM0X
         e+Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425326; x=1797030126;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dJUbH/CuX6r4zjSu+zv9ma8buUxxxB+verXRwGHtehc=;
        b=bXUqsNsxlm8BpDhu6e4PDAbDK7Z+hmz70YphiHp4MYiv/G4/TOEc8I2LXMdi+o1abl
         aUBCcjv83TEuhRwkDICzwsMDZgd5iCAqa+2ULzrg1UBqkKgu4eM6++meFYeJG1H25064
         wjXhRJhQdS7zARoKCynt5sF09yl49hxVOw0SKanVk82u5lC/9iDVrD/r44RpEc2m8ZL9
         ORTdbOsnXMZYLndpk//qmhy+sfxUWH3uHTvFW0Wqm40IoUWHhKbf4sWYT+OuPcz8n1ug
         uRhY1eCZctvcJ2yEHIEp70XPn4bnFaf67nDhwvL/LqW0/dhJDwuxB8rlnofQJpnspbVI
         d1+A==
X-Forwarded-Encrypted: i=1; AL+hErEzrPVXyOrVp4LmQ66uhPEX5I+ooaaHa40Pj9QJxPhJwnj2HG8BYpuDZ0xe0zgkvJknR6C3JpKwJbwIcBY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yMbuEopj6Yp6Vo2Swl8kt4NTN1d/3sDcLVAFdbl8w4igaPzc0
	JPzVHBqSSY7F1sP20QPlk4cCld8VwbRMcSUp8oDbUXmlIqL3U3HgbsWw
X-Gm-Gg: AZFdTZdkMeuhWq5+11PdQYUlu7WdVqgNpqvinlbbxG0+nC/zR64HCjup3v5jkmVg7AR
	in/+OFeWXNdcLUi8xRtDnun1g9DO/2Ohv6m6/iYrClB3Si+ZdmxidWVA53ziFbSvw/LcxoTNdmP
	cvC/VUZj24uusjeIBPPzIhdSi9nQaYfI3xWE+akKdg1I5/L5Sn9X88PV12rGOLvF9dYj/ZU40z0
	FJRLEtHxiYxBdlA2OpsMqRGUP6cgNpipyHFGlLUL+ALUmAOwIJlHzKwNMxe22JRseu8hjxg0R/E
	/1T0rK1gLdz6/ZtTyA1evcNykj3u3mzL+/+keXqcxVp1ksjETDy5R0/hKuf3j9daFosnOAyjcHu
	yRgIFm8gN90ASeC8mck3bPztpk5aOWUq8lNphOoXPFrtfPTbU+KfUIWT6RSFeSDneGKYAE1wiJv
	HJt6kxFeXjV519jcIEQxcIYSvKh+5SCV20NkVEZcrJby76NbswF1bFlf7E/Opwrv+VeLJKpOSxx
	EnkVTvmCdh1IdWv8JcpExoNk8K+ZxIa9iW5AX18iMnyM83p4ci4uHb9ho+AZhIQeikAOZVUdIEV
	Ow5M8ZsBGwgsrRjpO///iB9Dw9Y4kC1gBOAeGmv16Lll63b8KWle5ho7vAz1ilN2qLWKDeCW726
	WC5TJnBe7yFguhSLrRZ2py16Fy+zGO3L2V9/gyJuTDv4a5648W1su2zkjhLjNTue36zZSFIXVVX
	FpH6sj2xxUZmiLnTcx2dqMrXgGTO12w9JBRwCT9PL+WB8DpHrz77q3LQ==
X-Received: by 2002:a05:6820:61e:b0:71b:8112:ff69 with SMTP id 006d021491bc7-71bf20875a8mr2249261eaf.37.1796425326146;
        Fri, 04 Dec 2026 15:02:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3651726eaf.3.2026.12.04.15.02.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:02:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v3 0/4] mtdchar: keep data and OOB aligned across ioctl
 chunks
Date: Fri, 04 Dec 2026 16:01:57 -0700
Message-Id: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OTW7DIBAF4KtYrEvCT0pIV71H1QXgsT1pwREQK
 1Xku2dINtk1EiweM/p4V1YgIxT20V1ZhgULzomCfutYmFwagWNPmSmhjJTC8HL2ESuPtad55id
 HK2E6px9MI18kN8YabbzwEHpGyinDgJf7D1/fj0zEEUJtbNvwrgD32aUwtSeSt+0muNQ2nrDUO
 f/dGy6yMa+XoSO4Ouy1E/pdSx8+x+jwdxPmyFqZRT179n9PkWe1DYM96J135tlb1/UGjSlgXE8
 BAAA=
X-Change-ID: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

MEMREAD and MEMWRITE split requests into bounded data and OOB buffers.
Their chunk lengths and flash-address updates must keep both streams
associated with the same pages.

An intermediate read can consume OOB from pages beyond its data chunk.
OOB-only requests do not advance the flash address between chunks, while
a buffer ending within a page's OOB can leave the next operation starting
at the wrong page. When the OOB buffer is the limiting factor, the data
chunk must stop at the same page boundary.

The OOB-limited case was found while testing a proposed BootROM-format
MTD view with 1024 data bytes and 1152 OOB bytes per page. A 64-page
request has 65536 data bytes and 73728 OOB bytes, but the original
65536-byte buffer limit lets the first operation consume all the data
while transferring only part of the OOB.

First simplify the page-capacity calculation, then bound OOB in
intermediate reads to their data pages. Keep non-final OOB chunks
page-aligned and limit their accompanying data. Finish any remaining OOB
as OOB-only operations once the data is exhausted, including when the
last data fragment ends partway through a page. Advance by the pages
consumed by either stream and limit OOB-only writes to one page per call
for raw NAND.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v3:
- Rebase on mtd/next and preserve the per-chunk MEMREAD statistics
  initialization in patch 4.
- Link to v2: https://patch.msgid.link/20261108-submit-mtdchar-page-chunking-v1-v2-0-838cf8934ba6@gmail.com

Changes in v2:
- Add a fourth patch to finish requests whose OOB extends past the data,
  following Sashiko's review of patch 3.
- Switch to OOB-only operations once the data runs out, including when
  the original non-NULL data buffer has zero remaining length.
- Advance beyond the final data page when OOB was consumed there, and
  keep raw-NAND OOB-only writes to one page per backend operation.
- Link to v1: https://patch.msgid.link/20261106-submit-mtdchar-page-chunking-v1-v1-0-2973a03531bc@gmail.com

---
James Hilliard (4):
      mtdchar: calculate OOB capacity from the starting column
      mtdchar: bound OOB reads to the data in intermediate chunks
      mtdchar: keep OOB chunks aligned with their data pages
      mtdchar: finish OOB transfers after the data runs out

 drivers/mtd/mtdchar.c | 82 +++++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 67 insertions(+), 15 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

