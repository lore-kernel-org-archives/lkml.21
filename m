Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116044;
	b=lIm4HynukKW9FgELDgepc8FTtgwx8TlvDwSipGJt+q71umIg/irxSzSLf8z5An5kteJE
	 O3Za0l81BH8rgrMFgF3tyVzbCRkQdjoAFpDs5FvOIozbYqw1SlSfSUvmhkhFhrNh9vmyN
	 ZBNB8fnjbXEXyGl62Th4n683Cv3FIiWYAL9SqrU8JaDfmlqde8mjgJHl/Gvsk/iI4T4n/
	 8nplQKsVA2BdLQ8TrVgX8cwOw0jlpxouIHPHgf97Pzvnbq1Ivy4RKm84Cr0NcmVGyxKJO
	 SZ6W7aWPcHleB0dPYW0pp7JkAFB6oLcd+Ik4ky8y2nFkXHSAdqFPEHSiewrxUn/l8TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j89hzuM5bfK/DmjupxcRyd3Mqj36mChgYKeiRtge6Cw=;
	b=OE4a6KcHgvHJa6lGx9ePPglM5GavuappVjV1hPA5RTs34pI5MAiWWYeiiGOz8MY3q1bQ
	 njU+kOOh94a7R34cOHyANGZVClUX2kYq60z5PfhJyUrN7+3JECYm98qlw3a/VHDv563Zk
	 JGt8tzqsHQd9fyYfyjPeTDzrjl0N9+Kr4dp4HVYrg+MxZQJvGCxqKBN42QxtjUrL1oPPS
	 hh1CXrxjs4BDhKH/d1XsssM1kWu7cEoy8Ly+4Eeo1rucgIaErS+94NvxI/1vOT3ZIE3SQ
	 eT4Ekffd9RvVqtGAWusgJ02ZEro9FbCQ+/D0tqVzoXkAOM0Y/toHbF+s2G2zZb5lxuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Mvqg2MQV;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F18606A68B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42F18606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Mvqg2MQV
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded697ba49so1733524a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116043; x=1796720843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j89hzuM5bfK/DmjupxcRyd3Mqj36mChgYKeiRtge6Cw=;
        b=Mvqg2MQVJsnY1OyW9yiz4+sWMcTnZRxjAaimY9b+YWVTigJPNQNsmm/m3cYtaRMCud
         vsdShmuFSV2YqxXmstYq7qnOURxOVmBcHn7Z6pT8v0j3vPqF57YD+H9JgSuOdMZYQBBs
         QDiu0T6DZxlzFFvwJXICCjqDXqXrWKkNreOZY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116043; x=1796720843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j89hzuM5bfK/DmjupxcRyd3Mqj36mChgYKeiRtge6Cw=;
        b=qlsciqdKrxoNjEfKT2JN6mry5hmcuyxj+0vN5+Mo5hLwBd3+HHs59vtOblQOMXwZdQ
         kPj6Kt9vYPfYpbn7atDJZvysKrrsTmVPriCl3Pw28bhyRc8sHRMlMvM6rFhLlJms1+1x
         tBISix5GqG1O+bjmy3Ek0I+LS6jnis7/WYq1cjBhZXdl3E9l05Yd+thaqXyWD1gGV2p2
         Un8OAYg2roaXVm1mAwttFAiBUqg28aOLcXM4q7e5CWWM2xBfRW8q7fF5pHIcSWfsoPEk
         99rWx/e5W6IgEDyPnoMVSkKGxiosAjPZtmME3t+5te0CE9ZxQiyRo4NUfLb+WvV84CRv
         1dkA==
X-Forwarded-Encrypted: i=1; AL+hErEKuJb6E/mM2H8rbSJLusJ0eiKiUYPFS9AxuOOBr9bjkpEEd0qSGUm48ljsUOvAXohL1yfpAowkHIICSs0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+A/+Klm2L4b9yqQNK2J9wN9YjxuFwhLGoKUBGH3dCv5rs0k6FA
	o+iIUg+jiIZv01g+VcwcpO/0x5zoyW9MC7xjgtEnoVd+iszf1C5Hxaxf1sb9NmSQjQ==
X-Gm-Gg: AZFdTZedDVeapSQtcLHirXFo1PJQ6Lvk5ccgXkN7w3szawszeypAIykS1oulIfgJsAP
	CudxsfQwkV3Xg2EP4vmOLnmuwgYW2CgNhHk8pJ5/QsLuKpXumiEedH+ofbKD+vUZh9huAF3fNon
	hJLt6T2UPuGDjd9DuRsVTx3oC5LFG+L8B5uCkeCb0MuEK0QP2pdjJtIqT9oZEFbzZCxpO2U+P9A
	Er6+MErEWIW/RCSz5aBgdKPz669G/CRYksIMFME0/aSWd29ySoEsGghDB/BQJ1gE+EoAlCost7q
	phJSXagmq/kkqdSRz20F6KtLHA+HoOS3GtsynqUxC/QNto1lea5YsEtv0hxh/SAhubDbbAVejhy
	leDcpfzig8Feu87cSkC35SyjDHyM6TRr2+f1aENIquDuLTtpVK2FJfNB0RsCkURT9uw8WjRb5Jd
	RloTSboGUqK6okVCpTX4NS3e1LdB9M1kfty+l+YNioSpKMK39BaZL7SBPzDLpqA+zkb5CKT1HC+
	WW5ahSe9ID4o0rBLMFlD+RfqbM2Uvzc476k3e0EQO3PlpKAtA3AQIYZFvjv1M0z9Q/2KuWqK7My
	bHfiX/Y5A3444rvVqh9o2FC+7KEFm/1CdtT3NkpdO/LcTcoMHG3SfogJiqzs7FrBi1bvTduaK/6
	r200aNMZRGCz///ZPAw==
X-Received: by 2002:a17:90b:388b:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b41c982e09mr36619599a91.66.1796116043570;
        Tue, 01 Dec 2026 01:07:23 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:23 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 5/7] zram: create debugfs dir after register_blkdev() in zram_init()
Date: Tue,  1 Dec 2026 18:06:38 +0900
Message-ID: <20261201090703.1040645-6-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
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

Move zram_debugfs_create() after register_blkdev() to slightly
simplify error handling.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 9b9c21e6aebd..3a6360e1a5a0 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -3339,16 +3339,16 @@ static int __init zram_init(void)
 		return ret;
 	}
 
-	zram_debugfs_create();
 	zram_major = register_blkdev(0, "zram");
 	if (zram_major <= 0) {
 		pr_err("Unable to get major number\n");
 		class_unregister(&zram_control_class);
-		zram_debugfs_destroy();
 		cpuhp_remove_multi_state(CPUHP_ZCOMP_PREPARE);
 		return -EBUSY;
 	}
 
+	zram_debugfs_create();
+
 	while (num_devices != 0) {
 		mutex_lock(&zram_index_mutex);
 		ret = zram_add();
-- 
2.56.1.839.g22a8290db9-goog

