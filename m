Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382663;
	b=el6eZ4A35tRij9mXn4h+8JDA3RMlVM44dgNOX7wOMlgTw4ptISvTj1zAt4LTIj6wPVDF
	 XDd9Mpxz5xEeMvEzeRly2DLM/Lzg/B0XK36O1JZPYPpeO/rUPJTofxW0AX3/ljyXLbzkB
	 5Is/oHNzL22NwAB7kARRKD1/zP7rUGfkxfeDvw2pJ55KXqn3+q+PPaatJm3W1A/6hAmvm
	 bXTgzpscR3PE9d7NMBQJyxdNvB8wgMPAXckG0VXRdtP6Aqvgc+lix3iBYkfDBAQiMKBs1
	 HjxGfbuW1oCapxtF9CHkYRT26Ht0deP35m55Y6L7nVN7MAGoCOqVwrTfifHTlwWxbfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=456ChJeCMVz9kkw/cTy8SurIDU8luN+oBSy9OrVhj6U=;
	b=z+tfq2CMo3SN46iY+7XSa+GthseN9jEOFLOZGCQVvjeoyViSPMxnEOpVj6i38gn+7I2o
	 pBxqsO1xkg6I/E17wMZmrunFCGQchr54skqiyI8EsihkKcNXgd2ewqkbHft3g6rcLx5Xv
	 CDt3T6XsqeBdokXW2FnY4awj53VLIUGBRXhqi2h4SM5ScJek+KS+ghqxL9vxp7ZLvjNsf
	 ICylzPdMzvSsGKKbM5E+ukObkROBtav/E4UUkiYo2/1WKE2GSBeEjRMVHCatWtynCgku2
	 JIDrRXSgCXseWa1Uh7Cxfv2DOZ4F2unNbFUq2HDRstapnQ3gSKI5AfYDavrgFm2dqKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBI+a7Lb;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3F2606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA3F2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBI+a7Lb
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso982858eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382662; x=1796987462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=456ChJeCMVz9kkw/cTy8SurIDU8luN+oBSy9OrVhj6U=;
        b=GBI+a7Lb4p6GwvgGO/La1CUnIfZ7Fjj16sSC/z6pBMlIsdzK2aKbgzzc7QhdVa2IC6
         8W+N7qRs+7FKbDJcjitJsm3iEnNnIwiPtUy/G/XxVKA5KzQacdBQM4QOGWwguXuRBH6/
         130ViE4kd+Y3ZgjN/hHJD/Zvu2pLxnC4Eoh8fq2sjVlgbPWtSA6haDvwyb1f1nHqAEik
         pViqpg9hDuzTWXLDx2L9rVvjWPktt9npR3SdGjuK9K0DQmOVxN0YHqD1ZwnTUpoVzq0c
         fyNYW6TX0yVpZKu6Rc+xJoVz2TuCpKTYMQ7CLsMEkk6pGAKg/5SXAOaUqa2MSNBPQu/O
         e2VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382662; x=1796987462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=456ChJeCMVz9kkw/cTy8SurIDU8luN+oBSy9OrVhj6U=;
        b=JMvnjN0swqpyzhPKUCOOMiNjWtd/7Md5O3/g4QuD54G+Ep1Q9dyKLsFEEfEB6DB+l8
         6etccNuGBI81b5qQBPL80vj9y32HYtQzyDTLDFXCWUY9o1HIyFTSrl5nQ51QL/ZV9Ufc
         5asnWAkN6zJgVqeZ09X0gN4jYc06X26J/Hfu6iHlV4eMTIG2J2i/nWnK8ywzc972gY0o
         sytISkGaGek5G38oGIsFqhetpGzbUi/7Mw9UA17dDHC+xBjQVQ3OqR7NPVqSqqul1Okc
         Uo/1NVm5FN/NIfVyt3f7Xy/yRdih7cfmPhcIE7ux+OYI+gqExSQL4w93d0I2WQeWe9Pt
         OaLQ==
X-Forwarded-Encrypted: i=1; AL+hErEpjmgcFeQPFeKuiv4UYJJ3bbtp1Ol/wBmh0DsPmk0tLzgx7OPniHpmjc5a1bdGSM9z7XjBmEMkoOHg5UI=@vger.kernel.org
X-Gm-Message-State: APuU4Z99T5xvfJPdRakmPMZtnT0rrAAEytNm/a+aLZztJvW/MTxswXI9
	lXIh0GyOBqH0rYYXZ9EqhpA4xhRiDrJvwTGwSVADHQyqIhq/RHvBTGms
