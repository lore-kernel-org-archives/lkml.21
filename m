Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840841;
	b=HGq04vhCbSeog7Xmy4BhOEHqdEGcoaAmMg0K1VUF2hDgLyrsxPEVlxDxiRztud/PXKA7
	 yU3Pl1w4z3cpK8AY+mH8zZMt//YE7zw6Yl88tIYR2toPNyAgZl1bIbpUCmTx5f5oYBpeQ
	 39XFdhF3yIo+SJzYoQstGOxi8adX8Bmlcrgdsv3XYAiX3SGOwHv0JMxzL0cAt4E1YRFJh
	 diP1AG+vgozIhNH0geFUzSKZB2S1xffkrRnxgtDEmA2wTdPRhLFkArDZ1X8P4lpdGAeBd
	 BGmSgA6vjS3CeidKWiVuPStHH8hjrM67ReTdUoURNNK9ORC85DMRCUdIOGBXXCF5Z8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840841;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3/VpqMH3IYk6rquS0ru+jDn8LCJVPdKmysBHkgVr8fI=;
	b=oizzKFN7l8BcwQDzrJ1viguChc4eIQsYglv34vIbY5RU6ZYK9bEl7YjXpeQ6yiwLrUaD
	 ks+FMnIGdBit4ZwHi1VQ/JcKAxYNCclVxsQ9YBGGQ2zsRCyeQflNYAs8o9EB/1mwMDy4c
	 d/7dj0SKSM8Xighp6Xcs84wbnwdQm8os0L4XqORO3NjdB/3pQ4bFMKTfMIRjYpaeWYJPK
	 7cQfwdftl02WNzwwD/4QTDmIOFxudr/nPGBZWXq+VJY+tLb2pdec+q8Y9MPC9iTjtR7D5
	 nutLwCxkpdIiW2IjMuD8zhlNMRnpQN0XK6hnCDaveuxO2GbePlHGmV/kMKpUPee8xuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="a/MMfwAb";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70BC1606A31A;
	Mon, 21 Dec 2026 08:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=a/MMfwAb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=3/VpqMH3IY
	k6rquS0ru+jDn8LCJVPdKmysBHkgVr8fI=; b=a/MMfwAbyMGOkSGEL5FX2qxXai
	WtDlcV0a/cmj36ZtYOr2hqCp86vZtiKnPKX1Zcv2pN50bTUK1jaiCvv50+DCQ+OG
	P68l8R3lI+cUejaaucm5d0Xjh8mdzYaA0qRCQtHC4dxvD1L5JimKbmUkeRs2IXBv
	xPzVSYeSMREhgLFmg=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAnqz++3yhrYAKFAQ--.4111S2;
	Mon, 21 Dec 2026 16:13:50 +0800 (CST)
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
Subject: [PATCH 1/1] arm64: dts: qcom: sm8750-lenovo-elden: enable iris video codec
Date: Mon, 21 Dec 2026 16:13:50 +0800
Message-ID: <20261221081350.822168-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgAnqz++3yhrYAKFAQ--.4111S2
X-Coremail-Antispam: 1UD129KBjvJXoW7urWkWw1UZr18Cr4xXr45trb_yoW8Jw1Dp3
	ZrAr4xGw4kGF18J3srt34093sxuan5GrW3Cr1DA342krW3Ar9Ygr1ftws2kF4jya93Gw4S
	gFsxXr9Iya1kA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkIb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCF
	04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r
	18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vI
	r41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr
	1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvE
	x4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8fpnPUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREIB2soZSZcOwAEs8

The iris codec is wired on this board and the signed firmware
(vpu35_p4.mbn) is available from the stock firmware, so enable the node
like sm8750-mtp.dts does.  No firmware-name override is needed as the
driver default name matches.

The GMU keeps the sm8750.dtsi form (gmu@3d6c000, reg 0x03d6c000/0x32000)
with no board override: the a6xx gmu driver derives its mmio offset from
the GPU base, so both the vendor 0x3d37000/0x68000 and the upstream
mappings are functional, and the upstream one is kept.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  I
reviewed every line, checked every quoted claim against the tree, and
take responsibility for the content.

 arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
index 73f4452f46120..c462ec82a76c5 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
+++ b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
@@ -61,6 +61,10 @@ &gpi_dma2 {
 	status = "okay";
 };
 
+&iris {
+	status = "okay";
+};
+
 &qupv3_2 {
 	status = "okay";
 };
-- 
2.53.0

