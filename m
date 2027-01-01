Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826787;
	b=JK/IycGW5o2jvZcSrslyJx7nR0RXy3HUrc4UeYZp1TjlpK6KylvD32FJ/Wah798z9CFX
	 LCYC2hN5iaNSg2bl6/tDHBU2FwhkMegN7/e3eaKHwc/dm7nsHA9DUL+rjufB6nHZYRA5z
	 PdNERg9MMbfPV4kMW/xxffrhTccBKjBW+BY8hMeeFa9qSps7dHkZqgFQ9qlnblZBcy4Tj
	 nQ+ufZ1pZt5DFaWNXGoc4pXXfdXrh1kDHyUfvI2WklfE+Uf68IsypiYrCZ0xDNRQMLAHP
	 L8vDQqKp+GR/M5Vu+A/jeLPJKTqSVsTUcjgsiqd3GlvrMIi7KuR9WckIIbuG7Y94HCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ukwe2SJAUD5MWvi14pIIjffXzcpvVivZh5pTpRDG/UY=;
	b=k5TFit1fiUD5bho8xofHrW2Xfv4IGD3tbHLV9whiaifAHbCkUZrXIDigjYThsnC88gA5
	 NOshBtFd56Ode3SkMSgrrPmnUX0B55DLJBet7hMhtG1VRyzRxM5LiOxzjbnOQd6ALSwOh
	 2DFKtdaHCWe8CoN+5VoSkzWRVgVUFCj5Rgtf+vG1z0lrdru4itYVEVzmnFynN8h0XAPTZ
	 LD5FjvulYMuNVMW1X87P8g3lGTV++ajTmDAb+qLj1L1qNjDbx4w1tx1iBA5M8xOFCPFbj
	 SKftsH4wqmGU12Zx61vxN4euSI5/R1MGbKCCMUkdNRXIZnSIHNsA+vk8iU1R11cVR4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qf9P7HdQ;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73B8606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qf9P7HdQ
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-7401ba7613aso2458682eaf.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 10:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798826786; x=1799431586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ukwe2SJAUD5MWvi14pIIjffXzcpvVivZh5pTpRDG/UY=;
        b=qf9P7HdQAvRpXB4a8jihlij4ywIKDz3pLvqSwI4zf7epUps47ovNhc9qqUEjCG3IBb
         1F9PfGJDLmFXeRCAuE3mUrPskxnTEZZJcLpSyxgYyEBPAWbDV2jNPDmtCAQ20H4zY4hO
         kdvu64xwmvSo6xz+AfBOsZ3g1Zk91ERtOMhkJMZrHtRckdpLY/U1rZtOGd2ak2372LVI
         kRjM8Cb/vFcCtBQJjRlS5BT4ZoB9S1BHsKkbuxACoA/J14zoxbRskDdqGjk2SzB7pE0j
         RaYTeyYVi5GPRsULPpVDPVu8bNygS5HBAg+X/FkscL8gwI4waU69F0txC8X9+z4TnuHd
         0Few==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798826786; x=1799431586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ukwe2SJAUD5MWvi14pIIjffXzcpvVivZh5pTpRDG/UY=;
        b=xq5CyhGWdxvmbHdo+MDQNlGWxlzjRmL+xXC/4XLIqkX49U8jbPxmSwy2jhyQMqLk6t
         Lj5tozMagG1aTjV0YAPwnsOBm7vk3zzGmb5vkx7Iq14h+FQLTGax8YkFzWIXMqfgiM7P
         W/q/836vURK2uZjd/HxVkxZMeJp5Sx6RZsaZF4oW6PGI3qHJMy7OD9JztshT4erI11ih
         OGlLFMilsVVrqQz7hhrRSgfJFpWDkK3rOex7XeOYUU0COHqxRaBURoZzg1u9tNsZPqLB
         wvUFtr5ZrstcGHmrxL9EVNHj1Wg9W03GY8kCxi/ol2G3AocLcnE8unw7Xpjxa4Xy09u+
         crLw==
X-Forwarded-Encrypted: i=1; AL+hErFdjiyvqUFzWkxO3ChpwKKKWPqDRb/PpxqzM0Vw0wDYejn6LOdMCXhU+2WyHoQXIytgSi5zYPFd/0o/E8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGchqPduxwcdS9/WjzL0fUCNbhx6bl9LzW0B1owaLczjdEa4/n
	4/2Hka658KIC7vcoosZs0HPKLI/8HmOit03Yitnm9gOMWN6ZnUZ3VTlF
X-Gm-Gg: AZFdTZemx4FObAvUmlJcCd9Z1xETezs5nJBcm5lUh0sw5IdceuQu7kP0wshvuSraTnW
	PPeSeJeoObUvKTPtONHGBeFbZgBA4QSNS0d8cK7H6/OxgOdUZu3NJkCU8fmUQlQQu1MmkEfkaE+
	Q07YvTyBeGeo6eLTd9BMCjg7iNe7DVEj7rC215VMLNqHzv+ZWmUAnzIYwMj4EeqC6/iInsAKs7E
	A8gCia9Mm9fh5IXpdMZe4P4YC7FJ1owcn5e6/lQN3w+UXHxX6ZiOpOETGvVPsFeTnxlcFemONbj
	rzLXFArGaeuaXS/W1s0LTPSfZWmzNCSJ/BDsQ02YFV6beIJwuRC4jD7sFcfwPK4WuMrpPd74P9y
	VTwairQpYstbNTlmewrlFfTxUuV6JlxL7yQtiwwXiieyXOcjp94suCxfyM/5kPNM6KHz/jD2fjj
	vbU/o3LXuSEVssDok68G1smi8C3NXU34fQNr6KU1s2gJTrTJku+DejxZoXR+/lJeeD4NOmwAlZu
	kZb1yr+Za3AMYhYF7eJNPDNYMr8xIMHFS3c6FUNIdvBSYjBNEb4QITl7Mtw/Symo0ltska+EVlY
	LQjuUwyqq9EtLg1Kyb4GBHyQpfputjEK+W86DtzaHx7tQ2ZkNvFgVbKDG0VeWqNhx11ZZHEiWyY
	DAb5/GPZGW5qpCUua8E/iziW25H+1w/kbGJl1UKVsNA==
X-Received: by 2002:a4a:ee0b:0:b0:765:f458:5030 with SMTP id 006d021491bc7-765f45853b0mr1886049eaf.12.1798826785709;
        Fri, 01 Jan 2027 10:06:25 -0800 (PST)
Received: from 348f239e03f6.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5142ce364c3sm31160753fac.14.2027.01.01.10.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:06:25 -0800 (PST)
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
Subject: [PATCH v2] clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when disabled
Date: Fri,  1 Jan 2027 18:06:23 +0000
Message-ID: <20270101180623.20-1-jreilly1821@gmail.com>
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

Fixes: ff93872a9c61 ("clk: qcom: camcc-sc8280xp: Add sc8280xp CAMCC")
Cc: stable@vger.kernel.org # v6.18+
Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
Changes in v2:
- Drop the second Fixes tag, for the camss commit (Sashiko).
- Move the AI assistant note out of the commit message.
Link to v1: https://lore.kernel.org/r/20261229192318.19-1-jreilly1821@gmail.com

The problem was found by bisection, and this patch was written, with an
AI assistant (OpenCode with Claude Sonnet 5.6).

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

