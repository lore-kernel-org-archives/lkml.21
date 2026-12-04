Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419123;
	b=bR7rzYtIshV92NLlJG+1DOSUtotq0nH6nbBDnwElT5tI3dsu9riBKbUC6TjT07L/45fq
	 XD7LVFQ+ii6zE870XO7YgRDk1tKtaKBF4/jfmK4Xv+FmIy+AI4UG/z1hxfuHkButgDa7o
	 CqFzedW0PAZppxl7uHMEegXlS3MzKq8NDxL+gv8stdSMfIeeSZjJiSTr3zxYcqd+yzuop
	 I4PnODwRTBGw0UjU8Xdd5orDboOZdeh7THO7nVUJB/0Gm4FiYZ3vWHVLaYZxESOwUqRKg
	 oyzQ6+pxzc2webmR3ySLi4T7WXD8aZ30u5URqEmD9t349HLyYlr1sml4lTjVoZPdRrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Wh//Vls+IN6W8jpN/kkKt9F3h8PBG+VdjnVePEgYn4M=;
	b=uqkd8Np5M8B7tgFwLCuEV6n2xJPQcQXB8lNo+z106z2uKud5D+GUR4qIiy2B/8NXnaDw
	 k/JYVn2z8z9qebfZc8j4rJ+0/e4XZzm9/XuXrwBJds743h6tkBprKUqNqpb1BqJ0gfzcv
	 qVwTioAyk4cN0TMY0hxlUSApamcHaHyQMDoLYn2C9bZPxK6PHhksVNN661cjoIkbK84ht
	 gMz2eJkxg7OWqVxm3Gp09iRjpjlAV67inOSxMurM+XynK8v0XqjcGI0rKRU3367686QfY
	 9f7q53jaP423W9hfUa3b+Ru7cCdaLZNdIPb6izOeEGLkVZ7ynUWhL2Ep+ADb8KiDVnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TMhUlrqC;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE1E606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE1E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TMhUlrqC
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2085226eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796419121; x=1797023921; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wh//Vls+IN6W8jpN/kkKt9F3h8PBG+VdjnVePEgYn4M=;
        b=TMhUlrqCs9oRWtX+SGoBkfzC75KJqx0jnvs49ukYI7jWBOhDgXOz2pzQF8woJ4BB6O
         lFCrtJ/M5+76xuotMqChT6jVThiCp4dXA/EUFVXk/el7MF5GiXuV5zPFD687blkL0vie
         H8zafYmFKwzQq6QDRPZZ/HVLHwiRSxBCqHJUPHV6vnMnBJ+07vmdvXvGRuM3ZWgAjP94
         UdNnCIQU63goLZrkHFme7o2jKxhB6j24daSLkIe1e/ekfDJy2jG9QP/86fSt/9uHJh32
         97+o8MGJLXDHWzWfYLEp78sIpI3tTffdGzTYI8ztYTbezaXOwBxI+N15RX/pVar+1SNU
         XGPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419121; x=1797023921;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wh//Vls+IN6W8jpN/kkKt9F3h8PBG+VdjnVePEgYn4M=;
        b=xTPrLikbWd4p2UHmHl802FrH2OjFVHD+vwoa1nUhZVC0fZuzBXiJ3s9JDpMr+9yz9x
         qKlej4wS8ULWsThEMWwBeo+8NzC6ev6yspu+tf4HC7eNXKkaiBivKuhrYP3Yfr5spTQd
         FlWAwaGHU+ectQU/hzNQRtEyc7/a7dIyg319CGkd+2Gp19JP+idtsZs75PyrwnuRGQn5
         nIIltzTl1Go2rN+5ttYXRGk3520FRsLor+DxWaWYCSd8mfnk/VxoV3SimKphzw++5qaA
         aZiAaisjFFMvy1goH3iv0qRGTuuqsHSAvKyjlNnGsTOD3YfAXdp0sgKuCJH3ZAvXJgdQ
         ocnA==
X-Forwarded-Encrypted: i=1; AL+hErGHMcuxo65E81CDE+RpfHtp37M3oHkQf+aE5KPwrikCPZwFmwvcDNIrspIy84QlBJrMfaEPTDR6mMsYRHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLN6UHWeeNtoghljGdC1ltqH0dlYikB+tFC5BIgSAAJZtXTe1n
	8LVL7FvvdLeYR7YaqS/7aEggb9ZymBQVl8eVAx4BJOxvQZke+KLLMmJWfiQYmafVDjRtVQMkrUZ
	2gY3XzPGyKA==
X-Received: from dybgo28.prod.google.com ([2002:a05:7301:259c:b0:386:d2ec:161a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:42cd:b0:369:fa21:ba0b
 with SMTP id 5a478bee46e88-387521f20e1mr2841407eec.33.1796419121172; Fri, 04
 Dec 2026 13:18:41 -0800 (PST)
Date: Fri,  4 Dec 2026 13:18:37 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204211837.4039719-1-irogers@google.com>
Subject: [PATCH net-next v2] net: pse-pd: pd692x0: Return FW_UPLOAD_ERR_RW_ERROR
 on I2C send failure
From: Ian Rogers <irogers@google.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>, Kory Maincent <kory.maincent@bootlin.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pd692x0_fw_reset() and pd692x0_fw_write() both return enum fw_upload_err,
but return the raw negative errno from i2c_master_send() on two error
paths (sending "RST" and sending 'P'), unlike the other I2C error paths
in the same functions which return FW_UPLOAD_ERR_RW_ERROR.

Return FW_UPLOAD_ERR_RW_ERROR on both paths so the firmware upload core
receives a valid enum fw_upload_err and reports "read-write-error"
instead of logging an invalid error code and reporting "unknown-error".

Found with Clang's -Wimplicit-int-enum-cast on an x86_64 allyesconfig
build and confirmed by reading both functions; Gemini helped audit the
warning and draft the patch. The issue was not triggered at runtime and
the patch is compile-tested only (LLVM=1 W=1 -Werror) because PD692x0
hardware is not available.

Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Target net-next and drop the Fixes tag (Kory Maincent).
      - Restrict the patch to the two return statements in pd692x0_fw_reset()
        and pd692x0_fw_write(), dropping the unrelated enum conversions and
        pd692x0_fw_recv_resp() change (Kory Maincent).
      - Simplify the commit message.
    
    v1: https://lore.kernel.org/r/20261119171014.1534691-1-irogers@google.com

 drivers/net/pse-pd/pd692x0.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
index 667e0b818811..665c1aaea981 100644
--- a/drivers/net/pse-pd/pd692x0.c
+++ b/drivers/net/pse-pd/pd692x0.c
@@ -1524,7 +1524,7 @@ static enum fw_upload_err pd692x0_fw_reset(const struct i2c_client *client)
 		dev_err(&client->dev,
 			"Failed to reset the controller (%pe)\n",
 			ERR_PTR(ret));
-		return ret;
+		return FW_UPLOAD_ERR_RW_ERROR;
 	}
 
 	timeout = msecs_to_jiffies(10000) + jiffies;
@@ -1660,7 +1660,7 @@ static enum fw_upload_err pd692x0_fw_write(struct fw_upload *fwl,
 		dev_err(&client->dev,
 			"Failed to boot programming mode (%pe)\n",
 			ERR_PTR(ret));
-		return ret;
+		return FW_UPLOAD_ERR_RW_ERROR;
 	}
 
 	ret = pd692x0_fw_recv_resp(client, 100, "TOP\r\n", sizeof("TOP\r\n") - 1);
-- 
2.56.1.915.g69d5ec7298-goog

