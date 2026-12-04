Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349483;
	b=N1EoAcjgcUeZilXyK6TRQDUBxtuk1XitNa+vm2ShuxtyYv3nGZ1G35JG0DIkbHTMjAOc
	 6Arypb2f8gA282qibzLb0xuMf1RVw+Sgh1QcS97b0AxXLL6X4xqTS+88yeNJjOR1qyu/3
	 TbOSnVdbFtqophnBOFK9Aak5QtgFuKQZIewbdkiCgZbiYRzmTYFWTTXt1/ENEGafS2dpe
	 adxfFolT1hUWwNZcesU8oKQN+rseni6OqmdRJQiZaOF2I39ztgvk6nYrlEBbEoeN13b+L
	 b0zQneN/7OZI2db+N+rHQwq8EPmpuzeR6m423Fht1B0Yc9Nc2xp1nMUbOLAw7RyRxkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349483;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uUndaqY88ecN9rEAtez0I0pAoECBdjcXe3X8D88rdU8=;
	b=1EBKcPgyEhufwRWgAgwi5+wb2U9rZeM07cVtBqBTZt87rr9vBTRXOCNDI3yqMgLH0gTz
	 viDNbztevQU8eJIgjWi1aAqXvOsXFzunAyOkZCUDg28IP1k6hiGSncHb6iloEOzYx7jTA
	 R7UhGNvD0SRED7QdMISGMN0ZrZi12FKA45qEs6UxRBuT1tiI8Xww3DKf9eZBrq7F+sSC7
	 HzwH19bluwanvczF3rmrNZSemBMqi1rP4yuHt/sRRhfG3oJDSJurrWSITMUD5xrLZm1kw
	 VXhmekbRY7eGrDWlov/FKrrQEWR6pPeCFo0GZlLyUq7X5vzWcm2ZCL69PoJOsl8PjBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BPDy544w;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D15606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D15606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BPDy544w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uU
	ndaqY88ecN9rEAtez0I0pAoECBdjcXe3X8D88rdU8=; b=BPDy544wCarEn9Cg+M
	sqPRXy6QKAzxO8eJBU1lA4y5jWQOz4dd5shDHhz/hyCwu/kvyS4WU/NhCYwNHaXV
	YWHrcZWFo0E4lkdC+w1KXMERm0j87mg5+5E6KmsVC/B57hJI8bugxCYQRJ0zka4j
	zyXkJIGXMui0jXEUgHtPtn+ww=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgD3_0YPHhJr5UeQJw--.8848S2;
	Fri, 04 Dec 2026 09:57:36 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] lkdtm: update KASAN_SANITIZE rule for kstack_erase.o
Date: Fri,  4 Dec 2026 09:57:33 +0800
Message-ID: <179634945360.74470.16012931286396272427@163.com>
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
X-CM-TRANSID:PigvCgD3_0YPHhJr5UeQJw--.8848S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur1rZry3Kr1UGF1xGF18uFg_yoW8XFyxpa
	9agayxAryrX3y7KF4qy3WruFyrCa92qrW0gF1ag340vF15ZF1jgw43KayDJF1kXrWxX3yY
	qrWxK3s0kFWUJ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRJPE3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RDqs2sSHhCArQAA3+

Kbuild now compiles kstack_erase.o for the LKDTM stack erasure tests,
but the per-object KASAN exclusion still names stackleak.o. The
exclusion no longer applies to the object it was written for.

Update the object name; leave instrumentation of other LKDTM objects
alone.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 57fbad15c2ee ("stackleak: Rename STACKLEAK to KSTACK_ERASE")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built kstack_erase.o with Clang 18 and W=1 on x86-64 with generic KASAN
enabled. The original compile command contained
-fsanitize=kernel-address and the patched one did not. The LKDTM test
itself was not run.

 drivers/misc/lkdtm/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/misc/lkdtm/Makefile b/drivers/misc/lkdtm/Makefile
index 4e58d16fc01e55b3facce6087f14d1d9f9627016..8e2b9075fdc5d9c7147088c7b199d83598a711ab 100644
--- a/drivers/misc/lkdtm/Makefile
+++ b/drivers/misc/lkdtm/Makefile
@@ -13,7 +13,7 @@ lkdtm-$(CONFIG_LKDTM)		+= cfi.o
 lkdtm-$(CONFIG_LKDTM)		+= fortify.o
 lkdtm-$(CONFIG_PPC_BOOK3S_64)	+= powerpc.o
 
-KASAN_SANITIZE_stackleak.o	:= n
+KASAN_SANITIZE_kstack_erase.o	:= n
 
 CFLAGS_REMOVE_rodata.o			+= $(CC_FLAGS_LTO) $(RETHUNK_CFLAGS) $(CC_FLAGS_CFI)
 

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

