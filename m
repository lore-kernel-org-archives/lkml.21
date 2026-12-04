Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360697;
	b=JlohHAuTB27vLl305SUx4wf5QOAXZ7eZk2CFfTW9lGwrwRhVxXrv6ai6qPriVKmqasaY
	 UDe3YuUUSl8MxzlA3WCH/ApV9qG31oEAhA+FO/Xv64ncnfoNDyQnAoGIEOjg8sb17X+Ae
	 n6+72LH6IyuL3lQrV8dAoUgr4o3mkByaG48jgKlbP2q/bQrFX4IHWRX9BDy0aIdph0j42
	 YWADhuFovWhx+qHCkyTsWNY7Cx02wSjqmzvOlfwrKxbzZa8UWq1teHSkzZNlfUxfSl1XI
	 0huZiciiau5GPgrBdc3qJlBQwp/51AZg0ZvQ8AvKC9mqnC8tinwRDxmb9dfY/Z3ltgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360697;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=5WjiVL3tK6JUI//qUyoqb++GS/UIuQ/Jfj8AFlVaV8s=;
	b=OYDyTJvbOHFifXHzhgJAgjFjzg+QgIcQruzLB/TCACQybsKozKNzQag4yS9HIXRIc0S0
	 IQ02WLZ5JIo222NTNsdbPR5Wk/1p/NPWNyTmkesaHNqzHUxnVvA20TZRtUPDoytjR2tOK
	 eEdhJg+HeEX8hs8lOpAC2x5KrZRcMsGQTsj2j6EwALhIWyzTqv4hIr2ld6EPef+ChCoXD
	 txpGaXQruforQox8/93oTjABXxHDGdBJ83DUHv19UdZIyPNb+1zbE/jtRuBmAiVLxvWGX
	 VIl/mJdLRo8cTE35DO7ENdpaVZQAZvmbTeyfacx7yNgECTX1Nzd+5Ew7dMm4vQcchBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=pvkpaNfA;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58C4B606A334
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C4B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=pvkpaNfA
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id D3AFF20B716E;
	Thu,  3 Dec 2026 21:04:56 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com D3AFF20B716E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796360696;
	bh=5WjiVL3tK6JUI//qUyoqb++GS/UIuQ/Jfj8AFlVaV8s=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=pvkpaNfAFmmfNRVaWje17pk5X+auh06GparXn6uWmDOzYwReyHSPhqllvPrvfaTf2
	 USwlH6lVkC6lj5f0rFoyamuk525F4DvxIcZCdki2UkuhwAEe6ypHvf1EqO1uKCaGOG
	 0B5buTaNvQJsXzvwj6mAEnsHg+3HCGogg8rcGjvo=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	jassisinghbrar@gmail.com,
	michal.simek@amd.com,
	tanmay.shah@amd.com,
	saeed.nowshadi@amd.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com,
	srivatsa@csail.mit.edu,
	jay.buddhabhatti@amd.com,
	gregkh@linuxfoundation.org,
	radheys@amd.com
Subject: [PATCH v3 5/5] soc: xilinx: Remove redundant percpu IRQ disable
Date: Thu,  3 Dec 2026 21:04:53 -0800
Message-ID: <20261204050453.18005-6-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261204050453.18005-1-ptsm@linux.microsoft.com>
References: <20261204050453.18005-1-ptsm@linux.microsoft.com>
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

Removing the registered CPU hotplug state already invokes the teardown
callback on every online CPU disabling the SGI percpu interrupt. The
additional on_each_cpu() is redundant.

Remove xlnx_disable_percpu_irq() and its on_each_cpu() call.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
 drivers/soc/xilinx/xlnx_event_manager.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/soc/xilinx/xlnx_event_manager.c b/drivers/soc/xilinx/xlnx_event_manager.c
index e09a315b65a6..42ec6149d870 100644
--- a/drivers/soc/xilinx/xlnx_event_manager.c
+++ b/drivers/soc/xilinx/xlnx_event_manager.c
@@ -565,11 +565,6 @@ static int xlnx_event_cpuhp_down(unsigned int cpu)
 	return 0;
 }
 
-static void xlnx_disable_percpu_irq(void *data)
-{
-	disable_percpu_irq(virq_sgi);
-}
-
 static int xlnx_event_init_sgi(struct platform_device *pdev)
 {
 	int ret = 0;
@@ -626,8 +621,6 @@ static int xlnx_event_init_sgi(struct platform_device *pdev)
 
 static void xlnx_event_cleanup_sgi(struct platform_device *pdev)
 {
-	on_each_cpu(xlnx_disable_percpu_irq, NULL, 1);
-
 	irq_clear_status_flags(virq_sgi, IRQ_PER_CPU);
 	free_percpu_irq(virq_sgi, &dummy_cpu_number);
 	irq_dispose_mapping(virq_sgi);
-- 
2.49.0

