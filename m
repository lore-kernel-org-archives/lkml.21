Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679240;
	b=Rpzk2o61LqBgi82MHDNn+BklWYlHmnGjOLktdgNpuCi1xlwOl1KZ3XMSIMGY8NsPjJzM
	 ZML5ia2LblpvyIyDBvXo7cCjigkkP8qboMgeDMzOWysPUw9U6iXi16gAB1G2+/dz3oyHr
	 3t/TN6SQjpqhbuwwFM/EeNm5Y72vVkOKQFRdBQZvXTma2LtuVfC2psSDF2gj2CAuSwgPD
	 ObLHnxUnhzo55va+E+QP1vnaxP3/UAcFzh2CvG8EDYv/2+vZuMnLQ+o5QSoQDGkPHW0F9
	 6GjHYmOMEoxVHugc8F1dcZXQMNEfWkPMreeiewLj9NTDSocRJq7riLjn7GnnTUwJyiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679240;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Owe91yGCmxNUVN6E3O9smQ6u4N/RUHcAAFrGoarIrXA=;
	b=LPVBe/Lt8owX7FKZSstng31uYgt3YSf8lkb5wnktrIee/rWwnbCvHZCV5v51L2PnZbtm
	 SHZQpNyf4NpLGt7Yy/tX+5zt6yri/kLIy5nmbXqEKXD9qBPSs2a4zZRGsSBhcDw0Bm+Sa
	 gHp2WlbYfiGQ1I7n33ztoc+cb00YaEAhXFQ/U75ptKqMBL2D1ru3aJzFSYI23WrRQqlE9
	 JcESJUn6DlSSO4cpwpLlusWAJTw8+3rF3RAuXn89LsM94LpO4md/CpvdP3a/v+j5cMZdb
	 DxTq6EfS2yDc/bAX3WRosY+YMvdaFZF/v40eX1LF2Qyjs/Vy8tnxrOBwPacl0RmRcsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="HtnI/1Dq";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADED7606A683;
	Thu, 31 Dec 2026 01:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADED7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=HtnI/1Dq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=Owe91yGCmxNUVN6E3O9smQ6u4N/RUHcAAF
	rGoarIrXA=; b=HtnI/1Dq+RM7195xIt3tCk9bt907k/RD1t51Sjw80xBLKJU8WO
	aa1Y8j9n+1D8MJs44U8ixSEzsireY463Sf4xLa96Yl1I0kzde/lBZvXm5cce2hgV
	m+y9Y1XzoMkQz2dPjQWgmpDPza9Y+I0Zm3gkkLwrr6Plty3Uj90gDSsyY=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.188.54])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCHEkfCqjVrv2SxAQ--.4084S3;
	Thu, 31 Dec 2026 09:07:14 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	abelvesa@kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: sm8750-lenovo-elden: fix two DTS comments
Date: Thu, 31 Dec 2026 09:07:14 +0800
Message-ID: <20261231010714.1304880-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231010714.1304880-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261231010714.1304880-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCHEkfCqjVrv2SxAQ--.4084S3
X-Coremail-Antispam: 1UD129KBjvJXoW7ArW7Kr48Zw1UGr1fur17Wrg_yoW8Jw4kpr
	9rZr4xGFn2kF1rJ39Fq3y8uwn3uan3GrWUCrn0yFyUA3y3Xr97tF1aywnYgF17AFWrGw40
	9r43Xr9avF1DXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPFb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4
	AK67AK6w4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
	67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MI
	IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E
	14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJV
	W8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUc2-e
	UUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2s0Qqi9-AA2sE

Drop the redundant comment on the camera PMIC voltages.

Describe the reserved GPIO ranges as reserved for the secure world, as
sm8750-mtp and sm8750-qrd do.  The consumer of these GPIOs is not
documented.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  I
reviewed every line, checked every quoted claim against the tree, and
take responsibility for the content.

 arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
index bdff3573b112c..188c18655158b 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
+++ b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
@@ -98,7 +98,6 @@ pmic@2f {
 		vsys-supply = <&wl2868c_vsys>;
 
 		regulators {
-			/* Voltages include the offsets programmed by stock firmware. */
 			camera_ldo1: ldo1 {
 				regulator-name = "camera_ldo1";
 				regulator-min-microvolt = <1128000>;
@@ -140,6 +139,7 @@ camera_ldo7: ldo7 {
 };
 
 &tlmm {
+	/* reserved for secure world */
 	gpio-reserved-ranges = <39 1>, <74 1>;
 
 	camera_pmic_default: camera-pmic-default-state {
-- 
2.53.0

