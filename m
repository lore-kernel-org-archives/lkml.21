Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666009;
	b=PZin9bXs0aPMdxaHqs47rn9ckzKmtxUxyqs33IfgqGlkyPe1Jq/q90XXD4GgD9iZhXLr
	 MLgvba/Dt/1422/YsQxjTLLoEoBPiI0zwRTcaoxeYE5XiY7d/DpQzY6kUZUZKC59uLQ2C
	 iWOO+NpXa59WJUdfw8bvhD1jMmAf/tW6xv3TVoMBNRcwrWJap4XSehYtCWIyUbqCqDoi/
	 ViNGgq3AGLWCF1+PLAvoGV9DvcLaj0a+tTPR7WqumBiImI8oFnLYMgsVES4kUSRbN5kdD
	 HbDu2jK/fFWpBVVv5MFSv32NGKxrr2QD/R+PrCiIqWdUZH7Ok8Icz6mQFFtzWbM7LfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666009;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=Pr1WtMPYbJva/hZrRXheA1lv8FlhIQFRrXoqaipeTwk=;
	b=azWKSMqFp2Zdum/U00Mnhb9o5fwi+emazBkS2LRUi7fQIz7pWRtMbJD8PO8fX722/vkn
	 WtFwFq/w6CzRxXsqKIlIjCpM2xKzL8+aAlEUE1xq/fQQIIIfQh9hMYnlrFrDsiAAcLl4+
	 6UCy/EAw2HYoBzf1He94l8+XWQJSHciPTooXceADlWt5fYgUP7IYYukf4z11E7k+rPM7X
	 oH7GqB1psII7O6dpL6dAL61BPm9FOUN+hB6xhg1XYcz1kHgPI4BHM5TVdd6qbqUOm/AO+
	 gCdVRBWcFmiDtrYSOtDlpyM17v2BTshjr6+zOSh6biveGBu75Dl+To+nHayeeDaJ9lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b2/r8ViU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72ECD606A68B
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2/r8ViU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCD251F000DA;
	Wed, 30 Dec 2026 21:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666009;
	bh=Pr1WtMPYbJva/hZrRXheA1lv8FlhIQFRrXoqaipeTwk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=b2/r8ViURlfEsvqXohUD7E0S2UUMofs7J7R5J374ECGJr5iU5V7sTG2utTaEwZ+i5
	 riKSYrPRE5T79v3yrJrhlumD5AJENZ7SBYQwPdmTSLgyhscx6DTm2JKV0CgboCRf7j
	 z8ZlXs7OlQJVl9OneNBbmjnUdz8U8S6ZEtyeRJpPuoNMgOomKwBZ1ZEYINW4bnocL0
	 6vBL8v6q0bdv0V+celf9wLW2gtDzx5oHIfe2NFR8sleg5U4kBYV4EFtNIWzuw9tvri
	 Es6fk43j+YRlscrPgN44wr99DzMJKXbg3gHhRS8NpE2auya4dUzof9L+VLoSFHs24H
	 raq99+aDA/0Yw==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:13 -0600
Subject: [PATCH v6 02/20] accel: ethosu: Move DMA mode to src/dst struct
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-ethosu-fixes-v6-2-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
In-Reply-To: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

U65 DMA mode is programmed independently for source and destination.
Keep it in each endpoint rather than the global DMA state, in preparation
for separating U65 and U85 transfer-length calculations.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v5:
 - Clarify that independent source/destination mode is specific to U65;
   no code changes.

v2:
 - new patch
---
 drivers/accel/ethosu/ethosu_gem.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index c046aee42687..2b9c98251c94 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -110,6 +110,7 @@ int ethosu_gem_create_with_handle(struct drm_file *file,
 
 struct dma {
 	s8 region;
+	s8 mode;
 	u64 len;
 	u64 offset;
 	s64 stride[2];
@@ -118,7 +119,6 @@ struct dma {
 struct dma_state {
 	u16 size0;
 	u16 size1;
-	s8 mode;
 	struct dma src;
 	struct dma dst;
 };
@@ -171,7 +171,7 @@ static u64 cmd_to_addr(u32 *cmd)
 static u64 dma_length(struct ethosu_validated_cmdstream_info *info,
 		      struct dma_state *dma_st, struct dma *dma)
 {
-	s8 mode = dma_st->mode;
+	s8 mode = dma->mode;
 	u64 len = dma->len;
 
 	if (len == U64_MAX)
@@ -664,13 +664,14 @@ static int ethosu_gem_cmdstream_copy_and_validate(struct drm_device *ddev,
 				st.dma.src.region = -1;
 			else
 				st.dma.src.region = param & 0x7;
-			st.dma.mode = (param >> 9) & 0x3;
+			st.dma.src.mode = (param >> 9) & 0x3;
 			break;
 		case NPU_SET_DMA0_DST_REGION:
 			if (param & 0x100)
 				st.dma.dst.region = -1;
 			else
 				st.dma.dst.region = param & 0x7;
+			st.dma.dst.mode = (param >> 9) & 0x3;
 			break;
 		case NPU_SET_DMA0_SIZE0:
 			st.dma.size0 = param;

-- 
2.53.0

