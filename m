Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753307;
	b=Ggoob1Fk5Wz6alGxcywiUs7XO5YCF6+he1W+1fo6RMB2IqxckuFy9k0qpAhA07OVfve3
	 uBBFZZ7ZnFu5ZEqmDGfi2y9Pw0b6Yd0xy1ws2sdZ0M/RQblR00xCMrfaFGyTpQW21flkX
	 aQfBjtZxK2rrpm8O25vczbEWtmUde5TxpGdicqq5BfidCnviQ+SSqjU84yOk4VNmSsemB
	 RI+v4kiSuGSKcA15/BeO0JrzQlPMGDRuqzKx1NrhfkVQpYX3Eeu24snGrLQ56O2CoJdb8
	 +PLWV5IUUc6Y+JkbTdoisltzFsr1iUqINz8edUwBBK0d6ofGgAvg7kR9ZiZLMuiorLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OyERUUKmNzO+pytxaAZMwKJqzEbj2tUJinW63mHQRd4=;
	b=2a/NUpONv60Yz+FssHxUJe7hVpxXjpsO2i/tNXmLMEKfEpaeXnGlKPz2fPVTd2W5Xbot
	 1Vyf/I0nv85igdiNujjsbyGCNFJMDT1etXECaLgDnRRd1pEQO1G48GAc44fZxBLPws9Hj
	 /EK54M8KzWTvzaoqHqmSnLS04yPFicl0//XYEDPaBCBJTdkYYLAy4IwFoE+4VJAV4oqy7
	 l9e9Sy2WSt7lSR5gMH6UPsPbiaWvGiJAGti3J4naYj/k8WVsU7+uI4R07z4le92LbbVeU
	 2jC2zohRasMGZtEoeMlx8mYr5hQm1l5suxvaLH0AZi/neealY8V0LOShY/HLKgIEvJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6yybnKP;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB0E606A33C
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB0E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6yybnKP
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso522771f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797753305; x=1798358105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OyERUUKmNzO+pytxaAZMwKJqzEbj2tUJinW63mHQRd4=;
        b=H6yybnKPtBDiUAm2nIg5XH8BKOL4/5TF5CU4fIs2jpxe6AjE6IBLIYxvqsYKeE4TuY
         3QNH3HHVGaAAhQ/XO7pq6aAeF4G5iZN69xOjCzByvPxUP/MzKqJ9hi8mexDbRLQ6WXDO
         fWr6uxW5fP+yNGPEjPjy05M+wn/bw0VO4alaQFqJlKo/vnu5ku4cZ3dltMaiECHR0eQy
         pU/QxxnktXb/XVhAyxNWpMUFqRgKvKuidrcGIR9vgNSci0fSk7omIrZWxPQ5/gaW9aSf
         4FJ4qf/JqLbZ7anxB4ciL14eWyXBxwE5sktXOAy8ynoTpNqyOLPVkWKYLD7MOpEIN/Lc
         YbpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797753305; x=1798358105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OyERUUKmNzO+pytxaAZMwKJqzEbj2tUJinW63mHQRd4=;
        b=dHdrhwBTDkEIdiwUfYuSpDNdYPI+Bq32AkObrOm0C4ksiv5xum9i9k2qrR4kttvXsT
         OYaPCD4V6cmWbTYeck82JVD12iwKIQ/s78wMCme1JXieJand7DZcJAUrPdP/8Vw84Fzk
         Vzah5bos9Pt1Wm9J4dWbwi0PdD4m6OktxjxN9Tyh8dQEmWGZMiD7Zjmrd8s2V/S+otm4
         4UzXqymsMaLyC92pPo+/kaydsBSvJgSP92cklHhNqzAkTXJnx60Cp6gIcCg9z4Qsu/kq
         DPmAoLosPK5/F8VYUXowpXq4YQW+EVaXO8YiLRPYHLRXCfCjWookc9Qtkkl1fNyYj8on
         tBZQ==
X-Forwarded-Encrypted: i=1; AL+hErHO0i01cXomoWJPJfu3vCBiH0nHLtskEdR1mYbHHg98CNhxls3F/MvtWHRlvYOai8nxC2XT98yfYO+fjmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuib5nQGKk5G76RwJ2fGsLLjPWm3ydLoJGD3ZRfe9ef3Mz6KLf
	9KFX7DhU+9E3DYw5GQhgr5k0Gtaf8XxhICq8oPGSa43CGwKEBHpoNLxa
