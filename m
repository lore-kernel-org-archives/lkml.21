Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261918;
	b=zBafRM1cBnVtA3JFCjExE1UqNrOvCqHWua3o1dNx7NMINxVBvw1cnkySArxHdiqowl7Y
	 IWMzCuqx4UMo/qZ/uYBeEazZ4JpxC12fM2ZCTU94RZ89ZhR4NTZPr9BD4txKPHJ0co1lF
	 g0KS3WGshPbAkLz0CjyjoH9DTbzXgjU1i4clMRZ6WcdgOP0U3N80I2lpbZgneHb+zJcPH
	 HL/r+ykogEGqVd7gB7HSjrOMkP7MtxEik0MvPpl62GOFomqCxIxC7UZOp6Pk3iWDQhaD9
	 /mADebMzqwZqY32O4+fBsNkxkmdjpnucuzi21cHcQJNUrFpv41LDaAh6nH9Hbb40cpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261918;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bwp55KRs/GhhDKSqgoz75I0kuefzrfM9lBRBGiLz48A=;
	b=L9xweSnTj2jU0OwIJl9zxKkh2IYwa2c1B2JbCwVAHtD4ESILTg8ZcMeqjuMbRRNez4cu
	 6eA6YoRgWpbDQf/MQU/QFBzBoVRF4matzLYw+zqeiu8eYNLQefxm33MgntrRIUU9u+NeO
	 rvI9G9E8bBmwMGg54ergyqrzxGcWN+X8TkPEnH3wAgyhOLAnUQ6qkIHR2gw7XpAepx4nb
	 1sRhC9N/puQy+8YioKB/Xee8Hn+E13lUFB1CbPI4bXh6wmvFhYDnv4P74jchjWzvxJk5b
	 hcfZi43wflDqOUFIea/9zSt+sGEhpgdLeV7l4UYmJvI5ufcot0NIdhm52+XVR59+18A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IkmiwkcX;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83108606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83108606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IkmiwkcX
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796261915; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=bwp55KRs/GhhDKSqgoz75I0kuefzrfM9lBRBGiLz48A=;
	b=IkmiwkcXThnvIKenWyiHOBvFs1N1+8gB37dxB/oAEzgCLQaDC6s4uxfCQDKMD/LfvI47I39DI9sR70OUr+1/v91/2tbJ4jIP3vJEJ4UshdgskNSRNdIgqStSPoNpQBD+cRE5cAm6eMS6MwQEgOkkYLO2dax3n+65wQUpf8j9UQY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R301e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045133197;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGCLwEV_1796261913;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGCLwEV_1796261913 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 09:38:34 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: andre.przywara@arm.com
Cc: mark.rutland@arm.com,
	lpieralisi@kernel.org,
	sudeep.holla@kernel.org,
	salman.nabi@arm.com,
	vvidwans@nvidia.com,
	nirmoyd@nvidia.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH 3/4] firmware: smccc: lfa: Fix probe and notification rollback
Date: Thu,  3 Dec 2026 09:38:16 +0800
Message-ID: <20261203013817.1215179-4-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
References: <20261102165421.3651202-1-andre.przywara@arm.com>
 <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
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

A successful ACPI or DT notification registration returns zero, so the
existing err != -ENODEV condition tears down the kset and workqueue
before returning success. Only enter teardown for real errors.

Also clean partially created child kobjects on inventory failure and
unregister notification resources before rolling back workqueue state.

Link: https://lore.kernel.org/all/c9f66683-7902-4b5c-9f76-c55b1894ce9c@nvidia.com/
Link: https://lore.kernel.org/all/705b63c3-297a-4bf8-9eb2-b826e280e7da@nvidia.com/
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/smccc/lfa_fw.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa_fw.c
index 1864176f3410..0a3bbf76e5f7 100644
--- a/drivers/firmware/smccc/lfa_fw.c
+++ b/drivers/firmware/smccc/lfa_fw.c
@@ -996,6 +996,8 @@ static int lfa_smccc_probe(struct arm_smccc_device *sdev)
 
 	err = update_fw_components_tree();
 	if (err != 0) {
+		flush_workqueue(fw_comps_update_wq);
+		clean_fw_components_tree();
 		kset_unregister(lfa_kset);
 		destroy_workqueue(fw_comps_update_wq);
 		return err;
@@ -1015,7 +1017,13 @@ static int lfa_smccc_probe(struct arm_smccc_device *sdev)
 	 * An ACPI notification or an interrupt are optional, but we must
 	 * handle errors that occurred during their setup.
 	 */
-	if (err != -ENODEV) {
+	if (err && err != -ENODEV) {
+		if (!acpi_disabled)
+			lfa_remove_acpi(&sdev->dev);
+		if (lfa_irq)
+			devm_free_irq(&sdev->dev, lfa_irq, NULL);
+		flush_workqueue(fw_comps_update_wq);
+		clean_fw_components_tree();
 		kset_unregister(lfa_kset);
 		destroy_workqueue(fw_comps_update_wq);
 		return err;
-- 
2.47.3

