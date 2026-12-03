Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279251;
	b=mozKdG5s+MIIv8ahg1FFTmFEaSI0bmEArumAfcdRwi7VL23XAWZ6Sf4EPkYaYEtfmO2R
	 /tQWVdKQeiqjKy5pTuFqdCRDma9YJ29AogDZzIAJxKUVIVLdPzIF03NjtxKr5bRLcQRnw
	 k3PN6CBivKpi58R+mNMMgB5Tb1oGMp84Xt+M2rrHmxf7iUiBbE08l5/YKm2EWfyCh/bfF
	 7qi8a+KQG+kMMBlsdw0ep0Jbi/KcApw9HUAnQzzaZUerJj2X3g9Kydz/03pnZ4UerdQ9p
	 avl/mO7fmlt6iY7++FF3Gn/xi5WTuFmj6kQLq2ct2N1uJ+5kkbdRLkr+uXehnqPYUzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279251;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zku4tQNSG1+8y4pvpizGAr6/uG6D8q0Zuhv8aGvUMJQ=;
	b=y5RzpV2HuX2OsFrQ0rMkwnf95623DDByqg//3FE9F7CdpQMoPmu7wxCsRHVg7ZF0WoGh
	 7Z3lfQ9ro8pVvcaoAj6Wrq9N6d3fGruMJZRAZGbBar1v3N3CVs3JuHxusLYgQPXKuPCwN
	 ABAbjxFJ7P6eimT3jiQ929VSdOVm8XK3NoyH+XH18eCbaVAetOzRfWxjESMjI+5ysARca
	 M2aMKqyzOYg6rRYkwkR1vVQQFkruglnR47wGIpTJ7SebnDcEPFSsWwxuYB6nl52srSQUB
	 YO/xAm9wpHMEG+LtFgdDxqIiX+x8CiHFkPedIzy5BJXVnbHAufNIIhtpp4esbn991GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KDxwehto;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69F4606A330;
	Thu,  3 Dec 2026 06:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D69F4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KDxwehto
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zk
	u4tQNSG1+8y4pvpizGAr6/uG6D8q0Zuhv8aGvUMJQ=; b=KDxwehtonnnfzCCpXd
	rIpYzuNsEjT3R3Sr3Esvt4R1ZjTe8p/wPBLWaYFQTdewwJVcXTOfAqYDB58xHvvQ
	gwZu8zvqtu39z0b5z/fli7uVOUqPHhdyXszNIS1REcVWkzHUkB3ne8wMlE0GRuyX
	OM3ea1cTCWcSwFT7GANEnjna8=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3_3acCxFrkx5aMA--.29802S4;
	Thu, 03 Dec 2026 14:26:39 +0800 (CST)
From: Wanquan Zhong <zwq2226404116@163.com>
To: netdev@vger.kernel.org
Cc: chandrashekar.devegowda@intel.com,
	haijun.liu@mediatek.com,
	ricardo.martinez@linux.intel.com,
	loic.poulain@oss.qualcomm.com,
	ryazanov.s.a@gmail.com,
	johannes@sipsolutions.net,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	zwq2226404116@163.com
Subject: [PATCH net 2/5] t7xx: validate control-message and PORT_ENUM payload lengths
Date: Thu,  3 Dec 2026 14:26:32 +0800
Message-ID: <0c25b9b7b7136cb8b15f9d207714d00e16b6d9bf.1796279181.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796279181.git.zwq2226404116@163.com>
References: <cover.1796279181.git.zwq2226404116@163.com>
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
X-CM-TRANSID:_____wD3_3acCxFrkx5aMA--.29802S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxCw1kCr4xZw48XFyxZw4ktFb_yoW5Xr4DpF
	y5uF1UtF98Xan5ZF1Utr4jvry3uw18ZF1Sgr47trn3KF13Zry8Gry0gay2vFW5ArZ5Jry3
	tr4Y9rs8GF1DArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pipVbPUUUUU=
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC0R8JYGsRC5+g7QAA3E

This is for B.3. The host could read past a PORT_ENUM or HS2 control
message when data_length or the skb was shorter than the header
claimed.

Require a full ctrl_msg_header. Reject HS2 and PORT_ENUM payloads
that exceed the skb. Pass the header data_length into
t7xx_port_enum_msg_handler() instead of skb->len so port_count is
checked against the claimed payload. Free the skb on the unknown
message path as well as on PORT_ENUM; the RX thread does not free
it from the return value.

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
---
 drivers/net/wwan/t7xx/t7xx_port_ctrl_msg.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_port_ctrl_msg.c b/drivers/net/wwan/t7xx/t7xx_port_ctrl_msg.c
index f869e4ed9ee9..ce25d43c86dd 100644
--- a/drivers/net/wwan/t7xx/t7xx_port_ctrl_msg.c
+++ b/drivers/net/wwan/t7xx/t7xx_port_ctrl_msg.c
@@ -176,7 +176,23 @@ static int control_msg_handler(struct t7xx_port *port, struct sk_buff *skb)
 	struct ctrl_msg_header *ctrl_msg_h;
 	int ret = 0;
 
+	if (!skb || skb->len < sizeof(*ctrl_msg_h)) {
+		dev_err(port->dev, "Invalid control message length: %u\n", skb ? skb->len : 0);
+		dev_kfree_skb_any(skb);
+		return -EINVAL;
+	}
+
 	ctrl_msg_h = (struct ctrl_msg_header *)skb->data;
+
+	if ((le32_to_cpu(ctrl_msg_h->ctrl_msg_id) == CTL_ID_HS2_MSG ||
+	     le32_to_cpu(ctrl_msg_h->ctrl_msg_id) == CTL_ID_PORT_ENUM) &&
+	    le32_to_cpu(ctrl_msg_h->data_length) > skb->len - sizeof(*ctrl_msg_h)) {
+		dev_err(port->dev, "Invalid control message payload length: %u/%zu\n",
+			le32_to_cpu(ctrl_msg_h->data_length), skb->len - sizeof(*ctrl_msg_h));
+		dev_kfree_skb_any(skb);
+		return -EINVAL;
+	}
+
 	switch (le32_to_cpu(ctrl_msg_h->ctrl_msg_id)) {
 	case CTL_ID_HS2_MSG:
 		skb_pull(skb, sizeof(*ctrl_msg_h));
@@ -205,19 +221,22 @@ static int control_msg_handler(struct t7xx_port *port, struct sk_buff *skb)
 
 	case CTL_ID_PORT_ENUM:
 		skb_pull(skb, sizeof(*ctrl_msg_h));
-		ret = t7xx_port_enum_msg_handler(ctl->md, (struct port_msg *)skb->data, skb->len);
+		ret = t7xx_port_enum_msg_handler(ctl->md, (struct port_msg *)skb->data,
+						 le32_to_cpu(ctrl_msg_h->data_length));
 		if (!ret)
 			ret = port_ctl_send_msg_to_md(port, CTL_ID_PORT_ENUM, 0);
 		else
 			ret = port_ctl_send_msg_to_md(port, CTL_ID_PORT_ENUM,
 						      PORT_ENUM_VER_MISMATCH);
 
+		dev_kfree_skb_any(skb);
 		break;
 
 	default:
 		ret = -EINVAL;
 		dev_err(port->dev, "Unknown control message ID to FSM %x\n",
 			le32_to_cpu(ctrl_msg_h->ctrl_msg_id));
+		dev_kfree_skb_any(skb);
 		break;
 	}
 
-- 
2.53.0

