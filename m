Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567004;
	b=Q+k2y+e8X7FVSRaFSdJqsjQSxLCwIsvU2jStRZFvG87kj6uy8mcwvCY/irqa2Os8PzAg
	 P4hI2lkNxOT8RvZJkth1V6vz3S1YQFGehl4he1zTdVuirFdldvWquxr/6Fq8MKheditgO
	 fJqcaBY0A+aAgvDraXUFcpfew20fsdN7XpjqVnl+9SD6BFWXWRmVX1Q3BG297lBIaSOLL
	 1TQr78I7FB94WFe8rz5Wu1sWG1TMzFCunr81y776CpJwxID4BW4R8/H82FGAm68BjN0WG
	 7G4ICWZouhaxbCDH4KEsRh4KcLH10SG8gHgbVAKhzLG0TowY2q8IUhLQqmIU7h+gWtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iiO1rEQDbnG0vl0gThsw3uiyGGbBXTtydxUdAJhJbHE=;
	b=xiDelY6cPYnceekYbD4vAhLvggjV0hhYpbBmsrfukurwDM+Jcw5pUvp2u2nRwr3HUgf2
	 x1G20qObuEfXUTav9skwr5yY63xtBcBXlw9/nSJmZHUYkcZKQCL8K6KdfEg5JPJ4wjipf
	 ZkaMnOgN+MVu2GApFHXRR/goaM7eXqp7WZmaHZRn3sO2zbtEt2zx9ZFM/VzPU3fmkHHSx
	 IonCzxynE7YenxieJvRdJnRZJaMii7uC/xz00BruowTGRlYqXuuwrFIjp4uS0rEW4x8aT
	 ac43eVt3U24a08f/1yqsN3mcj3nVSdBZUsgE1d0BtjVqFef9CEg4gFmzFb0cMv6uorA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+wEfelU;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93E0606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93E0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+wEfelU
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4b28d9537bcso158037b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797567003; x=1798171803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiO1rEQDbnG0vl0gThsw3uiyGGbBXTtydxUdAJhJbHE=;
        b=e+wEfelUo4LdwLPOHs7yFLGwoJTO/7f8zaphVaNbZkLXRm7KInOA2OBT+jFky4fJuy
         0uFty/mvV8+uyeXnI/gjcBcz9Gq2miOgJPd5Y/bJch5v3NEwEDBeQe+LqTc2IcFoXXJt
         YuHznghBpnTqxJHpCJVEr11UuPdNeWkI1+wEbbVOfmpxQ15yZkfMWEOH2HSHdc/g3CNu
         TwV71IUhAVghWZu+/4v7pS28euOLRytHpxvKLFLA0ViDUQw8/dnfn3vtGbpwSrbUV2Xk
         LztQoFemZyJVY7KbdW5yb4uhjRDe/IAF3O90/VBgf1UN70SBVODUohepzcORQWkZdTsw
         +paw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567003; x=1798171803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiO1rEQDbnG0vl0gThsw3uiyGGbBXTtydxUdAJhJbHE=;
        b=LhH1F5+1NcURCNW4M+P5aExMOPbViLr8+NGurYjs/laUXUf8/0YG/yolvpIsBTIjFM
         DYxN8XeG2zvhbWAW1fFLqw6VeIp7BGPtD5DU1rSUmb8eyWOsNVRUs1A7NIN0etQfxY4f
         n9fZ31JvMJpEKUQYjvyWZXRXyEQbcZT8g7Dx9oFweFZaQsX7k1BUAlUvgeL7EUdJ9TVm
         0uHI3hdHq58h2BgFnNcD3uL8kqxozVU6zMmHObacu2bzN+GY0qbFnHLbXsANANQfJJys
         NwRXDgHtmn5s3RJYwFnHWpVsPJBhzzz36gCCHGtYj1BmTIgxCiJpaM4Jv6H6iiKs0b7j
         EtLw==
X-Forwarded-Encrypted: i=1; AL+hErGAoAlnow8FTvdQIv/REc28Rcv49AFLp6PYawJZgdnvp4+R8rVWHxSvOK4KM2A/0s3v2myFzEoWW7+zGe0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcNNr7D/JiLG0zgXHHYahFnx3iUXkiQdSWs6u92QhWHmvyfZKX
	9VaF+3gea5m/hZCKY7ushjDNcIAsZFWGPawrAGvihZJDpmQiMGYRiwRS
