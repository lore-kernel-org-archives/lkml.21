Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167676;
	b=Oyqa8l+8Y7fGzNRdMO1TF/sN5RKDUv0/LEjAyfkpKa5ZhFGBdqlfnAuW01/Rpd4g6soM
	 fzRmJTzBhX1mExGOxlnW6bAy20ExRvCvLIJFw3bMN2GLum0P9utCpwGcra/XNj4oaK4KO
	 aNZ+RIjndzsfaLT2jZqEO49C3NKXukBQ0g7sszMg93lCJOBfRzoEwonw21JgYB1Wohlsa
	 Vi9xC4aRC+Np1YcWQQsWGe5GM2wCZSraqSf1UlkPuA97aKWTRJLGAtAirKGgSLsV5Ucn2
	 cH2uvZLhmb07KCpjV5phUpC9NdWKL1a/X5VqlnyjQjHgIepoQuI7h1FVV0mFZONkd8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167676;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uMjaG92PICL/VR7N5hSWGjK4X7SjBe3gU4i4JM7svXg=;
	b=cnNhxK2oYc8Yntc4yhT7GJWJr5GHMedfZv8tzzYRpUbDPf66INrx5181UrBZPp8b3F18
	 /dnoAU1ihi3nyTg4iO5aUR3OaB/YhOJNm3yhQa+ijozmelkGHCF1SIlnsGBTisJpSX8P/
	 jMCpCEiLAUOWDq/Fscj7kF6uXTYlP7v3yd/8SECvX12/dM3+e8BIbCvmZdkB7MRBS7omD
	 7iArzhTGer4Tv9PXNglORxadob3fCyAoPw+ueOOJVRiogpRU0ysSCZnCT526Fvc4oXn43
	 OGYDilf5WJ5b4SIm+XbQ24utAetD5SGSSW5fg/pod9z0q3rbmrfXQSjYL2/aHG1qiIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6tD5hPf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECD8606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6tD5hPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E617D1F0089B;
	Tue,  1 Dec 2026 23:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167675;
	bh=uMjaG92PICL/VR7N5hSWGjK4X7SjBe3gU4i4JM7svXg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O6tD5hPfsA6Uz+9rOmV4K8D+dTPwZ1rTe+4rdtsy6pYCNiP6L7mWhosw3rSw1YF5u
	 LIi7NqeYtEF1nWhCSvTKM2QrbWLwDLHHJB23igrS6WGxwrPGbObcUgGvfjd1Ewp3kP
	 lz8BhKZYoFdIbbfc7V0BCAYYE2glW7chYGprIVTYQhajmtQ2JroS86YyxAIz0M93dA
	 oyFEtc/3BBtwL9lILfRjS118mWWYiScmKYtFdEN9ZbGNajMJiEjkAEacoSUaGJQ1eV
	 Uggaov50U7kxwPpQQC1ZuLZRmaWuW5unHQgAOmPn03Pz25hgtwctw7DX37lAc2lauC
	 4HuN1o/+JuQ3g==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Demeter Barna <me@fromdisposition.org>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 3/8] nvmem: qfprom: Add the SM8350 keepout regions
Date: Tue,  1 Dec 2026 23:27:31 +0000
Message-ID: <20261201232736.537847-4-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232736.537847-1-srini@kernel.org>
References: <20261201232736.537847-1-srini@kernel.org>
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

From: Demeter Barna <me@fromdisposition.org>

Some SM8350 fuse ranges are protected by the XPU, so the AP cannot read
them: a read in 0x0-0x11f, 0x128-0x147, 0x640-0x8df or 0x2110-0x216f
resets the SoC. The nvmem file in sysfs is readable by every user, so
once the QFPROM is described, anyone who reads the whole file resets the
device.

Keep those regions out, as for SC7180 and SC7280, which share the
0x128-0x147 one; they read as zeros.

The regions were measured on a Razer Edge 5G one 32-bit word at a time,
and each boundary was checked from both sides.

Signed-off-by: Demeter Barna <me@fromdisposition.org>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/nvmem/qfprom.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/nvmem/qfprom.c b/drivers/nvmem/qfprom.c
index bc66cbf0eaa0..6a750191674e 100644
--- a/drivers/nvmem/qfprom.c
+++ b/drivers/nvmem/qfprom.c
@@ -124,6 +124,18 @@ static const struct qfprom_soc_compatible_data sc7280_qfprom = {
 	.nkeepout = ARRAY_SIZE(sc7280_qfprom_keepout)
 };
 
+static const struct nvmem_keepout sm8350_qfprom_keepout[] = {
+	{.start = 0x0, .end = 0x120},
+	{.start = 0x128, .end = 0x148},
+	{.start = 0x640, .end = 0x8e0},
+	{.start = 0x2110, .end = 0x2170}
+};
+
+static const struct qfprom_soc_compatible_data sm8350_qfprom = {
+	.keepout = sm8350_qfprom_keepout,
+	.nkeepout = ARRAY_SIZE(sm8350_qfprom_keepout)
+};
+
 /**
  * qfprom_disable_fuse_blowing() - Undo enabling of fuse blowing.
  * @priv: Our driver data.
@@ -460,6 +472,7 @@ static const struct of_device_id qfprom_of_match[] = {
 	{ .compatible = "qcom,qfprom",},
 	{ .compatible = "qcom,sc7180-qfprom", .data = &sc7180_qfprom},
 	{ .compatible = "qcom,sc7280-qfprom", .data = &sc7280_qfprom},
+	{ .compatible = "qcom,sm8350-qfprom", .data = &sm8350_qfprom},
 	{/* sentinel */},
 };
 MODULE_DEVICE_TABLE(of, qfprom_of_match);
-- 
2.53.0

