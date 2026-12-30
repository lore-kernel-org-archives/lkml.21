Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634688;
	b=KWSvTCki4Mnj8+bO0iLCODQ/Vo+SMBGkqbjRsqfFTXeg5iUpgvIQ1fE+E2WUFnCazdTt
	 sDQC8lcXA3U4PRpiddphwiYH6gpqW5Mn0jP2xidfiMCGeuBSaVceK9bSA70u/8kweVTvl
	 2iRxT0ElB5ifcrLO4pmfm5juHIqa6lVXusCrHcgOjLhbs4HlrCLc4VL6mfuqhKYZ8gW86
	 xm/4Y8UVmRPaohhPK0WZoUiFBS82t936nX9/GwIgbyPiAV4OMIbA3AxQpv2DkXeaeF6ja
	 i87aHyU0qDttv/ADRs22igXKnnu9p53rtqTfYqIHk+6mAtg3Uj8l41ecGJb2jJiaypA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Pt6lYB5QRfDuKelOiBpJyx/7pl+YLVYXDGzLxcn1KKU=;
	b=yp6DhtZezifuDqhqQTnjmNftdoDTaCj67krjAw5ftmpyoeVmH1xEO0VgcB4AN9o4c4Kk
	 dY3kAp9w+dwe9CiDVFC1tdC31y/LGdVGmmjj4WZxkXgvwc0OumFiO7i9UCHCxhu0TUl2h
	 yjfXtsaVLOakgHNtH9iJPulKQTNwDL7WT1ezSurh1ZwM8T/lk/MfwAijmgK0VTgirwBY2
	 n4OlMrRE3wGMVL0uk5gj80gdbtpsN9f6UIKqzgjxnB8lerdgycm0Ud1h2rzSb49CWHoM5
	 cGOrUBLH14FwBos8kzpFOn8RFFgH6YPJhB5Qu/2rxW8NT2zLCYhRSpfvvIg92+OgBnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mBuYvNOX;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE05606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE05606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mBuYvNOX
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bba327a527so9777533a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798634687; x=1799239487; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pt6lYB5QRfDuKelOiBpJyx/7pl+YLVYXDGzLxcn1KKU=;
        b=mBuYvNOXGCXnCH9Sr/l5HhRyW2C1nSTiVEAeOkTPW1vm+19X45U5wloVoU+91j7YYV
         7RRDYzfsB3yBccf0BNnZbIorBdKPgWQeYUzw5nwxA1cAilcAMs22k/UrjcmeNKkCkkNk
         qTeTuYceq+Eh89u2FMpK0tU6w/eKrHqd/z5yGoFiT82n21CrPR4KzFanB9wLxKzkE4zi
         ZJZ/+U4QouiIemzl7/S8Vr59ksAuEg1xj11U78xYYiRFK7T9QVc+mdndItF52fQDniwj
         3EiI4fodSPlt+ADLA6Qx9TeC4h8NJIXXf74GE49juIB5y+qV3ulo7wsOwAsn1bI6XF4B
         DMFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634687; x=1799239487;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pt6lYB5QRfDuKelOiBpJyx/7pl+YLVYXDGzLxcn1KKU=;
        b=Ewlmsg4mi4Tb4yibpeSiwHQKispyv7Yn+HTJmi1R0+13SrRCt9+RI0u+gVqy5F/SvF
         gqv52HAtB4ElUAfMidxD1jddZtpv56Eo53s9c3+UFJfCOta2FXzZdvz9RHTFAuqKcB4r
         JCnG3hycsUcQJDOcF9fR7Lkt0kbFQXV/Tja5Y2q8n9XWe2/eQntsMHurRq1TYMPqyN0B
         7shY+g80rJlpW+6I/f4fXjl6XgiDkc0AWUfQlrw1mTYmsJj57xoXo7WuUUhtxsJeBKSu
         4vTL2vKXTY2S8KkA25JSB5Xg8EwwnyW+xWaAMBiIrVcEb42fN9qX0vw3mpEBxC5dHWmu
         5Enw==
