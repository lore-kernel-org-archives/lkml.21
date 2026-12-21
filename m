Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831933;
	b=hVDdSEBDJNPizTZthrO4h2tZhbd4mIk/RCNSZPi/Zpb4ehlDPJoiZ8XqZV6FsH6yepEa
	 eRoblk8QGRQhJMrL/pUmaRU8GyqHw+0urfA/W33HbKBT7wjw6+BAHafOrx3Tzmd8RZwfM
	 S5roJmf2rAYpj/p9m5sH3aQNrF5dN1J2YxNRjZpttZPQpfeTHW1uaPbS1Zh5xHLFOeGlF
	 dK1W9u7AJgWDQgHLyYqspeE5M7Q0NcYfuNZBaFmvMW1krE66XnHWQ9c2Kxlspp4i803Vv
	 9gpT+GV1S1tzceW70vrtjiqg5jCrkghTq2Oyk1DV/vfQNDdZHQnhTtfer3zeb3LVbQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Jf42gm3tb38Lg5bsigCBtLWCD4/9Cw99mZti5gvnDsc=;
	b=K1k2aXx45iOsWpprXrnKtwg6LwPh1TEWYyweHM4Qu4jxAt3Neq4ncCUwObOunRRF+yCf
	 JPMMPV+TZ75QAtNMjPIpszlYDHGaoX3+sJQ2iI17wn4KHOcaN2wABHC4zcDMjM+StXdNN
	 uV6eyhk/dnbnBehP/RaFgBeGgzsSMaT0NWBBEfdJqQYBQkyDqE4YGlb84x1MRDDixC53r
	 efZoDUsy5d0klu9Xgm+7upTpP77WHesRLsopoI/co2pII/4kbnAlTObDreCvar7OxM1Zg
	 /hnRqHCEf9jWvSln97BLs1ZADL0ARPbpjOUbHY7WyRroKMDtaqnKuyvP2pKHqZar1JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dn9XZ6L6;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01407606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01407606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dn9XZ6L6
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-86656924352so286818a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797831931; x=1798436731; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Jf42gm3tb38Lg5bsigCBtLWCD4/9Cw99mZti5gvnDsc=;
        b=Dn9XZ6L6El+FyRr42eYYDbXRZJK1DMPUO242KwM/ooUKoP8UaDIuY+EgRyXF/zX7XW
         CsKHJJrHG1TkY8FOU1SXouXrTt9CFAd7QGt7c8mt86GKxvaCUXFSJ4QaVVfQ4t0N5meo
         GSw64qP3M6qKqwl4f9tyKAz1Nh55NUgh++NYdcOs5qaodUDcUkh6Rr7aplfC0TRBsXlE
         6acHqulu0snRy35LVrc0bsKLW/1XS40EPQ3EUmUmVgpNlWS4UDmYlp5G5GBWLALOW9hn
         M2qc6b5JmVoxc37750C9Ubzeg2nyPyR08QQCeK4D2y0Ml7EeYjW2K7jxYoT/YdjiZCGw
         aeXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797831931; x=1798436731;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jf42gm3tb38Lg5bsigCBtLWCD4/9Cw99mZti5gvnDsc=;
        b=EqP2YpN4cyTsxNzDwBevt0Oub+P23KIRVgwqsv3WY9wpRHZWVZYPc7VFJjSTag2oqL
         eM8ubDeQtlBbQAZgAjf5IRcjgWmWalr1Wn8+fVh3nwQ4/6mKMEo9tPbaIJIlbido4DXH
         h57Rwd1DHhlT6KbipdXAdWSL+1nxIdYobDfCtbhsiUsSyn7SA5CHurj8iQXpFc8xHeYy
         ynH1USukWG0kp2d0t+dEJWmzPR589lR80Bl+TmNJtasGpMS9YQw3dCJOc2/ntwI4U8xk
         LoINErqY4XsWrZzOGohneS6IRgJ0SiQKprPIVQpZr6yGckKwSrrjyceiO3B2itUhaE3M
         E4zQ==
