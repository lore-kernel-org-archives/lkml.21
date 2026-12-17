Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512643;
	b=TMigv/ZrQDZn16mMbkw/OcBTWp4h8FDTqh4IpPs83wWtcGittz3FIViPXx1uttPmrDpY
	 g7y+zDOmd8FQfT/nZ53AdMk6H10eOf2XlcRfOIH/nkDb+IcLZKvkoMQn11udmxU8G1I6B
	 i3shn5uPZUmG2l160OboN+PmXftbUQVeCqxYfT1/KixVuDLxg1VFXrcHRx96cr2HveHCq
	 hpA1EEPDCdzJW/0vQAnU0pHXr4JNQ+AcF1QXyu0ugZ6O/4fAJcj/N9CWt0AxFuMetUhkO
	 My/rSgEK8fUhpb8wbVpfxWn11W0jVMuErB+RaV5U0LAEckEzfCnfU+ciQlRvGuBJfZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=NHPIG3ObFQTcAJ/77dX4NnVEzZlwWlwwxcn8FFFd4Wk=;
	b=0R3uNgSsVjQhSp4mJGktcreXcW92lrSUT8jVZTeG+PR1oGkZ56Ap99l21U0jwTxTCdI5
	 XpZso1zMgM50rdbfrFyf4xO+7bnXGjbSQnMs4N37Fo2GqDdqikjvimv1AwuLs/1vVl6vS
	 cHjVJrsuxW60gq2MYoOT606RUFYZx7Ai60vC2kTTWrNEu9tnAhdL2+qnWfFPBFJdwfmla
	 xqzhIqjObg8mwsUKi5Bf2tDduTUnw0IYQSjnAeNrroiE8usc/xg0BysxOvP7WYKbNNUhS
	 kkta/TcoaBkjDfGs+MSWasgtLoKVDN8XLuRFG2E8PxpkeoUDcWKhgjAK5Njx9vAfWOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8HrRC0e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C078606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C078606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8HrRC0e
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55ae474103so101835166b.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:04:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512642; cv=none;
        d=google.com; s=arc-20260327;
        b=KbtA815byEydwfxtX629AOsbBA6cOtLbA43DAXAWwjpEyZvdhI5flX1Mro1iyh8RD4
         ZgE878et2m8YTAXyp3Iz7E1I/Z9CXPCIgY3tFN7fKYkOagf1k9UNBvSpRHr7eINM2E7x
         Z4VKZh+Yah7icDyx7VVgsGJyeYjwCEq7AfELrKwGA8qga4Ot9TXnTXQEbC83gMrTYCXE
         l6XUKxcSZROT66/NizwabV7a5MiKorXp8MUfoDUa5xZL3o9DpRY08zhDLtXS57xfojcZ
         z/RI3eXkxwjk8D1eWW+vk9m021w2jhy2Sim/xHOXsC7PFbm3AvErLeF4SSqA6reDKg09
         lr7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=NHPIG3ObFQTcAJ/77dX4NnVEzZlwWlwwxcn8FFFd4Wk=;
        fh=pXHMqe+VKEruCr3WdRreOV7Kng+5emse6Qbwx3TFZjc=;
        b=Zms3NFqi18g3pXcByPi4LsKX4kvEzd0QXyQFzN7FvcPs0Xioyy2F2sVbm0GdiKKB4h
         jYk978IaYDlXKB38dT5fWhLibHyK+ODMCcfAeS3wZDcBzUD/o1BMyMFvEbCLZPphQyZq
         1ouSFcqKTjpWeyRhyuk8t8h/X62iQ+H5ADhCQWJeLUuOizqscspSA1z0wiLwAaKVjSk9
         aNw/4w29g2ZZswAmK/gCHhilZDM3kxZZ7n4KCBTNP4o0YoOxt7ZmFH53mcoHfy1QoEw0
         wow6hwh/WYdmd46TyNfCnkcQD3uDL70d+gAZex3RsjssAvRV6RTrx4DEReh1cQN6jNFC
         X6jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512642; x=1798117442; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHPIG3ObFQTcAJ/77dX4NnVEzZlwWlwwxcn8FFFd4Wk=;
        b=s8HrRC0eSMnlgZJt/yR3xRD13nA3aCODFBS5U1pRZI0NpOLJPahfHKVx3x8IyEB0zT
         MfYOk1m9Yx1jj4i5VRlYxUD6ikONUVeforirMg5UV2Pd0p2OpyolTV4baSV+S9Xk87Te
         hJtBW88mDuAJSe1rJo7H5VzyNqP1UJhsnrHbhsyhfGlcsmw47r5UbVLapnOZE+kOSOcr
         MnFOudSPfZ76dXiwefQxfQ3f7KwO9qTvRcEGmEogSpyKqpBnXfmz4yoOKocAT5VPocjc
         DIFauK5yzynNoKEd30THP8ypkzEypVacE4xjrVIsq1r+pcFrgJO19xWVT+LEWHKxkFln
         x2vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512642; x=1798117442;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NHPIG3ObFQTcAJ/77dX4NnVEzZlwWlwwxcn8FFFd4Wk=;
        b=fUhBoQZkJXOvvR5KEBnh5nxdUyfFvRuCmLedpVIvbq2SvbJqWk0V/rEH5UU9OXz7At
         LoBvklNpyzV5LYtxcTkYlfCakcT8Gnyxx6P2aRk2AW8hDQJei7aF1u2i0ujvvssDzFoG
         RTxj4SwJeVT9z1y9u7/VRb2VOGQd+FpJcxReuVaQf0smLMAbTsXBG3O2lfmMceNp1WhM
         3vd5cTTKgjfVRY8wxqRcqO7qpKvV39GPFxu6ZGa+5yRjKup5L3rhJOC/TLgsfWrcN/TX
         nETLV2kbgUrqYPnUMWilvobaVv2q44HxOz2OwXhZD8OjlunPbrYvaQxWcJIgyYLPTAou
         LNcw==
