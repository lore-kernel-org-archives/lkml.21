Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048395;
	b=yGpASDLU3Yd2wtahEVarp+qTZdkMU72ski/TUt4sFtAcLzTCq2dDOCtDN2WYLEl9cy9R
	 whVTc3O7o4WDOgGilrrqEXWn1ycsByun8GeGqbRHI5Ch/Eur628kJuPn6VHb8JhteyG5W
	 6cPB9ydz/v/SSCH9lza1mdbBoMbjZZUs7YA9npFSKBXiCDFJVw3cz/a2jcJKKTYpJnqVk
	 TZbdscfhIdGErxkPPO59vC8gHon0IdqNvgQ77ML+/1qGLi41gPcUu8tDa7SWVKBjCCTXx
	 SYMPEKLoyJUwlaT9LWjVxDIV55YS4aHSTBPqTo5+uvGs/H9QSK08eBaDthBd5TG/qqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048395;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CbBAFfRxKJUfuwp7KttzHTHCqLgwaxtZAUtdZLLEbww=;
	b=l69zthzMHz4MkqG6sNF4Yp7qK5wzdpyIsnsqhvy8XrfXUTZaKdjQIqQs3ThUFgPNpgdg
	 OvGuK6JR0RnEO24J6Gct9ZkJF4DTO0QoJ4CxlfEuzDsOQQX0cF5DLbs7cVAANvlG40k5O
	 LbZr70U6HKF6h3ue6qxJ+scI/NR0Dbf2jYefwh44rXLr6meRbXuLJ57d9gob095CAE7a9
	 KuMu+GqgJsUkyOlnwjCszpk27T24RsbiIXUJvUr5Ez5ENFV9zS6wEDuqfGwHydhHI/NfG
	 tt5N2nQ8DzCI6G8UIQksc+87PdlQsYkp7Le+zkF2Bkv00IDnicp7mSQlidpTCBAUEOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=qjrEVxCX;
	arc=none smtp.remote-ip=43.163.128.52
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FDD606A31A;
	Sat, 12 Dec 2026 04:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4FDD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=qjrEVxCX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797048383;
	bh=CbBAFfRxKJUfuwp7KttzHTHCqLgwaxtZAUtdZLLEbww=;
	h=From:To:Cc:Subject:Date;
	b=qjrEVxCXodrkfdCBIXxU++/SHnJrADJIc62rP14V3AuBa/+TD5hFAPBrs1T+v6IPi
	 9tDGeIVevnAsuSmktXEEURGOVZTBzremaiLGEFXVZms4U8zGwxq/8ATE7fCOGlXAiJ
	 xdIkv6yHF9L0JRyh37vwz+lCpoEz/uzHf/jHADDA=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 19514224; Sat, 12 Dec 2026 12:06:21 +0800
X-QQ-mid: xmsmtpt1797048381tgehzxohz
Message-ID: <tencent_93A64591B06178F8E2B27F582059C0187409@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnL9fGEdd9lK7Q6g9DYiWG64nMLlXQJTXzve6f1C5r4C6ksRFPw/s
	 mLDi+m1Fw+FO5M2uj+I5Y9wuAT5ABC86tmXLBDmQgsfsjGZjTHs105HOzdxm6JozLUrdNK68sQHh
	 b4cQ5PlAUh++4SpdkcWf+cxgohAOvpRso5LyUzTK95P2sWMaY6e/X+9oA4r7sb4QQhv9LawG9BSQ
	 NMJFihH3XfYJhKEo9/Dfe+AS7OP9OP/Jp8dczPYbQfUMP3AWlR+43M0XFxROQ4+eeBOfzf4EkPZ5
	 yb0PROoK5mfCIKvyasWE801tcu2ZcECKSjbvoS6MIoCG2CPZGDIHEXmkBugqcvAKBf++6iQ/fQua
	 1CwH0P5cYS9kM+Wo5zsIQJCPyASIacbB5QUcja4OF+/cp7tcaugOYrxwiZmJzwFWkccfWfDeX6w7
	 Gn6Bhk3mas32tleE9CQcZKSsERQRgtFAPpc+Qt4qhkEFr6aQb7JlMOxCCEM+alWYY72TLBQmDZmO
	 y62XfWq/uallYzyGq6+xWnApc3Nv01iQvLLyLCn5mdNVPaGzxFICeFSdPipoPu3P5Q17hDmD22ZZ
	 joFGt9KlrT29x+SM3rFZPlb6ejauM1h+agqyMKx6a9FfktoC1IXUxhUU+BQU6k6G6ZVuo7/ot28l
	 kA/3dX+q2/jTsNPLCC4gpdbBFlGqjGIjD6+0/DmBnVz6ifUBIn+4kJv0VS5WUi5c41EKPk3UiR+9
	 L0S9G/sAyOd8E8Rq66ncXMU7a/QybIGAIvEfTYlUZ7/lQUqkgClfTJ67Q2kZlmORFqrkvxnoeWCv
	 VE41zzmuG36UN2RMdMcSM+iDhFU/7HhPMoR1KHTaszTVr6IFEkECEfRp4CIkclKLqCaB7/FAMBKe
	 wsM+BDqYtdjlwSiT5rFleDZd76QSOQGS8gWbI4HKBHO5U2vkP/FxYgnNveFoDn/j25adOVOIj7hq
	 Du1MYaQ5ez2w6pIbIx2V50SydHqCM8HysfjYH7Bv6XUWvncg6mf6kY4pocNiD6jhkv2cLRfoeM2N
	 8w0+Q4FKWyzKtLU/4k/J7ILlUhcncV/MMPtVRtOISn15dYE1KOjLz7reb4uIM0rxBFHwVlKk4Qvy
	 oqJsQ21Ji+Ct3zjgU=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>
