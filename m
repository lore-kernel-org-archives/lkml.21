Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353752;
	b=imkzLQCav1F93DLdZre+1deRdNaZ6qvnRdljQhaV8JtJSJTqSyFZdVNKR996gMIDScxf
	 YsNltQaEXF6EVzkRemnw+eYDtPoghI5P6XCVrni6iWDfptWhLFosfT3HhVfXFbgv3HRHf
	 KEL9MiF489qHBTeaetPMByuQ83fJaj7rz/KWx/WbJtz+XbM6cg4gxmFkvO6uZtR0FCOvS
	 2PwbuaUmyBeohQkj2jbvD+GLssWH7gsCyrYtNs3RdY0PBOCF05bYQiJOppjOc3t9/+0ax
	 f8/3bv0uYcfMAJboaz1bG8HcoDY/2EnZTse9v/aen1+7/c0OYhZ/+ub/PEhzlrgk3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5dmZJMOgXJq8hb7b5qnRD3l37GPGqiuwQJp2FnvQcP0=;
	b=vsaFoGOyUV4odcIJebYzf9gI7+5zERd/kttZkLbk5WGwHNCOAIq5etdGXa7pS/Eq06hj
	 fRUuCkk6BrMkeFR94/J+uFIbHbfUdzVrlz8zfdYolllnVG7L2a+10aEk0yEJSeG7oXdbX
	 fD6/aLYQKV0sYWdp30m8Tif7FXuoxCZpPzgNGNCVL1x903amYmpAq6yND9IuTjg4ZdDgJ
	 kEQ0mpbRiJmFBI3jnrCaZMMqLsEAJ9GjBSmhpfziZVG8sAh1CbhWYuBf7WIxadRAmzCPe
	 aVnLkW3gw+RqCiZkLS6mZaTYZTIyH1koh5HddkQFhM0sHLxb6qdHFQ1Dc+xMnHaQQag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIsdf6LG;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AAB606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4AAB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIsdf6LG
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-57f16997391so521907b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353751; x=1797958551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5dmZJMOgXJq8hb7b5qnRD3l37GPGqiuwQJp2FnvQcP0=;
        b=SIsdf6LGV8i7fMKhG8jo/Fzvwcr/lFdxnmNKQB3NnoHHOZ+WaWS6sWc4rO6Rcahqmo
         OSU7D/sYyqAE8pr3xxo8QPgZZD6N2aaUO3Kh8GcoETSTdAM+3fRpotDRbDGu7mDcROcw
         F3OCh4kLo+HlHLFerF+LqmQaWwNVd9qI+XBLRpv/4c7aw5DnQ0zDFz3vW6oWNchQLi5G
         0SbqXkUhvo/LmoORCqMd3+SaRYAKkTTYb1s6/276WdxdZ+/fGMRw7qwFt9jVzAcmpMOP
         Uoz6gqs9d6+9vLGQzxG2juS1QXOxUZ6ArK9ywxZniJRSaN9NrlimBqyxhOcrMxS1BlwV
         kXdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353751; x=1797958551;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dmZJMOgXJq8hb7b5qnRD3l37GPGqiuwQJp2FnvQcP0=;
        b=pjqL5VFLWJ925L596yfRdCvyxdXv9GY5T6xqQtA5xLp+DjMweoS54hBquzdOzWhZLb
         2BszUxi9QA0BnIpvC+dUQzm8bfdxdvQ8g64Mzdy8O3ndqysfHp8DmKnRawrHd04pMBuP
         BQ2NK8sEAMa5tQv/hxi/JSYb5AjWCkZwbd7/KnnofEPPJBpKf6MKnp5A7tqam28kAnAu
         S7t+A6pOnBuuY0C2oOTfTR5XlQZhrsWV8i8/dlDkeneWytORURLfa1TWKl5TNjlvyepD
         IsiIfnxxAvMJcTfnAbP3WCK3mjhyRoBNHwVBs3yhLBa+LF3augtdznIodkTc3OhWdudT
         5eaQ==
X-Forwarded-Encrypted: i=1; AL+hErFnwZH6CXGLZWMI0YYYOklqYdK67mCd5z+qCyx0ZhdZa/BVqBTURSmnhOEHxI8rB7Uc73w4rCJAxVW0u5A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GqlmArNMyNaLSqEh7DEB0kcJUvkNKGQWeeI5b5dntP1KES6wR
	Ayqnej5DQzZgRWbmXN4yRG7xuvsScR7t+UX8AVOB30x7E8lDguq4q3Vg
