Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006658;
	b=arclJtjrxuD1bbCUekgI5S2JlgT2223Wtc/lO8CWijSENVm9hijO3j4slPW20WQiGkWh
	 e+nSyhTSiFxplHbxPHSeTS9AQeRvykvrpcOKtjIJ8nnfCPtR818PhH3cV7vIPFdMNHjL4
	 z4yKWIq9TJo0HgKsEXr6Iyz3dCk5PvjVSgsij/mfk2VdmMAuMTBppCnvJlP7oQr49YKkd
	 wk+31wUBbXbjEyF0KGaco0LG/eVAGtTD/diWISHf0QYDSfwhKj8+BtYIBPnEJ+4mgnf/W
	 Ip5GsYZe3lweS62M6wEzXxK/Qc0MqZbQaUaR9mU+jbHPI8Q0oZ5D8lbLqua/CQtK2Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EDTs9iMk1hghc5eOvgMA/rZNVTqwgsclVLAzSvb+b8E=;
	b=kAt8i1Z47YmDI2KWKEyzDZvYNd8WkwP1xpvGOFTitT12ZPK7Q+i7yviac63Z+FkOppEI
	 rcqVqVvOqKn4mEHsbeptRudg3qWoZhhJbaQrP4LDcSqXYem8sTi394p7RmcjkKsNiYAwD
	 h0AYQEf/n0fIT2w8i1AbSkS6M9qfleG1zB/rd5qezo1pSH6KQh9N6ijeENEzJsx3e2d1y
	 jnkvmcccrULMZ9zbpN26HELkKAhiaOicmbhS+387O+ryR0adOUSzOgts4jFXWAXZSUbrh
	 eLaQRK/wmr6dqmok0UGxq/m0DjvNHg5XPj6DnkkxiSbr28fpKOc1sNfGfMxgdQxAJ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owyFxDS1;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F79606A33D
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F79606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owyFxDS1
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-5102fa0e0ddso989840fac.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006656; x=1798611456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDTs9iMk1hghc5eOvgMA/rZNVTqwgsclVLAzSvb+b8E=;
        b=owyFxDS19pNl9iCCNxmkL7OzbvigyBgXpuqU5q3+Ii32ka/d9xV109XFeto4yyMIVg
         t7a0QQ14zLa39/iYRxkietEHGmeccATgaBVOAOLwUBn6dQaaL6qgzTC7tGAgNcIh//RR
         bkaZ1H6cWfSYOFrqwqoxE8x/8zMoDUyQ450DsF+f/s6o0ELooWCm4Xu35MNkEv6Uf2H+
         xXstRqW+gCmzZ8dL6DJ3sHInVN82MJCSk0ZPLyZl4SATNouEKgI0T/RXGJ/40aDtYM6g
         n11XFCWaNsklfYuGV6XPZVdJku33csxCwvcdVTHxlI6iO8KL89vbH+HkmHpwaCGy7Ofu
         EQ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006656; x=1798611456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EDTs9iMk1hghc5eOvgMA/rZNVTqwgsclVLAzSvb+b8E=;
        b=YBWF9optd2dBp5UAOPwNl4BT0Bqu7+iSWts3CzdF4LLKri1QOx4uU87ecp0RQolZEm
         dgZOb1VXhBeKT0Gmc9uodQ6aGTlCHD2tsaFpD3HXvz5AxFH8MxD93FZa/1vZsp/dd8QR
         LXs84kYihE5VGJzC1SQP2HrkXKqNxKJzDBvSaohiN4FNxvGENBLQTicmghOkp528IZTy
         ziI8MEdfM0yFwhednoDfQRORQ6XtRurDQUFIwQkZuJ2XbtJrF5pWAvGMXWiNAC3OE4ZY
         hhB/VdFFzjioEG1Xr8OFJmpyiw0Qfi3Xkvba+ZykH/uty2Ut4a3zILFWgWPOUfqTeuzW
         t6uw==
X-Forwarded-Encrypted: i=1; AL+hErF0LvfriY+sLDSRvv68mNyqxXjkOTTseqmnACV6OQSz8YwPBMoDzJbgyasevX0qvJlbfRneGumzYxcWXLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uECm1AM5+QVaJQsESBOvSjbZ4bXvQSU9qgBigudtJAhbEm9vaJM
	sECY0OjMrfXADRgcdS2c/8DIXvPymaNv4tb3Ka81bMItYvFapQ5J25cJ
