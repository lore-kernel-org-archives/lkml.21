Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798645;
	b=uiBJ6IBuasYquXgYD+iQIsjnM1BOVLjD+InS/5/XRU9Hsa+4DN52gqwwGRr2F2bOZnqs
	 ga04M8pdS+XmTfFVOuOe/zNze/Ome19r8mh4hPZBIqYS/qdIvRJHPrCEL3xCNb/bcOrX/
	 EDhe3+4s2z8zjr5Vw2udd5tm68GvPGaf/f3Zx86bufMySzrHNsl7UJkIipUQ90UpAWws2
	 kToD6BOUHICw+Bsn0ybXIt0SHCc7o9SS1m/VvNLZc7xA85NUc5ynxzJNw9k5AzyyYbVAD
	 wpb2PqOP8S6mgcUTbND1g/I8Y7CZFn0ZkvQpjbyXdqAdMCs5EqgQJ0PE1br5PtG8+yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798645;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oN3gQLCfxQjoqqjVGiHHP01t7LnmzlUEZ/JAv+6BQiM=;
	b=Y6fGVQ/bn67lK79KdE5JFGqCROBtirX/gOuVu5/807Gmc0ylzXYYTlJ4+kss/iURX2N8
	 Qges1ywkAqnW/NTba4Qq+q4gH11P/2uLMALZoWMgcC81ppHQSopwwg9CvPvimXcDxKFJ0
	 /WUcU0GISYoiRA5H8lXsJ2y8sD4rou5jV9dsDb0FW2AaaiFEqDE6gD2+CSwn4hfKE8OQZ
	 /3q7ZTvkFQ5ingmm1146EKkoN7rWdqoN2JqTU6Bd6OTHRNJIW+0JekbmQAv/tOdVkSPII
	 8GWrR1eA20GObLaPRP3zy4oHbOli/mesmM/hZldkphNgZYGdOD41sSX8EVL2CNncKhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jlNLZqfD;
	arc=none smtp.remote-ip=91.218.175.132
Received: from out-132.mta0.migadu.com (out-132.mta0.migadu.com [91.218.175.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17E3606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 10:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C17E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jlNLZqfD
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mNHxUHJEVUFsZmj9j1PnZRIJTtyqPTLNSQ+jgtEiIOg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798798641; v=1; x=1799403441;
 b=jlNLZqfDI1YcTZKFEfcGt36eOrTzxsoxx1QAPw8o7eJmjI7fUItTplHry19aSSVv0JGR6M58
 gqePhWkiN4q6Mh9XxvLH3Bcpuwb4tqpyJnU40HAuL+aQVvqaFjCo+7e2WyXoicpj67tsfNPu32y
 V7/x3EzuvBr0exT//zJnND9k=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e4a8b7bac9c60f42;
	Fri, 01 Jan 2027 10:17:21 +0000
X-Mizu-Trace-ID: e4a8b7bac9c60f42
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: hare@suse.de,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Sreeraj S Kurup <sreeraj.kurup@linux.dev>
Subject: [PATCH] nvmet-auth: fix authentication failure handling
Date: Fri,  1 Jan 2027 10:15:06 +0000
Message-ID: <20270101101506.2861-1-sreeraj.kurup@linux.dev>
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

Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
---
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

