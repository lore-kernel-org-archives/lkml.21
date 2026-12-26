Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255235;
	b=lyIhIjONg3mFS+iNyCJaE+CpNtSPLyR6Kq7r0mVbvr5xa5XGqX/PLAC9OiG+RYzJse5M
	 uJInDhXzl8piwKTwR/pJjJlRi9ufy0kCpZMyfrsuEjIgPk8Z1mF5OvdWXWLnkjsYM9Lqp
	 VFKNL8/h8Aj3qe/4GguHB/BoT7vPJwotqNqCaTggvGTVPBAC512G8QqpKkr9OJg29qxKz
	 wjiIgFqra2ub9+g0d7LobSO2V4z9VBdk7+fpbLYNxuu9r4M0qbqXZEmIdUJFAs3dQzrl5
	 TXRVwQAWBK/KYiABslhMxgF8AfwbKHR7SMffUGDHbYWkv83TuMgMCuCdHnt4yLFwG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255235;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=T02hCOtG7v8LUYHV0mXdn10V/1/PGa3QrBNc273/MXM=;
	b=BZn2G6sx1NW00QyBOjbD/rFd5tAEYFef9ijqS5xBHzem8OF2nhrfuV+wHGME8nj1zxdN
	 yi9/RbWuOMYYEpf8KKPntkjg0Z5ke3SSV/v+fB2NdU9EqruBhjfNZqtnKLL+GAz8mJ2gX
	 ydL+ysj4alC8hH7DBt1cU/HA3yoXc26ITmlhblbdq+YwAR0IdJ0Ed+3kmagxewBXy63UD
	 nlan7tM+0ykmMj5bPrudOewmm1Q4cEufW1SiCTZkb8fidTcOUYlWyxbDTv1FGZkqW55S3
	 l+Gyej7cOiDR/mBrhUDq95gsjcF/B8/Gf/RjqcYPVY6HVGsyqNIbDcejdGVOLqUYtcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="VLcC/Fet";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19D0D606A321;
	Sat, 26 Dec 2026 03:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D0D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VLcC/Fet
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=T02hCOtG7v8LUYHV0mXdn10V/1/PGa3QrB
	Nc273/MXM=; b=VLcC/FethWoHpvD2dn4fpGl3DTjDDlcLlTqDaiBcSzU2lN6uJc
	EGzteitY0BRmZzCsGVQjHOy339sPvvH55OMi5Vvkc6sba3D5PmN0Qu1+05+ZxmOA
	rYZo3rpEHyy7zGIHTG6VEEtHjRVCoRxBbi5ruZWrMsF9tUIYuK+yh7FqM=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.186.175])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBXyy92Mi9r32ydAQ--.63S5;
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
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v9 3/3] arm64: dts: qcom: sm8750: describe the second MDSS block reset
Date: Sat, 26 Dec 2026 11:20:22 +0800
Message-ID: <20261226032022.2058653-4-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgBXyy92Mi9r32ydAQ--.63S5
X-Coremail-Antispam: 1UD129KBjvJXoW7KFy5Zw1UWFyxJrW5uFy5twb_yoW8tw4xpw
	47Ca12grWvk3Z5K347Kr40g3yrWwn5JFyUGFWDK3y2kwsxGFn3XF93tFnagFyUAFs5u3Wr
	WrWSgr4IqF1kA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPEb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280
	aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4
	CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvj
	eVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxw
	CY1x0262kKe7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8
	JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1V
	AFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I
	8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73
	UjIFyTuYvjxU3byCDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREMB2stqydX8ABWsg

The SM8750 display clock controller provides two block resets for the
MDSS core area: DISP_CC_MDSS_CORE_BCR and DISP_CC_MDSS_CORE_INT2_BCR,
at 0x8000 and 0xa000.  The second one belongs to a domain that dispcc
describes with its own GDSC (mdss_int2_gdsc) and its own clock family
(disp_cc_mdss_mdp1_clk, disp_cc_mdss_ahb1_clk, ...).  The RSCC is not
part of the MDSS node reset list: it is not described as an MDSS child
upstream, and dispcc keeps its AHB and VSYNC clocks enabled at boot
through disp_cc_sm8750_critical_cbcrs.

Bootloaders hand over with the display hardware still running, so the
MDSS reset should return the whole group to a known state before any
display hardware is programmed.  Describe both resets so that the
array-API change in the previous patch asserts and releases the group
together.  On this board, resetting only DISP_CC_MDSS_CORE_BCR leaves
the display intermittently broken at cold boot (command DMA timeouts
followed by a panel init failure, 5 of 9 cold PORs), while asserting
the group gave 15 clean boots out of 15.  That measurement used the
three-reset shape that also included RSCC; the two-reset shape is
untested and the second reset was not isolated as a single variable.
Resetting the group correlates with a working display at cold boot.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 28cf22d..810bf86 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3138,7 +3138,8 @@ mdss: display-subsystem@ae00000 {
 				 <&gcc GCC_DISP_HF_AXI_CLK>,
 				 <&dispcc DISP_CC_MDSS_MDP_CLK>;
 
-			resets = <&dispcc DISP_CC_MDSS_CORE_BCR>;
+			resets = <&dispcc DISP_CC_MDSS_CORE_BCR>,
+				 <&dispcc DISP_CC_MDSS_CORE_INT2_BCR>;
 
 			interconnects = <&mmss_noc MASTER_MDP QCOM_ICC_TAG_ALWAYS
 					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
-- 
2.53.0

