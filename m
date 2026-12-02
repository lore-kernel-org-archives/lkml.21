Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181659;
	b=ZOaB1cCF9MIhYr0hnzvpGVe4UYHHjNpYB79p+hwczv8tbGK3SuF/L8i+t3kEf4LbsR21
	 UP3jyfnD3ZOFGF9OXzl+oq24brVcqz/3FbSCa5qaq218wz8nWEeE61VXWTowS7gshd08x
	 2VzCjjPc0CyGZ/PFkANvDkqCRwzuj6QccXVxLemu6KSPMvG2T5yW5Fw/aa+tKbCKEiH1V
	 qOa7SYHer9iDLYwYZIe0hgsb2efXk7V3uooggaVgrzzGlvWoSmj7DM9c25kbSA86NoFB/
	 bEt2KxRwnDZ4Hj3ztDy2UT+3hF+hGfxAdp5AjVWiIXpe1AWb10eqIpPKnetA+2kHlvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pGnf+VnQ0gQ7k2zw8quRAD7vhomhFwFgMcbXWz8relg=;
	b=b2rmNr3ghZSyYqio+UIVmstgFtwdu8fyw3eANA/gGQq8JXOa2cspbm6B0UmVy108afMV
	 3Nh4hhr4vX6TojidsvJnoSPo6hdCUBAmnjVvMdZ4c/d/fz6L3JKi1QL/aojy93jTuEXMI
	 HuuXfTqHesyPVtdiGKKAEGe9w8tZEqx/3ktjMCLbyJNmvfYT3Y0zTeUzjzumbGcFZlmi9
	 V3yBJhqxzQSgqTA2Gt0z9eDxdj7QWRpUUarRx+zK9OC8qZUMoh3mzkUBlKuB0U+6ayoao
	 fFSy35Emy/hoouDrtF/wErzx8TkCOaO+6Pj8MSSfjHWeZ08cxIvzkbm6B42O2iKk5JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DF8k4xOU;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72009606A681
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72009606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DF8k4xOU
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso96959455e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181658; x=1796786458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGnf+VnQ0gQ7k2zw8quRAD7vhomhFwFgMcbXWz8relg=;
        b=DF8k4xOU68aBgTCfwq99xdT6q99vaEfvdlfWYiHFPzhEgQN4U30rFz3EtlJj3AxKa1
         tDRgqOYWrn5Bxm/dtcOZwEHN6Oqh7U6G3vWFMyFV6TxyTVEr4NUoltf5iXLm9/tUX1FU
         SDXBK5DCTmcAn6Du423gUqjnknMdTCM8X06UAFo1BsDmsekDBSbnYLLZlYMqIQKyfOaY
         dlh9EBnluECYRi5PUIeWCPnHD6IpBLiDPJZRqMZ182uFHQkVHAhm9sGfU/ldbkK+n/gz
         DQZFjVrfu+zEAJcwua5wEJ2eVMCWU5h7FngG6cIeC7xrOz78Su5TTFaZNv5pXoFfnIlr
         Qa2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181658; x=1796786458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGnf+VnQ0gQ7k2zw8quRAD7vhomhFwFgMcbXWz8relg=;
        b=RNGPZwwS7hRIjJRc1LXcvJQe/GvxKf84M+3VvI5Gty+iEyPxhJ6CET+bIYoktU9HPA
         glfWVQFMthvSMAPkE3DWgbiSgSJ7H/DfCtKMsungvquXXAaUaBRz4kl8uZT3BIbVvynq
         d9ipMoExNBTyStcksmnbnkfRQig8jg7tivvQ1iLkOCKOeEdRQM9epFLW2e/iIbTzf04s
         WZjn4xNnB2HfNbLKnmiJV2ali6y5YcJ/ErLVUxKuw7pD+VL8MH7dqwsQatAfi4RJNNZG
         8Woh4u48D8eFqVxnON4sFneToInzOFr2GgZwGl8EdebxkB/Yfh5NLMitblvRU1XT6Ad1
         eDgw==
X-Gm-Message-State: APuU4Z8Z1sTZx4UcUsiCDchSqLL89jAp2RXg6XlsoOzl+/VbBjcAghos
	gAO+Ew0yKM2QsWaD3dX5DRtsc7DTj4wX5M7oWfY1Xt6olRHX/jcg3p7kLcjKseWV3StfhUgZ
