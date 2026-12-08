Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689737;
	b=1xef6EKV8oRniEpcNbMWTFE4npb9Ih4Q6Gf2xW5JdAJNj0ytRkcydyAjaN3BZCkQnlYW
	 s9+sAO94s6A3vtYe14rGoDq5boSyJO7WQm2u11NQDxIUA4j/OJBEQT9alzRz6IzRv3ySD
	 lJSzEcuZWhu/ityPhl/Gq+iy0kD81AT5Xrkgn5t7+Mhb2xSpX7kmsnb/GD74cgQ1Fzc6X
	 VQ4vSZpmVv8ATEcQKXMnK54EsA23b8j6+H7yj/K+oPCPFBAY1mTkp7DpCZKifk2Co+Jb8
	 lZRTo96DM0XZg2JY2wN1By2W34JRqMWBoQri3hFrlKJ6elpVg7P7I9mqIM3AWMhPk6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xugmzWZ8P309FEhaKNzPb1ao0la8MxSpt9TjNCqEY5E=;
	b=2hvG5vocm0In9D4L/wG/sZWYq15WAdgpOggveQm9lBDkuKsS98IbMljvZRGMj7Umr520
	 rDFL35bMHFJW2jdyhFmIaZvFuDrssBlCH1J6Xf4L6Z5DF+WqCCqq2y2aCl6gD+Tnu7ANk
	 vKjBuPdpWCmSsbDT3p6A2CZm+b8igCOSzWdDHysCuHS2Sb5VaFemB0dyk1G7b9a3J6rtH
	 ce/e7etbHX0g2c32Xxce0PeBhg1wWnxDiOjvks0h8IB6HEp4IR53SmnSGBDzp4fx9AMB1
	 hDKAbtMGVCOg5f2r6sU0oVlkFNOxgb8LfHx0tKi0XA2kxZrd8S0+NEbmWjXPjzOxDdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J45VcO9h;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F8C606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F8C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J45VcO9h
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5adf7eacdso4617756c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689736; x=1797294536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xugmzWZ8P309FEhaKNzPb1ao0la8MxSpt9TjNCqEY5E=;
        b=J45VcO9hfRD44d8lfcMHnskTi2JDCwUDGqQ5mhAvtpvEspHydtz54lMQBPFU4l32Ju
         bKKu2dDm7hDpAq44AYw1jV0n9qLEHCHcgOe3UDYTTvByv6GYqiVeXWoLK9kz6Iyh3xDu
         oMnGhqOEzem0byWGMJVxmI4h+PO1Q7h6qMsdsSt65NIp4JN9/lhwTXyIbVkcPOid8psl
         8qo+kLO+EZGsZTz6Iv//h6k08p4DfrlbxoajLwzxisWd8EF5boK4tgJ02XqnSw5w5myK
         p12CFnZh6FPfxJQ6FYRDC+EzarNMEvC5vQqEZmB1uoCYQlUPUjFkZiGq/carcOyvWqbU
         594A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689736; x=1797294536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xugmzWZ8P309FEhaKNzPb1ao0la8MxSpt9TjNCqEY5E=;
        b=BvQyaVF8a8kZAyUwwinS8YFN5SnKuycpK57L3/kuvdtyj0QkXEb4ibz8gmiXncVKNG
         qTnCWkIPrd9D2iLKzwsD7yCXRKu+vVXIBKGMNyNys7x2EZ+51C2VcD/Ac3DcFr79pGCL
         ltem65+eorlV/L93lHrLnqdkuiQ1KFWp1l9yvECCKXD5Jw93eVG9Ug2s3COHMhFAloyG
         IdprNOOLRH08xEj9i8J0DykRSJsbL5LPNiRmL9yKa3voNGaeVOj0fSesLbtNLj2mKcBy
         bWJfyYIPkB0k5jXP6MyxmluQ+19gHfxJidKQ+RSsZGz9lavAxZ6YpOaCLa3FtDOn0t+J
         4mSg==
