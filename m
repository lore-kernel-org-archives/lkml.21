Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062394;
	b=mu0Ti7O/yoZvqMonZDrnUR2fqiLKi/5QPZaDD3dkK6gw6TWhY6Hqrx0Ue9Dd8/QuRwcf
	 5wtCvUSopX5fw130bDUqg/t8ErBPjbvqqCxlouCCObAoH0g8YFlis0ZrK/HIfbanlhwlg
	 sVdCGpGEdeSpMNnTa9Hv1cDQ4sSRxrOk9Oo48tHxDS05VzxEP+C5wG4MLgErCT8Kd76bN
	 TyXsHj2mVma4+eprC8qXQxDgjiJJXcs9zVXVwQL4uFpzc/HztHk6zMl1YwLgdfR4AzJlD
	 mJaxnuu9qO/LPIRbkvKL3s9MnpTn0nkOUZuXRmvCQjdd8TUGWVGXZ0zf9iHjRwARC9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
	b=bY2gHYA5YQfvV//gnw/uFGzG5hD/afOYCGq03yZL511Xv/qmyYcotEiBe/bAJT4L6PJq
	 DV9DFffEucagOy79Yg0cuf39YVUnnXo2CQ6UN0WyfEUUR/ZD35Bqqt4LMOviH9E4N/Nnt
	 JHGLBXWLWk4XbtXU6BArXh1qnIx/NIiwVlxu/CjQr8kAesGHgbBXY7dNEdX0xxPLCwam0
	 FROZp7NFaExog4BFYOH7f3VyJgNegUZomk3ojW8wTeoqQryC8TjibYKjSUfAjLdPU863q
	 yhxSJqJyEM7cu5yMqy35RzrGsW+O/VZ7X87D748sTKLNtgHZLuVhvG12+FnhYRz7wBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5VflYMs;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A49606A334
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A49606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5VflYMs
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so102398265e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062392; x=1796667192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
        b=q5VflYMsw8B1P98hUydxK5z9jOHQrAbHsok04sXgRq0pR4dYkXVmIWM+hyMjQPtXnD
         aS1tdZBfYqFnzqTQX51gxzp1Bpg5GsmObHoeKgViYBQoWDkvzeT8/SpebRJmDXql8Xpu
         1kCg2otBAdPB6jprAhSdJSJKX8HRC9+xVqn6qQK/bHgDQVe721cUAyCnWeE+rTF5/c4q
         X1i/lw4OYm1HGlvVUIlDLnLAxX9fgtCHl1v10763MXAz/kDa7WVGlWUXVvDyiJAkOdQy
         meLy2K58pcPJl+2aYj05xNE43djXDVrH1sgs7pQTGQXcJiZSRVbM29JvT/by0ghyUpWl
         PT8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062392; x=1796667192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
        b=MqmB+/RdCDVXdMc1o0cOkCiGJ5RSPnglZ20Cf5rFnbWS7/SLDySwFf8WvV1J9cSssI
         sfYhi50vv11eFYT/pQBaruzU/BARoYgYMTCYYCh6t9vGTEv0W37LhlMrHqj4p+XpWfSH
         yWrKlhWIFvTTJQ7LMYuWdyYPMEwjbMkrFVzmFN8co1Xog7oP6930FddUcfRZIYzZIHRb
         CFX8Hdf6a39EfkaQta5vWu/Eitds15SXpJzJTadQlJ8CorIMIkuHzm25oJpW3wVpa/l6
         KNaBESAWqCQFwLBXQBTxTqMqWFp3a93JlXrmpoJC9XriuiHjmDoSKlOfr6cMR8tPS7mE
         CrLg==
X-Forwarded-Encrypted: i=1; AL+hErEBtCAmcQ4dqn9Qv94HMcCXiI7ZFhIp3/TTQxRnzw4vmzs6rsveauV/QyBX0X+33tv9p4BFuN+t/KNsCLQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OtnyNkW4CQ23tCPmtXJwVtGYhGSRD891F1IRLWxqarZj2id9B
	J9PZe8tecmRxuZrIqAw47dWkcIkDb4vTYYsCEiOrrn0/UaDGm3e7lQiv
