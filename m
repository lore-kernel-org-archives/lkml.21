Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798787939;
	b=B/GwA0CCp/EhK65Vf8kAGkepAPxulb8iXHLQm3wvsXMvzAErP7eRQ+wGNYz2OhUGpGxX
	 kKQNBwMt9SIpujRUSbtpz3WFZA3LgEGJdP559ZGgvoViXuDSbPiYi0mz9YiYlpUpcpgO/
	 +N7xDNcfjvikgSS8RK1SWCeuTtF6lMI3/u7tOE+3STtTEIaMrGmT4wPU27fWRqcucO7K4
	 xtKonNKMo2d4RrfJqFiAtrJSWMWmwyPhYU/gBI4uho9ubjHWrFPkXQQ1qLE0R4+UFxJAg
	 3UF4Mn8ihN3weXfQd45Am9ycF/HFBn1UY03ut2epTvCGWSFn/8aIUpMak7mW3mE+9Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787939;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CsxA+YUCSykery0pDD1wV4jh35GPvhKSt17CgRyK3Q0=;
	b=xC2X7tBbYmR+X5Jtn993BRkyv5j1gQKK5zZCXoq4m49DLWdbZrFL0cU8UWHvnHz1gcHP
	 ijt43Bc70pwP0lHW7P88uljgNGI1AHEb0XuTtpI7UIdSO9NSA31xVWITAa2wLys/eVtyj
	 Qi7Hxe+en4UeoylkKuBlubGfEn0jZhI0yjBTUr2BsVa30OjVX8eq0jBTFN24DZqZtXiIp
	 EpIV1k48mp+y8gCTDoLPxQr1VD7NqR/l9Kbd0Fr0pIGMMGB94MTJLgOxme5yixzt89vRz
	 mq0BUFo3mGPvOmy2rmZzuHl4NHbL11mOB2EWEY9IJIDhjO6TenykoT1tnjB6+stsLBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PB2bXqPy;
	arc=none smtp.remote-ip=95.215.58.174
Received: from out-174.mta1.migadu.com (out-174.mta1.migadu.com [95.215.58.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D111606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 07:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D111606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PB2bXqPy
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nkPyQcsRh6LXAS+9Vj21wtp5jGw1bipt5+wEx5vj7/I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798787936; v=1; x=1799392736;
 b=PB2bXqPyl5ruYTO+S5IIm5dHpLvl9xXBMgnMakQE7LUsHYD0PBAGTkjXlqnwVNUtoktTlUC7
 5OX64wjSJ3jN11HxS6JlIf62CibX+BJ0gcMUCEA1JTVr+L+qg8yBt179QPy+X+BwSJA/fBytWBV
 KRfxSLiQIr74k6GOGsGE/7Z0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 46075e212e173b31;
	Fri, 01 Jan 2027 07:18:56 +0000
X-Mizu-Trace-ID: 46075e212e173b31
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: kbusch@kernel.org,
	hare@kernel.org,
	hch@lst.de,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Sreeraj S Kurup <sreeraj.kurup@linux.dev>
Subject: [PATCH] nvmet: Clear changed namespace list only after successful transfer
Date: Fri,  1 Jan 2027 07:15:52 +0000
Message-ID: <20270101071552.2852-1-sreeraj.kurup@linux.dev>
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

Currently, the changed namespace list is cleared even if copying
the log data to the host fails.

This can cause the controller to lose pending namespace change
information before the host receives it.

Fix this by clearing the changed namespace list and the associated
asynchronous event notification only when the log data is copied
successfully.

This ensures that pending namespace changes are not lost when the
transfer fails.

Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
---
 drivers/nvme/target/admin-cmd.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index e0be6eb0fa04..ee5e7924339d 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -485,8 +485,10 @@ static void nvmet_execute_get_log_changed_ns(struct nvmet_req *req)
 	status = nvmet_copy_to_sgl(req, 0, ctrl->changed_ns_list, len);
 	if (!status)
 		status = nvmet_zero_sgl(req, len, req->transfer_len - len);
-	ctrl->nr_changed_ns = 0;
-	nvmet_clear_aen_bit(req, NVME_AEN_BIT_NS_ATTR);
+	if (!status) {
+		ctrl->nr_changed_ns = 0;
+		nvmet_clear_aen_bit(req, NVME_AEN_BIT_NS_ATTR);
+	}
 	mutex_unlock(&ctrl->lock);
 out:
 	nvmet_req_complete(req, status);
-- 
2.55.0