X-Forwarded-Encrypted: i=1; AL+hErHcvrWAx3I129cD8JOmXYV0GLUH3FgEXC++qJB3Yj9+tGNiBpyfwV2z6gUnFepYpQjLwSGBInUR5hURc1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgdxrMkJrWdawl0fndySRpvkHHMt2QE2b+6gEM1NSh8GuKhf5Y
	8WTc3cEauCWhsVOmnoidNDoobRzuEzH61YHmGO3Hpdx8DtiUOIgpvM07vL3SPOrWvcZhAErxRG9
	4OoHSdHzELEyLhRM+nLk10OIA+FksiN4=
X-Gm-Gg: AZFdTZfYMqyA8f6NX0dX1OlFtG7jRsZ5y4savs7MQkrxz2MXISzNs6zi5R0LbkVy3ak
	+LETAFj1eiA31483zJR4JmcbT2HovmyL+TEIT6je/pujpGMBF7O+pLhQaapzcya/Qx5IKPvwcCF
	lrgryn+nUt4agGi5sfQBl8T9Mcy57NXQuoq6p++reeb9W5OmTWrReVsEvUrnf8vrEyq1Uo8Q+nG
	TemGZO2nU2iCQ4X+E2ZMVNaNG1XqC4GovTBmckujJKTrGvPf7yw3MKaPvvW64Y2P/CK5JBipn+O
	yCvaz0gUZjsA1UjIMV21ZKyIKQLkBDvyIcRzdWXmA7Umsi2N5LYdj0Q4HHb0HqvJmXk84eip8Qs
	+IHG7riX+ytUXxA10SuKye+SFGSyDtgccZUiNcXRreYagLg5ukanpWUjheu8=
X-Received: by 2002:a17:906:4fd0:b0:c52:7613:9b3e with SMTP id
 a640c23a62f3a-c56a35c04bdmr131539566b.18.1797512641327; Thu, 17 Dec 2026
 05:04:01 -0800 (PST)
