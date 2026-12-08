Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.50.58.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748475;
	b=UYUrWYt5pTzO9+iw+x9fAEAJ1Pb17qJQkz5MeMGHxaYzb3UJO8rN2l59sAviecA8odRX
	 ePEimlzICt+8YIfFN9jbPOmNpUvMlLXBtKDXwSHun3mHh1YZR/ayW3XhbtN0gOs6kPkqi
	 K8YDDNQF0f+cM6hhpZSFhqaYYBD9RtxIRIAQBtAlPv2L7NAeZkq3/z3p52m8pq5kbwTpx
	 TRpSKgQCZFMJAf5H22ePQzTvw5oP3R2bf8p3k1jr6mu/qLtYgi1cR5t9bUgm9vDekIYqs
	 MvqsB3BuLvPEhuhOOxPg/ryMcyjNcK9bHxFzN4WG8bAviDm93Nj5I9CnBY1kEO9Seyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748475;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=q9robpJSNJ+WSDFpWcL7f/t17AXulOJsO6DZu3D8ipo=;
	b=x32GA0YXC8gygYzkMlWQWmxM+A6XNaFsdDxAPR8oiDRZLdUqm2qlG0WESw5voKaXNsU/
	 wpbBIAS6ZTvPicJe61G+XsA29fZe4bTEulnHmBScX+mdkzOlEHlvntV3OvHn2iOSi2AOO
	 BrHDiA++SiIaBifQQSJTaTPhA5NA7MO4mr9W7xGcitf9HoK5NxRuLb6bhrUHc5xXPzKSx
	 OfuKhE/dkML7cnrpmsY2DB/jsFBcJ4H/p+0Yn8UDbxo/TLPr/Nsj27HixGisYXYF5pEBl
	 7EaLpdDgRMzhy68az4ar2QLNgrtk1UH2kuPa2LpDzqfw8gx/4kiNN/9QWkmFyYTNNNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linecorp.com;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=uayb3sbb;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=adNbmE0X;
	arc=none smtp.remote-ip=116.50.58.190
