Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914105;
	b=H5+9eyxeWb2bqcX1hAbpGujbALh9vs8DOs/JQ1SYoK4wJSLT07tUd+e8yGWe7qkXU8L6
	 PvBIy1dhnwxlanVWdsmo2o64Lup7wEGg+RoIcQ4NYfWsPDLvrac+gs0YA6J0M0GgetlPN
	 yKuu4MBf/RSSIXnVtCQ8iwK29YrISxqNTSuPwUsma2Dj46MS91ltlMMwHWPLmrTZSU+Om
	 g9ebrqnSlHlzvhieSIz6u1ZCYnMdM2qFrqPugkiDJlk+JyQcdxz5yNxe2pcLK4vREVihC
	 Gzqy99+k1hRJRcYTOugkjqFG8YT9st3tDpoOqsb5CxQrkrIjukGfKGFQu3O+MM0vY1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uIPJcP4cpmRvRVQ+NEh1/aGI3zO+G2Xn0KWNjLGkhos=;
	b=KpHI1vdJ0xrsgnSMYBNlxMiKtuhy5gSPT7E+iWGs1dETeLYwjSQLt7XPjBcl5CENJAUq
	 R6H6IdgrxkhvMp4ZsvEYM2rutxIaf937jSZTtHksjY+UHMwAKld5Pd98BKSBgmu7pcF1l
	 EGA7v5q0A1YDJY1Kz774+7OEmjlHQdg/unBsJQDjfoSt8DBNsxrE14qaLrZ78Jbm3VClm
	 wM0rtf2KpNWV+g8sJvOXiEh8iddmO4kOvDu7X3xg9MLoKBLYL74sthAQNigqiaCSwVF90
	 qDOZyuMLmz0ad+3mwUViq8I9rR9ruwpyHIg4/FGgz/ClvaS0n6awtTdFTSQT9TVNUiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dmj9rcIn;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D227606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D227606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dmj9rcIn
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38751528506so394499eec.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914104; x=1797518904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uIPJcP4cpmRvRVQ+NEh1/aGI3zO+G2Xn0KWNjLGkhos=;
        b=Dmj9rcInp9YUmeWnt5wOESJnF8i+Theh1lzrkLgenU+kfS7ikL36ySjxQPY0Esd+5w
         xe6tdrtSFtx8bwflNuge/c7s1cH8MCgWqZ3ploXWZNVxzhyi/v16BxTGds0qYSkCSuOV
         SzmDT/IeDNqIMVgSMegUekPN1HZW+0wjC/ImjrL+qcJGXNhanusn/Svdkl8R6X2mLmQb
         NYvlGcK78xSwXcNQtFso5NHo+NcbPVvfRjdlDQQi9SSuegEtcGGzVyv2PPhraev8tkO6
         qzAmN/vQ35PxRt59uleyRg3i/pXDcLyk9TOUU6snwhajnilwyEEa0rB3hw9h6NUNWpgX
         Yfqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914104; x=1797518904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uIPJcP4cpmRvRVQ+NEh1/aGI3zO+G2Xn0KWNjLGkhos=;
        b=duiKL0FMLCpkE8MHUXJ4ApLwK5nYP1s555IR+cTLqmO7eGcnyXArGCjyk23Ltimzxv
         4wcyN2JRWPbmcnZaO8Ww1r3KjK0CG8jVj1IdZaGncmLdqC5SgMnuLHpkZKkdMnBAlU7Y
         l49LZp06f4104Y0/O3hXHlejjgAAo3SzG1E+U2pnUeCfv3WI303Z560v+BzhdEja1Q06
         v+PrQhEUZ47O9pnLos5bmgOollsEArzCuq2U6U10EqE8cNGHIyJenQqDh4d1NTQ+nddI
         jZwhFQ5UGKA1G0iw3e9Upi1r/qQ43XpLsvBpbLutS5bivFI2lJM9T97wX0pBdIb4Tbix
         sbXQ==
X-Forwarded-Encrypted: i=1; AL+hErEfiAoOhgsRLTovItqAF0SOjCfrG73UrjTp3NBXh+BhPhG124cGEhzq2xEJ5V4dwopJvU3lD7K9e59qlJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAAJNDPvCUbKEWoZTguqMY8nz2Y9myF8eONsvle1T8DSJfE0Pp
	Aomq54vD8X656zwLdCP8PvqUHHpOnFd+hKm6F5L5h2HiNbV+pKjfKZhJ
