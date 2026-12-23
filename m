Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006656;
	b=aAu1N7DUKQQL0vYnym4bQNiq/UhKGkayQ+0zxQcLf3FZ3r9A2h3Jaae/JK9cvxHFv37F
	 +FPo83cmdK1U/ydb7IXeaMbZ5WT1SRPtBGmUnfhFtIwtE6gZw5qKfwbEMY6ush0I/48iq
	 Q/7a9KEje11PWwiG1SVy8GOoqUFkA1e03qImC4Im6ms2qiu8NNnbBwCtjbhj6AcckPDIp
	 rYV9ZFYv+5ywA85VhcqeNTbD3lhTk/Ii2uvRGZccRjOglTYDGNcnO5olvoDGe9iPn88TV
	 tTN5QU+/7XFGMR8N/AVU1JKdhzREbFgbfJWzNOX5yRd7kskql3nT3O22Z9/TLZuKpWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zFG6xCeYKfvxLUqELSYRwZ/jS8iBtnI56839fVy6B8o=;
	b=KKjn+tDIg+ImM9U6O0fKVxBUUqkC7hkMwzg0wIf0rhzNzJEXNVoCdMDoQyxSPowQYmoS
	 sEigDCEAesUK4M69e1GWDWjESl/ncDB8SACXVwXp7hbFeebhtKpzWgnpqY93KbSTz5Pvg
	 xUzWN1c6q1orw26NRIKroar8g8qsDfEW+NdxdUMjgyTnGuSSn951yR+uqxCugqHTjWS1L
	 nyQNiKQqFIviLZtqydyw77+FIfnndwibn6AxaujKyQ1h9LJ5n62/L6n+sQaRaGqrIuH1k
	 nzXI+wnRxsF/PNgheRaPly37xvaojRkD2Hl9LmRBjA7Q2V+uh5meRr8R+ODBhHAGijw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+c8C0gx;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D69606A684
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D69606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+c8C0gx
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-483d290f398so783044fac.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006654; x=1798611454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFG6xCeYKfvxLUqELSYRwZ/jS8iBtnI56839fVy6B8o=;
        b=Y+c8C0gxulUMV2Z3PpZGG2abSVNxvSERFdKuSuRQsrytXekEyD48lOk3rcKNWZT0m+
         4gpDBqQSs3EYKhYJhw3PyqkxbTpx8FbYMNfmR3nhILqh4f+voMntFZQegsSHXELHFXh7
         MYd1LfAEGWYhUIaLEPpB8gycm/c8sJalbOHN8ekAG+BXukgbKAJ+eb5YUydBV64e2YKl
         +yXHMyzt5D2fen8LhaRGKgq4/F5vz5TNHsnvSSMMIKQwTEN7lhnCOtcFe5U1614fq0Pf
         7oHfpojmq78VZ9q3J2kospuFSitLe5HGYROtWIIK7Ff6bY4g3sB0k7w38yP3m0gNfIcS
         iIbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006654; x=1798611454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zFG6xCeYKfvxLUqELSYRwZ/jS8iBtnI56839fVy6B8o=;
        b=Bz9QvcXVmRlPzaGxNcmU0Bpudxf7xbxXHHFCQ90ubhJWN6HtZ/mkmEL71kRhgRItIJ
         Ux03H9KwbZktBfYwbfSqpPOkCs6eDmwUO/vgyxJ3d5xPnNK6QTV90ZtUajp6WORUg56z
         xcKeH+eLXoveBfZx4mY3ZvmLsPBqW5lXBZ6JqsVhO2CNIdX3gjZD/d2unzUP9T1NXWDU
         4DFxXOxJQonNJyMF7x19lM5OC1dIPt0W74uJcqptDDTvKm+8GeMYB5Wsd/dnyRi9MuFS
         ZAbi/lwaFsVu8SsMB2+PaldCJ/JPFbFh94ky8LOQVw22+UMvwjSZMN2eKX3FgG96/Lzs
         MpOw==
