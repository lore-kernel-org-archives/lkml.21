Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567002;
	b=TdeFLLO+pZq0/ZfMBCLlJVbOS1jU2liVdsABrI6a3dQWcm8Kh7uEOA159YC9T9SeWPub
	 5PvmmMuB8ovTar7QQM43XuDfh20kzkoZnDD377+dAwJPG1FcE63CbPa4L+h0afQtP7JKd
	 SwHy8MbgbAqqGDcvX3pZf0zyIKSVPIE7O+wEdaN/ksUNLcfB7bDsByuVcXKzznRqc/fA8
	 1w06RFihBB1lnquvfjK/1+yMiwMYQqcLDkO8E78O1xoQxUrKfsCdDP8JL9rAsFxadiQxm
	 BV4DFZuhyLsbMBJ4eKxf4kxLJzVmlxVSRbhGUyZ3EOd9ZFK5Br2QpP8LFdEir5GLlWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MYHfgYVr6ajcWKsPWGxgWrUP7ULAS8SZFdQyXRJK1uw=;
	b=gUyZgpZKbUfrUWdnHtCNx9QEVjQAmLO6HUwPoPhuNj4E5Omoq4MqbSyc+PHTzttqSH3O
	 gLXADOJBBbdEFEIY8DF/Lfn7PoNMKwHGtiVO9k0WGyLvgzR+xH8MWyDjSkky2XA9zS9VF
	 gY5WEpmK/cNF8qUtikZLuF3qsBPbWAvkgZfFdg6rQesBmlzZVEzvz1g9YYzO2TJBB/18Z
	 oSRXXs/NKlebRN7IV8CdTWb3UUxV6Z7gt4trtR1K1+goeV3Bx/t1x+XgHCOb4g1xdwXHg
	 6IkC+Sc/I90SLkZkputhmFKzfq/hvd1LwCsNndmO2punjrNC3gTuw+LXmJ4DILHHqFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daUqbc2O;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8F0606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8F0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daUqbc2O
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-57e4bd7fb1eso652502b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:10:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797567001; x=1798171801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYHfgYVr6ajcWKsPWGxgWrUP7ULAS8SZFdQyXRJK1uw=;
        b=daUqbc2OPFIk27ISfSGSfMgN5ZB0mgG6ysGEu+pXlMQDW0+OwwlavCA9W62EA9iC8Y
         DizedfGlOqVRhQpf5gS3wo2Nv3hvvSlbTZCUC1xRL86O7ZZr2YDuKC3XMriXUznoBph6
         VBaXJeAIzK14XrqZz+vxnyyf/KJR5err4+FiNH2gUciF+ie10B8Ojmo1D0voW2ZT4oPF
         cM+C4yZqMpAn7GyXaii+pWUsvKEf/Of7wmdiAteFisBtml/ROHupk74WQ+kqJHP3Hgxp
         626STqdl0snVwnSf+LZgVQutz6hDJgCzQdsk/MEgJyTlKzwrG2c57Y/dnKfIUdcH0wAt
         P2aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567001; x=1798171801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYHfgYVr6ajcWKsPWGxgWrUP7ULAS8SZFdQyXRJK1uw=;
        b=pEmcj1fU028yTquUh0i0hr6YPa7sXRSm+ovVs8no4r+VLWhUkhaSrM7a/D58MBz4Gx
         EQqX40N4mRXl+BrRFem4RxuTrL94Zu5pq7m3Rji++zYzYPwdA7ihi2O7B8PLbpzccU+l
         82W+zIvnQW0TU6cNg/Wxr0xJX/yfW/D+4mMY+7ntmsvm2IbsMHM3iNuGP25c/HrXH2e0
         v3r+xfJM+s0XtqvrPzmQNMcwGRH++0Us3a6QXeuFcK+lGaUdOo/HE4aDDmfVSdskFTEC
         Y3pf1uyMLd9FLjEPCsKwf8jXy1I5nG5dg0tg7kshQQ2eLxu8vWBAzOfFiZ/mI7lKj88i
         bhzg==
X-Forwarded-Encrypted: i=1; AL+hErHZWR7x0EULj2Q44AkBNN8An3YPhh3Zpot9zRmYpOB4IFv8J7Stu8a38CNYuwlkbI4PMa7il9NV8vvF01o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgCIFULx2gIoRyTEYk3Wi9kGFSztRt53EujoQ/tWUQJsnOR1GU
	KlfrwYCwNNBJUAvGMUe/k+CFH3iV4Jg/BBIcODALcyxJmE01EMAySV2C2vFQeg==
