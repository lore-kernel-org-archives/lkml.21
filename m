Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789247;
	b=ZlYHRgdqhBzZ+eA9e0dO1gBtMeXqVV5BWGwHytnDPqyNlW9gR83AWV5aBjLW0y9WtTf7
	 qOXi8F1SerXpLzXSQGvovR6ZL8fyVd1Ej0T71Y4ICOnnLIBChoFpBiAhfvikUXeEefjey
	 6dkEriRTZbWXZQNQyipwSH2THyOpzGgEhY97bV6NfmJt59C+4Wvb8NoriJeg6IloSWNIU
	 YE5NASZCg/DmzsrMFIl9HUxVQ7wp0o0gbDWE3KFVjMYAXPh+ca7hR7Tp+XPwH6E7x2SR5
	 DAg5tmFyh3irMu6a4lvRL0YGR06oIFqolMrjoRX6KqVkSHEhbRf9NX9L9SrAVTgdkWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789247;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CxJilFltQLplWHRa+sQ49K8uvcx/CiQLXveD0UNGfAY=;
	b=DwWQGQJKSmXupfkkikbFR9v2egr5g2GTkDV0917ixwuMEYh+6K8IaJ/0uj62o5BTSsG0
	 nGRppubT1Za8cOh2lVP3J4vyR70l0yvD+eGYj3/rnGxToXNRi7aP2ouM1J5TKuml5PjX7
	 rqzmSAaD4SZ0ZuxzDnQQF6c55b36JsYyjitqJf4hwTroF5os1l16Pipsip8ysECaXTlwl
	 j76ZKhLSIdQwLfc9+hi6RNy+TWiu66x7nEmzkLP8DkJvPy2R4HlhJW+E4GHXH3BDOIAsH
	 8+J6Jcaj9IKPdPSO6P8WMTXexueQCAPovlqmdgHzqN2/+pV6XKLxtB5idPPfbmETzoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o84kqb7F;
	arc=none smtp.remote-ip=91.218.175.96
Received: from out-96.mta0.migadu.com (out-96.mta0.migadu.com [91.218.175.96])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B57606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 07:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o84kqb7F
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RuI8fPSI9chuvOIsLLKYgtK8ktLkcXcVSg7H8+JWzX0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798789244; v=1; x=1799394044;
 b=o84kqb7FAAh/727Rtbww8zB4AjmU3KbysP7y0eSvJ0AAKGOUrRX3CjFooTlW1qKvT/tWKxtg
 RnJpt5YsuXgGcExeowZR7ntaVq5WDCyeyvMggH5jJ/4lXIEZqcJrwShLIWGpCnc3OQMoUVKtyvF
 SyBBH4j1Gj5yX+qT+kxtGoH8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f41213aae0a9a2ac;
	Fri, 01 Jan 2027 07:40:32 +0000
X-Mizu-Trace-ID: f41213aae0a9a2ac
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: hare@kernel.org,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: sreeraj.kurup@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: [PATCH v2] nvmet: Clear changed namespace list only after successful transfer
Date: Fri,  1 Jan 2027 07:38:34 +0000
Message-ID: <20270101073834.2616-1-sreeraj.kurup@linux.dev>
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

Fixes: c16734ea98f5 ("nvmet: implement the changed namespaces log")
Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
---
v2:
 - Add fixes trailer.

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