X-Forwarded-Encrypted: i=1; AL+hErGPJ4Ng78PSca6CNoj48t4cAg/0QGdrYbCFrzo8YMJB/QymLQoM36MyIDroeNwf8qvbihLliEMNIvNfg7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnsSp74GgszXvRa0lUrNXfEjU7ajhKudThryZfj1E7NwKtJRia
	bLlFnH5CEqPuINMyVzVS5zO6pm4FwM0TYJB11ASMdZiDjwWlHMfuCeBSfkRa6oRRuGVRXafETyV
	I/roWOp3ccu6gS1MNQmU6aHdf7VFuNvxBiCEIAQ==
X-Received: from pjbin24.prod.google.com ([2002:a17:90b:4398:b0:3b9:7c00:915e])
 (user=miguelquintero job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:268a:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3bbbaf8e1c3mr20773576a91.7.1798634686713;
 Wed, 30 Dec 2026 04:44:46 -0800 (PST)
Date: Wed, 30 Dec 2026 12:44:31 +0000
In-Reply-To: <20261230124433.755319-1-miguelquintero@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230124433.755319-1-miguelquintero@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230124433.755319-3-miguelquintero@google.com>
Subject: [PATCH v1 2/4] platform/chrome: cros_ec_lpc: Init ec_dev before drvdata
From: Miguel Quintero <miguelquintero@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	chrome-platform@lists.linux.dev
Cc: Guenter Roeck <groeck@chromium.org>, 
	"=?UTF-8?q?=C5=81ukasz=20Bartosik?=" <ukaszb@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Jameson Thies <jthies@google.com>, Ivan Chen <yulunchen@google.com>, 
	Matt Davis <mattedavis@google.com>, linux-kernel@vger.kernel.org, 
	Miguel Quintero <miguelquintero@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Ivan Chen <yulunchen@google.com>

cros_ec_lpc_probe() currently calls platform_set_drvdata(pdev, ec_dev)
immediately after cros_ec_device_alloc(), before populating phys_name,
cmd_xfer, pkt_xfer, cmd_readmem, priv, and irq. When parallel module
loading is enabled, ACPI child drivers of GOOG0004 (such as
cros_usbpd_notify) can read dev_get_drvdata(dev->parent) concurrently
and observe a partially initialized struct cros_ec_device (or a stale
pointer if IRQ lookup or cros_ec_register() subsequently fails).

Move platform_set_drvdata(pdev, ec_dev) to right before
cros_ec_register(ec_dev) (which still needs drvdata set for its
cros-ec-dev MFD child), and clear drvdata before returning on
cros_ec_register() failure so it is never left pointing at freed devm
memory.

Fixes: ec2f33ab582b ("platform/chrome: Add cros_ec_lpc driver for x86 devices")
Signed-off-by: Ivan Chen <yulunchen@google.com>
Signed-off-by: Miguel Quintero <miguelquintero@google.com>
---
 drivers/platform/chrome/cros_ec_lpc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/cros_ec_lpc.c b/drivers/platform/chrome/cros_ec_lpc.c
index aef287199fa7..6b22be13169e 100644
--- a/drivers/platform/chrome/cros_ec_lpc.c
+++ b/drivers/platform/chrome/cros_ec_lpc.c
@@ -641,7 +641,6 @@ static int cros_ec_lpc_probe(struct platform_device *pdev)
 	if (!ec_dev)
 		return -ENOMEM;
 
-	platform_set_drvdata(pdev, ec_dev);
 	ec_dev->phys_name = dev_name(dev);
 	ec_dev->cmd_xfer = cros_ec_cmd_xfer_lpc;
 	ec_dev->pkt_xfer = cros_ec_pkt_xfer_lpc;
@@ -660,8 +659,11 @@ static int cros_ec_lpc_probe(struct platform_device *pdev)
 		return irq;
 	}
 
+	platform_set_drvdata(pdev, ec_dev);
+
 	ret = cros_ec_register(ec_dev);
 	if (ret) {
+		platform_set_drvdata(pdev, NULL);
 		dev_err(dev, "couldn't register ec_dev (%d)\n", ret);
 		return ret;
 	}
-- 
2.98.0.rc2.307.g244b56dba8-goog

