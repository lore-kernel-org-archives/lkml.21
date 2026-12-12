Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071449;
	b=oBRmJs70BC6GMkM6JHRGVW/YAt08ZOAYH400shapNRLDcC3/7DO0Z+Hp9P8A1f+XLGh2
	 ++hENq0JMPyDbruYILGGO8e+RXtjpwlRCEFqAxAn11E1mD+OC0oHkamYghCZ3ZRs5DFYg
	 Hf/CkWHHs7ecekqnlvf/W/Lc1dNeKeKBRP+4qg1tnichWFEQunMfQEOB1idxhvcUyS2Rc
	 mySlGLopBnIXB8UD8LZMszl0BQvkY5x9Mgrux3ZmqpYdEFTwxKpTg1Fd1ghYeE3yOzPon
	 lwsfS04XrFA4dx0shG3PBvEjsQyqk+WcXQsaIhNRRnTD4I/5A4ZogcWNBqHPIpHxjUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=asfI7Aq7UwLUtmgcxoFUyvzgN2Ei1UZ8KGdRaZM9alk=;
	b=OgrmRcrNTFJvhY1omMpHaT05eioVIJXBLI0szWXwC45CemTR/LfBNE8j/Co/SAdGZXHV
	 nvJekQ7Y+bhKgwR1k9q+sRPKy5VMQ2UTUQJ5Jxv/gwnANCAlinAdbohowPor+iKz6y/1J
	 n9HhuwoheMdS5jAmojwhlDEe129B3HWkZ3J6Gqq/CdaLSLg0uOO7MCeX8B739Co4lfIJ5
	 ASsyw3l9TBTC02wr0VRISQegze29Nn9gjqodjMEp4WLEZyRfBkmFEMHCeKcIMEG5MLSf3
	 t4U/TLCxXGXPXHOHKzX5zk66Z0bEtDUW+uoKICqBru/L+S3xseBXdFA0WkXbTLG+tEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWMjpgYo;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E039A606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E039A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWMjpgYo
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so966814b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797071448; x=1797676248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=asfI7Aq7UwLUtmgcxoFUyvzgN2Ei1UZ8KGdRaZM9alk=;
        b=NWMjpgYo+s1LN0RKvslqyk0yqgATusM/RXIn8HuC8jb0PdYjASOzQG/R3A2UhCPVpR
         WWd/JV8WZe/vQZdnzGOXnnSv/hAiNx9DzsmOECbk/B713YV4L3gDUAecobgUKr7S1AZe
         /1aXlQqvkDGKZHuep4B3Mf+H0L4cxcFNf5v6avzTf1IeSF6aT6MQCyIdGXs5P0ZQ/t8z
         Ke/4PBsHARCZc/tMYdCebTULwSAzgzquMhqMxhYApYqnbI3tRc45HqER3kxUlgTrJTZl
         LnJJG5601T6l/zg0g56Xk/fmLuAz3J8VkrHHLpNTBW0WEhMTiCd3sRvWpPxNXvMJaDC5
         E84g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071448; x=1797676248;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=asfI7Aq7UwLUtmgcxoFUyvzgN2Ei1UZ8KGdRaZM9alk=;
        b=YlIEaJHYM1TVzSCtJvBymTLg1uXBOs2paBjsoSaS435ykmLQQ3fQLKLWUmGxmU36oB
         dP6gqo1IVEQGZCccmLmzXyLmlfaaQjVk86Xa9QvZXO6sqXIVb6VGZmEbI1EPmTiINckg
         FXPSpaYnavdKaDxsx+BUkfaeCswdpB1A05Sv1dg5LbkQ3X413pKlbupSjizG0TEDYXTU
         CmCQsICDp2AtE9M2v9pOO4e/oLG+hFyO8rWAOj+oi0zImzOSsB0yvDlyfpSm6TWsKSLk
         w8sKaEJNTw03wgvrZ3DbJXigwvEJytRQIhcZMIQ+XA8WP8O44D8mUlQUok78qFCuQHvh
         ESbA==
X-Forwarded-Encrypted: i=1; AL+hErHKvD/k+f2VqMgwvoZguxdlUEYtXAV2/aF3QdOKfnw0oMuTO+o0KElVJCrg2KqclpgWihk6AQgrCmQn+qA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9xYCVkvxZEVeq4R1NXBb+4hkZSc9KrnU6U4skFQf3EavdconB
	RXHjhd34c0UPrkIIz//yx1+zqWljsw8x7YNPNotPJoEipmB5cdD4VNk8
