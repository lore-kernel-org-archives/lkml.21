Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565895;
	b=cDBqnqLRvY4VyoUyEG5oIVHfK6mPTqrzlFlQb++L9Ak08CkOF76v1ECoKTed3xmM6PFC
	 VYEfGm9dAy5YMck+bfvFMVW7W8c4XJlEA21TlRgJYQHHqOXquNc1sZ27+h3CKg960DJ9a
	 r4Tt5Yfg/ldmJ7j9R8syxsqAT49wy0298zWTH3E7EUENTClPwcggBlT7ICdYVSQhzChBS
	 2jEeI/iFOKx67hslmmaq/deqwD327v4t81MiUCxCPgp6GMvdwmrNdQZAn+qQSY1bgNWVh
	 hFjitsb5DALC/yJJlMmou8mn+UoUM5gxcEDuzKbjYMv8Q9qpxe7EsdYLhZquLFkpr/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565895;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=3RBKslcJmAT5L2AQXq06SyyU3rFN4zZcOIaf8EIZ7iM=;
	b=5LKhMY2A5jcXFuFnhbUV1g5t+jl286hKOpRypKIRklmcaeVm0ovBYootd9FTVv+qW2Iy
	 arwqOc7RCGQ0ax0IXIuSe36ClA1TWBANKxEhXNw8CYPosSdg66q/XlfwqqVrwvvmdKRaa
	 cW0e7IV3tVWDN3B41VjZLnaWhNnNobImRjKkG/wqOrPIjYvgfoPfTE69+ZyR0OmahRmRC
	 RRp9ca8xe8JMQC7WEqlm55t0SyCQCaoBaICizosYSLWVslfZZBCd3051oqGtZ83w60rno
	 hXgL/q2n8Q2vsKk6r4J5aVxJrkDaNcrmf5G9o5o/UL5Fhie8yD77xRlP4oyPuA7X+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VbXotthN;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 710C8606A321;
	Sun,  6 Dec 2026 14:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710C8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VbXotthN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=3RBKslcJmAT5L2AQXq06SyyU3rFN4zZcOI
	af8EIZ7iM=; b=VbXotthNK3kwKikVGW4+nCl4YfMyH8iSsgrddLw8xIgCgTF6zY
	8JmXsfHGtOJEhoK6ZxnGsHhGeOWLEUXfKlfK3LKTp98y++csCRoBwyzKf9y6Z8m7
	3zfdY9Vlww5DWFg60mVp+WQWbugV3SfE3vi+001VUXiCl7Z5S4APuB38A=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCnJTp5axVrj9MzAQ--.813S3;
	Sun, 06 Dec 2026 22:04:42 +0800 (CST)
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
Subject: [PATCH 1/1] arm64: dts: qcom: sm8750-lenovo-elden: describe camera PMIC inputs
Date: Sun,  6 Dec 2026 22:04:41 +0800
Message-ID: <20261206140441.3420706-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206140441.3420706-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261206140441.3420706-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCnJTp5axVrj9MzAQ--.813S3
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF4kXry5KFWfXr15ZrWkWFg_yoW8tF1fpF
	W3CrsxKrWvk3Wxta1Ygw18Xwn3uan7Ga97AryDCryYyw43Zw1kGr1ak3Z5WF1Ut395G34F
	yr9xAry5CFn5ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82
	IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87
	Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUgbdbDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARENB2sUnqMX9AAjsY

Commit ca0eb21c2777 ("arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo
Legion Y700 Gen4") added the WL2868C camera PMIC with only its VSYS input
described.  The binding keeps vin12/vin34/vin5/vin7-supply optional, but
only because a board need not describe an input whose outputs it does not
use; this board uses LDO1, LDO2, LDO3, LDO4, LDO5 and LDO7, so VIN12,
VIN34, VIN5 and VIN7 are now declared.  They all point at the always-on
system rail that vsys-supply already used, since the SPMI PMICs that
generate it are not described yet.  The comment on that regulator now says
which pins it feeds.  VIN6 is left out together with LDO6, which is not
wired out on this board.

Reported against v9 2/2: "missing vin*-supply properties on pmic@2f for
active LDOs".

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
index 73f4452..5fb094d 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
+++ b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
@@ -46,9 +46,12 @@
 	};
 
 	/*
-	 * VSYS of the camera PMIC is the always-on system rail of the tablet.
-	 * The SPMI PMICs that generate it are not described yet, so it is
-	 * modelled as a fixed regulator without a voltage constraint.
+	 * Always-on input rail of the camera PMIC: VSYS (control logic and
+	 * I2C) and the four LDO inputs.  The SPMI PMICs that generate it are
+	 * not described yet, so it is modelled as one fixed regulator without
+	 * a voltage constraint, standing in for those rails; the board's
+	 * actual input wiring is not documented in the sources this file
+	 * derives from.
 	 */
 	wl2868c_vsys: regulator-vsys {
 		compatible = "regulator-fixed";
@@ -74,6 +77,10 @@
 		reset-gpios = <&tlmm 126 GPIO_ACTIVE_LOW>;
 		pinctrl-names = "default";
 		pinctrl-0 = <&camera_pmic_default>;
+		vin12-supply = <&wl2868c_vsys>;
+		vin34-supply = <&wl2868c_vsys>;
+		vin5-supply = <&wl2868c_vsys>;
+		vin7-supply = <&wl2868c_vsys>;
 		vsys-supply = <&wl2868c_vsys>;
 
 		regulators {
-- 
2.53.0

