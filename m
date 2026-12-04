Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350122;
	b=hzZpllY1reyqHlcN/Iruc/EaKkEpeoAJWqR3i6YHKu02ZHNusnOuhOsfCpC5xCVTCOBl
	 tuQC79crGzeZQoxDqWuAOUo1/+KfsXpWQAFbcbmD7JMdsMvSSxJfRu90rI86FlW+fXsAv
	 qB3oOf4uIcPUeFn05qAkp4aaCel1G+MIrxIZhIYjLRJM4/5++DUOCvj6OlFveqEshr22w
	 FxtdA+sPXXIs+2SVbjfdGQUkYLrpJUqJELSfS02VsgLWCpBvLrNv2buwdcAtlGq+Md4O8
	 hT17s4mke1iBwG1bnQwk1hxJ7Dwu2iIRafbbkZMGARoHVf8C9rIYzw5A8TRLwpai98A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350122;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=geBlKWSpY9SkXOlVApRbw26tFuXvZwMop0AKs2yk3dA=;
	b=uXXkeMSIHpj+Pbwre2PA9UsiIn72nBuna4+KSMqVw+cqPoTpN5abu5l0NIavwX3iEVhK
	 Bq23kSrqr30G3aC0ipBooNf9rIJ/PSP/rP9Uf0Ppvo7d2T5Jt4hp58X+IyNIl7IZMl+V1
	 C0WGRKp/8udx6tHqCe8VebuLt8+5dP4JsIgn/5Vu2Urveb4DxSApW66vFGRXbtIneU6b2
	 SanrCDBnla12u9H21iwqkLvh9vHfPy4hG/tYa+iMp20sXsfc9FTJpxJM+gWb8bZHPCDgs
	 l25k3yTcRCOFeo8bKK0gcxR3xnxL4rO2tPOGdGnIitXYfxTBbxlCG6SHq/daYkMb9UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mpKDBlR5;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380B3606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mpKDBlR5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ge
	BlKWSpY9SkXOlVApRbw26tFuXvZwMop0AKs2yk3dA=; b=mpKDBlR5o9zyHSRF3q
	wYlKfwJ/Nmefz9VFQePzl2H7CwF6XW5WII8wTbpusnJIINVk+upHAlDlVatXzBQG
	Vhxni0qXHsl+wMBofk3+HoznwwkP4he8qQ3k3V5GocG53Y/lov6unRePUDJTl9eP
	ztXOtFDs19/tlBNNr5rjLsHyo=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCHZqWQIBJrD0v9Jg--.38673S2;
	Fri, 04 Dec 2026 10:08:17 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Kees Cook <kees@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] lkdtm/usercopy: fix CONFIG_ARCH_HAS_CURRENT_STACK_POINTER guard
Date: Fri,  4 Dec 2026 10:08:14 +0800
Message-ID: <179635009444.74470.7929069942947997953@163.com>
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
X-CM-TRANSID:QCgvCgCHZqWQIBJrD0v9Jg--.38673S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw4fWw15XF4UAw4xtFW5Jrb_yoW8Wr4kpr
	Z3GF47GF4UXrWjyFZFvas7uF95Ca93Ja97CFyDu3WrZF98XFZ7Jr15Kay5JFWUuFy7JF43
	tFZYqr98Wayqy3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRyGQ3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hGLVGsSIJFfIAAA3X

The LKDTM usercopy test checks the bare ARCH_HAS_CURRENT_STACK_POINTER
name. The generated C macro is CONFIG_ARCH_HAS_CURRENT_STACK_POINTER, so
the test omits its stack-pointer diagnostic even on architectures that
provide it.

Use the generated macro to guard that diagnostic.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: f387e86d3a74 ("lkdtm/usercopy: Expand size of "out of frame" object")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built usercopy.o on x86-64 with GCC 11.4 and W=1 (CONFIG_LKDTM=m,
CONFIG_ARCH_HAS_CURRENT_STACK_POINTER=y). No runtime or hardware test
was performed.

 drivers/misc/lkdtm/usercopy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/misc/lkdtm/usercopy.c b/drivers/misc/lkdtm/usercopy.c
index 67db57249a3476ed2bcf93fab0ab4d4776a80a6a..884aa9ab1ee0cf1d24f927ff37471b3d0fbf9923 100644
--- a/drivers/misc/lkdtm/usercopy.c
+++ b/drivers/misc/lkdtm/usercopy.c
@@ -72,7 +72,7 @@ static noinline void do_usercopy_stack(bool to_user, bool bad_frame)
 		bad_stack -= sizeof(unsigned long);
 	}
 
-#ifdef ARCH_HAS_CURRENT_STACK_POINTER
+#ifdef CONFIG_ARCH_HAS_CURRENT_STACK_POINTER
 	pr_info("stack     : %px\n", (void *)current_stack_pointer);
 #endif
 	pr_info("good_stack: %px-%px\n", good_stack, good_stack + sizeof(good_stack));

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

