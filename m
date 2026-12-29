Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572202;
	b=HIL7ACjLb3w8zvfhfn/BJe9VBHhSa7rFSezdwXrGxMPbKOOtCfQbUHMPJIToY7lDamLa
	 aqQaofEu5SEFHFNkXPJ75LeaDAKEJMdWYTwak3wuhiz5S3edDitLUhK+7E+VFf2herH7h
	 JqfB19PIjJpZ4kr2lRJdHUR7jv/qXs/vmsQX8eYdBDvhTz7AXUQiyP/egC0v8S9grOh9v
	 ndfM9hLzayU7a5UlWxPdxYWWYwFJQk/noPgb2ojvays3XpALLVLtHHjUMQzbzBPco/Rna
	 bfdRhktnk6/fWfoMJbtkg2nBrkIYGEXAU3fZilKuEfXedX1N6OYavQsZFj8kDYkwnZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wO+Vx/Ag9bwna9M91zWIGAtBOalJbus5KSrcLhYSj38=;
	b=r59PiAQ6gHAPoOR/dtubeiQeF+NtjycvI0ngSAw9xS1RydEfM5wNCmOG8e/rXeH7yzGd
	 gwz1psX7/oFdbfG3u82yNG1+kMrMORmYKPiSzNUKtM0L9CuFmJI+ovgZMV9twG06kgpYO
	 c0xdgZjQruXMVtMRS9yzjPUOF+vXDoUesFmuHNGF7nJ8ofNCeOcZv9iGOqAp1PrFFEFN+
	 ibYQ3VLP0YA9FIdcBxLq/MtlMC0UmUmr4KqW1o52AHXfsGD18eEfEZzUkV0dw5xgdvpji
	 LgqyJ567NFhL0/tBH3hZ5j/FfnC85EuIM6AVUbNBbAfU8ECC+xFzDS5fcdMAulDvY3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6XM1b1o;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D84606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D84606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6XM1b1o
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-527dbe3ac21so1878870fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572201; x=1799177001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wO+Vx/Ag9bwna9M91zWIGAtBOalJbus5KSrcLhYSj38=;
        b=b6XM1b1oCYV9QuN3mTPoYkalrJeS0M88L/xEku3y9g7lvB9WTH7RVh1pnVjo5c3Nwz
         g+q+qv/HGjzPvAQ6Sbp04COY6POgxxtQSacuRnyQWrOmqWXsQpFXO2mWHAxxY3aJQuF/
         w/BKGW+P04UgehzksghIrOD9QONjL/zklQBZ77HQgwtos8Se1CzE0r8L9gd18xSwn04N
         cNe0fy+lnGseofZ/8Y5B7PWc8SWan1/EHfRLda1KONZ7p9TUEllthLV608kXX1W2YKCg
         bS3Z3a6ZPTYwndB5obuodOh7bzxSatCNQx5iGQqOuCgQ7I4hKiAr921scyshHXfQsOLi
         Hshg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572201; x=1799177001;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wO+Vx/Ag9bwna9M91zWIGAtBOalJbus5KSrcLhYSj38=;
        b=NUt8YyekiraIPccSBSghQ+1CJAyvl4q3o8HfCjl3kIqxbOtgbQ+I0ZTQJW6oMj/Lu8
         TvAQJW9HD5OBvzGiGdIaTX/wTPlOVG4PkZmGxlC4E1RfAPWBjIKcZuBQGtyeGcofDOZT
         XgLEFjWUxb4kcFN2mr6QR4i3jmIqsu0bFnu3Wbf4HeBc9Wv6RZvX1FXhB61tYSa00IUb
         Mw7CxIbCan88TOVJDTOY2vkarAID4ruIMq7GFzXj7EPGVqKJ6a/vzUlcKBOnmUWzlmO/
         8Davfv3Ve8Lg0qGDy9QERqtcg2eD+VDwji/Y0TmRjz9oxGIH3fpc/hVqZyZ9M8u4RKP/
         yfNQ==
X-Forwarded-Encrypted: i=1; AL+hErETtudIWoxJikrlyuTAq7uHzFvgntZi4JSHa9PiRvD4WON9zDLodjjZ0udWD/st8RPNrtfFxXGmCgtHYiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhdFCzSto1CT93rw0OuJJoXI88x1vgBQMuttON0Yqd2cQMC2DB
	hNhqkDmCVCBZMQVsvXac9KfkqKQO8DWjk1tq0MOaW1b2mw7vTIR3g4Bs
