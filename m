Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137270;
	b=Q84ZQfCmDDBTPx1jv/tsJpr6MVMiKprpPVDEjlf1Lkxn11x8OtaiYXy4Cy3khNf+obix
	 dJX9DGhG9wvZ3HTV8uOBLzcp8nmeg9hWheW7PX5Pu3gQFRwsDJoyJuhQ1ytpi5KT2wqhz
	 hvyiBgqJODPhJoF5l5ma//T0g7BBVTtGJvWhu+SfzpVtuEciNFvVEcXp6cORjlJ0kz9ar
	 rUXxJ2h/O+Ar/pQgfyUkiRS2fx9SxPvEpTzliJqRizIhmqXu2gEWBSSZx02pX9Ob2B+27
	 RNA4UW1cawsBubCUqiyVeBZEfmL4/gIIeV68oTXWQnTPwMOBdkvf9v6tluNwHwS/PdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qnGYTZ2rI4DPUcsS/o22Ks69353RI5bOyNETQUEm1MA=;
	b=WEbPNaxmakdyi0cKmLtZKxOwZA/sLliqjiLYdaQM0xnAfw4APaGGtsxp9WwFBHDy7R2t
	 ZCKEhz73IAeQiQyhaxOBmPGxfjzHDLBj4HnrqaFWHF00KBD5XKYF7W+BEuEYWVPOPHZQp
	 lee99mZaanejbzz0CXDcRHIeF5IZwLLTKoh2YmLexzAB79JEq9083TR4+jBkG+/iHGo3V
	 nNt3KlOgxwpZJJ1jt/WTUqeUbLmOD5KKYDOeZjhVlddpf87xL4B8TcJ5nUoUGWm1UQjoQ
	 7AQ18ew539BFyir96pznxOrT+KQUWJKiFrrFBqy3tyfXbDP13v0lT4canYHLvzEf1eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLkOuGtr;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52347606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52347606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLkOuGtr
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso994810f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796137269; x=1796742069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qnGYTZ2rI4DPUcsS/o22Ks69353RI5bOyNETQUEm1MA=;
        b=yLkOuGtr7xsBcXN0MPoeLNaZmBhecJM2jqzguqfpuegMAeiDl9JioaarwO6/XBLlkH
         PecZqtV71W+PNU9gJuFU8JU7i7isSmsrZzfmZpOqVRV8ZaLGZi/fOnl6rjtMUrpwukmT
         MGgD3y7gw2pSoE1sxO77b6kUchSK2s7MwgKP5Hui3tbi1OmDcb/5JpCkBF//TNMIeG4C
         WGVefCGfOr44r2ZIQH9gsjUp+3879+YSgBpVgzA1n4VbFjFfFZr84RWm/JoV98K16IrV
         Ka8vuZBQsE0mYuX/l6ZJUP59pBetSIjuOKsNTBdjVK6ltfSHYjzUwBAM5lpDqtX9NLXK
         gvbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137269; x=1796742069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qnGYTZ2rI4DPUcsS/o22Ks69353RI5bOyNETQUEm1MA=;
        b=pCTxzfeI2k4UjNoEv8REBelqQRtScYrN1a0RZqsCrg5M/8KTI28CuTcL9+zWFiX8lG
         VYDTYW216BfRqlgx78FCfDboDrBX1JXoffHcew5qlnzLzgHlDq2l1tsVpkudjOn3P0p/
         eta2YY4E47404QJfePjQs/un6Mp2/LYGd61EpsdfZZwhY1hUa3tq62ZQYdEuhm1Pnc6Z
         n6n/dK7EiyF+S203a3VsqgyY+r0fvd+5HxoGfwj+6C2KzjfSmsg2FuOTOAVoCvT/R45e
         4AmvnjSR8kLpb/U7qoIyoP1VtQNrCRjlLwho5+ev2AEJ2YKKkgXNBBhFlNIx0lsA8YuL
         oFxA==
X-Forwarded-Encrypted: i=1; AL+hErFXR2nnkrrU2V/BIQyfRRWrFehUIWTa1i2JImlPuCDsGh0rpd2Ir7UJV11US6qT3u1qRULy+2Bda5zsKiI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lfskwvgYTmo+68c24NJo7GQrfsR6gnOx7kfHIj/zHUrkDyp+g
	PIkpy/+oAVOjYFjnC8iY/ZZRPEl4UMsShjxChRNxlf7DHRb1ljePe2Mb
