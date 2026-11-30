Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040328;
	b=F6ccFhMNF5nAQUh+jzf5U2TEKbX2V4N2DaEUPP0PDZC+lfIgxoEHiOF3+FmFniE0ok8B
	 jYtDwHzAEQWLXyEjnxLoGwoxWku2qVXC3BkciD6ckIbi6qeUSH3HxCG1s3syZBzsJCEwJ
	 KNGjZJjolG9QXSENUJGUwlBzJ/wlI1O0xH4mJgHp1u6VM7MjKC7P9pR4snPO2auzgzWoI
	 3RruN+vAm06XZcWmHyAEbymVCL5RkVgM0IZsJHmVagEH/WSPqd5Zq3xb2G966gFTTds2I
	 btCeuMiaB/OT7pHv7+bgjKiNkh+pMwdls2rUWWGil7et1c/MLxs3qSh42va2QtUINtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5d0e2xWzqYSMr4aMS98P1fsVA2sV5nubiG/Z5+z9wKQ=;
	b=VZQ7nankmBx/EKXjTFVCtGkVKw08XX57AYgfsGwVKGrp919PEnEBQEhoR/+TpQwZgRX4
	 KIcY5mU8gUOL8aXjVA9WiFq5Yvut4392zj1a9ouyPD7GzF/tC+EHiB9vnbX17oEV36JCs
	 wRoFj0Ar0CNZKxFHDUi8KrUJVE1vzZ/8HWiT/5N6hYzS+zF3FDeonCt34o/IpVerjW7/N
	 33Te8UkNZo+bdW38h+CYVeD7Si5amsEZMMLpbSLbtqtwtkcYNfjx4ZMZvRgtSx3EvrhdF
	 BTha77Wgb75VmcGKT5B6/Vt9KSKBgm/k9uhpkLpCxHmSHEYoWpIzaBPyZZFOCmt7Xxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uk+QdQtW;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAC9606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CAC9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uk+QdQtW
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-380c28f9e35so11285837eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040326; x=1796645126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5d0e2xWzqYSMr4aMS98P1fsVA2sV5nubiG/Z5+z9wKQ=;
        b=Uk+QdQtWUnTjsycvYdQ8A9nepNvCKrg/fAe+f704KVKnVWZWjV5ztDeNU5P0oklfuA
         YgT5SF4BwL6WOQs6m1zHbykx7OGpPe2j4k1eEj2FE/PEL9Yjt07CRwKdmwnIqb1IAWHH
         Rihu03BFSEgXKXAR00PUgCxPZgfNikujXyvGJisR/c8kjiUaODKvfsWEtrRhd0hxOjQ2
         TkMO2h4baXvGPJbyV/PdISZ/80ja3W5LW/Xe4bHdxH04y3zd5iRuvWBqD3NLUvrQVe+x
         PyOFIBBApL5QW766p3xKvUNP5jUyXiEYkf8t64Z9B64IwDpx+r+7rSDsNyK0t/+SVyK7
         Mmig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040326; x=1796645126;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5d0e2xWzqYSMr4aMS98P1fsVA2sV5nubiG/Z5+z9wKQ=;
        b=o0rcUJL7xMdyPoLfDpMX9zf3ZlfLPM3f8VHtAU0j4EtkxQusqHdggHfNt9DGPl9rlC
         aIQV6ei4y1T3vhNOYK2ns8Yc3Cgm62IVEPlupD2LZROINNvr74J70oCAuyNn5oAcafTG
         pkF9RjU3p2DSu5OBHZ6wkD6zWw/C2hOKO7R+pXwngnn6jIgGEYRUcfStUzCjTP0AlIIV
         oM23KMPCTtg9+Sz/oDSMxfm1acu/wY5aUohzVBgFQlzzqSRFeR2szLG4z6ud0h272ncy
         0rM+rhWT4iXudFHiuQzIGaAzV5z3aygq2/c072LLh2adp8So46d08afTez3/BeGhq+kS
         sOPg==
X-Forwarded-Encrypted: i=1; AL+hErEoWZ445xAgi32oH91Q37reibudOGJCkPvc9VhbnVFmUkVuwA/v6++CZAmQeIyDn7gxyCPVbMuJhp4q1Ak=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mL7T+G5Yn2w7sF9ySkCD9p/FXWiJ9N+wIpXHOKrI/cmR43X5n
	Bkfjnb6GWGljOflz+dhh/BXVVYBKk7uPgL2Zk4DUSWTE5sKma7xg6b1VW/bWXA==
X-Gm-Gg: AZFdTZfI1jUrOakugxoQ00FwjIvUNGlSQswiWSip0Jn6cIMDduYloBsVxFtQJhDQySC
	8SllGLS/mXpmEAkNyGIcL/xc+Ciri0/HJSDacqUk76T8jVp6o15oRXOtFKqPa6j1OQRddX1tD/q
	+L3SdT9aOg7coM05yD1QZ8Vu34v8ZKptwBJathL+Piyddza5qIY5VC34DDvvcBu2cXx9mI8CBlT
	03HwY0edXxDouZCLZYAdNNf4OnVvTazUDeV9e4ClCFZ0ZF4qO3+SiIV1Y1FL0w/k5gUUGkQ61dH
	Z2Tax+/y2at/erq5XEPTqxzOkesHZpq12ipPX/Qis7StjC9LMp11k8mhg8zLbCyFx9y/iybONK0
	0hJinOm2k+cXFPyqsgyIJp3KeTKfuqb4k2dpe1f5sW6XVjHaiY8Zlp27yAvqW3CGbJc5DhpxRD4
	AcE9Lvn6y5JqwGHndyXNzyFTLNIqYtUJlLvl6hAuuumZkV7re6jLxrxL969D14zigCb0QVRwPb0
	FNS4uzvBmisK9qgbDJqjf/1EkIBUBAQScpnUjXdWdPDjkRWJ7kUzV8mxl1g73cmgt9vV7IGpVxt
	NcGhDYM0wNveK8DTUfWoTmBmVeE7iRCKkaFRF2tyelzjpOI=
X-Received: by 2002:a05:7301:3c0b:b0:386:d466:51f1 with SMTP id 5a478bee46e88-386db4e2b51mr21526837eec.4.1796040326425;
        Mon, 30 Nov 2026 04:05:26 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm90785522eec.20.2026.11.30.04.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:05:26 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: ChiYuan Huang <cy_huang@richtek.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: rt1719: unregister the partner on remove
Date: Mon, 30 Nov 2026 19:05:21 +0700
Message-Id: <20261130120521.2140921-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

typec_unregister_port() does not unregister a partner registered by the
driver, so rt1719_remove() leaks it. The devm-managed IRQ is also still
live after remove() returns, and its handler can register a new partner
on the unregistered port.

Disable the IRQ and unregister the partner in remove().

Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/typec/rt1719.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/typec/rt1719.c b/drivers/usb/typec/rt1719.c
index 354ecb25e976..18693cdc55d3 100644
--- a/drivers/usb/typec/rt1719.c
+++ b/drivers/usb/typec/rt1719.c
@@ -929,6 +929,10 @@ static void rt1719_remove(struct i2c_client *i2c)
 {
 	struct rt1719_data *data = i2c_get_clientdata(i2c);
 
+	/* The devm-managed IRQ is only freed after remove() returns */
+	disable_irq(i2c->irq);
+
+	typec_unregister_partner(data->partner);
 	typec_unregister_port(data->port);
 	usb_role_switch_put(data->role_sw);
 }
-- 
2.25.1

