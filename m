Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416012;
	b=sgoy1HBBMpxaMusokfG/vAGmlA4nI28vazH7AIuMGif9Ao3sp/cJ+KYKoTDCEBTic6GL
	 78E/8xwvG1elp9hPwcg3jv3K8MQcNopYCCy7qv/6F1/6oTwvgYrp9HkwB5p1W8n/9P0e7
	 aqHKdIwFr0nqzXz58am17Qkn1dEvnjFW7yWgPSxx4yJX+DeYh0g0Aklaal1MiC4D9Mvrr
	 ElcScAqzKXdFpH/LkwHI5cesc16xjyTlV0+MELR/ZK4v3+rxh9drb9Ed3x6Dx3eI9cXb+
	 snAsQMkF0aEC96Hr+GILyqBhZYnJis2iIOsYUs53QGBJeKyPz3b/eZMrJrq/UNphOvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416012;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lG4zwQ/1/uax+1xDzyoDdfhODgoCpxRaiqR2msonAIY=;
	b=BSVrXjGpjSiThX0wNKN2xBtCI3mUMsVy9wFSqW5Cuox5LuDeb45NRGUcH0v7McHOXXzq
	 3Nv4LZKQ4SYzTwgH0Wmb+0EnIjcfHO//ZLg9V/KE211RvoM22hI7UcdKhSQDDwG020OaO
	 mBgg9/kEllNkXpuymch2Hw+RVDj2mOhSAyMlEzMrN7bhibifkBFys3rurURPzO3SjUSmD
	 Oh20wNtMqlA4l/9virczfYxEgjSguLp+LVGhns0h2TWg5ru9UkhCP5QLQxY0AvWfCYYGz
	 dt7hyiO3GE7+PNsObsTF+4ploolhvJAgckJYpzAxoZ5PJNcm1bhnHIeP9ZnWijLo5gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=vhgypi8N;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80017606A32C;
	Mon, 28 Dec 2026 00:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80017606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=vhgypi8N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=lG4zwQ/1/u
	ax+1xDzyoDdfhODgoCpxRaiqR2msonAIY=; b=vhgypi8NhHwYYmtcWDj56VERk9
	RhCHbK9VpS/pAqGfftyDnULrDZ56k5ktii2qrfaBjVEXyAfTIeBDS6S3pY8jD3XV
	uRF717Y7cA98LqymEcZMghCm762nFNRtFeBeIJ6dbGQVZS9xiDgVTAti0vhFz+mU
	MzVvg7gpIkdQZnxQc=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.181.160])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDnYziFpjFrA7OiAQ--.1864S2;
	Mon, 28 Dec 2026 08:00:05 +0800 (CST)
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
Subject: [PATCH v2] arm64: dts: qcom: sm8750-lenovo-elden: enable iris video codec
Date: Mon, 28 Dec 2026 08:00:05 +0800
Message-ID: <20261228000005.397233-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgDnYziFpjFrA7OiAQ--.1864S2
X-Coremail-Antispam: 1UD129KBjvdXoWrZF1UZw45Xr1DKw1DJrWfGrg_yoWkZFcEyF
	47CFy8Kw4rAr42q3Z8Wr1SqFWak3y8uFWrJ347XFnrJry7J398JFWDta1kCF1DuFW0krZ3
	CF45Jayqyw1jyjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb2AYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Cr1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFyl
	42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY
	6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j1rWrUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREPB2sxn6gCtwAAsA

The iris video codec is wired on this board and the signed firmware
(vpu35_4v.mbn) is available from the stock firmware.  Enable the node and
point firmware-name at a board-specific path, so a shared rootfs carries
one firmware image per board instead of relying on the driver default.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  I
reviewed every line, checked every quoted claim against the tree, and
take responsibility for the content.
---
 arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
index 73f4452f46120..c25e80f39987b 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
+++ b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
@@ -61,6 +61,12 @@ &gpi_dma2 {
 	status = "okay";
 };
 
+&iris {
+	firmware-name = "qcom/sm8750/LENOVO/elden/vpu35_4v.mbn";
+
+	status = "okay";
+};
+
 &qupv3_2 {
 	status = "okay";
 };
-- 
2.53.0