X-Gm-Gg: AZFdTZf3Ls65/U3ruhPWN5XgYLVA+zj9nnOHsrWd72OVovoVyrDuTxriLh5+Rmywt5d
	o2qK2cttAfQ/Qbh93yQugQZ5xput1hTOY9tY1LgMhvdAJixwb5Gl6p9ESkp/x8jEaGuQbVzXiWG
	UqboOA+atBcVmMVRIOVe4Qow0i+KicDD+6uApR9QobfjqyTtjlbUoYqSXoylgEhBiDHUe23YShk
	zGWryMtlQgwfyfSXG+5vMlbhV2dXDGTC1A6zk/AL1y6xXuWAylX8uH2vUPuAr3FhMI6sgdWxoSw
	sGzUBmRvILQVN5eGhg3nsiC46IJkwhVzOS5e46vK+7J5KSD2edxMO25j302fkmyxJrL/iqIQKqg
	ZeM2DvEtYaK6VMJXcps/kco7MkQ1jcNlTZ7eXVpq93xjD+y64Bw5LxpWlQItfe3MDIpVpvU+Pm5
	v9lqgKpOaU6cxbS6nMuvr84IoG65HCexazW5Vq8mbjkTse9JELHW/j+7wfXdaAifJxx63nGwmJ2
	fMJndwC8WM/xvSTjxLxE7VqXf2+SiYhJjdvCoqzcSYDDEiREOUp9JU5ujzHvEvypWg+qFk8L6E+
	GvUHQzy16jZ4yFkIaWWJPYrAb7pGBq/vDYGa1s5fZDI8aTwvyAb3sLjNyCEuqMoXU0HIMMXHWEz
	cChsD2WXmglwZcitfVVuC3MIJHP9NFfbVGw==
X-Received: by 2002:a05:600c:4e93:b0:4a2:190f:cf6a with SMTP id 5b1f17b1804b1-4bb8894283emr694674695e9.35.1796062392180;
        Mon, 30 Nov 2026 10:13:12 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:11 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v17 7/8] clk: en7523: generalize register clocks function
Date: Mon, 30 Nov 2026 19:12:52 +0100
Message-ID: <20261130181255.693022-8-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130181255.693022-1-ansuelsmth@gmail.com>
References: <20261130181255.693022-1-ansuelsmth@gmail.com>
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

Airoha AN7583 SoC will use the same logic used by Airoha EN7581 SoC to
register clocks. Generalize it to register clocks defined in soc_data.

Add the clocks definition in EN7581 SoC to support this new implementation.

Add the .num_base_clocks value to declare the number of base clocks.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index 59eb41f9fa80..e91fb9c066c3 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -151,6 +151,8 @@ struct en_clk_priv {
 
 struct en_clk_soc_data {
 	u32 num_clocks;
+	u32 num_base_clocks;
+	const struct en_clk_desc *base_clks;
 	const struct clk_ops pcie_ops;
 	int (*hw_init)(struct platform_device *pdev,
 		       struct clk_hw_onecell_data *clk_data);
@@ -1117,11 +1119,14 @@ static const struct clk_ops en7581_clk_ops = {
 static int en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
 				  struct regmap *map, void __iomem *base)
 {
+	const struct en_clk_soc_data *soc_data;
 	struct clk_hw *hw;
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(en7581_base_clks); i++) {
-		const struct en_clk_desc *desc = &en7581_base_clks[i];
+	soc_data = device_get_match_data(dev);
+
+	for (i = 0; i < soc_data->num_base_clocks; i++) {
+		const struct en_clk_desc *desc = &soc_data->base_clks[i];
 		struct clk_init_data init = {
 			.ops = &en7581_clk_ops,
 		};
@@ -1602,6 +1607,8 @@ static const struct en_clk_soc_data en7523_data = {
 static const struct en_clk_soc_data en7581_data = {
 	/* We increment num_clocks by 1 to account for additional PCIe clock */
 	.num_clocks = ARRAY_SIZE(en7581_base_clks) + 1,
+	.base_clks = en7581_base_clks,
+	.num_base_clocks = ARRAY_SIZE(en7581_base_clks),
 	.pcie_ops = {
 		.is_enabled = en7581_pci_is_enabled,
 		.enable = en7581_pci_enable,
-- 
2.55.0

