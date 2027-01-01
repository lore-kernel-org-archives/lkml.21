Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800298;
	b=jT/wV17f616nSI3TyNRXMMNMXqysVt6MP9gjTUM6YTS1oxYgcqo9PkjRP81vS5n91o+c
	 klzP/vCh3H/mrRc4KMU45p9i9JNQG3znaxyAJToAUN1Pb9pw0/PO0rY18cdejoC8hBHeu
	 Qw3idpZCwfk2RrSSelLGNg9GK0rDcr/Qu8HSrt+1gk2neZ6rqm78FvbJu+jFu5CfhzFr5
	 DCgJquK9vCPzGZ3fdQz3MISbrphf3OeTF+5pFG+tUKqnTczUz2HyM3ltCbnUtw8J3mTUn
	 NyZKGSo0q8SwTBAICr8cbY10D6E+NNaD9pWQ5tYRc+XtA4y8oN/a1ju0p+ldpz9nVRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800298;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4jnI4+bMCbqxAYLrKI7mwDJbyVkQ1LGrxbHYSzaM7BI=;
	b=ENeLVQ8CnJKWXnQvrz/3EfRemAbCXdegaNd5WHrRgpNvAnByjfwF9RSce/zcuR9Erd+b
	 wI6Kz6hrKTAEjTUNZuuTbCxXQ9Lxt1Hz7kToHLuIc1W9yKX8P+Hj1QQhrLV7moEudfzBC
	 RT8pvdOcquLoxa12L4d3D68xVOuQi9pQ3GDuUNSOHMl9t9A4G5AH4h5DK2LwiRwVFce5X
	 owgjtI2duBiDUHWP/dMLVHdcAPL/5onXaUGZoN35Yr8zc9Fz80lvd+oJ5rTklf9YpAmPc
	 GFJ+NRkSZmSZ3WmiXEJnUAVknNuWLbZvEV3SVJO9/HpRGUSS9TClp1ctkQ85ZzhLLOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PPP+0zWl;
	arc=none smtp.remote-ip=91.218.175.91
Received: from out-91.mta0.migadu.com (out-91.mta0.migadu.com [91.218.175.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EAC606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 10:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28EAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PPP+0zWl
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CzkvL+6AzB5SWmYWp/Xt2kQFNgzJ5HKQejp02RTrZdI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798800295; v=1; x=1799405095;
 b=PPP+0zWlp+zGd1Jlyn/HoeqCPEZJJlI5RixTOLLB5uyVCKtzuaK8U7E5swNnG2+Qesz6sLeu
 kzcJpOgxvJOWhbJRoDZGjr1VZAoRSbIenXI850xv4eVFUgjzNxhDPlBaZcqbjQbmcM74WQF3/Ub
 xWTJJ6FjRiE2rH+wD9kHxlpY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7224c1fc2c86a701;
	Fri, 01 Jan 2027 10:44:55 +0000
X-Mizu-Trace-ID: 7224c1fc2c86a701
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: hare@suse.de,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: sreeraj.kurup@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: [PATCH v2] nvmet-auth: fix authentication failure handling
Date: Fri,  1 Jan 2027 10:43:14 +0000
Message-ID: <20270101104314.3157-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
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

When Success1 fails, the code sends a Failure1 response
but does not update the authentication state.

Because of this, the cleanup code is not executed, and
some authentication data may remain allocated.

Set the authentication state to Failure1 when Success1
fails so that the existing cleanup code can handle the
failure correctly.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
---
v2:
 - Add Fixes trailer.

 drivers/nvme/target/fabrics-cmd-auth.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index c95f99a7dc0a..558a5a4df78e 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -609,6 +609,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 		status = nvmet_auth_success1(req, d, al);
 		if (status) {
 			req->sq->dhchap_status = status;
+			req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE1;
 			req->sq->authenticated = false;
 			nvmet_auth_failure1(req, d, al);
 			pr_warn("ctrl %d qid %d: success1 status (%x)\n",
-- 
2.55.0

