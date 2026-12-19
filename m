Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660007;
	b=OeUjuz/LhkwRk7mUAUQknM1ji06CrdiuT1W+Zo/dPc9xchpwELYkwlJcopBUxnZEVdPh
	 rOsyZHRtzDpKa8VAjQuqfDqeDxA51kQI6MNTs4kHyvFJutPfWv+EoccscNJuJKt+Ns0NP
	 bM++HoKvfZwgmdkk6sYLWGpHeQ7Kp60WC37iV6zJB3a7nhGE2qAr/QszhCPUpNnNVOSDa
	 zf4zESamd3V4ifEAkL+96MFgxIy0LXprg+pY+f5mldeS/1FiatAzfA4+1jfBRKXCKlaxM
	 5mcglhM+YhhOgThmtb+NBtAyTjbWbJDraAz1wFrN818d/3YfARjm3ZCSlRePfFaz99w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NuAYQN4DoMxiFbPoxHY9fTBvllhBAST8Js/edyBmIxA=;
	b=h4Y1Zv9uE0pjXqS8cVBxakBtKVUpbMG3Zd4TgmaoQN1hAbQIuwyS3Of+eNKmm4sbXmV+
	 G0RMhb2ip56WAyVXEmWDW6r4j0TWAr73Rqtdg33nNElMOD+VDe8qs561sgMKbwU6iZr+z
	 4CI75SSabcOE2jgWj3bsfuHsRIPAf+hRZ9UroUgrVDNTW/cbyS4cC5Y7Za7qc1hJcKpEm
	 WyXbucxiBtchWy+VUBm0n1b3PzzQScI81wer86BuyHRFX+UQmJzrs93gUQDnqEfM0xTGE
	 +sR6/PGRpCMf9qC404wL5fvJBz5z3KXVJmCDqQsIz34ge3feq7d0yR8o1VB4K/uoAUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xMNJXZDH;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FA1606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75FA1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xMNJXZDH
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c567956a12fso477922566b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660006; x=1798264806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NuAYQN4DoMxiFbPoxHY9fTBvllhBAST8Js/edyBmIxA=;
        b=xMNJXZDHxox53GEsy+XeZ742wAZU45NEsUVaafNlIIYSeL48I2lF8RHLwnSKX5TfjO
         HPNpD0oAMIDW4y1OGckC0FxI8sFwsgv9z7VEA5wjgsGR7z3hvQX6gXgGZWQKVU4u2Sqo
         22XQ27K5XkM+OflQGCu0JISvpVyX3Ev59Fb9mralN/0HFk4G4m/oobzT41On7GeumeSs
         YpQ+STjFEUGP8Akfn4jEz1yySx+8R/RoBQkQMNUtFAyuiuH/l89hvPFgI1O145lAektj
         Qt9tcIR0CgrZ6c65WIoLclRkVyi5LplXvlqhHrN2ABhJ2IpRDZJ11m0drH0mWSeoEqG9
         pVfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660006; x=1798264806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NuAYQN4DoMxiFbPoxHY9fTBvllhBAST8Js/edyBmIxA=;
        b=LpTNG7Venyi4th1dk1TYQpA9PI82r9z2zwqPr8tTD+kJuAYMuyyQRTBxul+iYAsbhs
         ujTaX3NGb/IeNvuHY1EuHOYKhTqGslZ52rEt+NXyTrbMnimc1wX7iXI4Om2QnYyIP681
         WnEudkahiuhE84V3u5ytK0XHF3WM5RR7nhpXiEnZZ9eops6RvfiEJRtZ/OX5YiYpXC2i
         raU/rTmgNGH7rN1G/deSf/YZa1jje13JwUhjxBs1YHh+CkmY8rgWztwplxzEIe0gUarA
         t9mRRQpCuB3XSN5Cyu38v3AJeZQR3/upiUztKauQbAmR+Yg8XIB/J/lBhBAwTrYAga3Z
         Phcg==
X-Forwarded-Encrypted: i=1; AL+hErF4QVLx768eiUvsrQ4PpPHkThzn4H/C/PIrF8FE5uI51Ht7CnfKgqyDjoNwJ6oCyl5u3nbUpddMwZu5pVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkn5IlW5at4d6kiqUnQW3zDADDLcRWW79++15rDEKJNg9qkW/P
	E4wGf4tZJnJrHdW96o5I8jN5d4xaFU43vGXbEccVvhRRyiEMLobO/yragtt0pGp0MQ==