X-Gm-Gg: AZFdTZcpTwJ/vSDViqo4YdKhTNDlLYmQgPuEBxyL/XWUeDw7OyX+AOAnmmDOcXAPpz1
	yc6eKncNx3erTx/jUZjnuHrZdDMmyTdd7XvIo4BThWk7Kv18c3+Ss7d1O7E72yeUKkukxyAH/N9
	uA1PoF9ELMwx1pmrF8mt4gQJ2Jvbx4l1A6teGrHRnN23jZMB59vISFcJTuO2Gk9M0yLv9n3QW5T
	b46OjgnQgZgNtiTDs2D6lu+m7Dpdbpnb9acgNrxRw1LQK6Y3elIVTyV9NRKzP8qQOUU+BrE9Ij2
	v9d0it01gr78UIeItrpzK8PUBnvulC3151k7U0i3Tda0yc6WiANP3wMVp9xgu+1yPqtY/AnEHf5
	hIzXc1cOhh41de3lz3TfWjUNCUOU5fKsliabsvAJdHxKlqUwWii0HM7LI0zvLW4nYwpX5rhqxxQ
	qKAnprRLFx7lbmoa2zcLde0p0j/Uhn9lxrmB0emW/jgz2NQAZn6vPizr8LV74vFmj+z3YJlh2q/
	wd+JoU54iCwcKzPHYvhnvscm4s/iRJhzSIojybF4BXV/BArbLAVE9QJ7+Dyp5QLk/WUZDbZr16h
	qKZVqjDouITcuxFFpQS1IMm4oXk4SDqbRslhFf98mcGOIsFU58UbO3zFL5nmTVexRO6pmSBGGKG
	mjQ/cOANmle3J3Svd1++TkGpTw3PO+B2MyXLzxVcN/i2la4VXKVjTr5AvB0ZwC29lSMI16Yip6K
	WQClEVeECoxMsV
X-Received: by 2002:a05:6808:150e:b0:580:4b20:2642 with SMTP id 5614622812f47-582539807fbmr3503177b6e.46.1797567002934;
        Thu, 17 Dec 2026 20:10:02 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:10:02 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 7/7] clk: ti: omap5: Put the clocks used for the DPLL setup
Date: Fri, 18 Dec 2026 04:09:25 +0000
Message-ID: <20261218040941.1617552-8-oss.patchbox@gmail.com>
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

omap5xxx_dt_clk_init() looks up seven clocks with clk_get_sys() to set
up the ABE and USB DPLLs, and never puts them. Each lookup allocates a
consumer handle, so every OMAP5 boot leaves seven of them behind.

Put each clock once it has been used. Three of them are only used if
the step before worked, so a failed lookup is not caught there; skip
the put for an error pointer, which clk_put() would warn about.

Fixes: 52b14728dd89 ("CLK: TI: add omap5 clock init file")
Fixes: 62125a46cd71 ("CLK: TI: omap5: Initialize USB_DPLL at boot")
Fixes: 81c7e03acbcb ("CLK: TI: clk-54xx: Set the rate for dpll_abe_m2x2_ck")
Fixes: 66cc7af38149 ("clk: ti: omap5: Fix reboot DPLL lock failure when using ABE TIMERs")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Changes in v2:
- Skip the put for the three clocks that may hold an error pointer.
- Link to v1: https://lore.kernel.org/all/20261215165546.3025356-1-oss.patchbox@gmail.com/

 drivers/clk/ti/clk-54xx.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/clk/ti/clk-54xx.c b/drivers/clk/ti/clk-54xx.c
index 74dfd5823f83..6f4b0d4a1282 100644
--- a/drivers/clk/ti/clk-54xx.c
+++ b/drivers/clk/ti/clk-54xx.c
@@ -622,6 +622,7 @@ int __init omap5xxx_dt_clk_init(void)
 	abe_dpll_ref = clk_get_sys(NULL, "abe_dpll_clk_mux");
 	sys_32k_ck = clk_get_sys(NULL, "sys_32k_ck");
 	rc = clk_set_parent(abe_dpll_ref, sys_32k_ck);
+	clk_put(abe_dpll_ref);
 
 	/*
 	 * This must also be set to sys_32k_ck to match or
@@ -631,26 +632,35 @@ int __init omap5xxx_dt_clk_init(void)
 	abe_dpll_byp = clk_get_sys(NULL, "abe_dpll_bypass_clk_mux");
 	if (!rc)
 		rc = clk_set_parent(abe_dpll_byp, sys_32k_ck);
+	if (!IS_ERR(abe_dpll_byp))
+		clk_put(abe_dpll_byp);
+	clk_put(sys_32k_ck);
 
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ);
+	if (!IS_ERR(abe_dpll))
+		clk_put(abe_dpll);
 	if (rc)
 		pr_err("%s: failed to configure ABE DPLL!\n", __func__);
 
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_m2x2_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ * 2);
+	if (!IS_ERR(abe_dpll))
+		clk_put(abe_dpll);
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
 
-- 
2.56.1

