Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373105;
	b=tPhQOIqnOZDLiBhv9497ZgPyUqDGe4LgBn+WkXUFZ5PG+WtBWELEp485eWtbxLl81Mvr
	 GRUEE6J8gI4P9xX4uRIEouXJrVf/8ACrMdPwNDtU2cvpGjxjHktecdhv5+zuJUJXTrmdw
	 KIZ8+6QcR+Whl+ciKN0cJ36Sgl1CZUj5VUcdrbNcNM0fIOm1L0D7cBdl5u1TsN9qOjB04
	 lRiINLV0lUATEVqVU/Y+0/MeQRPjzfBOS/bnf+n1l9D/qhPzPEiRLMhMuCP+6xL2RWnUi
	 Ii3Zp/1psFFHgXLNNuVbV4p4Jtm8nw5JRhrQfLoFtBkzfsXHiwG3ujQQ05BZxIGl+Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HT62Km4Rh0keo8CRmcPinKznvlQ7fnZaHANnZaVueHw=;
	b=glc04p5X2ReEq67eFDG4kbUEr7G3San4AjPWtXy676Bb8XNLfjQfvpve0lyNwIZZVPa4
	 bbyao0oRyLVW8bO1H9EjlOxtTueS67BevF+45XjzdKxwSu8YLJOBvR6aWlbGB6Nycxr9z
	 GIinWdmP1BHQeT+l9KzkmzGIAmiU1Cr9ei0ZYlEkaPYY4eQSXlnz1ooBs3puvlAQ1dEhk
	 y2Bwu787jU8E/srnz9dovKStt5D7nKN50jLmK5vYgcZP82ZENq/Ir6nFoomwkCvEmE8eY
	 7ro287aUcXLpw6V7SwbdXfTfQn/0VBmLf2JnZVzPLlYgmd7gEQJd2a194zQwamx2oLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUc66eYh;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9726606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9726606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUc66eYh
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso5173705e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373103; x=1796977903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HT62Km4Rh0keo8CRmcPinKznvlQ7fnZaHANnZaVueHw=;
        b=gUc66eYh2FdY/1vnEMe75HbUvBjT1HA85vOxOK+QNsPoKAmvTmCMTiZtKH1Jeyvjpt
         mUNMmKpq7PmVEMzPtq+VQGx4MCKIEqqv6XM79UElCViaCWUQidZOKr1ff3Muz+egrrbJ
         VFlg+bjm45U9yNBnrZ8Mv+LE64IXXQSgxX+iWAFiEsUPR5+fWp0cp0j0Vnqd6wj5U30Q
         MKt2+zy8RaeOA7l5cJNoI+vd0XZW2sT5DGQJe9PKjV3ZWwbIo96+TPwDH3FSqqxNDUur
         gPjsB/TW8obP775Q52z7RL0VU+RvzXp+Uc4ZmGX+L2L6ID/tt1rK86gHbySlJ1yndAWA
         TiYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373103; x=1796977903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HT62Km4Rh0keo8CRmcPinKznvlQ7fnZaHANnZaVueHw=;
        b=tDbhZGjBhJdk2Hjev9NWvWHsjCOixl+fsfdgC0VaES6Is9hxtjGhi6Llng23ZcILEm
         sm1KiesEbB2JBkmDDBvJDmk0Ay+dO8RAU1pRhL8eD1QFIfuZSMKnfx59Y1fiB/LSaUIt
         EcKkPcGcM2Wjy+H2fdMGIc7d+ArM10eHJgeXcn1VYig3SHowA+oVQS1xypTQnxEN1qDP
         WyVCKAvoASJS4YA1/8CrLRkFBHyBi28SfmqpMNs4MY/ZCmN0MiIUB3xsdQRIrn4PPzpt
         jKjQ+G7XclwXZ90Dmv0nsofBAvVdbo+GkE8DRJCr1UOdBbVRgZ7HyY42Y53CUFI7ad+3
         LhcQ==
X-Forwarded-Encrypted: i=1; AL+hErGdedJH9yW+lppqWNtnQ6qvxodTr+84XnJv5eOt7cse4j6eg5keOcZxZpYyNRRQx3kP/Ke0Q5G08CgEsPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PVFUuhmzfQpW60W2MxNVUSW3yJZokbmAqk3yOZueIHRlf11Pl
	aht2urB6WN+///A7F0xTtRiX9uBMvhC46s8GCvGOuHqOYyFW3WR7uiU=
X-Gm-Gg: AZFdTZcIinmyvV/XgvF37inydOj7T5/4cpn/KtSiqMdUL1JlrSbdIQpkqMmEqh5Kff6
	TDqE2flM8+/rVPlJ166tsVgtFDL4beWHqVeDhUEww9zzpSHWZ8cK3LgeiJQt7cSRnNLKj+EiHiR
	JKKccAQoAs7gmzyQPUapLD1AMZXev1f9sK7zGBqWtXdvIBZXaVRDw31lPuHtGG5kqxMLarith2k
	SW9su9QZotEePH6WhWp1DDLgz268UMaOkbdOvE8EHCdhyzZ/zefWb/4g9PKmPmiGxcKCq5s0efg
	ddHOkbuTTgiEgICwzzEnd+8Iz7kmkbl281Pwr2bA7ncIXGmUAVYUCLQy228u4lNlnCTovVmV5Yb
	9cqJAO4nschJXN/SYzNJZNQFJAweCWAAwKXQpdRm/yI3kzLHY5oxaeKrWzlj5z5/q3R0vOrJY6t
	6RaUzqYRdi+sYNg8/qjxFR8hrXsP8j/fRj29kQbxRIF71xa5ELcu7JT54VtrBVXYnljUG+fy8HY
	vpdXjcJcVoJ4dC/7a2d4IqgPN45uFm1/1ujxo4fTp3xVlJXHZyS/doXxLkawg9Ot0jR58tJIipa
	hZwGcJvnl8E5G1w7QEKUu7J5cQBwZ/u8tEgTFMP/sn7ALMKazjZmFE6JTKOX4VCZGCoCvwb6tda
	zGpzVizdMSri660J7
X-Received: by 2002:a05:600c:354b:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bbeb8d48dcmr19806075e9.18.1796373103323;
        Fri, 04 Dec 2026 00:31:43 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm144669115e9.3.2026.12.04.00.31.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 00:31:42 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 3/3] media: rkvdec: suspend the device in remove when a usage count is held
Date: Fri,  4 Dec 2026 09:31:22 +0100
Message-ID: <20261204083123.30740-4-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204083123.30740-1-pavone.lawyer@gmail.com>
References: <20261204083123.30740-1-pavone.lawyer@gmail.com>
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

rkvdec_remove() counts on pm_runtime_dont_use_autosuspend() to suspend
the device before runtime PM is disabled. That works only when the
usage count is zero. If something still holds a count, for example
power/control set to "on", the device stays active, the driver core
marks it suspended without calling the callback, and the clocks
enabled in rkvdec_runtime_resume() are never disabled. Each unbind in
that state leaves the enable count of the five clocks one higher.

Use pm_runtime_force_suspend() instead of pm_runtime_disable(). It
disables runtime PM and runs the suspend callback if the device is
still active.

The probe error path keeps pm_runtime_disable(): the driver has not
resumed the device at that point.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 8a0967f6f6895..476b545c89db2 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1908,7 +1908,7 @@ static void rkvdec_remove(struct platform_device *pdev)
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
-	pm_runtime_disable(&pdev->dev);
+	pm_runtime_force_suspend(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0

