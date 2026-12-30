Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595662;
	b=qtnkNuilayawL4dgACNJ/j0eDaTDpLGFE+2XUfd13LGuuzoD2UPEKJoeV6x90+h3utmS
	 Mj5rrEh6bRqxVVWDhFfAHIZYLTG3aohamJO/1itK/HACANy+k6rsh8oqZrIEozA0XIGDk
	 B1qf7Ld17r+vhFZ5hqa80smKWAvSgl5olxGyxCQGI6e67CtIAhN8B2Qk0KCKHhflvX3mo
	 PP8mc3Ys+TJ8G/SfPHpSCo+XybE5+Ayltb5JawEswH9lghaot7DlWn+7FKXAS/ZidprNI
	 DBlYgDTbDAWB5g2sr/Ducs/iM0L0OCtM7Mq6GEQd0pPvB0Fk5WQ5tQcUSajlBabLyOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595662;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=8y9h5MvtX/DBL5iIHB1CUBl9DAHUVVBR4Abi8KSmIxM=;
	b=BeopBRiOaEVWG4IU0EFw6Upror1OqRB1MYS9wzUZj9cTae2UiLHgjNeTIxDWRrpHH4tt
	 jmV/YtWWt0xxBij8kP81xSCcsLAFJIz+KPzHApuN2PI339SClkEJT4+S1H6tAuQLeq0d3
	 li53O0J7DUNzpEGbypnaDw0JoxvZOgXSiAnndPQEQ9Au3zM1t+4Ft2/tsijYT0HFhFrUr
	 gnWnDT5vX05kNTqnCiSZjRgFilLOEXGP882TWdBNl5bhEtM4Xz3tp/1YexFL+PbiPMZGM
	 Cvyt+Uv5KxR05z83a1OEA7ok9qOwPHSWkvOY6wQ+SPrpUBVpvvC69PpiL5NprY02jfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=UWn8h4iD;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1620606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1620606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=UWn8h4iD
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5579A1780A7;
	Wed, 30 Dec 2026 02:54:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798595658; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=8y9h5MvtX/DBL5iIHB1CUBl9DAHUVVBR4Abi8KSmIxM=;
	b=UWn8h4iDR8npIGv2s9e/NbdNxEpZJaWaW4WaLsSgWt9Q2ecSlVKe2s+H3XzbPdJ2b5CbZU
	ngVxcXXjeqRpX3T/R24ULO6HHkJerTT9sSKAk0Ors18qNa91uu85DDJ8lmhHVRncOxGCms
	1Fs5uQQBrfoq719d2WMCrNU8ZsfiLFSdQUWmPoTtE0JXZt2bwmNVoGcJuWL/faYE7SLrne
	yvAXvlKZNOunY1PGUyWlTWfZxCcyhL4MWmt4ugqBKF652knbEYmuwyq8K+p5Rpp+od6jV7
	KMnVoo9J5JvzMRpw35wF6V3mAtIhhJQbcjQt+p+qEg4xXHFoDDJrDi2Q5hi0qw==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] iommu/sun50i: Restore the registers after system suspend
Date: Wed, 30 Dec 2026 02:54:03 +0100
Message-ID: <20261230015403.2105669-3-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230015403.2105669-1-leow149@lucidmail.xyz>
References: <20261230015403.2105669-1-leow149@lucidmail.xyz>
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
X-Last-TLS-Session-Version: TLSv1.3

On the A133, some IOMMU registers are cleared in system suspend, among
them the interrupt enable and the domain permissions. The driver only
writes them when a domain is attached, so they stay cleared after resume.

A page fault then raises no interrupt, and the master that caused it is
stuck. If that is the display engine, the screen freezes until the next
suspend.

Turn the IOMMU off in suspend and set it up again in resume.

Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
---
 drivers/iommu/sun50i-iommu.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/iommu/sun50i-iommu.c b/drivers/iommu/sun50i-iommu.c
index 14579ae6f..2d0ace757 100644
--- a/drivers/iommu/sun50i-iommu.c
+++ b/drivers/iommu/sun50i-iommu.c
@@ -1086,10 +1086,45 @@ static const struct of_device_id sun50i_iommu_dt[] = {
 };
 MODULE_DEVICE_TABLE(of, sun50i_iommu_dt);
 
+static bool sun50i_iommu_is_enabled(struct sun50i_iommu *iommu)
+{
+	return iommu->domain && iommu->domain != &sun50i_iommu_identity_domain;
+}
+
+/*
+ * The registers may be lost in system suspend. The masters are suspended in the
+ * normal phase, so use the late and early ones.
+ */
+static int sun50i_iommu_suspend_late(struct device *dev)
+{
+	struct sun50i_iommu *iommu = dev_get_drvdata(dev);
+
+	if (sun50i_iommu_is_enabled(iommu))
+		sun50i_iommu_disable(iommu);
+
+	return 0;
+}
+
+static int sun50i_iommu_resume_early(struct device *dev)
+{
+	struct sun50i_iommu *iommu = dev_get_drvdata(dev);
+
+	if (!sun50i_iommu_is_enabled(iommu))
+		return 0;
+
+	return sun50i_iommu_enable(iommu);
+}
+
+static const struct dev_pm_ops sun50i_iommu_pm_ops = {
+	LATE_SYSTEM_SLEEP_PM_OPS(sun50i_iommu_suspend_late,
+				 sun50i_iommu_resume_early)
+};
+
 static struct platform_driver sun50i_iommu_driver = {
 	.driver		= {
 		.name			= "sun50i-iommu",
 		.of_match_table 	= sun50i_iommu_dt,
+		.pm			= pm_sleep_ptr(&sun50i_iommu_pm_ops),
 		.suppress_bind_attrs	= true,
 	}
 };
-- 
2.98.0