Received: from 374130946952 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 13:04:00 +0000
Received: from 374130946952 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:39:39 -0500
From: Joshua Warren <joshua.s.warren@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:04:00 +0000
X-Gm-Features: Aa3M54qbUGW-Tiya4oSc3TW7C0PX-rrHDeVXQD9U67v9W3273AfZqvb2mKLlsUY
Message-ID: <CADjP6_BWD0opw9QBK3hANUUzkTG+cvOMJW-LA_FTGGZZiSyRfQ@mail.gmail.com>
Subject: [PATCH net v2] net: atlantic: drop redundant PCI state restore in atl_resume_common
To: sukhdeeps@marvell.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

aq_pm_ops uses generic dev_pm_ops callbacks and relies on the PCI PM core
to save and restore PCI configuration space and power state across sleep.
aq_suspend_common() never calls pci_save_state(), yet atl_resume_common()
unconditionally calls pci_set_power_state(pdev, PCI_D0) and
pci_restore_state(pdev).

If system suspend aborts after dpm_suspend_start() and before
dpm_suspend_noirq() (for example on an early wakeup event, another device
failing suspend, or pm_test=devices), pci_pm_suspend_noirq() never runs
and pci_save_state() has never populated pdev->saved_config_space. Because
pci_restore_state() does not check dev->state_saved, atl_resume_common()
overwrites PCI_COMMAND (clearing PCI_COMMAND_MEMORY and
PCI_COMMAND_MASTER) and the BARs with zeroes before pci_restore_msi_state()
sets DisINTx+, leaving PCI_COMMAND at 0x0400.

The immediately following aq_nic_init() -> hw_atl2_utils_soft_reset() then
writes HW_ATL2_MCP_HOST_REQ_INT_CLR_ADR (BAR0 + 0x0f08) to a
memory-disabled endpoint, triggering an AER Unsupported Request, 0xffffffff
MMIO reads, "atlantic: Boot code hanged", a WARN in aq_a2_fw_deinit(), and
a -ETIMEDOUT (-110) resume failure that leaves the NIC unusable until
driver reload and PCI reset.

On normal resume, thaw, and restore, the PCI PM core already restores D0
and saved config space in pci_pm_resume_noirq(), pci_pm_thaw_noirq(), and
pci_pm_restore_noirq() (and guards the error path in pci_pm_resume() and
pci_pm_restore() with pci_dev->state_saved). Drop the redundant calls from
atl_resume_common().

This issue was observed in production on an Apple M5 Max MacBook Pro
running Linux with a CalDigit Connect 10G Thunderbolt-to-10GbE adapter
driven by atlantic, where it reproduced on every sleep cycle. The fix
was tested on the same hardware and resolves the resume failure.

Fixes: 8aaa112a57c1 ("net: atlantic: refactoring pm logic")
Signed-off-by: Joshua Warren <joshua.s.warren@gmail.com>
---
v2:
  - rebase cleanly onto latest net tree
  - document production discovery and hardware testing in commit message
v1: https://lore.kernel.org/netdev/CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com/

 drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
index 7a4afd25d240..c58cf898647b 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
@@ -399,17 +399,11 @@ static int aq_suspend_common(struct device *dev)

 static int atl_resume_common(struct device *dev)
 {
-	struct pci_dev *pdev = to_pci_dev(dev);
-	struct aq_nic_s *nic;
+	struct aq_nic_s *nic = pci_get_drvdata(to_pci_dev(dev));
 	int ret = 0;

-	nic = pci_get_drvdata(pdev);
-
 	rtnl_lock();

-	pci_set_power_state(pdev, PCI_D0);
-	pci_restore_state(pdev);
-
 	if (netif_running(nic->ndev)) {
 		ret = aq_nic_init(nic);
 		if (ret)

base-commit: 41c6ccdec670217047a390d35c2c86289a7cb470
-- 
2.39.5
