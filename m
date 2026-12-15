Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343292;
	b=EBmBbIFGiCAzBxilzPTrvfbhDH+YkaxMFj2PPOF+z6lEANzdsgK1ukihMWdtjcfUypoR
	 JPqTanwi8DDdlCKJJ9SaMb305ieqWlacPFEQv25z2+qHyfr4HNx7AGAcqMDAEXWdxS69i
	 mvgZvFS7EyysDnSxYzvXwoBVIWl+oYPm8DT9VtJDjAOzXbszTApBdotf6Q7VAV5+2OgN8
	 YHWDXDwrEyuQ1tUH7FmT5CO5KyjeXX4fbPXjQzamq6G+ptxQOZ2C3pBW/gs4oIIhNoIs0
	 aLePe3tEQ5u7vL/lBrhKaXtoBcErGaT4XyTFhpX+iRyKgiBqv8FiGnGs1OK9zxknPhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343292;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kWRcbqZsI0EOquu26WdB1kRK4vr4+Z43ATSw15bgZ28=;
	b=EnBZPsSS9vGl6Jg+pVut52prfbRB3opuKKL5U2cqhDSxkmjNIUem7PtPAB6z+AfgAEFj
	 EmX8fm52zX1oKdQz2dcuGZ9CkEDEHMNxGtr3UulVs+oIM/jUQzHAiRPCly0r13CvDEWeh
	 z7L1KPnLsRNUUuwJbZEXiLApNX/01b0xz55jvgquA3IopMysmPZqsHxg9gN3JvbDmx7w+
	 kX69S4khqrpFxHqx+DxWy1mqC+sw2Wq77Du8r2tB9zTuLGU72xvem9P+RWNzEPS1p4tch
	 O2Yyrn08jH1gaHJN8jaxcTBotDt5/k8KZH6OtwKqFP75S0ZQtReOJymP77lFP6UahAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BBB7tgk4;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B666A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B666A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BBB7tgk4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=kWRcbqZsI0EOquu26WdB1kRK4vr4+Z43ATSw15bgZ28=;
	b=BBB7tgk4qMvK8T6HQ5xXOlbUJemJ3xGnYgKhT82f/Sox43vFGQSnteQfll5tPk
	DgNv2QvmCadzVUSQ3OhhD+KkXosU7OvFOgHThIWdzDz8gs8ighcVT+l/WJAfpfnJ
	9SpGBjxcz5JQDCOX89zFnm5rBwpuS0XkvWEXmsk6kLo00=
From: Chaosheng Qu <quchaosheng000406@163.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] regulator: core: report suspend states correctly
Date: Tue, 15 Dec 2026 22:01:13 +0800
Message-ID: <1797343273.110868.107083561148464@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3dygpSCFr9OykOw--.43057S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxCFyDKry7AryUKryUWF4rXwb_yoW5XrWkpa
	98JFya9rWkAF9Yyw47C39rt3s8W3y8K3yxArZ7Kwn3u3W5JFs3GrnrJry3ZF48Cr97Arya
	yFn7Aws5Ca10qF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UQ4SwUUUUU=
X-CM-SenderInfo: xtxfxtprvkv0bjqqikiqw6il2tof0z/xtbC5As-tGshSCuPwwAA3B

suspend_mem_state, suspend_disk_state and suspend_standby_state are
printed with regulator_print_state(), which interprets its argument as
the regulator's on/off state.  The suspend state values are not that:
DO_NOTHING_IN_SUSPEND is 0, DISABLE_IN_SUSPEND is 1 and
ENABLE_IN_SUSPEND is 2, so a "do nothing" suspend configuration is
reported as "disabled" and a disabled one as "enabled".

The suspend state values became 0/1/2 in commit 3edd79cf5a44
("regulator: Fix 'do-nothing' value for regulators without suspend
state"), which made the shared printer wrong.  Map the three suspend
states to the strings the ABI documents (enabled, disabled, unknown),
with DO_NOTHING reported as unknown as it was before.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=220792
Signed-off-by: Chaosheng Qu <quchaosheng000406@163.com>
---
 drivers/regulator/core.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 6a4008f387b5..e3680dd0a04f 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -677,6 +677,19 @@ static ssize_t regulator_print_state(char *buf, int state)
 		return sprintf(buf, "unknown\n");
 }
 
+static ssize_t regulator_print_suspend_state(char *buf, int state)
+{
+	switch (state) {
+	case ENABLE_IN_SUSPEND:
+		return sprintf(buf, "enabled\n");
+	case DISABLE_IN_SUSPEND:
+		return sprintf(buf, "disabled\n");
+	case DO_NOTHING_IN_SUSPEND:
+	default:
+		return sprintf(buf, "unknown\n");
+	}
+}
+
 static ssize_t state_show(struct device *dev,
 			  struct device_attribute *attr, char *buf)
 {
@@ -888,7 +901,7 @@ static ssize_t suspend_mem_state_show(struct device *dev,
 {
 	struct regulator_dev *rdev = dev_get_drvdata(dev);
 
-	return regulator_print_state(buf,
+	return regulator_print_suspend_state(buf,
 			rdev->constraints->state_mem.enabled);
 }
 static DEVICE_ATTR_RO(suspend_mem_state);
@@ -898,7 +911,7 @@ static ssize_t suspend_disk_state_show(struct device *dev,
 {
 	struct regulator_dev *rdev = dev_get_drvdata(dev);
 
-	return regulator_print_state(buf,
+	return regulator_print_suspend_state(buf,
 			rdev->constraints->state_disk.enabled);
 }
 static DEVICE_ATTR_RO(suspend_disk_state);
@@ -908,7 +921,7 @@ static ssize_t suspend_standby_state_show(struct device *dev,
 {
 	struct regulator_dev *rdev = dev_get_drvdata(dev);
 
-	return regulator_print_state(buf,
+	return regulator_print_suspend_state(buf,
 			rdev->constraints->state_standby.enabled);
 }
 static DEVICE_ATTR_RO(suspend_standby_state);
-- 
2.43.0