X-Gm-Gg: AZFdTZe1FVYNFvk/c4kLiHXDI805YS1qn3yNG2FgGbadtckmNLwIcfbIlJ+BKb61ytY
	ci/5WsNkKGHGt5QhMy32Fe3j+xA+mLqtAyMb7ut3Z+BYlwE3ln9BXKFJJMHokv5GJU/Ny7UFU5I
	5rPaZkZcZSNP442SaOXwh7ebf8FipOGyIhO+1lzoRmef2yzvbz7VYhuSsMxcJcAJSxxOA3Zt8Jz
	1Zmkygoqzd0pTFQAODEmeM1XMqDBttMXJxi5ZJdO43vlZYN7vzEKEXtToExHQfcGrfuCZgh6CRF
	LurmcEbHsrMYXM18j1sSdRKtWixm5DxSmEtsPcPisxU99sUHetQPyNjFTuz8B++hw26aoST+UTz
	VwDvsR1wK7XsYONYyZ1eW2ie3fuyLapOcAWaN3QuF87NTFNBVSl0JPRc0YFjSe3pFU2v1DUAUb9
	BO6s6e+YXrX49aWATfrho2EtfE4cP01LFRdrpRuymlyxqbOtBoLdmlTqj7Fwvk29ZSsCdeVsips
	stOQWLMM3H6sAhO4WtRNm7uY4X3owckOaW1Spi6Xa9bu78KBY1plRYZyS/3IQ7tk/i1yPf1GbRR
	EBeE7ILRnJq+IZwootJBLt8xjsUjeIv4RRpz0y5VNPMoe6LvDdSVqAAMWeRDk1tkvLihPy0UJJJ
	n+PBKl8sACMolYN+gc9WqM1yvYBcVIG6NzDIz100cMoHyxJsb3Hjeab56+3TOZRGtDkXm+SZ3Bh
	UZa2d9tSA0qSrw
X-Received: by 2002:a05:6808:2385:b0:580:761b:dd85 with SMTP id 5614622812f47-5826f2a54b8mr3549033b6e.8.1797567000770;
        Thu, 17 Dec 2026 20:10:00 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:59 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 6/7] clk: ti: omap4: Put the clocks used for the DPLL setup
Date: Fri, 18 Dec 2026 04:09:24 +0000
Message-ID: <20261218040941.1617552-7-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218040941.1617552-1-oss.patchbox@gmail.com>
References: <20261218040941.1617552-1-oss.patchbox@gmail.com>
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

omap4xxx_dt_clk_init() looks up four clocks with clk_get_sys() to set
up the USB and ABE DPLLs, and never puts them. Each lookup allocates a
consumer handle, so every OMAP4 boot leaves four of them behind.

Put each clock once it has been used. dpll_abe_ck is only used if the
reparenting before it worked, so a failed lookup is not caught there;
skip the put for an error pointer, which clk_put() would warn about.

Fixes: 21876ea566fe ("CLK: TI: add omap4 clock init file")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-44xx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/ti/clk-44xx.c b/drivers/clk/ti/clk-44xx.c
index 9b2824ed785b..89f2efeaefb5 100644
--- a/drivers/clk/ti/clk-44xx.c
+++ b/drivers/clk/ti/clk-44xx.c
@@ -808,6 +808,7 @@ int __init omap4xxx_dt_clk_init(void)
 	 */
 	usb_dpll = clk_get_sys(NULL, "dpll_usb_ck");
 	rc = clk_set_rate(usb_dpll, OMAP4_DPLL_USB_DEFFREQ);
+	clk_put(usb_dpll);
 	if (rc)
 		pr_err("%s: failed to configure USB DPLL!\n", __func__);
 
@@ -820,9 +821,13 @@ int __init omap4xxx_dt_clk_init(void)
 	abe_dpll_ref = clk_get_sys(NULL, "abe_dpll_refclk_mux_ck");
 	sys_32k_ck = clk_get_sys(NULL, "sys_32k_ck");
 	rc = clk_set_parent(abe_dpll_ref, sys_32k_ck);
+	clk_put(sys_32k_ck);
+	clk_put(abe_dpll_ref);
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP4_DPLL_ABE_DEFFREQ);
+	if (!IS_ERR(abe_dpll))
+		clk_put(abe_dpll);
 	if (rc)
 		pr_err("%s: failed to configure ABE DPLL!\n", __func__);
 
-- 
2.56.1

