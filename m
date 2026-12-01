Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152729;
	b=iIGnaPsiRBaf5IjfI6ED9wgsKgAF7xHgu65Er6VWieCfYkA1zymYHXSG8iFkQNldnzTD
	 qvmOE1Zom5vXIuaHUiut+MkkvK9Ap9lQ+jCFR8iigscRVG8wmOPl4+2/uRMezgxWoFvzi
	 eI6+FuFiEJguuC7kMGf9Lk0RIifsI67d/0fdG2+UZ7QQYulQI4Fzea/Ia09Ahyepi7qZq
	 twMwn7feyYQO3oBBzwNqwrMb26zf60lm8TD+InxB8XdFSrrZLubSAJDVmbhCLUHLkZ780
	 LUwXHpDLrjHq8ZM6+IFLS17e0LpKGK+mxSnde5+HGQH5nwLEYSc8rxARx6vlEz9usEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152729;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=OrW+6vzvR0MI/5pRWv0I6eJbXZSsY+0Qeki7X0ZdAwY=;
	b=EiEZTU9zRiNsj9Br265YWDL1jjcAymIX1cYrsO8b1BEaE+nfk3s3Yrp4bzsEV5/ySSTA
	 4clSjzOhZBbu1+PLdURe52T+FK/Zns0WirfcCVhe3MKeR4P5XlNTua9RGxC1siExjXcOs
	 SJw1ycVZ0dBu6UZYqlY4cqfF7ujos/2w7ifhhuOrQgt5zxZbjpLtZ5MlxGIcCgX5X69dr
	 nuoW9G+FNVl4ZGl6/Hli4NAURSbztLhmqt3gi2qW/j7YbAOCOj3VTmbCnC+Mr5tN8FP/0
	 yAQKnT7/YZGsOlGpskctBqTwr1c704Z0QYMBwdDE63AX6GKTs22aPdESEZoGxIuucWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IDfKSfGX;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD2A606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD2A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IDfKSfGX
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso4500731a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:18:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152728; x=1796757528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OrW+6vzvR0MI/5pRWv0I6eJbXZSsY+0Qeki7X0ZdAwY=;
        b=fDgkz5j6IiJDWuhXSUno6KAp355pNwPM0P3myHtXVMhGKlDGqHoTtnOd4+cwGwQqh8
         BjLJNXiC8fLFNNT6Yd6LgxPvQmT9Ht4i87Q1TGaTJfKrb7CltKnbbotcS+LUbm4h69rt
         wtcpvAg7rluazsS8n2wBSuTLRhqeGk/3WhpRIr5rHZaZjHj2S9hwjsgTlXlF12WIUxDU
         2pc4ZLVBfKX/ZqMjrll80N4kitoOcE0GSMAZ8zH96po6rWsLHEmkkNGGP1YN3gFCFuHP
         3hoQTOAsMw9VWpxRntqXS+8V8vJAqwkCUoMIVQ5EiaPwtGktkq6QwtLRS6kvgCJLEmxB
         bBKQ==
X-Forwarded-Encrypted: i=1; AL+hErFfF10yXsn9hNxTnaKo2m4z9RUFd25LffPvSanewYnYmfBckuapjeX5YXJZH/G5zFscEwo+AFlbFsqfeTc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jrwzdS2X1QkwjPYUZppmEiBRDOwGlCbt7loC4U8746VTjE+QH
	dNRGfEm3qfuDSg3076qiD4gUADxTJO/24qKhQokWv3ZUmqhSQIA6JtKFLY8tCCkKEHss6W4lXZg
	elzc6aJT48IWyAH672ePcrHGRU2iuKvonx5hNPCi1ZHGb38vpH64RNDnPHG1skaShiwDS0g/ZVE
	LpiXUnQe12UR0wbSAwIZRTUfXGRqc2HTC/GSxLZA8+kigaMGiyKjAKzPovSt8zOEGQ+w8xGB/fQ
	i6x6ZA+TiDEJRMmxooN20iJ
X-Gm-Gg: AZFdTZeLUzy4Bx4XlZslOavWUORvFVbL06DRCxWplQw3xN26xjWzB1Z3D4SaZ62v1/k
	vZXkLkR3gsRVV7Z/zCV7fz0oYYq8JQftg4Mw8TTnRFL0rJJU+6B02IEoqkS7g/oYUYwSqoqse4a
	abPbr9MoBcp1bkD3wI2Qkkn3HLKlTm99ljw0tShdbKy15klCpIQNTWWHNrc3ez9T63fQDuZT1Zc
	c03eB0TgIlkKnghFKHJLXE/cpf3+Nu2yHZBdV92Pfmqe+n2fXzomEPvnlPraAJQyVXp+yB67R1q
	RxfTlrctzDiNfI0Lz0z7T3sNy3NKLMxfZshsDKRDmIXrwk/gZyNxT/ZcIGQX2NzvqWkGj2gbiF8
	voZDA/+e9lzxmXv75x3EM6SwjU5lIWclcI1Vz4fQ9ch4dxk+Wx/dg4z7twytbqIXUOEvPFK4Z/m
	IalCefUtJIPQiSxMuHCDdByMZsfp2n+GA30dnfLfkv