X-Gm-Gg: AZFdTZeN2yRNIWQSDLhA6TmAGcUFh4BxcPDcbWNBmkYLJokGpXwY+42tQBW4atHzOdB
	RT+gJq/3g+i08AmmJpxqaE6UDYt3XsZe2LfWrOPi/uLxeM+OpHTLZi0AWSVLjRvzvLsa7TfpYwU
	/tF269bNj34y3Lz1XUjXdxnLW+4ccpqWySO5FBurD2jjjk1TNuK5hNKKsF6ehKrm9+x1o3M1Z1i
	c1VZxOOAmB3k/KpdEXZfjEjIDbql4w/ZskmTo0iX9qbGu7f1frcbdan+QzCdxtMJhijgJ0SmZle
	cHj7+DkfYzWdhsrSuGZ1Q2q/tsUA2v53eNoHKtQQ6sBaJbYU6qxu0wTMNWNZZgnLaVQaIM/MuKN
	ceIB3rYMpIktuNB6fJZ6t6yokTwO2LuT0UMEHTss0Pj4/Ivz3DX8xHpup0MXknyVXgkidq3ZOWx
	0O2QpCz22LHsg45uKT2h1UMMhUYBqSN/dF0n4useT5/CJpjuI1esm10RFj4Y+wzqOhb2lgt8+Sq
	aBKTdSmsbNLFWxomYaS9V9YMbV1T9jv55q/jbWiiauW6trJLBQgl1yGqFfQnUvzgloLQ6vQvxDQ
	NPNemDGLAJxnH7rbT4tKg/Vca21HEvmsRaQIQUSCldbb/n26yb98p4/JJzVdPEOhW1m0mE35/Y7
	AJeOC0lDBngwOWgIaJFakSGcGA0ypaj35wLuph+VLtK+T3ydKH8GQa0TJVpujYFZwdJx95fZXku
	y/RoxWk0K3xEH4
X-Received: by 2002:a05:6870:160a:b0:4ad:827b:dcf5 with SMTP id 586e51a60fabf-51a76637b90mr3999080fac.10.1798006656558;
        Tue, 22 Dec 2026 22:17:36 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm11282617fac.15.2026.12.22.22.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:17:35 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Lucas Stach <l.stach@pengutronix.de>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/2] pmdomain: imx: gpcv2: Unregister the domain devices on errors
Date: Wed, 23 Dec 2026 06:15:35 +0000
Message-ID: <20261223061723.2810326-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223061723.2810326-4-oss.patchbox@gmail.com>
References: <20261223061723.2810326-4-oss.patchbox@gmail.com>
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

imx_gpcv2_probe() adds a platform device for each child of the pgc node.
When a later child fails, the devices that were already added stay
registered and keep using the regmap that devm frees after the failed
probe. Unregister them with a devm action.

Fixes: 03aa12629fc4 ("soc: imx: Add GPCv2 power gating driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/pmdomain/imx/gpcv2.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pmdomain/imx/gpcv2.c b/drivers/pmdomain/imx/gpcv2.c
index f3b805fb11d6..b46074883ce7 100644
--- a/drivers/pmdomain/imx/gpcv2.c
+++ b/drivers/pmdomain/imx/gpcv2.c
@@ -1506,6 +1506,11 @@ static struct platform_driver imx_pgc_domain_driver = {
 };
 builtin_platform_driver(imx_pgc_domain_driver)
 
+static void imx_gpcv2_unregister_domain(void *pd_pdev)
+{
+	platform_device_unregister(pd_pdev);
+}
+
 static int imx_gpcv2_probe(struct platform_device *pdev)
 {
 	const struct imx_pgc_domain_data *domain_data =
@@ -1593,6 +1598,11 @@ static int imx_gpcv2_probe(struct platform_device *pdev)
 			platform_device_put(pd_pdev);
 			return ret;
 		}
+
+		ret = devm_add_action_or_reset(dev, imx_gpcv2_unregister_domain,
+					       pd_pdev);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
-- 
2.56.1