X-Gm-Gg: AZFdTZdnKNAG0n62V/JToyzSxQWCnoH07UHJzYwsoHYOiXepahm0JSxF3dsKuklNlot
	KOzYmcJ4lOvCZc5wudifC1yBGv9uRQDtp/q+s1Er+K8FX6TTyZFHnQ+zZTcvcv1cNzvRnZSojQQ
	pMSbeT1LQZstMfr2WCnIqnw1SZn9eKnrItKHi5soydU3L6E74FvkLGPHSAFbJZrU3QdZnh2MVGP
	aAYhD+MIUyerq+0eK78zQhFtMPoR5a029/EN42gG2XGLn9nsSqq52gJ0xfI48JHc2g3TRjIq5Xu
	TtYN5fxUiDR9gg7r6I/LqYtaPvxSvDbDXIFQc+/e44vC+JLPxzU7NmsoGjyeeWD5CUduBrlFiXQ
	RBHDSTgyN2+OX+oITicofo1I1Cfdx3CburjNfAC1n7CViCmNJ24fiHn+GXSO0/D0aEBqU5DFbBm
	sLfLna08kysz6JS1mFKSwTuODUHzK1BN/n6bpUotOS3ZfrvLiNBx4NlNssGSL4ZaQpwhGwzw1jb
	1XKifF648p7OZVSem2YS/TqoqU75jVpp1BW4IKVWEkW+iBO4m6W9o4YLiIJLnIbTF3w4bbYzqHD
	w0NZdlvwqwSUB9AyNGJPlPSAJjF4ONCxGIN2Tv08IouZjJNCfsFuJeF/Hso=
X-Received: by 2002:a05:600c:4e0d:b0:4bb:69b2:d3b3 with SMTP id 5b1f17b1804b1-4bb8881eea5mr761549515e9.27.1796181657852;
        Tue, 01 Dec 2026 19:20:57 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067a0e6sm571874835e9.4.2026.12.01.19.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:20:57 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Chengchang Tang <tangchengchang@huawei.com>,
	Junxian Huang <huangjunxian6@hisilicon.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org
Subject: [RFC PATCH v2 3/5] RDMA/hns: Size the doorbell bitmaps for PAGE_SIZE_MAX
Date: Wed,  2 Dec 2026 03:17:39 +0000
Message-ID: <20261202032044.1705331-4-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202032044.1705331-1-ericcurtin17@gmail.com>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant. HNS_ROCE_DB_PER_PAGE was an enum constant and
sized the order0 and order1 bitmaps in struct hns_roce_db_pgdir.

Turn HNS_ROCE_DB_PER_PAGE into a macro that is evaluated at run time,
add HNS_ROCE_DB_PER_PAGE_MAX based on PAGE_SIZE_MAX, and use the latter
to declare the bitmaps so they are large enough for any page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/infiniband/hw/hns/hns_roce_device.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/infiniband/hw/hns/hns_roce_device.h b/drivers/infiniband/hw/hns/hns_roce_device.h
index 5890ee69247c..1cd57a0477fa 100644
--- a/drivers/infiniband/hw/hns/hns_roce_device.h
+++ b/drivers/infiniband/hw/hns/hns_roce_device.h
@@ -166,9 +166,8 @@ enum {
 #define HNS_ROCE_DB_TYPE_COUNT			2
 #define HNS_ROCE_DB_UNIT_SIZE			4
 
-enum {
-	HNS_ROCE_DB_PER_PAGE = PAGE_SIZE / 4
-};
+#define HNS_ROCE_DB_PER_PAGE		(PAGE_SIZE / 4)
+#define HNS_ROCE_DB_PER_PAGE_MAX	(PAGE_SIZE_MAX / 4)
 
 enum hns_roce_reset_stage {
 	HNS_ROCE_STATE_NON_RST,
@@ -395,8 +394,9 @@ struct hns_roce_buf {
 
 struct hns_roce_db_pgdir {
 	struct list_head	list;
-	DECLARE_BITMAP(order0, HNS_ROCE_DB_PER_PAGE);
-	DECLARE_BITMAP(order1, HNS_ROCE_DB_PER_PAGE / HNS_ROCE_DB_TYPE_COUNT);
+	DECLARE_BITMAP(order0, HNS_ROCE_DB_PER_PAGE_MAX);
+	DECLARE_BITMAP(order1,
+		       HNS_ROCE_DB_PER_PAGE_MAX / HNS_ROCE_DB_TYPE_COUNT);
 	unsigned long		*bits[HNS_ROCE_DB_TYPE_COUNT];
 	u32			*page;
 	dma_addr_t		db_dma;