Received: from cluster-m.mailcontrol.com (cluster-m.mailcontrol.com [116.50.58.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95C2606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A95C2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linecorp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=uayb3sbb;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=adNbmE0X
Received: (from mailcontrol@localhost)
	by rly12m.srv.mailcontrol.com (MailControl) with ESMTP id 6B8GlkRN2762712
	for linux-kernel@vger.kernel.org; Tue, 8 Dec 2026 16:47:46 GMT
Received: from rly12m.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8Glc0q2762615
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Tue, 08 Dec 2026 16:47:46 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly12m.srv.mailcontrol.com (MailControl) id 6B8Glc8V2762612
	for linux-kernel@vger.kernel.org; Tue, 8 Dec 2026 16:47:38 GMT
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by rly12m-eth0.srv.mailcontrol.com (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8Glb9I2762604
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Tue, 08 Dec 2026 16:47:38 +0000 (UTC)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so34910eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796748456; x=1797353256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q9robpJSNJ+WSDFpWcL7f/t17AXulOJsO6DZu3D8ipo=;
        b=uayb3sbbUf8f0mKI0a7bTkKQQ3wN+fmfzkVKRq9yP8AWViavCqyyCPpWx4nSQU3bBk
         c3Kr4YtHaaZONdE1h0ZoZzbi+YKTQnJ9EfIhrcFE9i/bC6XHzE8y+EUPjEnYgxGFvb9C
         AK8BBLD9O/XyTq3J8zwJl89YZQCLeO++Cd01k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748456; x=1797353256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q9robpJSNJ+WSDFpWcL7f/t17AXulOJsO6DZu3D8ipo=;
        b=R4VtdktSiW8hVDfpH3Gv0GBrwEgjz7Qp9ayOFjAtZW73tki1TW7lTivRcJt6w77CJL
         oGVnL2omUJwDKf3gasBIF4hp7ypWkl7Y7PSvJEiKGdwxKvKzT/rbsu3HhA5Ah56kMHri
         jFiav6s/w8Gle6ZAmG7vWY5xB9ZCiA+wroeE4rXjNjnaa+jDfsZGW3EAgXvL7jrjQEkt
         ElStuseLTrRN7gbN5NcBLKbk1mBBWuo/9vgZenqEjpmgUBt0zYLCTqRT3e22a9QnXoZ1
         gpypnbhwNTbgA1b+320dQ88qtDXFXfnRg0wk/qF0L/mLZ1ojab3DaBEfN0HpfqBOr7P3
         CVkA==
X-Forwarded-Encrypted: i=1; AL+hErFzqEn1FITbu9czt1+c9BcYqYbS8fNUxWNXARcXXJdI7GGkBZ7DX6/Cwy0ZCoItdPevphH2wBKygWT5JJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmfBNAHh9T5+3Xzh3qhJAYkHD/qWinhX86aNKLo18aiQHEaFpa
	ZmSLNS69Kc21o36srRNB4scSiV7cIfs8wJtufKJhZiGfnVzz7e89h1J4vpPwYOKs7K0zf6cPR8L
	S0fZfZNNu38yo2Twzvr/PNiZ7fzwl9Zy+uvkPYflSKnRqEfnA5lofGwFYoJDdpjq87fz3H4HMk9
	u4UBqp/FOaevUMqYoQ
X-Gm-Gg: AZFdTZfR/RF0O8XLkQCDWM/2NSRbiItCkuqcu3UM6EdGF79m5toby5w5UdPXSriOZNV
	nWo43XHyc8KeDVnU7y+Ybm2l99WONBo5EyXbqhm67PspVCKiNJF6G9zWji1NPfd3PJai4HadL5H
	MCDe25uWzPcMzKVk9OM2q6D9AysCi2bfLPl9wwcrWLptDemlxZFnUe7x3g7UR4ZE56ZR85Mtguk
	J4IlazFdrKmBVQVs3GVyrrAx0OuoBtXvgoyfgBDuoNOQe5uFxzhYEyBKFibGoChYRstuuqpW2kt
	M7TkcmjZNnrINRMGNCGvXiV00/iqX8l7gXW7kq+11cHafyb0YdDOlym8qooraEUSJlvOnMhGSWr
	57p8bTNjKxjOq6S1/f79oOlvc++CxdK4o2dDyNN1jnUChfHVBkgCsMADBWAGMpIM=
X-Received: by 2002:a05:7300:b214:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389bc3aa883mr124693eec.13.1796748456362;
        Tue, 08 Dec 2026 08:47:36 -0800 (PST)
X-Received: by 2002:a05:7300:b214:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389bc3aa883mr124658eec.13.1796748455766;
        Tue, 08 Dec 2026 08:47:35 -0800 (PST)
Received: from [127.0.0.1] ([103.2.246.231])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm53978717eec.20.2026.12.08.08.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:47:35 -0800 (PST)
From: Kenta Akagi <kenta.akagi@linecorp.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: [PATCH v3 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
Date: Wed,  9 Dec 2026 01:47:13 +0900
Message-ID: <20261208164713.9536-2-kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208164713.9536-1-kenta.akagi@linecorp.com>
References: <20261208164713.9536-1-kenta.akagi@linecorp.com>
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
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5Njc0ODQ2NjpGUEtleTEucHJpdjq1U9UfIK+eytTsKcz7bhFKOL1HAXQ95wg6Wz3IOc4gxJPGHQs/ROa0vf0Gc/sPgJhr0/glq+BM1xylHvLx8fgwW/fsKiierccod/U+0xU1qUOTvETtU/HV2CBSraI5n6nxGRUn6TrahgtvrJy9+ctJQsdfEPiJgc/TbodkQ6tAcaFVjg7A96ESydSbhEHjo5o7t04+lQ15H6nSJIx1sYI7xi3zSyUP8knOYxmXFBsEhGbYKO0AJhxugVmvjnt5SBxVdimwPWgS8RJa3YsME/ho7gJ6bVxziTgSaSvFMetnZoELxNsYIwwkTWNvCbSZX3MYXRPKxCu4UKii90E8d0k2
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 74.125.82.200
X-Mailcontrol-Refers-To: 6B8Glc0q2762615
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:to:cc:subject:date:message-id:in-reply-to:references:mime-version:content-transfer-encoding; s=fpkey82084-1; bh=q9robpJSNJ+WSDFpWcL7f/t17AXulOJsO6DZu3D8ipo=; b=adNbmE0XeFCUyPPyUrjKHzuRU1zZ6y8OIsFZYHTY3h2zlTN2zTUJeB8uVlbMJYxS1GS0oI6kBRyRkaNG0k511oeNVwyPSxgpl91W1wCXJMLZJhiZQsoqMbRxZSUgauz61pqyb0UR3nF8flttIWZqwSGkTdIeNRFnMC2rosLxA6h7cxO0Owj7PTcIbSWRv6sL58h8FMraStghNQUnmxvFZ0Z0ey7hveOOWjXpcRjVpyixJwX+inmB4NC7E3xOq9X1UbgzAyE+9uD88Em435PttfpTzNWOkiLGjvKHp1//PM+w5fDZL6MD3cbCZRsYDJ4leL8rNQwL9+E9zHV2I9Tz3w==

Commit 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating
command buffers") added a command-wide SGL length check before buffer
allocation. The check rejects lengths above NVMET_TCP_MAXH2CDATA,
currently 4 MiB. ICResp MAXH2CDATA only limits the data in each H2CData
PDU; it does not advertise a maximum command transfer size.

However, nvmet-tcp does not provide get_mdts, so Identify Controller
reports MDTS=0 (no maximum transfer size) by default. An initiator can
therefore submit commands transferring more than 4 MiB, which the target
rejects with NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR.

Provide an nvmet-tcp get_mdts callback returning NVMET_TCP_MAX_MDTS,
set to 10. With the current CAP.MPSMIN of zero, this advertises 4 MiB.
The existing allocation protection and per-PDU limits are unchanged.

MDTS and MAXH2CDATA describe different limits, but nvmet_tcp_map_data()
also uses NVMET_TCP_MAXH2CDATA as a command-wide allocation limit.
Match the advertised MDTS to this existing limit so initiators avoid
submitting commands that the target rejects.

MDTS enforcement remains a follow-up. Passthrough is unchanged:
nvmet_passthru_override_id_ctrl() may report MDTS > 10, but no failure
has been reproduced.

Fixes: 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating command buffers")
Reported-by: Alfonso Kuen <gerencia@idkmanager.com>
Link: https://patch.msgid.link/20260829013900.10392-1-gerencia@idkmanager.com/
Cc: stable@vger.kernel.org
Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
---
Changes from v2: https://lore.kernel.org/linux-nvme/20261207102116.70518-2-kenta.akagi@linecorp.com/
- Calculate NVMET_TCP_MAX_MDTS based on NVMET_TCP_MAXH2CDATA instead of hardcoding it.
- Add a comment explaining why MDTS is derived from NVMET_TCP_MAXH2CDATA.

v1: https://lore.kernel.org/linux-nvme/CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com/
No changes from v1, except for the trailers.
---
 drivers/nvme/target/tcp.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 3a6ac459c583..07e514180248 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -5,6 +5,7 @@
  */
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 #include <linux/module.h>
+#include <linux/log2.h>
 #include <linux/sizes.h>
 #include <linux/init.h>
 #include <linux/jiffies.h>
@@ -28,6 +29,15 @@
 #define NVMET_TCP_MAXH2CDATA		SZ_4M /* arbitrary limit */
 #define NVMET_TCP_BACKLOG 128
 
+/*
+ * NVMe/TCP defines MAXH2CDATA as the maximum data length of an H2CData PDU.
+ * nvmet_tcp_map_data() also uses it to cap the whole command.
+ * For now, advertise this per-command limit in MDTS.
+ * This formula works as long as NVMET_TCP_MAXH2CDATA is a power of two
+ * above 4 KiB and CAP.MPSMIN stays 0.
+ */
+#define NVMET_TCP_MAX_MDTS		(const_ilog2(NVMET_TCP_MAXH2CDATA) - 12)
+
 static int param_store_val(const char *str, int *val, int min, int max)
 {
 	int ret, new_val;
@@ -2302,6 +2312,11 @@ static ssize_t nvmet_tcp_host_port_addr(struct nvmet_ctrl *ctrl,
 			(struct sockaddr *)&queue->sockaddr_peer);
 }
 
+static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
+{
+	return NVMET_TCP_MAX_MDTS;
+}
+
 static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.owner			= THIS_MODULE,
 	.type			= NVMF_TRTYPE_TCP,
@@ -2313,6 +2328,7 @@ static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.install_queue		= nvmet_tcp_install_queue,
 	.disc_traddr		= nvmet_tcp_disc_port_addr,
 	.host_traddr		= nvmet_tcp_host_port_addr,
+	.get_mdts		= nvmet_tcp_get_mdts,
 };
 
 static int __init nvmet_tcp_init(void)
-- 
2.56.1


