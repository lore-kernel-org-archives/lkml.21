Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033677;
	b=weqOR3671dHg7a4AH7BDKlRZAxbwNBoQQwgaEqLXP5SdKrb05eYIaAyDPEhD+afxcSW9
	 6HyODnaszqZIS3S+6I2IYimeGQieGEnshEpik6UV3+nQ1jmNQWAaZdy0wavoXZvPkvbru
	 MnsWGTFnMmrXsCF7CxumhrAGOfyNvci/+x+1IeRLS6LUP7ldul3lhcchgPyrULAPaTM1n
	 Tf9U+3qvEmaNcqtOgiGqImww89Qn5dANv2iBXq8ohvW7qOiU+gtb5B9u4e7Kzq7rtMck5
	 aErqJ3PVMoUXnYT6EJPPc/js4KX/Lzgm6zQhR84a02obNQrCKpOKpUXQH6xW+JZ1+8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033677;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=RGP5gyXZHmUeEK3aOKKbM8ljcSTQWxOKG/aj8u3El8c=;
	b=r0MjuErjLOuFwr/t+nSzB/Gc0MfJ2pDcBIEA047m02Kp4Vmdmo92BdoItA9bnn8B7GT0
	 iCpHy5AjqjWij3Jo2eRhplgYCP6u/3QrB3llVzwDReAGNCukDaONtKBtV2U44ZaAX2tAy
	 770V0bJ/dH4UAs4iKfJmYwyIvlsvxsv/AP+13sE5VRPLIcH/ipGeB2yqG71PDHz0IuzSp
	 IEwuHGgFTtfBAVG4oT9HGzv46lss5YKvDjGoa3kcmZlJSZO9qz/xUmhHhTkTvVUAdEPxd
	 wyVs+F2HEgkT3okxPDMKxjHR6VXO2uesYsWMN1K8XFcc0ZasZBMyIMDxON7NSSXCAxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=cwqZn8DE;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57026606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57026606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=cwqZn8DE
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jdKd36mPLz8vHb;
	Mon, 30 Nov 2026 11:14:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796033672;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=RGP5gyXZHmUeEK3aOKKbM8ljcSTQWxOKG/aj8u3El8c=;
	b=cwqZn8DEmEqgNPo90E75ttnpKvn90DOJmOQuIZ2WiTk8CB9P4fXIdmLDPtwq5xF5Fpdiim
	37d3dIdmjrjZG1cM+p64uUaXC5Lk0BSCdieBLv4P0ZAPbbNXtbBq6o08JLUWjk4GRQ2s7C
	zB5y5tw4DuwyxwPE8TlESC4PHbpq+pH1ZDG83kOrL8Jrlmy5WDBXsIyQEMrE0HxhqoZg+D
	yX+fn8hAbhMjsy8EjoQl+oek05v24scaQfMwn3HC7qlzpYdsieE3TcfrEkBncFhJnZX4WQ
	XxhmOeFhY+0XDXxa7d8xOx7OBqUx9arxm68w/CmWG290b6C/WQSxkcBg2XqKyA==
From: Manuel Ebner <manuelebnerli@mailbox.org>
To: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	Kael D'Alcamo <dev@kael-k.io>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] x86/mtrr: Fix kernel-doc for 'centaur_get_free_region'
Date: Mon, 30 Nov 2026 11:14:16 +0100
Message-ID: <20261130101417.1818013-1-manuelebnerli@mailbox.org>
X-Mailer: git-send-email 2.56.0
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
X-MBO-RS-META: br7p6dntg4wjwb3478nzymgecmyi6kex
X-MBO-RS-ID: 8954c9c33df897976a5

Add parameter description, fixing:
  $ ./scripts/kernel-doc --none arch/x86/kernel/cpu/mtrr/centaur.c
  Warning: arch/x86/kernel/cpu/mtrr/centaur.c:27 function parameter 'replace_reg' not described in 'centaur_get_free_region'

Suggested-by: Kael D'Alcamo <dev@kael-k.io>
Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
---
@Kael if you mind this patch, I will drop it.
 https://lore.kernel.org/all/20251005204200.191346-3-dev@kael-k.io/
---
 arch/x86/kernel/cpu/mtrr/centaur.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/kernel/cpu/mtrr/centaur.c b/arch/x86/kernel/cpu/mtrr/centaur.c
index e32cca1caf..3f8698c4f4 100644
--- a/arch/x86/kernel/cpu/mtrr/centaur.c
+++ b/arch/x86/kernel/cpu/mtrr/centaur.c
@@ -20,6 +20,7 @@ static u8 centaur_mcr_type;	/* 0 for winchip, 1 for winchip2 */
  *
  * @base: The starting (base) address of the region.
  * @size: The size (in bytes) of the region.
+ * @replace_reg: mtrr index to be replaced; set to invalid value if none.
  *
  * Returns: the index of the region on success, else -1 on error.
  */
-- 
2.56.0