X-Gm-Gg: AZFdTZfOgC1Nm0h9DKeKanK7ntft4Rxc6gl++04Zf28vIoiStMKlrJvyVQ9As7fDCwE
	IHV0mz5sNdB2Qchj2JyqZtNfvAfbsIFWw2Mt/T4zDo0DlFl76Bt9cM0KcNw5WaUZtPBCcL3r9lK
	e3PWX0iAOH/7x5GTt6wX6JBi6t54ps1HRITzPSzzd+nGWxiQ6ooI7e298SOjeESyCNg8qGp+waZ
	CjDW47Ut2n7uivcYeQPBSFtA4JUgh2XBUORJvKjCNGDmgmCDa9bdz7H+OekmX3tc1MYd6xHyxhU
	GBEjpSxdxzkzKGD15pE4CKu5xZPYWR98TcolnuHMOgTry4ocknNm/E9Ice7XIRC5TH2xx/XFFin
	BporlKUqbkPbaCt2YCBw048N8iXputMJpz1g7s87phTTTJ/hEVse2m4oQXImfDRtDOKgAfyjUFf
	DPLPKK0r08iaXntMsKYTAtSOA4GySatW8gkB+V1cUgbZG41Kn7uZ78bpvwF/K1N1Qp0iIElG9A0
	zsmY4IxxYp7dihWxJw5xaXmbh1pxLPhYm1jUidtfMuq5/DSF8CwuPGfG9p3r/x3/pKH+4VrosXb
	lQVGJDiGDxf58cI/cTz2va/OZAGkOq8YOk2duKz1NmsZxbTIkb6Lkw4W+Kr94b1f8HmPtaLE/0q
	11DyRb8mfLBVtN7ELU/ilbgstpj/O3lOgEQWeLezl
X-Received: by 2002:a05:6870:16e4:b0:519:ec90:f3b7 with SMTP id 586e51a60fabf-51a7a5619e3mr19859246fac.57.1798572200557;
        Tue, 29 Dec 2026 11:23:20 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767283fac.17.2026.12.29.11.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:20 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	abelvesa@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-clk@vger.kernel.org,
	bryan.odonoghue@linaro.org,
	wenmeng.liu@oss.qualcomm.com,
	James Reilly <jreilly1821@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when disabled
Date: Tue, 29 Dec 2026 19:23:18 +0000
Message-ID: <20261229192318.19-1-jreilly1821@gmail.com>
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

camcc_camnoc_axi_clk_src uses clk_rcg2_ops, so it keeps its source
selected while it is disabled. Since commit e7b59e1d06fb ("media: qcom:
camss: Add support for VFE 690") the VFE code also scales "camnoc_axi"
on SC8280XP, which moves the RCG from XO to a PLL.

On a ThinkPad X13s running 7.3.11 the camera then works only once per
boot. CFG_RCGR (0xc174) reads 0x207, a PLL0 output, after the camera is
closed, and every later attempt to open it fails:

  titan_top_gdsc status stuck at 'off'
  qcom-camss ac5a000.camss: Failed to power up pipeline: -110

Use clk_rcg2_shared_ops to park the RCG on XO when it is disabled. The
register then reads 0 and the camera can be opened repeatedly.

Since commit b3c9799138d8 ("media: qcom: camss: share VFE clock sources
by the highest rate") the VFE lowers the clock before powering off, which
hides the problem in current mainline. v7.4 and older do not have that
commit.

The problem was found by bisection, and this patch was written, with an
AI assistant (OpenCode with Claude Sonnet 5.6).

Fixes: ff93872a9c61 ("clk: qcom: camcc-sc8280xp: Add sc8280xp CAMCC")
Fixes: e7b59e1d06fb ("media: qcom: camss: Add support for VFE 690")
Cc: stable@vger.kernel.org # v6.18+
Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
 drivers/clk/qcom/camcc-sc8280xp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/camcc-sc8280xp.c b/drivers/clk/qcom/camcc-sc8280xp.c
index e260b2983e4d..f3aa7a6b13ed 100644
--- a/drivers/clk/qcom/camcc-sc8280xp.c
+++ b/drivers/clk/qcom/camcc-sc8280xp.c
@@ -664,7 +664,7 @@ static struct clk_rcg2 camcc_camnoc_axi_clk_src = {
 		.name = "camcc_camnoc_axi_clk_src",
 		.parent_data = camcc_parent_data_2,
 		.num_parents = ARRAY_SIZE(camcc_parent_data_2),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 

base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.56.1