X-Gm-Gg: AZFdTZeWUl7ZHY2Fw6IMp+dhpkIsr7y41M04xn3Mc3IQTIoInsKZT7GCJ0LoigEqigs
	Iu4Q6UJ967JD5bMMXak1MG2GlrNxD4wWsaFo1n+/c/27EQ7Mfu+x+NSW2jeddoreYU8jJbgJ4Ti
	szoL8u3KtM2BIKCJ40dtwBU0qUIN1upf2yjQooHzf7T1GvADUgGklI2pXyvv42qrMgYJ2TEVQoZ
	A8LmpywkXjA8N6J40qTgYQ9UQS6AN3dX1hcOXZVkNS1gJ31sz1+xQBwW5944nyK01TYKvNUJHSo
	C1FBfZsXuHmvBWpNw1j7WE53t4PAcbyTvaOkMxi/qmbk47c+srmOvW/T6S1pOMpVnJf7Ef1Mylx
	AnuSLoYnEX9u3u89m28EOdBR1HR1cPAyCw8dVQzrsSiQJpZFMftGUUyWV/CcO7nR98y8PqtSNji
	upmwBKPD1qQ01jVTK6wn5bZPB7cf9av55PCwfnvEZMK1Tt1ZmTzEOPqUMh7F+C1k72q3/3avlcb
	fJQCm2hauTN5B4iw9GGCY8ee74zlPihTkGQ76/KyB5c0aNWNY3WDFZCPOLdqcPPt+rcoUNCpCVm
	5Hod2Y/eK/jel9wWFTZ7YIvEzvIrodBtPRmj5o0WThxNXgdQeTYEyPKjJada+bbJIJLC/bXPq+g
	3N7s4K0l2EObE/J46AFYAo9h9eefWW5T707kIjFsNgv9SQGDQwJYf5GQ0b8WlLsFkrHklzLENFF
	de9UKQu6ynHCeMqPlbKbXg9OmS2VK93C8Qny3QeVR21878ZQR4EbuBOb0ghz7tOBsPTauSH0Ngi
	l7RAzmrnd+9pGz4SCTSZnjvwCImYQd8YzVbNP1niXj4t8o7Dl3wppN9kOCC0EsXItt7LYXzzMXb
	228q44YJhqKX2aqHprq+Huwl1SYfKNRKWGybYj1PBKfRf6Rap6fNGvE=
X-Received: by 2002:a17:907:3fa4:b0:c55:a19e:e2b9 with SMTP id a640c23a62f3a-c599c69a67amr26387966b.24.1797660005793;
        Fri, 18 Dec 2026 22:00:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 04/15] wifi: ath11k: cancel the restart work on PCI removal and shutdown
Date: Sat, 19 Dec 2026 06:59:45 +0100
Message-ID: <20261219055956.3803827-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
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

ath11k_qmi_driver_event_work() queues restart_work when the firmware
reports FW_INIT_DONE after a crash. ath11k_ahb_remove_prepare() cancels
it, but ath11k_pci_remove() cancels only reset_work and dump_work, and
the QMI event work runs until ath11k_qmi_deinit_service(), after
ath11k_core_deinit(). A restart work queued before or during the removal
then runs ath11k_core_reconfigure_on_crash() and the mac80211 restart
against radios ath11k_core_deinit() has destroyed, or is drained by
destroy_workqueue() in ath11k_core_free(). ath11k_pci_shutdown() cancels
the same two works only, so a restart work there brings the device back
up while or after ath11k_pci_power_down() powers it down.

Cancel the QMI event work, which does nothing once
ATH11K_FLAG_UNREGISTERING is set, and then the restart work, in both,
before ath11k_core_deinit() and ath11k_pci_power_down().

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index 2668472fda192..bcbbac096003d 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -1200,6 +1200,12 @@ static void ath11k_pci_remove(struct pci_dev *pdev)
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
+	/*
+	 * The QMI event work queues the restart work, and does nothing once
+	 * ATH11K_FLAG_UNREGISTERING is set.
+	 */
+	cancel_work_sync(&ab->qmi.event_work);
+	cancel_work_sync(&ab->restart_work);
 	ath11k_core_deinit(ab);
 
 qmi_fail:
@@ -1228,6 +1234,8 @@ static void ath11k_pci_shutdown(struct pci_dev *pdev)
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
+	cancel_work_sync(&ab->qmi.event_work);
+	cancel_work_sync(&ab->restart_work);
 
 	ath11k_pci_power_down(ab, false);
 }
-- 
2.53.0