Subject: [PATCH] mailbox: qcom-ipcc: free IRQ before removing its domain
Date: Sat, 12 Dec 2026 04:06:15 +0000
X-OQ-MSGID: <20261212040615.126610-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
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

qcom_ipcc_remove() removes the IRQ domain while the summary IRQ is still
registered. Since the driver uses devm_request_irq(), devres releases
the IRQ only after the driver's remove callback returns.

In the meantime, qcom_ipcc_irq_fn() can pass the stale ipcc->irq_domain
pointer to irq_find_mapping(). This leads to a use-after-free when
__irq_resolve_mapping() reads domain->revmap_size. The device lock held
during removal does not protect this access because the IRQ handler does
not take it.

Call devm_free_irq() before irq_domain_remove() in qcom_ipcc_remove().
This prevents further calls to qcom_ipcc_irq_fn() for this device and
waits for any in-flight handler to finish. A successful probe always
registers the IRQ, so the remove path has a matching devres entry.

Fixes: fa74a0257f45 ("mailbox: Add support for Qualcomm IPCC")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Tested as root on Linux 7.4-rc6 (292ac9b693fa) with KASAN enabled in a
two-vCPU QEMU guest. The test used a synthetic IPCC device and
artificially widened the race window during unbind.

All three runs with the unmodified qcom-ipcc.ko triggered the same KASAN
report. The affected IRQ domain was allocated by qcom_ipcc_probe() and
freed by qcom_ipcc_remove(). Here is an excerpt from one run.

BUG: KASAN: slab-use-after-free in __irq_resolve_mapping+0x84/0x3c0
Read of size 4 at addr ffff8880132bfd18
Call Trace:
 __asan_load4+0x92/0x100
 __irq_resolve_mapping+0x84/0x3c0
 qcom_ipcc_irq_fn+0xe5/0x1c0 [qcom_ipcc]
 __handle_irq_event_percpu+0x1a7/0x6c0
 generic_handle_irq+0x2b/0x40

With only qcom-ipcc.ko replaced by the patched module, one run of the
same test completed without this KASAN report. Testing did not cover
physical Qualcomm hardware, unbind under normal timing, or unprivileged
execution. A reproducer is available privately on request.

 drivers/mailbox/qcom-ipcc.c |    1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mailbox/qcom-ipcc.c b/drivers/mailbox/qcom-ipcc.c
--- a/drivers/mailbox/qcom-ipcc.c
+++ b/drivers/mailbox/qcom-ipcc.c
@@ -343,6 +343,7 @@ static void qcom_ipcc_remove(struct platform_device *pdev)
 {
 	struct qcom_ipcc *ipcc = platform_get_drvdata(pdev);
 
+	devm_free_irq(&pdev->dev, ipcc->irq, ipcc);
 	irq_domain_remove(ipcc->irq_domain);
 }
 

