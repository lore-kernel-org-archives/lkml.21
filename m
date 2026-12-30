Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655845;
	b=mbutVkmDtgQEFqtHkertxxMBmqByaixDLxMY0PTWYxWCI931Ns0Ua8T2P5yhMRzDiN9D
	 leF8///cLBWqfv2Gf2ejsAnXyDCFHC3qccxeRZZemeAoyY5bSLNsGdDYhlaSwmb5Eb5gh
	 YJoj6wV1jgo+ohencCZe8aqd7wtj8kkkaQq4MNvLORFDWxR4CdMD3aS7GiOdcJnabKAGj
	 7r4BP9lDadaQKqRrusxDVi6cIakuw0XpObDSNjfNc71zNzFr7FQJw1rBOnjGiNiepxWnp
	 lOq/0NKQOtVVIo/lSAqM2G+5ZOEclIzdw48O0yFpUEab4t92+1DaLf0zb/RWPv53ctQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vsDDLd91zsQ0Fv17mpLVrxhQUh5UrMs8D920NPHeP+c=;
	b=d5jKqRdxGFnl/TDqYFpCpInRGQz5DnHZkIV9oU3JC17COAun2NsnxFjsdyvqJDwyl/t8
	 jAVN/n/WYvXdLpS43p+EymBWDtwQ/ReMafjwK+ZyBSK0ao0g8gpJAWYolhdVuoE9Hb4xl
	 iEWPYyBV5S8xg8UMEb4r9g06Q3+hNsAFvet9x0VzCstXbfrjigS0Ix8NeQTrX8jGDORVP
	 CcdbJj50X6qodA0PRjjOxnPKqo9hfEoPKGzWLbxExyqOZAahlVgnFt9ty9AXAGy6kqWNF
	 TW201cm5wEcz/8b4HRMb9N2eZm/DG0vuvLnOAxxPr0ycWqiLOsgsLYp9OIrGdgozjgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlOXtWlX;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69191606A6B0
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69191606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlOXtWlX
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso64614405e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655844; x=1799260644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vsDDLd91zsQ0Fv17mpLVrxhQUh5UrMs8D920NPHeP+c=;
        b=rlOXtWlXTI6zppd3/v0z0VLGd8CqGz199ek+clacLcXMc9hJaRcFjbSw6z3yp98l5R
         zxrHX6sfln9FdGtcrJwtViR3DmwUsqtJ2l77XT7DK6MP5NEXkNqgoUiFUf5OyZEyO1EX
         Dj/5C5kiIl0YvPZCpNPHzbQqBhqCtz+Z8Z4KrrP/gHJSvu1Jo56+Ym6Ja6JaRhUNPsqc
         EAUoYkeuSsTqWr2/aAN+gjjXp5qvnWiohqHClYgGO85A0KYnXTka66DemJFMH6UgmHmE
         nru0uemOO9ViKtoPM2ttN1Y67qOgV2+NTT+mAeRBbfmXYv9b+xCNuMotUzihDWcE/Wkr
         DihQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655844; x=1799260644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vsDDLd91zsQ0Fv17mpLVrxhQUh5UrMs8D920NPHeP+c=;
        b=Kwh9cVEElGghU9gyjHiKxqzP/h8g4zCLSAWiFb6H0lUiVrKbUwN6QeEOMqXo7DLU3u
         dqdqLqjmko51x+q12BwtfrXlWDxyfEs+7x6xe26C4zAngDG6FC1j4zEb/7oPmjZ9h5JR
         QC6JVqDkU0bjTenwIev9zsM2dNteR3/QuAE4tp8i7rZzHMLxRM/ocK1Zpy2/2+12Gurb
         WTLw8W4vCBeTq75hiJiqA6aQh4NK5Mh7dR2Pli7pv7pCmCFwsCLGVU8ZP6tyrn/4iWyG
         uyQ2BAV7O7ZFvG1W5u9kfKdTiyIN5kk+uTIUxQUdReSKItQQYPxVBu9K51TucvDK1SFM
         GERQ==
X-Forwarded-Encrypted: i=1; AL+hErGXSv3oWgfoOBuu4Dkw64e3IMhsUrbzvdpHGu2kY8VuKi/ZZhzDrN3ftLW83aNjWuEEH7JLBeEUum6nXIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlsV8jjMgeL6qhaEecoOYlYdLkt2TLa2WmKTra652P2MtTy1uK
	CxncHoc0ftnOvX599nGHndv82BAV32NwEcnLyGbmkOmOjU7Nr8GSVAe12jMJU6jp
