Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844485;
	b=OqEU9uZqsEKtORmjFDyzFWWDGSA2MJy2z0qAfjl346hewmWnflawLtPV6/afp+6+QPHi
	 zZ5tiLBv55layTP6ySTabQ3QHKQ391UNq/o2+MwbyqcH65rCicghxZcUeoXDKBH5uQc61
	 s6Q6Ak5hbzBgcgXc8rLOGradRL6tPozKbkDyCY3G5lUY4/BYAdyjKgMFqLPqF1MRpsL6b
	 dP1uV93eGJzrrb9uxu/zu5xXBzHqRB33u4C/V7YsI+v0gcMfEyyuluTFfu+IgmSB7d3ll
	 rczFpQfsNR4xfL/vNqvL4nchHc5N6ADwk4TWKWyk+VTFI97h74xPDnPzkzMPSM5GfoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844485;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=wvlNysBmi3f/UtnQ4wMTdeSbguxxYviOnVMpjlYqpYo=;
	b=LrR7RNZHwLnUJRBWAVRlYHvhYvoBR+U+s3MhSG285S+f0qoZ56W+Xg9XNmB/9ifhe+oA
	 +p3QmBjC+9tjmTRPH9TlwjhR+OUrc364KvCx98Kv1ZkexcfdBpE7pNMiYcNkXd0a+TCyp
	 qKjNTHm5O7IqQ730lLjkaMf2TjAzfkUvLD4HmhUgmx/lJV88JrBJ4/VIcLbtGJ7P1rB8S
	 x5W+HLo2z1rRfAcmW+McpdH6FkucdhGgLmp9aTVhK39qqK2gScDSs++tYMuqxXC2uOIcD
	 XDXv8qQQZbLusm+vRyLKQegcPqC42wIH17i3Im4QBezHK5nDhFaTUMV+8x28Y6vS5mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=bTiCSaEi;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E729606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E729606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=bTiCSaEi
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b767e;
	Thu, 10 Dec 2026 03:28:01 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Benson Leung <bleung@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH] platform/chrome: cros_ec_rpmsg: validate response length before copying
Date: Thu, 10 Dec 2026 03:28:01 +0800
Message-ID: <20261209192801.65774-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa25c46ebab03a1kunme1530c755aa54
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaS0kdVkxNTE9MHUsfSE9MSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=bTiCSaEiYgmROpZfO9OZdn1A24mQ9cRh03p2qKiq1tSZ50gDCqMz3xktsRN6hItzAk2W8sLpfWmIgpSwr+gjZ9MVkxIugvioHlYYlyxoaQo/qNxQ7pRkQkstTCQG4tDKHOnJMB8TIYq7dZKC92xdCnMbdJwtMfIVLr0/AV11vKo=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=wvlNysBmi3f/UtnQ4wMTdeSbguxxYviOnVMpjlYqpYo=;
	h=date:mime-version:subject:message-id:from;

cros_ec_rpmsg_callback() only rejects len == 0 before subtracting
offsetof(struct cros_ec_rpmsg_response, data) (4 bytes). If the remote
firmware sends a short 1-3 byte rpmsg frame with resp->type set to
HOST_COMMAND_MARK, the signed int len underflows to -3..-1.

Because len is signed, the subsequent check (len > ec_dev->din_size) is
bypassed and memcpy(ec_dev->din, resp->data, len) converts the negative
length to a huge size_t (~2^64), causing a massive out-of-bounds kernel
memory overwrite and immediate kernel panic.

Reject non-positive lengths up front and validate that len is at least
offsetof(struct cros_ec_rpmsg_response, data) before subtracting the
header size in the HOST_COMMAND_MARK path (preserving valid short
HOST_EVENT_MARK notifications).

Fixes: 2de89fd98958 ("platform/chrome: cros_ec: Add EC host command support using rpmsg")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/platform/chrome/cros_ec_rpmsg.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/chrome/cros_ec_rpmsg.c b/drivers/platform/chrome/cros_ec_rpmsg.c
index cb6bdff..ef34e6b 100644
--- a/drivers/platform/chrome/cros_ec_rpmsg.c
+++ b/drivers/platform/chrome/cros_ec_rpmsg.c
@@ -162,14 +162,20 @@ static int cros_ec_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 	struct cros_ec_rpmsg *ec_rpmsg = ec_dev->priv;
 	struct cros_ec_rpmsg_response *resp;
 
-	if (!len) {
+	if (len <= 0) {
 		dev_warn(ec_dev->dev, "rpmsg received empty response");
 		return -EINVAL;
 	}
 
 	resp = data;
-	len -= offsetof(struct cros_ec_rpmsg_response, data);
 	if (resp->type == HOST_COMMAND_MARK) {
+		if (len < offsetof(struct cros_ec_rpmsg_response, data)) {
+			dev_warn(ec_dev->dev,
+				 "rpmsg received short response: %d", len);
+			return -EINVAL;
+		}
+
+		len -= offsetof(struct cros_ec_rpmsg_response, data);
 		if (len > ec_dev->din_size) {
 			dev_warn(ec_dev->dev,
 				 "received length %d > din_size %d, truncating",
-- 
2.34.1