X-Gm-Gg: AZFdTZd6D0ofEvi1dflWxaji/5TVu6EVPzpFumAq1Zzjvt36wLNGoqZ70AUPcGU1Ve2
	2Xhkx9PkZxCsI/SBM46NUZicDKEdAy4JXTakGYw5ehh85oGCsT94jNS18qmPV8yXwcTrRdVgcBs
	RjXwcJI8bhkwTaoASyz0VMLGARcrNhE918WaVnSP7tPQywGv5fLhzEEO/DC96xmHNrTWYCUsCvB
	uEtBTZ8vHW/XDEP0qZE8LHMQCCrvCxw1gwiq4uCEPYuDySzRoJtn9NEF9jwQipFmUHZmj6sBZrq
	IJTcJZLgmIgCXajlym4WGgRUX5yr2T+1sKgQ/yxWr64qdL1xek+NrBgj2gYjEHhkWHbT1Xwj/AN
	NJOX1p/s79zvXC9kaGQr1Gk85G1ebJB7JQHxFWCWyB9ukFMgpvmMthnKASUoZEiJ4shI5mCg76t
	ILhuWtE3BxFjHQq3PKXWEVs2NL4ZQ+P5wNl7lVfD8cB9ZBmYrLGtYkzHKbKc8xtEA6bC4FnROfk
	DJeadVJxKiLvsXHFnaSYcOE+sEsleMtrWWyWOxWhCWAYFdvxsKrhJbGo8rcwU6wINgYfeefMBbG
	wF/YlyVyvlu5AsF0ejBdm4Sf/zNlMjqhSC1My1/O2KT6oqukDg3QqA2x
X-Received: by 2002:a05:7301:4e45:b0:386:b494:8642 with SMTP id 5a478bee46e88-387520ebe2emr1527915eec.13.1796382661426;
        Fri, 04 Dec 2026 03:11:01 -0800 (PST)
Received: from LAPTOP-LJ15R92N.localdomain ([152.56.181.33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm7187808eec.23.2026.12.04.03.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:11:01 -0800 (PST)
From: Akshat Rawat <akshatrawat095@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-iio@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Akshat Rawat <akshatrawat095@gmail.com>
Subject: [PATCH] iio: adc: rockchip_saradc: disable vref on resume failure
Date: Fri,  4 Dec 2026 11:12:37 +0000
Message-ID: <20261204111238.425-1-akshatrawat095@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In rockchip_saradc_resume(), info->vref is enabled before preparing and
enabling info->pclk and info->clk. If enabling either clock fails, the
error paths return without disabling info->vref, leaving its enable
count unbalanced.

Add an error unwind path to disable info->pclk (when enabling info->clk
fails) and info->vref, matching rockchip_saradc_suspend().

Fixes: 44d6f2ef94f9 ("iio: adc: add driver for Rockchip saradc")
Signed-off-by: Akshat Rawat <akshatrawat095@gmail.com>
---

Compile-tested (x86_64 gcc 15.2.0, W=1, CONFIG_WERROR=y) with
CONFIG_PM_SLEEP=y and CONFIG_PM=n; not tested on hardware.

 drivers/iio/adc/rockchip_saradc.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/rockchip_saradc.c b/drivers/iio/adc/rockchip_saradc.c
index 5c45fae11890..f2f901017359 100644
--- a/drivers/iio/adc/rockchip_saradc.c
+++ b/drivers/iio/adc/rockchip_saradc.c
@@ -613,12 +613,18 @@ static int rockchip_saradc_resume(struct device *dev)
 
 	ret = clk_prepare_enable(info->pclk);
 	if (ret)
-		return ret;
+		goto err_disable_vref;
 
 	ret = clk_prepare_enable(info->clk);
 	if (ret)
-		clk_disable_unprepare(info->pclk);
+		goto err_disable_pclk;
+
+	return 0;
 
+err_disable_pclk:
+	clk_disable_unprepare(info->pclk);
+err_disable_vref:
+	regulator_disable(info->vref);
 	return ret;
 }
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.windows.2