X-Gm-Gg: AZFdTZcwEKJwmIp1j0Zaidijmamu3GKlNzLIrRpguk4BV8+ah6FxA8t8wFcAuIB+Rg/
	+sn+k7egTLR+GFrgRh3V0JGwrPrcXwX5LlmuxiOURBoFcIHsPlu4m8ivLjm57JShgDDjbU2D41e
	KzBXzFlvu6FCRBa8nfeHL7NP2b0LuWB4lgCUQ9EdQ4ffz4NyNK6r0zQ1+HMpAK5OC59OJTl7NtF
	tOezkf/QzJvgYIJZFYl+b9D/+0Dh2CdwEcMw+YQyCe4YcIho4pYhO4JZ1FF5tYOMqc9G1vZl4fp
	CQwxd76ioXVohq0rmNy7GFnsPq2Wchx3KpBNaterKEuJ96Z387GMMMReZSWscMk6i6iDr3f3WMk
	BoXLO0UjbmxNjgIndnuaHDGULL5oJui7Kd4t3zv666yLj5Xbm29I3C5s1QutqL3cGuC7eGgLY9B
	Ga971EPPzrsk6wi9LGXWGemwz9kq+/iPJwEoqcBw7oU4UmqhxszppmErQ6SuMoZHc/zFr+vX/lu
	P8FZ7qc30ccIS9rYv5Xqml6JLoO+j48Soe2ys2YOhg9hoXPQ3bOx2ocrSWFvEAyF7OmlkrYr1/V
	pHb3zj3dgqESkfAhf8HtwJEfkmREbdBkIZPB0sP8oPASKAFNYhv+qdsUi8+JaYIzKDlOcfnTNG+
	4WzTJTXaVrDiB5bUZRGlir5M=
X-Received: by 2002:a05:7300:f897:b0:386:a698:6755 with SMTP id 5a478bee46e88-389c33c166fmr6923958eec.0.1796914103359;
        Thu, 10 Dec 2026 06:48:23 -0800 (PST)
Received: from ngs-Inspiron-7586.nsolanki.uk ([2406:7400:10a:2b04:1bca:bbdc:1076:6626])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm19793307eec.16.2026.12.10.06.48.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:48:22 -0800 (PST)
From: Naresh Solanki <naresh.solanki.2011@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] mtd: spi-nor: spansion: remove the duplicate s25fl064k entry
Date: Thu, 10 Dec 2026 20:18:15 +0530
Message-ID: <20261210144816.2448310-1-naresh.solanki.2011@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The S25FL064K uses the Winbond manufacturer ID and has the same JEDEC
ID as the W25Q64, ef4017. Its data sheet (Spansion S25FL064K_00,
revision 03) also shows the same status registers: BP0-2, TB and SEC in
SR1, CMP in bit 6 of SR2, and it supports Quad Page Program (32h).

The spansion table is searched before the winbond one, so ef4017 always
matches s25fl064k, and the w25q64 entry, which has the locking
information since commit 3b1fba74306b ("mtd: spi-nor: winbond:
W25Q64JV-Q/N: Fill locking information"), is never used. As s25fl064k
has no SPI_NOR_HAS_LOCK, the block protection is never cleared, so on a
W25Q64 that ships fully protected, erases and writes silently fail.

Remove the s25fl064k entry so that ef4017 matches w25q64, whose flags
also fit the S25FL064K. Keep "s25fl064k" in spi_nor_dev_ids[] for DTs
that use it without "jedec,spi-nor": when the name has no flash_info
entry, spi_nor_get_flash_info() falls back to the JEDEC ID.

The flash is now reported as winbond w25q64 instead of spansion
s25fl064k in sysfs.

Suggested-by: Takahiro Kuwano <takahiro.kuwano@infineon.com>
Signed-off-by: Naresh Solanki <naresh.solanki.2011@gmail.com>
---
Changes in v2:
- Remove the s25fl064k entry instead of adding flags to it (Takahiro)
- v1: https://lore.kernel.org/all/20261201071521.216993-1-naresh.solanki.2011@gmail.com/

Data sheet: Spansion S25FL064K_00, revision 03, July 13, 2011 (Figures
6.1 and 6.2, section 7.18, Tables 7.1 and 7.2). A copy is linked from
https://dtsheet.com/model/3255399

Tested on a Tenda AC10 V5 (Winbond W25Q64) with a 6.18 kernel, using
this patch and the w25q64 flags from 3b1fba74306b without
SPI_NOR_HAS_CMP, which 6.18 doesn't have. The flash is detected as
winbond w25q64 with HAS_LOCK, MEMISLOCKED works on it, and the JFFS2
overlay is erased, written and kept across reboots. The block
protection had already been cleared by v1, so clearing it at probe is
not tested again, and writes use 1S-1S-1S, so Quad PP is not used.
Also build-tested (W=1) on spi-nor/next.

s25fl004k, s25fl008k and s25fl016k also use Winbond IDs; I left them
alone as I have no hardware to check them.

 drivers/mtd/spi-nor/spansion.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/mtd/spi-nor/spansion.c b/drivers/mtd/spi-nor/spansion.c
index b1b14ed..59a3c73 100644
--- a/drivers/mtd/spi-nor/spansion.c
+++ b/drivers/mtd/spi-nor/spansion.c
@@ -1061,11 +1061,6 @@ static const struct flash_info spansion_nor_parts[] = {
 		.name = "s25fl016k",
 		.size = SZ_2M,
 		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
-	}, {
-		.id = SNOR_ID(0xef, 0x40, 0x17),
-		.name = "s25fl064k",
-		.size = SZ_8M,
-		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
 	}
 };
 
-- 
2.53.0

