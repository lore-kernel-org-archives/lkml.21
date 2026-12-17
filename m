Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536405;
	b=XjArcp6Kjrck27EIqtNBcXCdy2eH8cM+5/4TxkdYq28S0yI71NT4kCkxlcZ0dJ2oeKAw
	 9VktbeNrkgUrwCjjeHP42pzx+57bq7Ujuby68a4yBL/u8JJ4nKY1NHWnzaM4FkDbrXiX1
	 QP8dDFaPGUEQ782xtCzxGrCR21+t0Y04A8ClBnD9rz0DyQvXPG39fLXs2hEl782yhuD0q
	 jR4wzvfx3SwqMIxtFYBCk3KWrADEVTjQTKmLO0VYiKezxyMKrYj0DSrseusZqqUQcPKmB
	 sitQUTFkzq2lynkHby0Yp+nmzbX/5zCpB9cBpP6nfMr6Luq19j274xypJ8Ico/6mAAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SONElifd3YHHY25CPFPJb3AQ6A99A9li/mlTsngNih8=;
	b=L0CSma/PvFDBxRL8Jk0GpHF7dCW7TkBfUIh61qKULsC3NOoiIkaHbcmXFZx4JYmt7iUH
	 x2x78/m5tK1KNLVp33JQHUzazRM3VcJhS20cDui3FJnIDmj9gP17Ok36ys3NBGYNXOiBd
	 ds89A2EMl98KAnTeRBl9vGE7DmPbilAPxvB4VMBje4qAC1j7dBVi331lV2qLn2CBtm4Iz
	 /t5+LHdnsLpOuc29kXte1gkNVBnKjZiwtP84CrHRkNKJoUqLrw6f0v0XWtyKoZEwjUrW1
	 4Bf5MQbbuPQ9vFFu1RWBvXi6HeAsgmPe9uvyqC+IOdWBe/UGEpNFMmuJQUNVFQIhLuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwwALVL4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB72606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwwALVL4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8ABD1F000DA;
	Thu, 17 Dec 2026 19:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536405;
	bh=SONElifd3YHHY25CPFPJb3AQ6A99A9li/mlTsngNih8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SwwALVL4FfVrpt5l104qexuYZg7NupIJUzvs6cHjKAq0KJqNEaDVVhOKdyMhDqRtw
	 /dOvEC60RUF5Io1xG6ixdG4J4IIawVNDM/hl3wiA4WMZWD22ub0MOCiDni+8E6GdLO
	 wIY31NxPBsyVOimGR7R3JQPRPYd5ND6DMl9mQxLeX//riSc1+D7LLq7ZPoXP6lgICU
	 kitrzQdU8+vqO/lri1p8iM27oCJgKLzUXqZgX8gz1kLwuLSvKsokG659SqAMBW5k9l
	 vNaV+a3XiOH5xZwO/EQvoCVPYNVNkFkfSaNDFqN2q6MxCSsomnjOV52G2j252KhV6y
	 h44DBY/GGj26Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Bogendoerfer <tbogendoerfer@suse.de>,
	linux-kernel@vger.kernel.org
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [RESEND 6/6] w1: sgi: Add timeout to sgi_w1_wait() polling loop
Date: Thu, 17 Dec 2026 19:37:47 +0000
Message-ID: <20261217193849.3686613-7-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217193849.3686613-1-lee@kernel.org>
References: <20261217193849.3686613-1-lee@kernel.org>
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

sgi_w1_wait() busy-waits in an unbounded loop until MCR_DONE is set.
If the hardware fails to assert MCR_DONE due to a fault or missing
clock, the CPU hangs indefinitely.

Replace the open-coded loop with readl_poll_timeout_atomic() using a
10 ms timeout, and return 1 (no device present / bus idle) on timeout.

Fixes: 74ded38a8e18 ("w1: add 1-wire master driver for IP block found in SGI ASICs")
Closes: https://sashiko.dev/#/bug/linux-e5c06baa-f504-46e1-80df-e43a94a75fa1
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

Resent rebased onto latest linux-next with Krzysztof Kozlowski's
Reviewed-by tag folded (no functional change).

 drivers/w1/masters/sgi_w1.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/w1/masters/sgi_w1.c b/drivers/w1/masters/sgi_w1.c
index 9777cb4cd188..81db31e51947 100644
--- a/drivers/w1/masters/sgi_w1.c
+++ b/drivers/w1/masters/sgi_w1.c
@@ -6,6 +6,7 @@
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/jiffies.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
@@ -27,10 +28,12 @@ struct sgi_w1_device {
 static u8 sgi_w1_wait(u32 __iomem *mcr)
 {
 	u32 mcr_val;
+	int ret;
 
-	do {
-		mcr_val = readl(mcr);
-	} while (!(mcr_val & MCR_DONE));
+	ret = readl_poll_timeout_atomic(mcr, mcr_val, mcr_val & MCR_DONE,
+					0, 10 * USEC_PER_MSEC);
+	if (ret)
+		return 1;
 
 	return (mcr_val & MCR_RD_DATA) ? 1 : 0;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