X-Gm-Gg: AZFdTZeLAOpeDBqpEUrAmlEd2dO8VUFYbfVEfi1ULDqt9E1d3N2Rc7Io1j6Km+jRIHs
	aEkWGLp+PASzVik8uKIljJ5vWW2xnu7vhSTrDunEfzE5TA0w/S2/nRQgmNL5cCCZNo4CmjTSz1p
	R4V9LN/9pd2naps+BYOZ23OUUW0Q/CPG1LAzYtJIKX9jEH/ACqE4aw2+8vLZFTEa5VuoEDaOtR0
	/q2DMZ06FIMSnYr+g2M4h+s9XTKShJGuAvhRYYz0i0tQz8IVteR0gPVEqPkxKEeo5YrFSQJH8yI
	Hsz45sV9CTfIatOhLerp03DUQCEQ2qoqFJzlyWZV4KaTn39e5HxeKSUwlpKgh+Vq0/eG3lDoWy5
	lIWgwTr7ZHRr0mXQq6IFuq5iVniZBljs4pvDUH7x91uj23gXKoS9xynaN6la3LG1cmKdPYtMdES
	H3uKLaxg664lqhbdOWYGx4dJOxBUgmoVZvPebTltR5sWk34qSwA/JbsaIaBn2S9olfkbwUJRObx
	bHLSWICmnMOV0xqxujS+5VkXnrdp0swy2P1NCBUuIJkurOFQGOXRh6Nk3oiYBAXgQAo5i/Bq5+X
	6fr4zyqOKMcZ7WAnFUFGF+uS7bIEg2sqtAslwrUEmCl0xAx/VhlIF/MCU93Vwi5ZQpWpCd7dGYj
	l4mjVx/pvL1b6FhxZbzQbFeJ95KYY6uqT2h9G4HZ0foLBBGhwJ+Pjv96OAO/7RqGjHF1J//Uf3W
	Xfp6tbOs6G9qEg21TuFnA1URHBz066qrGhjA==
X-Received: by 2002:a05:6808:c1b4:b0:57f:86d1:6b35 with SMTP id 5614622812f47-581e574e882mr131579b6e.15.1797353750810;
        Tue, 15 Dec 2026 08:55:50 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043cf5f1bsm1656786b6e.3.2026.12.15.08.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:55:49 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Tero Kristo <kristo@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] clk: ti: omap5: Put the clocks used for the DPLL setup
Date: Tue, 15 Dec 2026 16:55:35 +0000
Message-ID: <20261215165546.3025356-1-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

omap5xxx_dt_clk_init() looks up seven clocks with clk_get_sys() to set
up the ABE and USB DPLLs, and never puts them. Each lookup allocates a
consumer handle, so every OMAP5 boot leaves seven of them behind, still
listed as consumers of these clocks in debugfs clk_summary.

Put each clock once it has been used.

Fixes: 52b14728dd89 ("CLK: TI: add omap5 clock init file")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run this reproduction test.

Tested on clk-fixes 65cf6d500df2 (multi_v7_defconfig with KASAN, QEMU
"virt" with a Cortex-A15). QEMU has no OMAP5, so a test-only initcall
called omap5xxx_dt_clk_init() on "virt", with fixed-clock stand-ins in
the DT for the seven clocks it looks up, set up so that every
clk_set_parent() and clk_set_rate() in it succeeds. Before the patch,
debugfs clk_summary listed one extra "deviceless" consumer on each of
the seven clocks, with the clock's own name as connection id. With the
patch those seven entries are gone, the rates are unchanged, and there
is no WARN or KASAN report. A W=1 build of the file shows no warnings.
Not tested on OMAP5 hardware.

 drivers/clk/ti/clk-54xx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/ti/clk-54xx.c b/drivers/clk/ti/clk-54xx.c
index 74dfd5823f83..06e884d31b5b 100644
--- a/drivers/clk/ti/clk-54xx.c
+++ b/drivers/clk/ti/clk-54xx.c
@@ -622,6 +622,7 @@ int __init omap5xxx_dt_clk_init(void)
 	abe_dpll_ref = clk_get_sys(NULL, "abe_dpll_clk_mux");
 	sys_32k_ck = clk_get_sys(NULL, "sys_32k_ck");
 	rc = clk_set_parent(abe_dpll_ref, sys_32k_ck);
+	clk_put(abe_dpll_ref);
 
 	/*
 	 * This must also be set to sys_32k_ck to match or
@@ -631,26 +632,32 @@ int __init omap5xxx_dt_clk_init(void)
 	abe_dpll_byp = clk_get_sys(NULL, "abe_dpll_bypass_clk_mux");
 	if (!rc)
 		rc = clk_set_parent(abe_dpll_byp, sys_32k_ck);
+	clk_put(abe_dpll_byp);
+	clk_put(sys_32k_ck);
 
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ);
+	clk_put(abe_dpll);
 	if (rc)
 		pr_err("%s: failed to configure ABE DPLL!\n", __func__);
 
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_m2x2_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ * 2);
+	clk_put(abe_dpll);
 	if (rc)
 		pr_err("%s: failed to configure ABE m2x2 DPLL!\n", __func__);
 
 	usb_dpll = clk_get_sys(NULL, "dpll_usb_ck");
 	rc = clk_set_rate(usb_dpll, OMAP5_DPLL_USB_DEFFREQ);
+	clk_put(usb_dpll);
 	if (rc)
 		pr_err("%s: failed to configure USB DPLL!\n", __func__);
 
 	usb_dpll = clk_get_sys(NULL, "dpll_usb_m2_ck");
 	rc = clk_set_rate(usb_dpll, OMAP5_DPLL_USB_DEFFREQ/2);
+	clk_put(usb_dpll);
 	if (rc)
 		pr_err("%s: failed to set USB_DPLL M2 OUT\n", __func__);
 

base-commit: 65cf6d500df204cd5bb487773b26c9221d73a247
-- 
2.56.1

