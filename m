Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729094;
	b=brQt+6KcLjexwZiaulim5lo4NxA5Pls1esHH2Ah9/R3AT2nCianLatGwL9vBfDfQ2Nus
	 ywmqHSAABVkg8iL6bxL8rP0RdLS3Np0Mb/PvGx6dlCDm3989PiB1AXO1HaTUjOx9YW5kZ
	 lgYlZyTrEiLYsKSTV/T+jaksSs6gX2iN04ey0qCm3DdAJ5uNwY8Yt9i54WUBAypxHoVvz
	 kvPiCQRU8v1vhDyyrN5p0GDxCRNuEASr8tiZ34KDDnHl5Yj44b7sXyncP9zNGNtd9+S+Q
	 UXT9lb8jNhXdL+uJIqJUeMixB3sDNBao5hU1O9RUFQgqkxYxlmieAzG/04fP0nwoNrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729094;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:References;
	bh=VQo0CZVsJaArLCj+2yvD+FfhyLAqvwbMIqnmgJbAYBo=;
	b=LjfAZmIPkbDtdUo3uMaEqvmFgJLvqZR+hJKaHwmswi9rslOq6kkQcoRht8oqXQfpYo93
	 /4lcwTeUpHHlbQ29mYeUOaxNCxZ8W4Tdn0XAGEUXrAh9aB0gQHvQA8vVT7w0ZemtOtPfS
	 Jz6dzKz+Bu8OZwsTJj1XcCJzr+k95gNvYR8Rhlvy1PbkUZ05nv1zKcsh1/RNJnKnSM2Xq
	 8XVaMVq+zW1MBE1ab+0BO5AgX0FH4qeoAKyOIZ1OBwonX/Ar/DdrqBWTpQUQZ+4BSDjR6
	 kYGgKdIYJ79aIN6ty8vDlELJU9jAKmwKc1XkRRbT4pw5D+Yv4Z7pApSbhkMCC4uvdvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=r6KqC+6D;
	arc=none smtp.remote-ip=66.163.187.146