X-Forwarded-Encrypted: i=1; AL+hErH86CEkBTtCm6SVs1CNGegIlDKHVWj8kTLdwy06BzZy7u8b/7kYvG1n3uqfNh5S9f28hLGETC1Vu+g63xo=@vger.kernel.org
X-Gm-Message-State: AB4q+uErhGfJ28dWVPGJT9DcI0DLpd/uc1GOyHxqyXb8dAOaz9zeQ4ti
	Tk5QDYXrcIAbLdpVgXBd3vji7HvbJD32pZl2qzk2DCpas1div3Q7Ne7z
X-Gm-Gg: AZFdTZc1AfLualCfI8izlMwKXVA1pdTUhqltXYx+NY4wtf83FqLvk9cmnhE72RkLDQJ
	T+97+DztwaQnECBjhqjvgo8nrVCsSIQ2uOnR1wcKdCYv6UPn6IPoxHkkIRAuZ7srp+EMHgoCzGp
	0Yl4ImNKcs42t7+AQnVk+L6LSRLuSYXRlPe7gJKCaU38sYdH1FFkVKG6FilrDf6WAztbU0bXuQX
	eDX5I28g1funo97W0+LeA1pDpOjWGaFaoX5zb16QrUv1qm8upMq7hjRTb3h2QWXK7c/3z+GJscG
	/GHe/aqWXfFxWgddb611pEsicBSDGbVEVVkNlnT+AdEAcTlDx+lj2bvxb832OKtzBc5cMDWCxv0
	AM/zKuM0gitTfWyheHOMpChOaAeplG38xz00ei+1ETsO3uUc26YoPXjSVmnhVZzimbEjK3GsR7L
	nlW9GF8zMEQaBg2xsNWNv4X76ZeVhFQOlVNw7KyK1dPVXq5P9kMuGxWHTgY343ojLobufZO/Pcf
	gCsG2uMoL8mauqsih5VFWoQayziP4r9yjQc+QEWCeXwPySGyeTJ8dkGo2FlIBVLgoNcpsp/Qztu
	YYdvS8m8NDCVHZyIh1EBBXJhczlFsCxh2/a9qyMxqpHr6wFL9FKqmBjjog==
X-Received: by 2002:a05:6830:230f:b0:862:c6cb:2e09 with SMTP id 46e09a7af769-8664e8c5286mr4442397a34.13.1797831930882;
        Sun, 20 Dec 2026 21:45:30 -0800 (PST)
Received: from [192.168.0.118] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866537172e9sm5729664a34.2.2026.12.20.21.45.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:45:29 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Sun, 20 Dec 2026 23:45:24 -0600
Subject: [PATCH v3] PCI: Clear stale PME Status on AMD Phoenix Root Ports
 on resume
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-clear-root-pme-d3cold-v3-1-33c1e56f44af@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQqDMBBA0auEWTslk0Sbuuo9SheajBrQRqJIi
 3j3olDoptDtX7y/wsQp8ASlWCHxEqYQH1AKnQlwXfVoGYOHUoCSqiBFBbqeq4QpxhnHgdFrF3u
 PrrGXWrqc80JDJmBM3ITn4d7umYAuTHNMr2Oz0F4/4vmHuBASOt1YZWprtJHXdqhCf3JxgF1c1
 F+KQkJJVpKhmjyrb2Xbtjdbwp39AAEAAA==
X-Change-ID: 20261216-clear-root-pme-d3cold-cf89b0c5e563
To: Bjorn Helgaas <bhelgaas@google.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Priyank Rathod <rathodpriyank@google.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>, 
 Lyude Paul <lyude.paul@maintainer.cc>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>, 
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, stable@vger.kernel.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797831927; l=4467;
 i=ryanbrue.dev@gmail.com; s=20261217; h=from:subject:message-id;
 bh=rpsvDLXtvCHiREMEd0ERhNzZogt+xCymVMmqpm2gK94=;
 b=wptK0eBZySVXSLfLAvV70m5Rx62ilCQyIfSkRmHHzXmpYN0GUAYjizG40ZTOe8KJQ7wo5o897
 iFYg+U9gPRjDlX0J+fodBa9RLMrbW6aebnjPoCBrWQUoj2Zv/kAp4dc
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=lHwLMCz2WUWpOw8xFJojfw46M6Y4vlnANWryXC4RZFw=

On some Lenovo Legion and LOQ laptops, powering up the Nvidia GPU's Root
Port (AMD Phoenix GPP Bridge) from D3cold sets its PME Status, with the
port itself as the requester, and sometimes another such PME pending
behind it. No interrupt is raised, so nothing clears it. The next runtime
suspend then triggers a wakeup right away, and the GPU never stays in
D3cold again.

