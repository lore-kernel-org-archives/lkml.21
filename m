Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002596;
	b=akhuGWN8vYXL8pj+vQda6blOf6yYBz3g1vukxxPs2buOXGWUcYD2F/noLakLdOWs76Pz
	 z5R6DR6Cn9WTRukVQMTodjyvj8UxD3N/ruiZHZ86hvvQTaQwteaYHWX57CMpJJeekHb91
	 Y3BJzmJxTb1wooNuPdPNB43EsK6Ywtxj0JeGjtcmCDS7cRA5+ar0FIPeIrQV0/RjOlPMp
	 HItNJZz+/HgRNCmiYLbApDETaKwIYyOgE/gp/55qVpTSo/EN2uDkPn/EDLHNuJ7uSc1JV
	 XiyqPDamseqpYUJMF0g++hkBJ/T+kji1AmLmf983GuP94FdtPbT2g2B5CiLlpEngQnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002596;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CQB8c4x4Vra4XqamqjRN4/Kf0bfTqJZEaxzJ/csFLTE=;
	b=wxdAQ60HZyKJ7fbmyuWZwbknKyAmI8yHZK33oUjtu46rVTz/TTf7NqBQd9dkFUfXbMFe
	 9dSf8l/CH/YetjgzQ5oTT7RhwgwHWb9O9lzLZOG4bMowlp1tEUjNjIPdDdW8wmCNXpnqT
	 TgZseTmYXuE4jGsW5BFJmefa6yC9FCcUd4LHEGAW/SjJsnqq2O0Ans8sLDTO6TEOAZ/aj
	 VidIm7MOgr7PZbjQ4I1It2w5FfhzeT7n5Q0KZTnpQOuyGTNlodmMJX/zx4nLVrNr+nO+f
	 zgljxsdPtY3BmLzXn3dEHUGO36EwZQqvAi5AQAcT14hPEd2xKYSuAqeUPTrTrORmYLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GQaVeQi9;
	arc=none smtp.remote-ip=91.218.175.199
Received: from mta0.migadu.com (out-199.mta0.migadu.com [91.218.175.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A9A606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GQaVeQi9
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=in4TcQ56H8IRwVKhLgTVEyN8Malb3b4jEwKsSNfC/DI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797002590; v=1; x=1797607390;
 b=GQaVeQi914lgfvARooxCd4wCIEIYQI64p02xbWMUkVzHl3NHtMh5b9J77qdpOLs2FRcfZVjW
 tgZHuu5iF6MDxLq+Gvn7xOQlwMKWshuaGf0m/G/vqYPeSPhgpdnX+RyAoDiG1D79XpApO42YHVC
 NrW5abOUNMmuWde+YsAmOGzY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a13b9100067e1140;
	Fri, 11 Dec 2026 15:23:10 +0000
X-Mizu-Trace-ID: a13b9100067e1140
X-Migadu-Flow: FLOW_OUT
From: Zqiang <qiang.zhang@linux.dev>
To: paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	jfern@kernel.org,
	boqun@kernel.org
Cc: rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	qiang.zhang@linux.dev
Subject: [PATCH] rcutorture: Remove redundant fwd_prog_tasks NULL check in cleanup
Date: Fri, 11 Dec 2026 23:23:02 +0800
Message-ID: <20261211152302.140098-1-qiang.zhang@linux.dev>
X-Mailer: git-send-email 2.48.1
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

The rcu_torture_fwd_prog_cleanup() checks "!rcu_fwds || !fwd_prog_tasks"
before stopping the forward-progress kthreads. however, the
forward-progress initialization assigns rcu_fwds only after both
rfp and fwd_prog_tasks have been successfully allocated, if either
allocation fails, fwd_progress is reset to 0 and rcu_fwds is not
published. therefore, whenever rcu_fwds is non-NULL, the fwd_prog_tasks
must also be non-NULL.

This commit therefore remove fwd_prog_tasks NULL check.

Signed-off-by: Zqiang <qiang.zhang@linux.dev>
---
 kernel/rcu/rcutorture.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index d56f168e7faa..40d164aaac83 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -4297,7 +4297,7 @@ static void rcu_torture_fwd_prog_cleanup(void)
 	int i;
 	struct rcu_fwd *rfp;
 
-	if (!rcu_fwds || !fwd_prog_tasks)
+	if (!rcu_fwds)
 		return;
 	for (i = 0; i < fwd_progress; i++)
 		torture_stop_kthread(rcu_torture_fwd_prog, fwd_prog_tasks[i]);
-- 
2.48.1

