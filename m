Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255235;
	b=HSSuy8YSgI7i5m6wMS/HgxT+ItomfXc5SxFEz8zuO2gx9mB+aZOErydQOgSWicy31K7z
	 8oYuKBH58G6Ymdmlxsqvv3n2A+nnpRvbWKOWr+9iAXILf40KGCtlQvnm1jXNkKX6VhW+k
	 8COyAM/0Ln3zJ5puZOrrnrhLZWF/3haxVmmV0cAP6Dj465AtKqWRHcWQFqdSyoFNOcH3w
	 nXCmt7mxQrzmGJlCsr6zkFUr3AC13VY1tDTJ90+FORTn6rnwdX7lMArnytUSAyTWdm1l4
	 1jg+qHrVf31/zcqlaa8pGGYe83rn5xLf1DWDJ643Md9Onhl0zKw+RZAgtK+AhL0YYPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255235;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=qL+UBg3e6LT74/MqXCRQCxf8Jnl99Lykyki/4pnzmnU=;
	b=rmEIWtDrLBxh63WLAkz9Q/q1/EWgxp7k7rwjQqzSFqYGsHqdjUFqU8uHVtKbi871T0DU
	 nGm4OZWOGBio8B4qdLQtBEgesGg7FhCCGKP6Pc1o41DCL6A5MkWpIvg62SNjixOTlCBF2
	 4IlFMK9TRCBLbp3BUMOvoYT425h0j/CG76b1ofu2QEypIMTSc70oFutZ/cb0Py+n0Ue9W
	 Bwk6K/weeCbrEmSZVcM5Rhs7aRSIFtx1mt3qOvAui4Xx3Vf/Zxt3tWyxurzrQSxbEs/zf
	 w6ebRmHlri1w4/CWSeXNDZFwsURoKNLb0n3RlSEnDXIzHQvEmamZG9BzEJkGKr5hg2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JRCjb8Sl;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19C8C606A31F;
	Sat, 26 Dec 2026 03:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C8C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JRCjb8Sl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=qL+UBg3e6LT74/MqXCRQCxf8Jnl99Lykyk
	i/4pnzmnU=; b=JRCjb8SlTH/geS0tTKxY2ljqyYVZIJS9GgJrAx/udhGzCKauf/
	WNrwohr6CXzGx+tZT/e3yxauo9hBl36ujMFplCyjNvG/2ngzi7urdUqtqOe52Myo
	7mA/F/3mVYeH6Ts2YsNZOq4U3bPBj/v2eiWK71sDsRlxYywwhpKBbkcus=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.186.175])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBXyy92Mi9r32ydAQ--.63S4;
	Sat, 26 Dec 2026 11:20:24 +0800 (CST)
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
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Subject: [PATCH v9 2/3] drm/msm/mdss: reset all block resets described in DT
Date: Sat, 26 Dec 2026 11:20:21 +0800
Message-ID: <20261226032022.2058653-3-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226032022.2058653-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261226032022.2058653-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgBXyy92Mi9r32ydAQ--.63S4
X-Coremail-Antispam: 1UD129KBjvJXoW7tr47Aw15KF4fXFy7KFWUXFb_yoW8Ww1rpF
	sxAF4UJrZ0v3W3Xa12yF1Uur13u3y5tFyUGrZFqw13C343twn5Jr9IkFn8tFyUAFWkua45
	JFZ3Kr1ruF4qyrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPKb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280
	aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4
	CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvj
	eVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxw
	CY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8
	JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1V
	AFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4
	A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU
	0xZFpf9x07j0lksUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREMB2stqydX8ABVsj

msm_mdss_reset() acquires only the first reset listed in the MDSS
device node.  Platforms can describe more than one MDSS block reset: on
SM8750 the second one, DISP_CC_MDSS_CORE_INT2_BCR, belongs to the second
MDSS core domain that dispcc describes with its own GDSC
(mdss_int2_gdsc) and its own clock family (disp_cc_mdss_mdp1_clk,
disp_cc_mdss_ahb1_clk, ...), and it is left out of reset when the
bootloader hands over with the display block still running.

Switch to the reset control array API so that every reset listed in the
device node is asserted and released as one group.  The one-shot array
is released with reset_control_put() right after the reset pulse, so
the exclusive reset controls are not held until unbind.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/gpu/drm/msm/msm_mdss.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index f619052..93b582c 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -14,6 +14,7 @@
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/reset.h>
 
 #include <linux/soc/qcom/ubwc.h>
@@ -325,7 +326,8 @@ static int msm_mdss_reset(struct device *dev)
 {
 	struct reset_control *reset;
 
-	reset = reset_control_get_optional_exclusive(dev, NULL);
+	reset = fwnode_reset_control_array_get(dev_fwnode(dev),
+					       RESET_CONTROL_OPTIONAL_EXCLUSIVE);
 	if (!reset) {
 		/* Optional reset not specified */
 		return 0;
-- 
2.53.0

