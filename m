Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904302;
	b=w+qQRv2IfUK6qDqXZEmtA5bMPXi1q8+aOW6odCEkytBagimOaZ0zldHxFshRDwhbflMR
	 gw4+ljKi8nsDZlQGXTDoC9wLBGystyMxxmju4i59oYdQMxJAUeyaIIVlqsZPwJJJ8TpKM
	 EeoIbqO2+wYvuV5kqVzS35MHvVQPDIc7FY08k52q/mB85DEIKvhBgbIL+yx62xWTDx7mH
	 PHHsxSmFMr56uSxv6C3d2oyomWwcSjTvgTPwOCL3i8kLu5pNCDIwim+ZroKC/bzxeQFV/
	 7H9zs4+LlY+n7DD6geh+V41Itlst701LvM+o36krr6E3SLQYP9JxmLyP7MlmtDcr/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=dmRhik/aLyhY3bPC1GudN+FZECa/2KWLpdrdcVor/QE=;
	b=U1AZhpDMvoKq4493JQMaar0OG671dBIry0SrQlrMZQQOMrWi+/Z1dhOD++RvJ4nV2+9d
	 OpbgTb4NMS3J5DRrSIAjysuCRMkl5zQYHUUa+fIGtp6ip8HpwSut6veB3tRjWnQQzRDlU
	 ssPBGQIhrOixfEE6FTXxgiaf0aQXFbtWDMjAOfP87v2R2FIpWkzYn9BqE9jGHz1m27iDQ
	 zNDl506N9IOM80Ieh83Np1jJ27DNzMc1y1fVuO6xdK/FZAy9XeaO7mF/7/gScmnv6SjzD
	 qXwfqUhaHOxKslEmsWKADP5CHN5jm6UbrYW0AAkeY7Yaa6CyawlNAlrr8J5+f2QHhrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b="BH/7N8a1";
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63928606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63928606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=BH/7N8a1
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jlWbn30H4z4xNvG;
	Thu, 10 Dec 2026 20:04:53 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796904293;
	bh=YrZ5llMFN38u0RaoDdkM2Wtf701/Yas/N/zgNmXuwy8=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=BH/7N8a1hvEuUbhkMv1+5rdQibj0QQ/El27uRVcPlgetvjVx3jnevAAnjqYwN7TyR
	 Z50aJASqSEUFvI56E0BfYLr99XXAi4QAdGpJ6fpnaT0TxquheKETYRAAeYpDyNRYkd
	 OB8U6X/brJ4cS13WlnDqy7vKAzip2M1D54dZ1J6I7RKmFVoiJQxLf3PctjO/Hp+6bG
	 k9DaXjwncKvKgntGOZ8O2Tk2l4z6xw08zfGyDizP7Dut1IiGS9C6QqKM+t/ENGx05/
	 IuiUSf22gsp/P4k+IjCnyeu0+giXm/dgDcbwJesSFSMuVPWCD9qEZ1BAAGOMpeusc5
	 U01kZi7AQkCAQ==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl1.zte.com.cn with SMTP id 6BAC4nm9069292;
	Thu, 10 Dec 2026 20:04:49 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 20:04:52 +0800 (CST)
X-Zmail-TransId: 2afc6b1a9564725-34511
X-Mailer: Zmail v1.0
Message-ID: <20261210200452368ERDZkjP421eSuk9-XMQ_c@zte.com.cn>
In-Reply-To: <2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn>
References: 2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn
Date: Thu, 10 Dec 2026 20:04:52 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYyIDEvMl0gbnZtZXQ6IHJlamVjdCBhIHNob3J0IFBSIGxvZyBwYWdlIHJlYWQgd2l0aG91dCBjb25zdW1pbmcgdGhlIGVudHJ5?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BAC4nm9069292
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 10 Dec 2026 20:04:53 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A9565.000/4jlWbn30H4z4xNvG

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet_execute_get_log_page_resv() pops the oldest persistent reservation
log entry with kfifo_get() before it copies the fixed-size log page into
the host buffer.  A host that asks for fewer bytes still passes
nvmet_check_transfer_len(), which only compares the command's own NUMD
with the transfer length, and the copy then fails in nvmet_copy_to_sgl().
The request returns NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR, but the
entry has already left the queue and log_mgr->lost_count has been
adjusted, so the notification is lost for that controller.

Use nvmet_check_data_len_lte() before nvmet_zero_sgl() so the status
follows NVME_CMD_SGL_ALL and a rejected read does not touch the host
buffer.  The queue and the lost counter stay intact.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---

Tested on 7.4.0-rc5-next-20261204 (QEMU/TCG guest on ubuntu01,
10.57.165.8, gcc 10.5.0) with two nvme-loop controllers sharing a
reservation-enabled namespace.  One host registers and releases a
write-exclusive reservation so the other receives a
RESERVATION_RELEASED entry, which is then read with a 4-byte Get Log
Page followed by a full 64-byte read.  The short read is rejected by
both kernels; the difference is whether it consumes the queued entry:

  unpatched                            patched
  short 0x600f; full count=0           short 0x600f; full count=2, type=2

The unpatched and patched rows above are from the same v2 build on
next-20261204.  Only nvme-loop was exercised; tcp/rdma and the
zero-length NUMD path were not.

 drivers/nvme/target/pr.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
index 63ea607d4864..0dd9d7e3ba7c 100644
--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -99,6 +99,9 @@ void nvmet_execute_get_log_page_resv(struct nvmet_req *req)
 	u64 cur_count;
 	u64 next_count;
 
+	if (!nvmet_check_data_len_lte(req, sizeof(log)))
+		return;
+
 	status = nvmet_zero_sgl(req, 0, req->transfer_len);
 	if (status) {
 		nvmet_req_complete(req, status);

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.27.0