X-Gm-Gg: AZFdTZfiNtRXwc/M38NoS4cyqTlYi3EQsz/qGqc/mAeuCY8/YE/p8kQlMOaonHAEFJS
	4bUcAH9ihs3kH8Z6qe9GTwWqzJ6f/vdErT/ElfhQxJHb/HFiF9Ni6VBAPpvocvD8ugVlRpMcVp0
	k3A86sGovjLKxepe4Ao8JvjEgWvn/7dUJBbWPwODsaKFwlyVv6mAhK+dxBGDhFSMG1Eaxa6RDi0
	nmGYbSEKir1WTEKZKi9VVv78wN30jYfafHkOyMSz7aBvjdysSduRDfR/jhqOVjQO+YWYMTpQopR
	BCIk+JCkghz1hxVaZKODDwbDGdqQkKlR6wak4NRX9V2oh8xz3W64dAx1inp3ouy4AFgTBxfsV5c
	QOV5/6V47qC83WW6DFCX+rzlBNJDU0eWzC3OAsbRYskCEvZEWaLhbKmAiuYoGodumhyywK1AU4o
	n85xBW7zPggDVvVoG2/P7RICVLKJVg5bpSN3lST56IYkibs3QE2/HFoHqiAmR7PoXVf5et3nqfM
	M9vkE8LmRwxnamihS2Ubcn/zz8FGQbSl4oJZcHvjN1sDYNcWqKkW3tpEYVfNaXOg9odWYBqhCap
	Rvsrlbbko0QSDJLBDX9R2K0mZ6taNQ==
X-Received: by 2002:a05:6a00:179a:b0:8e0:2018:1480 with SMTP id d2e1a72fcca58-8e98402d1eamr1142503b3a.42.1797071447547;
        Sat, 12 Dec 2026 02:30:47 -0800 (PST)
Received: from dbg-srv ([185.220.239.100])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d93828sm9724b3a.31.2026.12.12.02.30.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:30:47 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: Sagi Grimberg <sagig@mellanox.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: target: reject undersized passthrough data scatterlists
Date: Sat, 12 Dec 2026 10:30:36 +0000
Message-ID: <20261212103036.13461-1-physicalmtea@gmail.com>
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

transport_generic_map_mem_to_cmd() relies on SCF_OVERFLOW_BIT to reject
short fabric buffers. For protected I/O, sbc_check_prot() overwrites
cmd->data_length with the CDB data length before target_cmd_size_check()
runs. A short data SGL can therefore reach the backend and software DIF
processing without the overflow flag being set.

Check that the supplied data SGL covers cmd->data_length before accepting
it. Bound the walk by sgl_count and use the existing failure path for
short lists.

A protected WRITE(10) requesting one 512-byte block with 256-byte and
100-byte data SG entries overruns the second entry:

  BUG: KASAN: use-after-free in crc_t10dif_update+0x91/0xf0
  Read of size 1

  Call Trace:
   crc_t10dif_update+0x91/0xf0
   sbc_dif_verify+0x549/0x790 [target_core_mod]
   target_execute_cmd+0x16f/0x580 [target_core_mod]
   vhost_scsi_write_pending+0xe/0x20 [vhost_scsi]
   transport_generic_new_cmd+0x2d5/0x690 [target_core_mod]
   __target_submit+0x93/0x190 [target_core_mod]
   target_queued_submit_work+0x56/0x160 [target_core_mod]

Fixes: e2a4f55c6498 ("TARGET/sbc,loopback: Adjust command data length in case pi exists on the wire")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/target/target_core_transport.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index e029b8303aa2..85107acd5f2e 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -1678,6 +1678,10 @@ sense_reason_t
 transport_generic_map_mem_to_cmd(struct se_cmd *cmd, struct scatterlist *sgl,
 		u32 sgl_count, struct scatterlist *sgl_bidi, u32 sgl_bidi_count)
 {
+	struct scatterlist *sg;
+	u32 remaining = cmd->data_length;
+	unsigned int i;
+
 	if (!sgl || !sgl_count)
 		return 0;
 
@@ -1692,6 +1696,15 @@ transport_generic_map_mem_to_cmd(struct se_cmd *cmd, struct scatterlist *sgl,
 		return TCM_INVALID_CDB_FIELD;
 	}
 
+	/* CDB parsing may have increased data_length without setting overflow. */
+	for_each_sg(sgl, sg, sgl_count, i) {
+		remaining -= min(remaining, sg->length);
+		if (!remaining)
+			break;
+	}
+	if (remaining)
+		return TCM_INVALID_CDB_FIELD;
+
 	cmd->t_data_sg = sgl;
 	cmd->t_data_nents = sgl_count;
 	cmd->t_bidi_data_sg = sgl_bidi;

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.53.0

