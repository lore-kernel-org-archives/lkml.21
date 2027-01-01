Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=4.193.249.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823906;
	b=JlA59H7pAAs71mmDVJKQx1GUdzwIo+YwuQmT8Tw3Pl51WuqKsyIvg5bpxFYniy4W6X32
	 /xwaIrJgHtpNWj3VVwQl2w4txV0n0vodRCkENjjJFw/Rv74SSXhvnO0Zvz2CaqwQajgwX
	 FXmAIUvgHrS7WCRfGOc61lmZTrOpMjiKSgRCc9kO66zS/mhMpGJBgsv7byZJ/KgqGPOJh
	 +/PY068Uinv6iRGUHJtMZ3ryk2bN4YrcflleoJRA9yIyXvNRXOnv6e1ckDXGMpAEjuW/F
	 2E4Zn9EMqRcKU4IBofDzjfS5zgF2v42sDPH2QhLpctFqdMx1hyEwhVe5zlBoPwFMFtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823906;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=fq5poSL1oCK2BIrZRNldq8wD6a7iGXbF8ug1GP35RwY=;
	b=P+M4zZSaznzCeWba3Xn6aeKDfvtbkdi2coWgVpgDLSQQ6UeTZsLp4611ba3aED0kcM//
	 HaFgNp+gU5BVHTVZ7BWwsZNCnwHltVUD07tK7pzut5B6YbCzuXu+nd2EoCAsAwJrDaBrS
	 vZq58dPkHc4NiIYh5jgD4iKBzYGc2Vi2GvnpI0wv8pALzVEo2vNWr6HsHADuo4kIHRJqC
	 TzRVE57SFq51gA51bNTWGYlsSIFvlkAzkcS40JKhucP72F1KPegRwznVY8Wicfaqa0eiQ
	 9hlew4VcetumIX/86zn70mbb4VFTQV3J8p9wp6IEhog4kUg6pLvN3mKWTd2t+ocfzDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=C8eU35LX;
	arc=none smtp.remote-ip=4.193.249.245
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [4.193.249.245])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A231606A31F;
	Fri,  1 Jan 2027 17:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A231606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=C8eU35LX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=fq5poSL1oCK2BIrZRNldq8wD6a7iGXbF8u
	g1GP35RwY=; b=C8eU35LXj2wUodKEqhy8y7O2Jj/IDU54+Rr1J80ouieUy0//uR
	ODuFvJxCbhhsY+KG0NLUHNGMPpMKtJBqqgaJIfqvNv58qX4QRGXtOGHBN1kDXiKe
	MpS/sWZt4TB6A7oS804cJVHQABR5iA1Np8wDwd7yVv/yNcXo6cLrAkZlA=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQA3vbjV3zdrW6FkAA--.62815S2;
	Sat, 02 Jan 2027 01:18:13 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Liu Haijun <haijun.liu@mediatek.com>,
	Ricardo Martinez <ricardo.martinez@linux.intel.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jinjian Song <jinjian.song@fibocom.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] net: wwan: t7xx: device_lock deadlock between RGU reset and removal (!CONFIG_ACPI)
Date: Sat,  2 Jan 2027 01:18:09 +0800
Message-ID: <20270101171809.14432-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yAQGZQA3vbjV3zdrW6FkAA--.62815S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGF4fXFW8GryxArW3Xr13Jwb_yoW5GFy3pr
	WftFy3tr18Xr1UWr4UZw48CFykWr40kFWUXry0gr1rC395AayIqFy09F48JFyUAas7J3yU
	XFyftr1rZF4qkaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBGb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jr
	ylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Gw
	CF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j
	6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64
	vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_
	Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0x
	vEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07br385UUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQATCWs204CXHwAAsd

Hi maintainers,

A static concurrency/deadlock analysis tool flagged a potential deadlock
in drivers/net/wwan/t7xx/ when CONFIG_ACPI is disabled (inspected on
mainline commit ec4bfec84a86), which we confirmed by manual inspection
and reproduced in QEMU with CONFIG_ACPI=n. Because a complete fix touches
reset serialization, sysfs error reporting, PCI state save/restore, and
ACPI vs non-ACPI behavior, we are reporting the issue first for your
design feedback.

Root Cause & Locking Cycle
--------------------------
Since commit d785ed945de6 ("net: wwan: t7xx: PCIe reset rescan"), PCI
unbind holds device_lock(&pdev->dev) while invoking t7xx_pci_remove(),
which frees the RGU IRQ via free_irq() and waits in __synchronize_irq()
for the threaded handler t7xx_rgu_isr_thread() to exit.

When CONFIG_ACPI is disabled, t7xx_rgu_isr_thread() calls
t7xx_reset_device() -> t7xx_acpi_reset() -> pci_reset_function(), which
attempts to acquire the same device_lock(&pdev->dev) (and the upstream
bridge device lock when a bus reset is selected):

  PCI unbind [holds device_lock(&pdev->dev)]
    -> t7xx_pci_remove()
      -> free_irq() -> __synchronize_irq() [waits for RGU IRQ thread]

  t7xx_rgu_isr_thread() [threaded IRQ]
    -> t7xx_reset_device()
      -> t7xx_acpi_reset() [!CONFIG_ACPI]
        -> pci_reset_function(t7xx_dev->pdev)
          -> device_lock(&pdev->dev) [blocks]

Similarly, a concurrent reset initiated through the t7xx_mode sysfs
attribute can block sysfs_remove_group() during t7xx_pci_remove() while
waiting on device_lock(&pdev->dev).

Controlled QEMU Observation & Scope Limits
------------------------------------------
An out-of-tree module reproduced the deadlock in a 5-vCPU x86_64 SMP
QEMU VM built with CONFIG_ACPI=n (CONFIG_PROVE_LOCKING=y) on
ec4bfec84a86 by simulating a PCI device, selecting PLDR, holding
device_lock(&pdev->dev), waking t7xx_rgu_isr_thread(), waiting 80 ms,
and calling free_irq(). The test thread simulating removal blocked in
__synchronize_irq() while t7xx_rgu_isr_thread() blocked in
pci_reset_function() across our 4.5s watchdog window.

The test covered only the RGU path with CONFIG_ACPI=n. We did not
exercise sysfs reset or a full PCI unbind, run kernel selftests, or
test on physical MediaTek T7xx modem hardware.

Design Question
---------------
How would the maintainers prefer to divide reset serialization, aborting
in-flight resets on removal/shutdown, and PCI state save/restore between
the CONFIG_ACPI=y and CONFIG_ACPI=n paths?

Best regards,
Pei Wang