X-Forwarded-Encrypted: i=1; AL+hErFp3o6QEvIG/dGtRJJv04iQsRroIld17pny9kfoA7Wz5jbWVKHzqmrPQt7QwMpl8IcH0wtYPHsIce5Sx+0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JknCSgQbE5YaYhlhDcs9M4OKns3wjuokBI8eUcht67FcNDnD3
	Zfrgnf2wZL4RGS/MkaquLbooLvU4RqxPc/BIUGPUePY2h1z1WQcY27xL
X-Gm-Gg: AZFdTZcCjTZBBUpudjkMe9Hny74sq4XNIUXPQEY8Qu+qDHC3lck4H/pHXpBSVV84wkZ
	8FZ1gYHR5hwbGxrJ1kamJgpJ4oVsuPdwjm4oo7El7dIKrBtmKzDr3i1eaB/mofmaySWjUiO9Upx
	l97MW5v0Gv9lsXLpjfmRhprNz+oOGOj+vppTZ7Mtec0P8Fz0EabmDZa7upX5m2BFUOM9Lfd/wuI
	xxrWZUm4FzUlEk5cL8HF1lb0NA4R4vBcmYFhApqmF93ZtKv0OwvRq0dBn5evlEdWpR2zZ1RfRJb
	4ad8YgWLTyFutyqh3ymgvGPP/gU4rJrtF2U9h+Crf7ctP3n5mhRAJKojc4Ff4ky+RChEjqjUc+C
	9dnG77zhs4bZoi1LSMZat5TbWQ+F7OEjwpezRVvWi+e0ERU+SxasbsvwJxFoKq8YQxFbrmcPyDT
	OXp6pNLXjW1vEHs5phmt9rgA1XPtWULgTQnT/OWu9VnBUzMFMlcfBeiFY8U69ObDgYswpExh46I
	CEWOUIZKOkyW8Se87kcT5xr95Q0x0Apo7X1HuJIwJqWN1xnSnrPQ/b1zTbwFvNAm8zjEVnygmQg
	Ldm0Uui73i8M5jEB8nSG60VP95XMK46EuALAjcPDgpuJfVeYOAOfBrcsgPHFjPdrK40zEBJM0ev
	++dfag5FsoBwVH8CvXoa96QgyCxA4/KUbnrjty2IHxxyZxm8KChTrolR2xBfoGpbPSIaVu6GNeO
	mKKiXJ/6o0+XDxBlcyjw==
X-Received: by 2002:a05:701b:4204:10b0:168:3243:c911 with SMTP id a92af1059eb24-1b5d7233433mr13232948c88.37.1796689736154;
        Mon, 07 Dec 2026 16:28:56 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm36201550c88.10.2026.12.07.16.28.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:28:55 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	olteanv@gmail.com,
	andrew@lunn.ch,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v8 1/2] net: dsa: sja1105: keep pin function on EXTTS disable
Date: Mon,  7 Dec 2026 16:28:51 -0800
Message-ID: <20261208002852.27463-2-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208002852.27463-1-ahmadexp@gmail.com>
References: <20261208002852.27463-1-ahmadexp@gmail.com>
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

An EXTTS disable request programs the shared PTP_CLK pin as an input
even if the pin is driving periodic output. Select input mode only
when enabling EXTTS. Keep the existing disable and timer drain.

Fixes: 747e5eb31d59 ("net: dsa: sja1105: configure the PTP_CLK pin as EXT_TS or PER_OUT")
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/net/dsa/sja1105/sja1105_ptp.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/sja1105/sja1105_ptp.c b/drivers/net/dsa/sja1105/sja1105_ptp.c
index 350f958dcb2af..da35805152e05 100644
--- a/drivers/net/dsa/sja1105/sja1105_ptp.c
+++ b/drivers/net/dsa/sja1105/sja1105_ptp.c
@@ -816,9 +816,11 @@ static int sja1105_extts_enable(struct sja1105_private *priv,
 	    (extts->flags & PTP_EXTTS_EDGES) != PTP_EXTTS_EDGES)
 		return -EOPNOTSUPP;
 
-	rc = sja1105_change_ptp_clk_pin_func(priv, PTP_PF_EXTTS);
-	if (rc)
-		return rc;
+	if (on) {
+		rc = sja1105_change_ptp_clk_pin_func(priv, PTP_PF_EXTTS);
+		if (rc)
+			return rc;
+	}
 
 	priv->ptp_data.extts_enabled = on;
 
