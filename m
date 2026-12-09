Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786975;
	b=cHfyqCyGttjyYIc8SrGSe8zzO4eMeirzoKWT28y/P527e9ceVe0suBkDnR6+OZseIb4+
	 4P8Cwb3SQsWwlEvHJZtFnfzr9eGVCCtZmA7WR4hm3pKwVwmdYCQ6/yc1gbMwi4Vtv7mun
	 UqYO6gxADHShLZ+74lgRCAIXcci3Jd8ZXjRaPqnvq8pBl7qrlPrSoGVWVHjVz205LazO+
	 mFJ+kyrbDHrSqYQKe6X1CRKse7kBzieYyUkPIe/CMNny1j12QdD3FPvMoUzFdIVV4xh9A
	 ONUwF3BVcaS8BKQHdsA9+W1d6Pd0ba2t59gHmMAM5SRNxmEcNpWPo9SwIzwQMRj06Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786975;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kgBRpPGz5onxC/nl06buiwfINn+TDq5OWfiqwocvUxk=;
	b=mpMiHb3aeT4f5FXhzZ8N9sUGbMzCQWPgw3w4aWj+6EApDBCOJ2xwlE7OLcb9mSgXguQC
	 8AYIw9hI68e/r2jvyKN5js7xfFw/nXnQVnDOFNFp4sC4T6SRzQTYc20abMLq71xFfX78p
	 lrcA5Zw+1dY6ZQK3W493yofb26UXqKVtyfhky4BVVuI/UNtBu4zNaP+9qsvv28w0bZEcq
	 Ew6bXktf4dAYq4MNk4OjdHamDm5ki7lDI52kuJtwqsDenqeYIElFXSTLbnIoRiY6JWCy7
	 6am4XduHvrdeBqGhNtnIuo80Ks9IGUIhQgUvABGA9iXc3hIKlDNsiakrFaK21Eb0qnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ec7Gsr7j;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C25606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ec7Gsr7j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=kg
	BRpPGz5onxC/nl06buiwfINn+TDq5OWfiqwocvUxk=; b=Ec7Gsr7jGSyblQetvn
	fL38vSVM5osy8VG3zG686C6ygpKYZ1quqbU0smfeJUCWnRBIF6QD0HqUAyc7XTw7
	kVBEdsUXK320Dhf0zflIrTh4n3NMIC/E54WbsDU4m+Cis+YW+4CQyw8QsMT8o9/F
	WkuPyBVmDQEa8/KG0ncWJBddQ=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnVxISyxhr0sCVNg--.32154S2;
	Wed, 09 Dec 2026 11:29:22 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Dave Penkler <dpenkler@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] gpib: eastwood: Unmap MMIO regions in fluke_detach()
Date: Wed,  9 Dec 2026 11:29:22 +0800
Message-ID: <20261209032922.437-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDnVxISyxhr0sCVNg--.32154S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrWkuF1xCry8Ary3XF1UJrb_yoW8Aw4Dp3
	yxGryFyryUAr4IvrZxGr12qFWrZa15Gry2grZ3KwsxZF4Dta45Cry0g3Waya42yrWfuw4a
	9Fyjkr18uF4Fv3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UtR67UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0RLXxWsYyxJsCAAA3f

From: Yi Lu <amatri@whu.edu.cn>

fluke_attach_impl() maps two MMIO windows with ioremap(): the NEC7210
register region (nec_priv->mmiobase) and the write transfer counter
(e_priv->write_transfer_counter). However, fluke_detach() releases the
underlying physical memory regions via release_mem_region() without ever
calling iounmap() on either virtual mapping, leaking both mappings on
every detach or attach failure unwind.

Unmap both MMIO regions in fluke_detach() after freeing the IRQ and
before releasing the memory regions, matching the cleanup in the sibling
driver's fmh_gpib_detach().

Found by static analysis and compile-tested with CONFIG_GPIB=m and
CONFIG_GPIB_FLUKE=m.

Fixes: 55936779f496 ("staging: gpib: Add Fluke cda based cards GPIB driver")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 drivers/gpib/eastwood/fluke_gpib.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpib/eastwood/fluke_gpib.c b/drivers/gpib/eastwood/fluke_gpib.c
index 1363f0a..e0d33f0 100644
--- a/drivers/gpib/eastwood/fluke_gpib.c
+++ b/drivers/gpib/eastwood/fluke_gpib.c
@@ -1091,6 +1091,10 @@ void fluke_detach(struct gpib_board *board)
 		}
 		if (e_priv->irq)
 			free_irq(e_priv->irq, board);
+		if (nec_priv->mmiobase)
+			iounmap(nec_priv->mmiobase);
+		if (e_priv->write_transfer_counter)
+			iounmap(e_priv->write_transfer_counter);
 		if (e_priv->write_transfer_counter_res) {
 			release_mem_region(e_priv->write_transfer_counter_res->start,
 					   resource_size(e_priv->write_transfer_counter_res));
-- 
2.43.0