X-Gm-Gg: AZFdTZdDuBTwPcaPaEDjizNTLaouelakR0NGkwbsbOBR96vweIorgOWS1XE94XiS5l9
	oKwWFSVTMpWQ2PS88QstU6liXOJ+bpB4JqaP9GfhR8KUJBHLAf1ohtWHYMxnEpZTJ6PDICPxaja
	bNxVvfazhKL64LboZkuTqo8NAHmc13GU+r6fFt6Ne/Xiwp+1kAJ7dS7XMOo9vfz35EZuhUeo6Vj
	uTxk/0bzSMvxXpNvntAvDteoxDejYryWXJB19VKuMPlbCFC9w0YVZcRXM+GL8m0wJ4pgC5rBHBH
	ED9YY56wcVMebJBvnSW4OzgvjARAgWyPoQKmSsKpq7+bQXKTc31+B3RilYrEIvW4MuKF4+iEcP6
	mUHnqbzWBGWcnXLpLO8qeul7XNAJk9IRB7bLVBL1+PXLw7u06knuSA+5Dpl2M7cZMDesYKRTNTh
	IO62gmRAxDhHmxtUHfyIwHAeanchKaBMDuu12yNB6lFBE2BEexTFj/zMHCVDVvBeSMc3GiUV5Bd
	ku8lPnuZJq0Y97a6Nd/MS7RchNCa8yL3NDvOCLoOoZZXBhqCiZbFqqVEefwdPYScghjSMYyJiw1
	qgRo7bYD42UrYmmenOqc8krj8niY+hSoLS66vy5/dzXvd0dJl2n/05lNbuXQm6moavL7Et5Xt+z
	lJWxSI3+Ee7cWfjk0VJ/8A1mCpwqukNQ3fVZNSWNgmOTOpI+c6hF7LxUlecWaaq5zrPOJj+cEER
	Bg5/5FRESRXHkavw==
X-Received: by 2002:a05:600c:3b0e:b0:4bf:4458:fe80 with SMTP id 5b1f17b1804b1-4bf445902c7mr41416055e9.26.1798655843800;
        Wed, 30 Dec 2026 10:37:23 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:23 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>
Subject: [PATCH 4/4] PCI: acpiphp: Hold bridge resumed during resource assignment
Date: Wed, 30 Dec 2026 19:37:04 +0100
Message-ID: <20261230183704.20702-5-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230183704.20702-1-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
 <20261230183704.20702-1-loy.christoph@gmail.com>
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

pci_assign_unassigned_bridge_resources(dev) writes the bridge's
window registers via pci_setup_bridge().  Nothing held dev resumed
across that call: acpiphp_check_bridge() only holds a runtime PM
reference on the enclosing bridge, and pci_scan_bridge_extend()
drops its pm_runtime_put(&dev->dev) without marking the device busy.

For a pcieport bridge with bridge_d3 enabled and no added children
yet below it (e.g. a Thunderbolt switch downstream port enumerated
before the NHI behind it appeared), the runtime PM workqueue could
run pci_pm_runtime_suspend() concurrently: snapshot a torn window
into saved_config_space[], or complete while the config writes are
dropped in D3cold, leaving pci_reenable_device() to power the
device to D0 while it is still RPM_SUSPENDED.

Hold dev resumed with pm_runtime_get_sync(&dev->dev) from right
after pci_scan_bridge() returns until the assignment finishes,
covering pcibios_resource_survey_bus() and the assignment itself,
mirroring pciehp_enable_slot().  All callers already hold
pci_lock_rescan_remove(), and runtime resume does not need that
lock, so this cannot deadlock.

Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
 drivers/pci/hotplug/acpiphp_glue.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index 92da652add1..36e00b211d2 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -526,10 +526,18 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 
 		max = pci_scan_bridge(bus, dev, max, 1);
 		if (dev->subordinate) {
+			/*
+			 * Keep dev resumed across the survey and assignment
+			 * below: pci_scan_bridge() dropped its PM reference
+			 * without marking dev busy, and bridge_d3 runtime
+			 * suspend must not race the window programming.
+			 */
+			pm_runtime_get_sync(&dev->dev);
 			pcibios_resource_survey_bus(dev->subordinate);
 			/* Assign the bridge itself, not just devices below it. */
 			if (acpiphp_bridge_needs_assignment(dev))
 				pci_assign_unassigned_bridge_resources(dev);
+			pm_runtime_put(&dev->dev);
 		}
 	}
 }
-- 
2.56.1