X-Received: by 2002:a17:90b:2cce:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b41c982ee6mr37786956a91.46.1796152727949;
        Tue, 01 Dec 2026 11:18:47 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b40625d66bsm24098508a91.4.2026.12.01.11.18.47
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 11:18:47 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92106c98714so226836036d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796152727; x=1796757527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OrW+6vzvR0MI/5pRWv0I6eJbXZSsY+0Qeki7X0ZdAwY=;
        b=IDfKSfGXdlNMQTL6Igd6O44lqg+1YEVTbszMkylzMzoGO6kxEMpfQZHIgioOZ8lJuN
         SpWIPd0yRpSXl8ZNCqsqjC1AGKnSNcq9G4rFgKoqb42PMJY0kguh8atueAmrhcfjDD5A
         dUnv+fqKr8u/RY8ezgj1A1clcZ6YbRO9Cert4=
X-Forwarded-Encrypted: i=1; AL+hErFChMMrqYbfvy6Fu+dRyB1+Kx2QolH8zOAAgmHd6neBi0+aQR04yxUOaaHKgC35NQQnqGIwAAjmEvwmwfc=@vger.kernel.org
X-Received: by 2002:a05:620a:29c8:b0:949:7270:b95 with SMTP id af79cd13be357-949baa0b256mr6766385985a.32.1796152726561;
        Tue, 01 Dec 2026 11:18:46 -0800 (PST)
X-Received: by 2002:a05:620a:29c8:b0:949:7270:b95 with SMTP id af79cd13be357-949baa0b256mr6766383085a.32.1796152726047;
        Tue, 01 Dec 2026 11:18:46 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm2889857085a.36.2026.12.01.11.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:18:45 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-arm-kernel@lists.infradead.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	Farhad Hussain <farhad.hussain@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] ARM: use a register-indirect load for TEXT_OFFSET in head.S
Date: Tue,  1 Dec 2026 11:18:41 -0800
Message-Id: <20261201191842.4115983-1-florian.fainelli@broadcom.com>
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
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Farhad Hussain <farhad.hussain@broadcom.com>

add/sub with #TEXT_OFFSET requires TEXT_OFFSET to fit ARM's 8-bit
rotated immediate encoding. Platforms that need to run the kernel
from a start address above the default (e.g. to avoid colliding with
a firmware-reserved low-memory region) can end up with a TEXT_OFFSET
that no longer fits, breaking the build. Load it into a register with
ldr =TEXT_OFFSET instead, which works unconditionally and has no
effect on normal configurations where the immediate already fit.

Signed-off-by: Farhad Hussain <farhad.hussain@broadcom.com>
[florian: commit message, forward porting]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 arch/arm/boot/compressed/head.S | 3 ++-
 arch/arm/kernel/head.S          | 6 ++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/compressed/head.S b/arch/arm/boot/compressed/head.S
index 9f406e9c0ea6..8b54af9b5140 100644
--- a/arch/arm/boot/compressed/head.S
+++ b/arch/arm/boot/compressed/head.S
@@ -309,7 +309,8 @@ not_angel:
 1:
 #endif /* CONFIG_USE_OF */
 		/* Determine final kernel image address. */
-		add	r4, r0, #TEXT_OFFSET
+		ldr	r3, =TEXT_OFFSET
+		add	r4, r0, r3
 #else
 		ldr	r4, =zreladdr
 #endif
diff --git a/arch/arm/kernel/head.S b/arch/arm/kernel/head.S
index a22403a629ef..71c15c1f9b52 100644
--- a/arch/arm/kernel/head.S
+++ b/arch/arm/kernel/head.S
@@ -65,7 +65,8 @@ kernel_sec_end:
 	.popsection
 
 	.macro	pgtbl, rd, phys
-	add	\rd, \phys, #TEXT_OFFSET
+	ldr	r3, =TEXT_OFFSET
+	add	\rd, \phys, r3
 	sub	\rd, \rd, #PG_DIR_SIZE
 	.endm
 
@@ -120,7 +121,8 @@ ENTRY(stext)
 
 #ifndef CONFIG_XIP_KERNEL
 	adr_l	r8, _text			@ __pa(_text)
-	sub	r8, r8, #TEXT_OFFSET		@ PHYS_OFFSET
+	ldr	r3, =TEXT_OFFSET
+	sub	r8, r8, r3			@ PHYS_OFFSET
 #else
 	ldr	r8, =PLAT_PHYS_OFFSET		@ always constant in this case
 #endif
-- 
2.34.1