X-Forwarded-Encrypted: i=1; AL+hErF6XaOEqKGJ8DH41KMFAMHXTWxWKQGsyOiy4JXM6GNMTbHa2EJAvq2hBL8d+l7VuzY0K+OiVyWNTUTLbQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9qhYTDIx22K+EQV/zWHk/udp+jCNmt4ZS56Mai1Wq9n9LNCqr
	T/WOAkIpBp+XiJMfB8+9AVpb52POTrAa53favpT8OS8rWlN+UGpPhi/l
X-Gm-Gg: AZFdTZfqeoaxYMDzeh8eDoM/OLx1JOB4aHTqj/YZvkV0xk85PiosDwLnjBy0WenEOdu
	x9N4ZuO17itnCgBOya3Uma0pmDSQTjPI7Icuh8URDvF6IrjmLziZaBs80e9p1R1YhWanqLVQm2f
	w/0PmxSms6JXaeJCCirN5E+Sp3IwHelowrsfCMiupOia/xfI5hFSzM40xnTbvqcxzb1pgchy3k1
	x6Cg1QXJQza8whR1HblHyteElKbjhQrbhwWLUjDe1iVSgU54FZU8iuajNWf1wr3XmBfG5b0T8mx
	b6QlRuVDiPabYhF/r2hqcn9LWzyQpj1zXrq7oYI67tmnalDM6+V72O8XmbCKLwUikjdt+sRwuVW
	XK5YVbTWWnhJMtfK6uhcYgbOGghoKI8LZ70pRuQV9TRtFO6XG2Qq9VHBNrvrhWu8gft1u0BpWUa
	LPVlTFB7kReCvI4PAS7xA+c8uw4uWEibMddlY5XqLXZrsE9Qgvf6l/yR0EY8ETmvsTvQiPFvCwy
	c/RsU0DUbYBxhhCUP3WqN+d6HNzwOX5xbhUskZsAivi1LJUXZ0Y557mx/D8omaYK4oCOskwmJhg
	Prbxkn3uM9hLMMSGl3MoGK2+z6C5uhzZXQ0Zb1Hfdo40UZcl7L88k1eAwt0MZPFg17g5f2ZlJ3J
	ZMT8sh/WrSygfOA7TlQQdkIa8S2c3Yvc0/p8nYvMMU7gG/wkTlcUobM7IQYCNXusFqLDbmmhbQy
	0kIBuhlueqBaUc
X-Received: by 2002:a05:6871:e7c9:b0:4b6:4d25:7fe6 with SMTP id 586e51a60fabf-51a778113d9mr4134489fac.24.1798006654536;
        Tue, 22 Dec 2026 22:17:34 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm11282617fac.15.2026.12.22.22.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:17:34 -0800 (PST)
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
Subject: [PATCH 1/2] pmdomain: imx: gpc: Unregister the domain devices on errors
Date: Wed, 23 Dec 2026 06:15:34 +0000
Message-ID: <20261223061723.2810326-5-oss.patchbox@gmail.com>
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

imx_gpc_probe() adds a platform device for each child of the pgc node.
When a later child fails, or when the driver is unbound, the devices that
were already added stay registered. They use the regmap of the GPC
device, which devm has freed by then, for the next power transition.

Unregister them with a devm action, which runs before the regmap is
released.

Fixes: 721cabf6c660 ("soc: imx: move PGC handling to a new GPC driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/pmdomain/imx/gpc.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
index 5e70997eb135..30c52b1fc31a 100644
--- a/drivers/pmdomain/imx/gpc.c
+++ b/drivers/pmdomain/imx/gpc.c
@@ -417,6 +417,11 @@ clk_err:
 	return ret;
 }
 
+static void imx_gpc_unregister_domain(void *pd_pdev)
+{
+	platform_device_unregister(pd_pdev);
+}
+
 static int imx_gpc_probe(struct platform_device *pdev)
 {
 	const struct imx_gpc_dt_data *of_id_data = device_get_match_data(&pdev->dev);
@@ -512,6 +517,12 @@ static int imx_gpc_probe(struct platform_device *pdev)
 				platform_device_put(pd_pdev);
 				return ret;
 			}
+
+			ret = devm_add_action_or_reset(&pdev->dev,
+						       imx_gpc_unregister_domain,
+						       pd_pdev);
+			if (ret)
+				return ret;
 		}
 	}
 
-- 
2.56.1