X-Gm-Gg: AZFdTZfH8+tcVHyAhLqOlmmjSZGN1BM7RQcIrl1aCaGwZMNLmySWErz1zz6wX5Iwvai
	T0hteKUCVZIkr0Da+4RveUs6IB6ZPZWXlZqZJb47sfm2F4MO6ue/oH6B21S+TrNViULcHyzmg6i
	2I2FxbgxB7qQl1r2dApaQortTnJAivy2RJZqbAxV5SXzpGpXHBGve++Y8+RfRo9cxgIA3yzEhao
	5gDKwrIsipzq7jijox/4o9bcFMKOsyXe7w8my4rc73WZ7wf2gP19iIZC0/yliI0g/nLJ5F73AO1
	NiRUISuG1Q54OTNei9P0T3gHy/b3uE21JPaXdyO1XKWGuc8LBY0hGgU0V94qyGflRRGldNAMV89
	lhHCGSbZcESqxfn+UNmiAb3LiF8wqvMJ6315mo3/SDqHgB7wEqEkuZoIgwg+C4v27by+zi4yLoH
	26Qc6Tg1Z3yv8KRU+p5JFeXRr/3Tzo1zKaBF5EuwlIiUFXaLq1V74TReaDq3mBGjQfddKr66lW/
	i+s2Cmf+iMKRQwCFM9v5fOSWAvOMWpAs2duX4h8VfLGhvWDAC1WGKqFxDe9OogP/O9JqUvoMmMH
	qSHf6YL8Q3D0qPalNLj1rjR3SCHI1MBCQm408vg=
X-Received: by 2002:a05:600c:1c28:b0:4bb:867b:f0f0 with SMTP id 5b1f17b1804b1-4bb88810708mr809181075e9.15.1796137268310;
        Tue, 01 Dec 2026 07:01:08 -0800 (PST)
Received: from grower.termidesk.ru ([185.32.132.89])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb85399d52sm954355915e9.6.2026.12.01.07.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:01:07 -0800 (PST)
From: Alexander Martyniuk <alexevgmart@gmail.com>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alexander Martyniuk <alexevgmart@gmail.com>,
	lvc-project@linuxtesting.org,
	Mike Marciniszyn <mike.marciniszyn@cornelisnetworks.com>,
	Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>,
	Doug Ledford <dledford@redhat.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	"Michael N. Henry" <michael.n.henry@intel.com>,
	"Michael J. Ruhl" <michael.j.ruhl@intel.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyan Xu <getshell@seu.edu.cn>,
	Leon Romanovsky <leon@kernel.org>
Subject: [PATCH 5.10] RDMA/hfi1: shut down the trap timer before unregistering
Date: Tue,  1 Dec 2026 18:00:53 +0300
Message-ID: <20261201150054.510414-1-alexevgmart@gmail.com>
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

From: Hongyan Xu <getshell@seu.edu.cn>

commit a1c9d476c2316685f85fffb6450ad88d01836357 upstream.

MAD processing arms a trap timer embedded in each hfi1_ibport. Device
unregistration does not stop the timer, so its callback can run after
the port and its containing hfi1_devdata have been released.

Shut down every port timer before unregistering the IB device. The
shutdown form also prevents a concurrent path from rearming the timer.

Fixes: bf90aadd630c ("IB/hfi1: Send MAD traps until repressed")
Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
Link: https://patch.msgid.link/20260928134151.1213-1-getshell@seu.edu.cn
Signed-off-by: Leon Romanovsky <leon@kernel.org>
[Alexander: del_timer_sync() used instead of the timer_shutdown_sync()]
Signed-off-by: Alexander Martyniuk <alexevgmart@gmail.com>
---
Backport fix for CVE-2026-139571
 drivers/infiniband/hw/hfi1/verbs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/infiniband/hw/hfi1/verbs.c b/drivers/infiniband/hw/hfi1/verbs.c
index 693922df3543..06cb57da73b2 100644
--- a/drivers/infiniband/hw/hfi1/verbs.c
+++ b/drivers/infiniband/hw/hfi1/verbs.c
@@ -1950,6 +1950,10 @@ int hfi1_register_ib_device(struct hfi1_devdata *dd)
 void hfi1_unregister_ib_device(struct hfi1_devdata *dd)
 {
 	struct hfi1_ibdev *dev = &dd->verbs_dev;
+	int i;
+
+	for (i = 0; i < dd->num_pports; i++)
+		del_timer_sync(&dd->pport[i].ibport_data.rvp.trap_timer);
 
 	hfi1_verbs_unregister_sysfs(dd);
 
-- 
2.43.0
