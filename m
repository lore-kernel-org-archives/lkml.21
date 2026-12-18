Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578401;
	b=gTzdJM8QSkrK4pyfaxqZF21R3oyEg7BfSltofBdwSsZbtR4oNL8ynsAs5UqB9LJdT/LC
	 NctlwztHql7ZHbwC0S8KxJ9EF0BwUMBNKo8DDjGkqs2YJJ0KTItpJiGS4nt3DkHhEm7/L
	 dzmO5yEGD+vpscxKqwt2E8vGeO1AErzX0q2KrrPeS4MJ2q0BJDoyNoS4LyhMGlK7zqkvo
	 3guHxUAYZJutYB4Z/eiEtlTh/663e7ajgdI27b8R+zxWJtjIDoiNaEeqi5Jw/NC+NI4/e
	 RioNrUbuKRHn14sed5sDzgYy7GPElN6iJwjI1pL2IcMoVvSxbbEB4/azUzj9RrqXb5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578401;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JkwXqge9nAqNw7gApdl6ML2K3bSJtD4IzZzIzAxwMFA=;
	b=yFTLJy43pSKry7znhZ8gR1O+dq8OFlBgzX0INqBvsqDD0ZYXwJzb8nHTXlPAd0fORITq
	 j/xYSN0mKkj3SGM1nGzn03tuwim3s6Q99XJqErDdtj+asjhgN7V5qmuii0Ro7k6jfnAvu
	 /s2V0LWrRmhxtG2D9H23QmYgGlDOHXPZ5rhni7m+cElvFfaeSB5CtmL5HctgKlK/jk0b2
	 OpubsP+FqPKVfBBMhgntB5gkHFoxsNTHOpb/RntHbJH+9W5V8qWL34TShWJKk4ds7pLZ3
	 A/KnpeQn+Oi/8RwhY0yP/DYMDvv+n8+x/WXjbsYPl13alTC6oANVVjzrZhenU4qc6RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDr+bfts;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3982C606A686;
	Fri, 18 Dec 2026 07:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDr+bfts
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797578400;
	b=ebAJYsKbygrJUQEznWf+P6RZHXG7v/9Y91feao/r57WSAOoKxnOzrYdPOWeVSpuMvgl4
	 ZSvuM/3QM1MrTZALhn1FXT1+Hjf3r9bLeWAX59B7QciZ74eP464tuRnKNfaWNl2VRCj+M
	 v54cAu2NEXxSNhCscKJbAFyEXsdf5obhszIIbh4p6K0h22sKbx3f5J4MBxIxXyIRHdnOB
	 rXALr9mEz/9zKyHyP2NUYBemnbXXGjS8pH2hxPK5+LnK6piFHtIO50x9ohTd0t39PGYyg
	 aJGu3T46JuDhBBAk3YD3Ktuwxy4KW+2guOjOtirxazxhmFUgnIKJZaizcssqhvRS0VA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797578400;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JkwXqge9nAqNw7gApdl6ML2K3bSJtD4IzZzIzAxwMFA=;
	b=Qef7gKCo4A9OzHu8c1O8OPP9goCxQHFcn7JYZKzkuUOEJ9fD0Bgdxk0ESGP20Cdu30Hg
	 Adrymreyrvs3qOazi8wEE9XGGPK7GgmogJPk68y9YJWkClX14HWE0r8MoHXhpIMr88h0f
	 j7iRQeNJMLQKeafppIsWMsIwaUQELpKcl+x7gOKh+RDkjScQSz4v/JA9yiECmL88GbN27
	 5a9dAL3bGPerxqhZN/tzcEp+/0MYW/J/BcPWgD9hQeDU58n+9eiXXKtHP3kFsCtd67Tug
	 TVuRSPD29zn1UTLgVAK+rIjDkCJMH29LkabsqEniuilfCEsoRFn0mtQkg2yu+jYFeEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3DD671F000D9;
	Fri, 18 Dec 2026 07:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578400;
	bh=JkwXqge9nAqNw7gApdl6ML2K3bSJtD4IzZzIzAxwMFA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iDr+bftsQJgpjAFo9whz0SH05Q2JTuKNhA1w1gT6iLAfpUtoh+GGqwb+xWUmQwwNS
	 WKJugWKMOGKwmvMR5WjYfLXoqFeN8+QOi5YRpNVQMbILp2MOi5LN3yybfOmy+xoJ1a
	 g2Ns5Da2b7ZSvKGOMi2iHcCS9Licwt1XpHbaOMvL9THRapM53sWoIZQcAhnCqliFvS
	 XpetoBUkTBzG2STuDj76kSZRw2phlHjaE7we0v788r8+agvid3sWXQrWGRqbCNNVGd
	 QMhYoejvPYWOLnZEaQI0xCXBBhyBcGb2jai9A171vBFKec8jq7rSljtvhBLo5hgRzT
	 sAdRVGIFg7MQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8CFA04965F;
	Fri, 18 Dec 2026 07:19:59 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Fri, 18 Dec 2026 08:20:01 +0100