X-Gm-Gg: AZFdTZfwv7bIiw3MHMR55smGqUZkSxYdC/XplmHszUib6HSoJL4yW712hvb8OgkwvYB
	m40nVApe+ABxJ/0Qo6dIgnyTqHzdu5ojUFPIbahuBBQixMr+2OgnlLG0027ztJ9aIf0zNuIQmqz
	u7Ark/avJjSZ0q//rXfb/kBfozf7spGKujJlTTkdGSDCT0DySU4UAqApEwQ4AAyoeXKh/lvRkvn
	5Wt6UUJNndLJP2nYTMxRmfmfOJKw+IGlZxJ/PxtSakSd8MTTfHGuhkfkxXV0TcNbtVlzLwV7QeW
	S8/w21GkDAkORo+IQk0mq2hhlq8o9PUWIh7bBW4lqbZPrD1Vd/AGncmMNQIDGU8tCWpYgLNY3tT
	0g2dxvfbWSg3QzAuSFG1eQVXmE53LuuvqZ4uCRAQfR0y9Hd3pvBrWvSZSbwbgyfBm7Hmx6Ybf2q
	ED9AjACBbi6A3+qHNSwX7dwdbL9tH6AEvSXb4gpvMgsQqEs8n8lme211AYN9Bphl3Sr2OoZvcmC
	UO6oZz3/LOndd7VeoF+FjLAWjvEdowF+XT9QqKtG518J9ZTN2kpLq+OWuDQTum76BeuEOuyieJs
	8+hC0j0/tps6dDMkXJLT4DQakxKHSOCLyWnUqlEsv7aAFBsxsY9nEG6VnubKfyE+pxtluJTiz51
	WcbrMt2mcMF22tvnikY7ev9Jqkuh4Pb8IRomVw/gqN2kA2WTR7Gqp/37DZEZqsg==
X-Received: by 2002:a05:6000:40ce:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4eee3e77722mr6659719f8f.33.1797753304842;
        Sat, 19 Dec 2026 23:55:04 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce81dsm8774143f8f.46.2026.12.19.23.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:55:04 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH 1/2] nvme-pci: do not shut the controller down before a hibernation restore
Date: Sun, 20 Dec 2026 07:54:34 +0000
Message-ID: <20261220075435.1269722-2-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
References: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

The boot kernel freezes devices before it jumps to the hibernation
image, and nvme_simple_suspend() requests a normal controller shutdown
there. On a Surface Pro 11 (X1E80100, WD SN740) the platform then reset
itself a few milliseconds later in about one restore out of four, and
the machine cold booted instead of resuming.

Nothing is mounted in the boot kernel, and the image kernel resets the
controller on restore anyway. Only disable the controller in that case.
Freeze and poweroff while creating the image still shut it down.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Why the shutdown notification ends in a platform reset is not
    understood: the PMIC logs a PS_HOLD hard reset with no fault. The same
    shutdown in .freeze while creating the image has not failed.
    
    The drive counts each restore as an unsafe shutdown (SMART
    unsafe_shutdowns +1 per restore). If that is not acceptable I can limit
    this to a quirk.
    
    Tested on a Surface Pro 11, 7.3.9 based kernel, hibernate + restore
    cycles, failure = spontaneous reset during restore:
    - unpatched: 16 of 69
    - shutdown skipped from a kprobe, same boot kernel: 0 of 44
    - an earlier version of this patch (same logic, without the init error
      path): 0 of 29
    Compile tested only on linux-next.

 drivers/nvme/host/pci.c | 39 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 72c95342afeb..8279412cdbd5 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4180,6 +4180,26 @@ static void nvme_remove(struct pci_dev *pdev)
 	nvme_uninit_ctrl(&dev->ctrl);
 }
 
+/*
+ * Set between PM_RESTORE_PREPARE and PM_POST_RESTORE, i.e. while the boot
+ * kernel quiesces devices before jumping to the hibernation image.
+ */
+static bool nvme_pm_restoring;
+
+static int nvme_pm_notify(struct notifier_block *nb, unsigned long event,
+			  void *unused)
+{
+	if (event == PM_RESTORE_PREPARE)
+		nvme_pm_restoring = true;
+	else if (event == PM_POST_RESTORE)
+		nvme_pm_restoring = false;
+	return NOTIFY_OK;
+}
+
+static struct notifier_block nvme_pm_nb = {
+	.notifier_call = nvme_pm_notify,
+};
+
 #ifdef CONFIG_PM_SLEEP
 static int nvme_get_power_state(struct nvme_ctrl *ctrl, u32 *ps)
 {
@@ -4296,7 +4316,12 @@ static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
 
-	return nvme_disable_prepare_reset(ndev, true);
+	/*
+	 * Before a restore the controller is handed over to the image kernel
+	 * within milliseconds and nothing is mounted: disable it, but do not
+	 * request a normal shutdown.
+	 */
+	return nvme_disable_prepare_reset(ndev, !nvme_pm_restoring);
 }
 
 static int nvme_simple_resume(struct device *dev)
@@ -4599,17 +4624,27 @@ static struct pci_driver nvme_driver = {
 
 static int __init nvme_init(void)
 {
+	int ret;
+
 	BUILD_BUG_ON(sizeof(struct nvme_create_cq) != 64);
 	BUILD_BUG_ON(sizeof(struct nvme_create_sq) != 64);
 	BUILD_BUG_ON(sizeof(struct nvme_delete_queue) != 64);
 	BUILD_BUG_ON(IRQ_AFFINITY_MAX_SETS < 2);
 
-	return pci_register_driver(&nvme_driver);
+	ret = register_pm_notifier(&nvme_pm_nb);
+	if (ret)
+		return ret;
+
+	ret = pci_register_driver(&nvme_driver);
+	if (ret)
+		unregister_pm_notifier(&nvme_pm_nb);
+	return ret;
 }
 
 static void __exit nvme_exit(void)
 {
 	pci_unregister_driver(&nvme_driver);
+	unregister_pm_notifier(&nvme_pm_nb);
 	flush_workqueue(nvme_wq);
 	kfree(nvme_pci_quirk_list);
 }
-- 
2.43.0

