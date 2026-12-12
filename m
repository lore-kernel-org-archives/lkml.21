Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051527;
	b=CMGR/LLOUQE/SYd23wjV4r3onMPAMuY8FYAwmBXYIb8ciUgYMUvZuQxhWIgM/FBu8W/w
	 W94BEFEWDvVtXMvkBFQMkB/dxWhh8MYSqgQMwSUCEar/64cl7WYem0AmdLlakm8mqoCDj
	 Y85fzknwtLxX2vjFQK4+gXqeTaBsPjFSDkw5HAB2zQZDmB4x2NNtE51WxFvWl1x/I9S2T
	 uxqtQtMQAEt9KrRZDuAxfNe1IGz/p0TW2soY4dfAWYNj/EaISEnCpQD5ETQjzmjdyBF2K
	 tvsn9tIOG6ryJ3zDfFRzYO9oDPsO+Zuo4zWHP3QWDWxbfIrl27OjKkV0dW4fU2ZNRXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051527;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=oW2cMbVDbrkguqLsxKHZwdFUu0pcTpxfs8WXhYOksEg=;
	b=w2R2yyCvwU8TfH9mMBFPGlGFj0PmD5VsbhoBj0o+c572ciA8U/V3i4oP6EWYsjuLeAY5
	 S/ybpf9medBTDo0eu/NGCL5T+yUSlPBy5D5/U7UT9e4EaL9+aRvdvJj264EwvYnUOvOlj
	 8hj4DaAq3zNdXJsCHed8hNekeqQE6dE5/ID8d0vcinG+UhQZxqHd+7Xr3pJPWmE56B8YI
	 42d/mQ3DmJWkyYgS9+WV9EkC3uZA2J3f0bJhiP2Vll3ukKTZMRc61qSNv0j8hIZO2jhTb
	 nhG9CHi3zuSS7AGTveV13hGwWaKegP4JKi9W0jijRHdq1abyAueUXWKyx/oWqQl7dnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Hq6iijdN;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 973AE606A329;
	Sat, 12 Dec 2026 04:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 973AE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Hq6iijdN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=oW2cMbVDbrkguqLsxKHZwdFUu0pcTpxfs8
	WXhYOksEg=; b=Hq6iijdNRLDedU1gXp3/KT0lT24vhsum1+r/PRuTPbElSQQJ/h
	Xi9shCy4B29WXpaHA8/BSmkWf0UgeMx9j0CPEyPplydaT9DASlwOwN1+a6+QoYrR
	E4/uGdTMaOx/1zdPaba3XQpHMi8joY2p26+gZZPkDpcZ00gdiv1Wk5KKs=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.176.8])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAXkDR41BxrR45VAQ--.187S4;
	Sat, 12 Dec 2026 12:58:35 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	lumag@kernel.org,
	abelvesa@kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Subject: [PATCH v7 2/3] drm/msm/mdss: reset all block resets described in DT
Date: Sat, 12 Dec 2026 12:58:31 +0800
Message-ID: <20261212045832.2974122-3-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212045832.2974122-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261212045832.2974122-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgAXkDR41BxrR45VAQ--.187S4
X-Coremail-Antispam: 1UD129KBjvJXoW7tr47Aw15KF4fXFy7KF15Jwb_yoW8Xr1fpr
	47JayDtrWjv3W3Xa17tF18ur1fCa4fta4UG390q34fC34ftw1rGryakay5tFWjyFykuFy3
	tFZ7KryrZF1qy37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPGb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7
	CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIF
	yTuYvjxUI8sqDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARETB2sch6QIAAAdsF

msm_mdss_reset() acquires only the first reset listed in the MDSS
device node.  Platforms can describe more than one MDSS block reset: on
SM8750 the second one, DISP_CC_MDSS_CORE_INT2_BCR, belongs to the second
MDSS core domain that dispcc describes with its own GDSC
(mdss_int2_gdsc) and its own clock family (disp_cc_mdss_mdp1_clk,
disp_cc_mdss_ahb1_clk, ...), and it is left out of reset when the
bootloader hands over with the display block still running.

Switch to the reset control array API so that every reset listed in the
device node is asserted and released as one group.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/gpu/drm/msm/msm_mdss.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index 9087c4b290dba..4e681326eab8d 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -310,7 +310,7 @@ static int msm_mdss_reset(struct device *dev)
 {
 	struct reset_control *reset;
 
-	reset = reset_control_get_optional_exclusive(dev, NULL);
+	reset = devm_reset_control_array_get(dev, RESET_CONTROL_OPTIONAL_EXCLUSIVE);
 	if (!reset) {
 		/* Optional reset not specified */
 		return 0;
@@ -327,8 +327,6 @@ static int msm_mdss_reset(struct device *dev)
 	msleep(20);
 	reset_control_deassert(reset);
 
-	reset_control_put(reset);
-
 	return 0;
 }
 
-- 
2.53.0

