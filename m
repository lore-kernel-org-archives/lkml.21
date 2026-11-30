Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013545;
	b=L0uRfxGhMXzEsLVp6kZSY/GW4zW3EbmdvQXZwg5yEisaBLJrgkQipTPoGis417lUnyxh
	 Q8RVPI6svj8AtibUjpM+NPcJLmOvqRlRN9KUuDZwcl+bD9Cc+6p+RYiwg1y3N1PysPPbn
	 SI6DcGqTaPVoMBdB8KVaOLruISdMF9X9HxsoC7Edd1DLvFm42YMzeSb9H28J6H7P3DIc2
	 8+/B6r5Uaxilz/JdCe5YnEiPH9YteGbpZZ5PYZ2wZN/zs7ViR3F889RNtP3+ZW/Fj4y0k
	 BJBg2Zhi8lLtOg9VVu/5A8F/NS3sO9rzITd+mMxSsAzsnnkX1HVkdXoyo7DamXX/sWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013545;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/uNIf08STlYq166IMLnd3Gtqc/zKsHhFSi7iBqOi1r8=;
	b=u1iCZu50URER+zkWiN7OeIy7VZVzIH28JGtP5hWdQU5IZwWTUD4wHV0Hit4v3uFT1lfq
	 PXTfSZpVSVt4ESKO/6irJIzapXGAU5P47aYP1A0beZdv09FDCd0mK/3T5vOs5Qj/tYK5Z
	 sXZHlLZnvbihh/WxD/BFmt+gI3CN+TuCSLozNShGA5nutdQf5H5oLchIY/2VOS2t5mDbk
	 spsJdTkJWlXOuxmm9TobYCr5QcDHZ7bUsatDFsAfIQWiednd0wxE5hRiTIfb1D3kRsD9D
	 Vl9AOkdd9M+JiJPtm127DFQwK4rn/dNb/NtqJZ6MNHWwWFpNsSiPX69HlYSLfIANDQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=w5jLaj+P;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DF8A606A31C;
	Mon, 30 Nov 2026 04:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF8A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=w5jLaj+P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=w5jLaj+PS1VVr6BhsyCpqDG8CHO3xDa3V3zi53y86ZpoqlHpby7yjiyLYvHOq8Iip2nYHbSASzRpm
	 1Bz+Fa0+9KxMe+l4yb515sJfKCSQ7TlhbjtKVnVFxVIcCgJsBUPqSLXQuXqCxCAddL7a5OAHQeaZt0
	 02YmFuJdf/RftlaY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b0cfddcaf3-4306a;
	Mon, 30 Nov 2026 12:39:01 +0800 (CST)
X-RM-TRANSID:2ee36b0cfddcaf3-4306a
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b0cfde1409-6eea6;
	Mon, 30 Nov 2026 12:39:01 +0800 (CST)
X-RM-TRANSID:2ee36b0cfde1409-6eea6
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Wells Lu <wells.lu@sunplus.com>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] net: ethernet: sunplus: spl2sw: fix OF node leak in spl2sw_probe()
Date: Mon, 30 Nov 2026 12:38:59 +0800
Message-ID: <20261130043859.1883-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261127074228.268-1-zhaofeng2@cmss.chinamobile.com>
References: <20261127074228.268-1-zhaofeng2@cmss.chinamobile.com>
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

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

spl2sw_probe() calls of_get_child_by_name() to obtain the
"ethernet-ports" child node and uses it as the parent for
spl2sw_get_eth_child_node() in the port setup loop, but never
releases the reference: it leaks on every probe, on the three
in-loop "goto out_unregister_dev" paths, and would leak on the late
error paths after the loop.

Drop the reference right after the loop completes, and on each
in-loop error exit.  The post-loop error paths (no valid port, phy
connect failure) are covered by the post-loop put.

Fixes: fd3040b9394c ("net: ethernet: Add driver for Sunplus SP7021")
Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
---
v2: cover the in-loop error paths as well, not just the normal loop
    exit (sashiko review); add the Fixes tag; fix the diffstat file
    name (spl2sw_driver.c, not spl2sw.c).

Verified against current upstream master.  Leak found by code
inspection (OF reference-counting audit of spl2sw_probe()).  Not
runtime-tested (no Sunplus hardware).

 drivers/net/ethernet/sunplus/spl2sw_driver.c | 11 ++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/sunplus/spl2sw_driver.c
+++ b/drivers/net/ethernet/sunplus/spl2sw_driver.c
@@ -441,6 +441,7 @@
 		/* Get mac-address from nvmem. */
 		ret = spl2sw_nvmem_get_mac_address(&pdev->dev, port_np, mac_addr);
 		if (ret == -EPROBE_DEFER) {
+			of_node_put(eth_ports_np);
 			goto out_unregister_dev;
 		} else if (ret) {
 			dev_info(&pdev->dev, "Generate a random mac address!\n");
@@ -449,8 +450,10 @@
 
 		/* Initialize the net device. */
 		ret = spl2sw_init_netdev(pdev, mac_addr, &ndev);
-		if (ret)
+		if (ret) {
+			of_node_put(eth_ports_np);
 			goto out_unregister_dev;
+		}
 
 		ndev->irq = irq;
 		comm->ndev[i] = ndev;
@@ -465,11 +468,15 @@
 
 		/* Set MAC address */
 		ret = spl2sw_mac_addr_add(mac);
-		if (ret)
+		if (ret) {
+			of_node_put(eth_ports_np);
 			goto out_unregister_dev;
+		}
 
 		spl2sw_mac_rx_mode_set(mac);
 	}
+
+	of_node_put(eth_ports_np);
 
 	/* Find first valid net device. */
 	for (i = 0; i < MAX_NETDEV_NUM; i++) {