Add a resume quirk that clears these PMEs, waiting for pending ones, up to
a bound. PMEs from other devices are left to the PME driver.

Link: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
This replaces the broken-GPE quirk I sent as v4 [1]. The GPE isn't really
broken: it fires because the GPU's Root Port still has PME Status set from
powering up. I don't know why the port does this.

Tested on a Legion 16APH8 (RTX 4060 Mobile, Nvidia's open driver), on
v7.4-rc7:
- The GPU stays in D3cold after being woken, including across three
  s2idle suspends.
- Disabling the quirk brings the problem back.
- Clearing PME Status only once isn't enough when another PME is pending.
- HDMI hotplug wakes the GPU and it returns to D3cold (tested with v2).

The other models from v4 are untested and may use a different Root Port.
If yours is affected, please send "lspci -nn".

The quirk only clears PMEs the port signals for itself, and leaves others
to the PME driver. It doesn't take the PME driver's lock; at worst, a real
PME arriving during resume is delayed until the device resends it.

The investigation and patch were done with the help of an LLM. Tested-bys
from other Legion/LOQ owners are welcome.

[1] https://patch.msgid.link/20261110-broken-gpe-legion-v4-1-3668ce0c2efd@gmail.com
---
Changes in v3:
- Resume quirk for the AMD Phoenix Root Port instead of a PME driver
  change (Krishna)
- Clear only the port's own PMEs, waiting for pending ones, and leave the
  rest to the PME driver (Priyank, Sashiko)
- Link to v2: https://lore.kernel.org/r/20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com

Changes in v2:
- Clear PME Status directly instead of queueing the work item, which also
  avoids the suspend and pme_poll issues found by Sashiko (Priyank)
- Check conventional PCI devices below the port after clearing (Priyank)
- Link to v1: https://patch.msgid.link/20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com
---
 drivers/pci/quirks.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 4a02fc80755d..909570597f74 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -6370,6 +6370,46 @@ static void pci_fixup_no_msi_no_pme(struct pci_dev *dev)
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_PERICOM, 0x400e, pci_fixup_no_msi_no_pme);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_PERICOM, 0x400f, pci_fixup_no_msi_no_pme);
 
+/*
+ * Device [1022:14ed]
+ * When powered up from D3cold, the Root Port sets PME Status with its own
+ * Requester ID, sometimes with another such PME pending, and without an
+ * interrupt.  Nothing clears it, so the next runtime suspend wakes the port
+ * right away.  Clear those PMEs on resume, and leave others to the PME driver.
+ */
+#define STALE_ROOT_PME_TRIES	16
+
+static void pci_fixup_stale_root_pme(struct pci_dev *dev)
+{
+	u32 rtsta;
+	int i;
+
+	if (pci_pcie_type(dev) != PCI_EXP_TYPE_ROOT_PORT)
+		return;
+
+	for (i = 0; ; i++) {
+		pcie_capability_read_dword(dev, PCI_EXP_RTSTA, &rtsta);
+		if (PCI_POSSIBLE_ERROR(rtsta) ||
+		    !(rtsta & (PCI_EXP_RTSTA_PME | PCI_EXP_RTSTA_PENDING)))
+			return;
+
+		if ((rtsta & PCI_EXP_RTSTA_PME) &&
+		    FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) != pci_dev_id(dev))
+			return;
+
+		if (i == STALE_ROOT_PME_TRIES)
+			break;
+
+		if (rtsta & PCI_EXP_RTSTA_PME)
+			pcie_clear_root_pme_status(dev);
+		else
+			usleep_range(10, 20);
+	}
+
+	pci_dbg(dev, "Gave up clearing stale PMEs (%#010x)\n", rtsta);
+}
+DECLARE_PCI_FIXUP_RESUME(PCI_VENDOR_ID_AMD, 0x14ed, pci_fixup_stale_root_pme);
+
 static void apex_pci_fixup_class(struct pci_dev *pdev)
 {
 	pdev->class = (PCI_CLASS_SYSTEM_OTHER << 8) | pdev->class;

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261216-clear-root-pme-d3cold-cf89b0c5e563

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

