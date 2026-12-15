Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350404;
	b=hjgKRL6SKgAmeImvtYilFWPEB+BjXQ+dzDz8Ss8IxlHUEGs1btt/szqSA7bTymRWuRkH
	 86e7XYTbUsUR4nMHe8Yt40XJYZ15GSo1UgJ2O6rJXmgO6mxuuzUBC2+OTncDdTtwT0gkm
	 IZhowo6kXZaSIlICvs+oni5jMj5Vo1Lz3Q+kevgQi4ZmKPvzm3PUsbeyyV0JKbyzucFWB
	 i3IyvBVz7Enu79zvAsOKXAg73tTCBoP4McVwwvi58VBjkTWB3nyzOqWDtOeyjVUSMBuZ/
	 +y7WIivV/20RTislj7w/RUrm+kN3YSDu4etgFnoz4VmT+XY8ltjGMSh6cum6OqMv1hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350404;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Vrr5u6M5AwCxd2EObj9bztlSxR+kD73OWGwccG0haPU=;
	b=2XxcGP2Oc/1yLx/BIgq5fY15Gw5LdOlTorwUwgZFzqS9vPScWRi61HxBOd3qm8DL2luH
	 59xbf/DpEaKbfgEaHDcWVhPbjyjkBRs+/fDi4hKDk9iKlHS0/qQ3OL8trUTsJ9FMfod/P
	 wX11wetOBxtaklNUGWtrmavnnDn9NOUOMwgXcf0tNUt7m7jsX3joGzAHRY3cTzmKxUDi+
	 ByYTAIGtut6qfMWo9jXoIIMrOLEH33ag2jjxJmCM6yyNuwpNONd7HYNGiyDVA6jUXOFys
	 GPlcuHkNZ+KEhEULEy1/ZDrl8edP87s+R/zPRJxhVcobGrBtwF8k7rrUk1K4Ql8/a9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=LUa67fHP;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C60B606A337;
	Tue, 15 Dec 2026 16:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C60B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=LUa67fHP
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076b3f7;
	Tue, 15 Dec 2026 23:59:57 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH] soc: qcom: wcnss_ctrl: validate packet length before reading header
Date: Tue, 15 Dec 2026 23:59:57 +0800
Message-ID: <20261215155957.95877-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa27a6e964203a1kunm4969c94a1f28f7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTx5JVktISxhJHkxMGB9LT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=LUa67fHPehsu+sbnyaRJDw7Sk2w9SN8gvfTHhFwKfDZXTEstKOPkjVsCNA1m80EFfJenaA+uDzmI7IX2Q8Ml+0VNZ48jVHymDeed2Ab7g3k5PZRk72DymWGVketDXM9cV4Nb8DEQMrqpKaGKezNV6idDR2a5pb02AwJmdD+A8mk=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=Vrr5u6M5AwCxd2EObj9bztlSxR+kD73OWGwccG0haPU=;
	h=date:mime-version:subject:message-id:from;

In wcnss_ctrl_smd_callback(), hdr->type is dereferenced before verifying
that the incoming RPMsg buffer contains at least sizeof(*hdr) bytes. A
truncated packet from the remote WCNSS coprocessor causes a slab
out-of-bounds read.

Return -EINVAL if count is smaller than sizeof(*hdr).

Fixes: ea7a1f275cf0 ("soc: qcom: Introduce WCNSS_CTRL SMD client")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/soc/qcom/wcnss_ctrl.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/soc/qcom/wcnss_ctrl.c b/drivers/soc/qcom/wcnss_ctrl.c
index 358e9a152..26da9a282 100644
--- a/drivers/soc/qcom/wcnss_ctrl.c
+++ b/drivers/soc/qcom/wcnss_ctrl.c
@@ -128,6 +128,11 @@ static int wcnss_ctrl_smd_callback(struct rpmsg_device *rpdev,
 	const struct wcnss_version_resp *version;
 	const struct wcnss_msg_hdr *hdr = data;
 
+	if (count < sizeof(*hdr)) {
+		dev_err(wcnss->dev, "short message (%d bytes)\n", count);
+		return -EINVAL;
+	}
+
 	switch (hdr->type) {
 	case WCNSS_VERSION_RESP:
 		if (count != sizeof(*version)) {
-- 
2.34.1