Received: from sonic316-20.consmr.mail.ne1.yahoo.com (sonic316-20.consmr.mail.ne1.yahoo.com [66.163.187.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C401606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C401606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=r6KqC+6D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798729092; bh=VQo0CZVsJaArLCj+2yvD+FfhyLAqvwbMIqnmgJbAYBo=;
 h=From:To:Cc:Subject:Date:References:From:Subject:Reply-To:Content-Type; b=r6
 KqC+6D0BtD4LwR6JZfgUliQNnyydx2iJPFP75kwXeDcSOF0LqwiX7XoPRXVsTXXe5xW0X9Kqducfo
 NlTgKhwb7mtnzgtGVIjvHHt723xlOkSmw/47mGloV9srUwp+FxMCL+sfGTe1K1556ej9uUOYsex2V
 KuevItBKIJx5wTWdqKSSdrAoldQJbJjbXXKirMdZ+ONa9KDT+lDWWssP55CP786Vmwc0XUZaWYLWr
 2TU0uSyapD7ZSvQb1NTgSDykOfIYsHkgnKKaTptFJTjL/MMrWROWFQjDeGKl0Cdu8OMe235uhNZHj
 1WwqZAaN/LZHGT+xfiHvdCwO7KXWt/sA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798729092; bh=GzP+wyMC7xnVnViZZCMst4vQMp20Tzum8CM6VwzwuOE=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=IYONgaijgt+zzkZoYhBHpgplPJp
 R0n5/FhJz6VfNylbex9m/DrTYZAUm5MWAUWLfOhmKTeIVpM/AFYfU68ecdKnTCFO8Fg032QJKJW/5
 mQreiNToHUNG1P+efwGCZFWO22NtokOjC6xgQVO3egP//SH6PgP6V2TH3ONCJPsmcR79tJ1gy6rrv
 cubEXdnYo0EYU3lhe8Mjv1ia/DP06ZE/PNsHjcZzOQbLJSTn73UZvoCPCGZPrVvV5OoODzbZcX9oY
 bjKtJdcDxkqR7CThCsrFkvcm45mGgHNXZArKPdeMO231YF1+koOzwngqn68smmpCD1EILik54Prjx
 C3kVUqw==
X-YMail-OSG: VYuIpHYVM1lnVBLq6gepGCio9sA3YxyZhbdugE2NqCHJPAbasHO1ayWFrB0sysZ
 EVhiOUWstF9G05.OHIqxJ_zp2wD3QcwPj7aJXJmNMmlMGRmzgpfKmp.mIXlyWYOiB8xtNHm0_int
 vC7b5MDgfY.oDGoirsVntH3CqeDPb3LKq2EKPn1jZvTuhWSTY2lSxHggwMAXX0_0iYQFd0jTPEPd
 GBLQlyjF.fyJ_evgO857jd76AxHL47kUG_MaXPPsFXY3FlTHf0zUP.KeW.OL.RwAfbpkGwgux1Qh
 KHyy8l8s1XyIXXSERY73iUjX1aFf16qnqglHa_1hO1sEJPUTNi0dR8lbRwu2rXMaL9ZQqBcd5E7X
 dqKYsBVa1Z1_6JdOOWle_33ln8uvy6bQEzCsbinuXeU4Yluzgntdzba2rQ5xthvPoRSZG93C81bM
 ly0D9N0o20N4zEJANDhZ4vq2_tTRRUsh831j6mwualZFFWzwtSC6oumPDK_3A.uB9zE.k6ynX9eZ
 1g1DLTM3h3zSwJefR90ZVfGkOT6XAfio5NlikAnujMbPxszAPGGaJsnYnuhdFs1qRDrqz9ZsQRR0
 zlFLNgmnp10EDvgz8gfQddub1K8few1AUeE2Bgi0ydKIf4xgQxdMthY9uv6h8dh2U92wyhmE4f5T
 RTH6s8lE21OtuR4eS2CVO5fDKZtiZ16I3AmawS1H3uM6zL4dmq792CllvpcuE4xmF_7cQkDVMcX7
 MCTbx.fkhKLH08ES90DA5xCEhz8KqyNvcL_i2fmr82M0h2XtJOhAGhWco6HpqN0ZcJ8fuaHexr.C
 B61UczB0lEWcaNBtUUpKv1stT7gQjDxyYpTMejDBc7xowGpx7IcbiuSnKL_9d5CWFqFWxw5vOKZl
 IM9sHtAEXlwsuVuXm8RzHIX5yhtksrosJDQlxSVcRDVJzwZ7yzTMLT.2uuM3PD8YhHL.iEAssgBe
 DACrXiGbqZZUC3z6yR5LMrk5foD0UPdIGh95Urh7aCHOsY4K7AYuCLvNTdEAuYVjW5d7lq_gcO19
 O6gCGOr85y6jZZpv0Vh_VHGrb1utwoQWFbNfC1w.YvI8alwtadjsJxVZQbUTAJOCtSoFIiI6ejPW
 .ttUTxYvmJ6N8Rxc89taJ6rzioeQyygPQUcIkuieCeFot2oitLBqqRuTwVSRcnhTsSbsTUtcOXMi
 r_aCcOTl5slJ22MxcSQCiVB0o4MRZ1Qdpu_BDpczl5.OuCrdhqFq8W0mp9_yzDNJbIxBlL3532WQ
 LacQEQ9zyDaYuF8GtYsHa8mxW.c1Zet.0goGROcbmyOQDRCTZjDxSNwhvOOGTHVnqm2.Bk3KvzPn
 NfrU5bSa_u_6SFhDXN5xkksznakOloGhzo2NrmNS5Z6x8aDkzSzwyG6k_y2dELxKSSD7puSaTw81
 Ir0qjrIQmFxWXiytL5wEUCeULr8Ask48ql3tMR6lF9VQSpXP1_bKx2saBY5fZg.A2Ff.07OZCSCN
 61KXJM_VNDHkN24dJanUH.aJKs9or9KafqMhAhiyfnuixtIYPpSFpnL7dJISnfQpp.9NQQHLAXsi
 8bT7oGHN1mHzUQqe91P.D3W3xOIXAfU4D7oNTJVikbY5DWXgL0lqkxB668xmUjJG0ml593msqIAE
 Igmvf3iCb4BztdSyTiD58S.0WOEKCzfpaLE0to58sofJVyGqA49s8mOR43NpGggkT7EPeTJxZblX
 RNFm2bnjkAcHy05_3uFIWXIHwzH8NmeIBtwugb5YguGc.BDwz.hcYMQpefSoK18x2k4oSImlIjpf
 j3cyRnuxbNXwrdYFY7Bpxbe_dVPZkG7qWxB1GnUavg.DhqGMW_7sB0HHigtzuhekfOFAYRjH6RqA
 q6qc2qbtjVJM1QXte2KzMUczf_6ZAXucFrL_O_Iyrga3rX.HdD5ZdSTQKjxI6HX.i8OM5AX4YXWf
 bCE1H1CPpj.nJBme4TS.C4KFT0hrJdxNaqKiT_IS1.qVt7dPmY8JqItxdOcneVK00ELY_K9HisNK
 S6ZSaFc5ox96aQ_Hvk30R9o13.1Er5mgjFWkd7kO7_.SoRiqm5lFV5A5Ge53XLcHVLIHx3KLelpf
 pi7KbsaHgFPFludmuvgN57XhRMPAUJtLdqWKv3ar4qykqNdDyW8Z8n.JXaCR1j0UDAPDtPdM6NR3
 xTdH9sny46rUjV8sfoH9ijKAXWhk9OH07LI5JGHAgH.61ZfYOp5fTv2iLOVkM._SCuk_21dCNZ5b
 lJokAeg4u1tvKCt878aw5jcSrqVYGol.7wW4w7yiVuw--
X-Sonic-MF: <elik@yahoo.com>
X-Sonic-ID: dc5ab277-bd6c-4d37-87f5-7d684236cf54
Received: from sonic.gate.mail.ne1.yahoo.com by sonic316.consmr.mail.ne1.yahoo.com with HTTP; Thu, 31 Dec 2026 14:58:12 +0000
Received: by hermes--production-bf1-8768df57c-pmft9 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 7eb0208db4b9a01aadb36f55216f6c86;
          Thu, 31 Dec 2026 14:58:07 +0000 (UTC)
From: Eli Kizhnerman <elik@yahoo.com>
To: Sukhdeep Singh <sukhdeeps@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	David Miller <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Eli Kizhnerman <elik@yahoo.com>
Subject: [PATCH net] net: atlantic: use kvzalloc_objs() for ring buffer metadata
Date: Thu, 31 Dec 2026 09:58:06 -0500
Message-ID: <20261231145806.4151692-1-elik@yahoo.com>
X-Mailer: git-send-email 2.98.0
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
References: <20261231145806.4151692-1-elik.ref@yahoo.com>

aq_ring_alloc() allocates the software descriptor metadata array
buff_ring (struct aq_ring_buff_s, 42 bytes per entry on x86_64) using
kzalloc_objs(). With the default 4096 TX and 2048 RX descriptors across
8 vectors, each TX ring requires 172,032 bytes (order-6, 256 KiB) and
each RX ring requires 86,016 bytes (order-5, 128 KiB), scaling up to
343,728 bytes (order-7, 512 KiB) at the 8184 descriptor maximum.

Because aq_suspend_common() frees all rings via aq_nic_deinit(),
atl_resume_common() must reallocate them during S3 resume while
pm_restrict_gfp_mask() limits allocations to GFP_NOIO. Under memory
fragmentation this triggers order-6 page allocation failures and causes
pci_pm_resume() to fail with -ENOMEM (-12), leaving the interface
detached.

buff_ring stores only CPU-side software metadata (DMA addresses, skb/XDP
pointers, RX page tracking, flags) and is never passed to DMA or
virt_to_page(). Both aq_ring_alloc() and aq_ring_free() run only in
sleepable contexts. Switch buff_ring to kvzalloc_objs() and kvfree() so
it still uses kmalloc when contiguous pages are available and falls back
to vmalloc under fragmentation.

Observed on a machine in real use (Lenovo ThinkStation P620 with
Aquantia AQtion AQC107 [1d6a:07b1] rev 02, subsystem [17aa:1046],
firmware 4.2.44). Tested on the same hardware with ethtool -G ring size
transitions (512, 1024, 2048, 4096, and 8184 descriptors), 12 S3
rtcwake -m mem cycles under buddy fragmentation, and 9 days of normal
desktop usage (18 additional S3 suspend/resume cycles) with no resume
failures.

Fixes: 018423e90bee ("net: ethernet: aquantia: Add ring support code")
Signed-off-by: Eli Kizhnerman <elik@yahoo.com>
---
 drivers/net/ethernet/aquantia/atlantic/aq_ring.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_ring.c b/drivers/net/ethernet/aquantia/atlantic/aq_ring.c
index 6ff916fe2..2d7b26675 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_ring.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_ring.c
@@ -20,6 +20,7 @@
 #include <linux/netdevice.h>
 #include <linux/etherdevice.h>
 #include <linux/rcupdate.h>
+#include <linux/slab.h>
 
 static void aq_get_rxpages_xdp(struct aq_ring_buff_s *buff,
 			       struct xdp_buff *xdp)
@@ -139,7 +140,7 @@ static int aq_ring_alloc(struct aq_ring_s *self,
 	int err = 0;
 
 	self->buff_ring =
-		kzalloc_objs(struct aq_ring_buff_s, self->size);
+		kvzalloc_objs(struct aq_ring_buff_s, self->size);
 
 	if (!self->buff_ring) {
 		err = -ENOMEM;
@@ -991,7 +992,7 @@ void aq_ring_free(struct aq_ring_s *self)
 	if (!self)
 		return;
 
-	kfree(self->buff_ring);
+	kvfree(self->buff_ring);
 	self->buff_ring = NULL;
 
 	if (self->dx_ring) {
-- 
2.98.0