Subject: [PATCH] soc: qcom: smem: map the RPM message RAM as Device memory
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
Message-Id: <20261218-smem-msgram-device-v1-1-7866eb6a692d@atlr-engineering.com>
X-B4-Tracking: v=1; b=H4sIAKDeJGsC/yWM0QrCMAxFf2Xk2cBaRNRfER/SNN0qtEriRBj7d
 9v5eC73nBVMNIvBdVhB5ZMtP2sDdxiAZ6qTYI6NwY/+5Lw7oxUpWGxSKhibwIIcKIUxpiNdHDT
 xpZLyd4/e7n+2JTyE373UH4FMMChVnvu0N/sG2/YD75SiHZIAAAA=
X-Change-ID: 20261218-smem-msgram-device-cbafb0df4a91
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797578400; l=1961;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=MZqX5ryOrOq8nSYj76ZN8yXZPf1tp7o/mDIBP73NnTE=;
 b=fl4/mZitTa+3J/34lUHeqzAm8R1Qt60LyaC/QBH3qRAhwGPB+R0ZS9JiWvMZ6iSRT+7z+bFDr
 WBVDtTP8oOSDHjv97/pQxoytb1sjr0hYvfkIvOIAEfcT+27eDdmKp95
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

The RPM message RAM (qcom,rpm-msg-ram) has been mapped write-combined
like main SMEM since afd356dfb3a4. On msm8974 an APPS access to it can
hang right after the RPM acks a request that woke it from sleep, and the
SoC warm-resets through PS_HOLD without an oops.

Map it as Device memory, like glink-rpm, rpm-master-stats and the MPM
irqchip already do. Main SMEM stays write-combined.

On a Fairphone 2 driving two RPM regulators back to back, linux-next
reset within 3 minutes; with this patch it ran 13.6 h without a reset.

Fixes: afd356dfb3a4 ("soc: qcom: smem: Use write-combine remap for SMEM")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
afd356dfb3a4 also cites unaligned accesses on arm64. The message RAM
users only do aligned accesses (qcom_smd reads the channel info field
by field and copies the FIFOs with __ioread32_copy()/memcpy_fromio()).
Tested on msm8974 (arm32) only.
---
 drivers/soc/qcom/smem.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
index 78b9d8b9229b..74bf1ceb0b15 100644
--- a/drivers/soc/qcom/smem.c
+++ b/drivers/soc/qcom/smem.c
@@ -1231,9 +1231,9 @@ static int qcom_smem_probe(struct platform_device *pdev)
 		return ret;
 
 	for (i = 1; i < num_regions; i++) {
-		smem->regions[i].virt_base = devm_ioremap_wc(&pdev->dev,
-							     smem->regions[i].aux_base,
-							     smem->regions[i].size);
+		smem->regions[i].virt_base = devm_ioremap(&pdev->dev,
+							  smem->regions[i].aux_base,
+							  smem->regions[i].size);
 		if (!smem->regions[i].virt_base) {
 			dev_err(&pdev->dev, "failed to remap %pa\n", &smem->regions[i].aux_base);
 			return -ENOMEM;

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261218-smem-msgram-device-cbafb0df4a91

Best regards,
--  
Alexandre Rapaille <arapaille@atlr-engineering.com>


