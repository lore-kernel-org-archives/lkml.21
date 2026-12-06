Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598282;
	b=MtgzIeHs4cLVQd2BrRHx3Xp2yH9Ivk/3hCNLrR3foEyREeJqCvRahsklSFewW4Nw2MWY
	 HQ5WfgAbQDC9hdT2vwYEeV7KKkn7z5YT9+wKCPZOIkq9tRJiSg2CjRjIFCv5l79/G+aev
	 LcN2zobWEbvXhjxHaL6VCi8H0rkmrRFe3pk83YhnNa2/xxU8zvlHOgz4Ws9z38R3ba/S7
	 n1lm4vjVhnNuWjAFQo6zqT/MCDI32IR2WF6WRn8XDxe1Iwp5BLPmq4UeSBj1ruR984tLc
	 ganbHBnat6UgUIH5MVaGOWnNycU5C8DVX1UjfKoH16Wa60cFcHp8AO6YnI9tb1rt21g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eR8F4W3wZKD42mV2TPiRTyWYnXbwQ96l2CtFnmmbiDI=;
	b=sqPTP/4e0EnJ6eKFkcqy+2tAd1aZ14eWK2CpXuNg8q9sgsIe77SYawOHtCQLRXmrYkpf
	 /fxUodqiBa5L3WjAcMnKjjJc7hWBTlMM/U/9SmnewGV6OJ0FPsdUkVbq96BhYgfJnyUPZ
	 DGnwsmhjLqZB1uWy6zwgHDnasvn+jXs2YS9MlyS6fSEygJT4HmMyYW9kRhk7OGFJmdBrl
	 8qAw6um1SkE55Mfa2yQw7CB7OZVD2Ufe17Z1YDeL2o7fm032RQipW4G4fb993TUyPNPYc
	 jV+2yrGuKGFI0NGC8SkkemKTW0hyeu5HBdK0t4rm1vgZGkK4amt6wxBvUi2Pwn1LNOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=SbykZzKr;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07045606A337
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07045606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=SbykZzKr
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c54f99933e8so167775266b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598280; x=1797203080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eR8F4W3wZKD42mV2TPiRTyWYnXbwQ96l2CtFnmmbiDI=;
        b=SbykZzKrQPc1RDfPm8ew+8dZmOqz5GEGKjUvryKMXyCY5l2IAhe7Iu/Yr/O1pqIqZJ
         MGVPdjdLSXjfILMAuP3StBgMvymWRJ1pwqA5oPAnGR/EaGV8nc2LDHHsB69kGmSrsHL3
         ds4H960XtjhB0SdIHWzid3g/cJ/pWFcUw9AmNLlKFIRujVrpZkFZVxgejocT7qbTHJMg
         ADhrf2qnFiK1Z7e0WcRzd9RETRNrnNORkqCBjXLIpCriIsR7pAH4EOakqT0TBvrjlTqT
         X1ij8yikEMys/PW+aSnxxu70wvp4vw/ZWUlPTkYS1d7rXZD6kyjqTvimTuzOgLIww1mR
         jDrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598280; x=1797203080;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eR8F4W3wZKD42mV2TPiRTyWYnXbwQ96l2CtFnmmbiDI=;
        b=hsoxJNYuOPI0RlwL1TwFAntzZ3H05CEYQxi97PCmL0bub1TJ3D8gHSRK5iYQJLmado
         0nI4jnQ8VDJCLdgR5ySR2XklDsXUzXnwPtLL6bBPKixeWhwnc3peXXbmEyEVOQBPoxK9
         YyFQKMTnVH+g6fFXm6VCExfm0+hz7vhr5cgRngYf8CflGP1ydgg77/a9mbSzrjNCBnFF
         HLK9mRHJczS9R/lmpUDvadhNvcLPx9AoCiwKu8rD0REmiyR1st9xg1hHp3cmq+P3cRAD
         J1llc4inDL5jT0kbg/K99Qdo1ZLfl9UWI7WTb88SPV7D6YiyDqXkf4a19cQspZ/L18t6
         wQHg==
X-Forwarded-Encrypted: i=1; AL+hErGiZ1M+4IS+y7LXfGuNZd2Yzwf3gxQdEICtKneEZASUIkWM+5zP+OImrfjKgbkatPAFdmB3hbilRh8nD8E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zON8Qhi/VOOwzu6NF0HWf7mhpsvvf5sckmy5CI25VCWAH0Vej
	tuzzHCjIpXCvqrQqMjAA+dpCesxfXGE1yGD1YJ8Ze+j2NzCchViJjaqQihUTZx37HA==
X-Gm-Gg: AZFdTZcRfZZQ/9KtNDOZpc0s10NhSaxbpAna3sn4aFZBLS/P17k2dsdIgoWJ/IHBXRg
	sr9Hjb6mXu0FH+lCSAWLFZ07LzUij89h0+oB7WU7ADnnL57y7uYLac3/iPX9qDNqgmpuSbyFi8O
	9KWiUN2ALXzjaHGXIlsCEPbwdfVnHCzpkyzhNdLdIuxVEPT4yT7XFoewwJuFYMVqP42N8zNr4fs
	AMIm66HVku9w7rxGbUMRyg1pNX/trUOdBjY3BqYUgPAw3hnv6mvD8aPwwBxDdqUIUEX6k93HbSl
	UJnDrxiionv80RnrBzu7mg81AnMPJNJeHRnfQtUjTcUulCHsQduwM0ZmAN/MgIizFD3+qq6sSZo
	t3AFM9++8MXNB2OOsju0jalRqD3KbIJKbrMHu6QRYbgSiw5U4NtYM+uzurYe2TqXpiSIxbp1ZnH
	A/4iuWMg+dpc/y/f/7eDRCe/eDEJyBg+hpm86t7zZFOSnIJrAsD1WrXJ4GTdDldMtrVuLPayL9I
	HzUgs9WYiKKwnoGcJ+txPANUN4TLeCMhhaOFMYzEGBGeDwWfRtUPAXoS06f7DefgBg6WLLMYmkt
	qTgcalKlCOE1tPjvZlLxZ6PQCxckTHzOiLuYWWU4bY4+r69nqI4UrKdmYo5IDyCVJuBSs9gyxdt
	e7duhDA+HnuBE/q1at0rgJnc0HiNE1lDlpiE32kR6nR7Kn9FKtgCQL7VYN8EqlIbD3MegmE6c/O
	Tk2jECPRuaZuPaKxKilssF1Exlh3DP6NAF/NMVSgHzD0GjtpkvhpDKIF9JRJT1fH0/P6pPabbn0
	7I5OU6d5SegeCYHYqT3cENiVAKh9nI6BArv09Aw3IJHgt5537LpUXMYsdqnqhufdG5czXR5EtDO
	mPm6EFbsKzxFrlPhz8ojQJ0s62PYrIZH8YVc42pR/i0=
X-Received: by 2002:a17:907:2da5:b0:c52:76ec:9dde with SMTP id a640c23a62f3a-c5276ec9e81mr442338266b.34.1796598280242;
        Sun, 06 Dec 2026 15:04:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:39 -0800 (PST)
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
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 01/13] wifi: ath11k: free the IRQs requested before a failure in PCI IRQ setup
Date: Mon,  7 Dec 2026 00:04:24 +0100
Message-ID: <20261206230436.620621-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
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

When ath11k_pcic_ext_irq_config() cannot get or request the IRQ of a
DP group, it frees the dummy netdevs of the groups set up so far but
not the IRQs it requested for them, and the NAPI it added stays
registered until free_netdev(). ath11k_pcic_config_irq() returns the
error without freeing the CE IRQs, and it returns a failure of the CE
loop the same way. Both callers, ath11k_pci_probe() and
ath11k_ahb_probe() for a hybrid bus device, then skip
ath11k_pcic_free_irq() on their error path, so the handlers stay
attached to the interrupt lines after the probe has failed.

Unwind what was set up, as commit 8ab38bbac022 ("wifi: ath11k: fix
resource leak on error in ext IRQ setup") did for the AHB IRQ setup:
free the IRQs and the NAPI of the failing group and of the groups
before it, with the IRQ count of the failing group cut to the IRQs it
requested, and the CE IRQs requested before a CE or DP failure.

Fixes: 7f4beda2ba03 ("ath11k: pci: add HAL, CE and core initialisation")
Fixes: d4ecb90b3857 ("ath11k: enable DP interrupt setup for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/pcic.c | 36 +++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index 2259adc3bbdc6..b13858432c774 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -332,17 +332,33 @@ static void ath11k_pcic_free_ext_irq(struct ath11k_base *ab)
 	}
 }
 
-void ath11k_pcic_free_irq(struct ath11k_base *ab)
+static void ath11k_pcic_free_ext_irq_grp(struct ath11k_base *ab,
+					 struct ath11k_ext_irq_grp *irq_grp)
+{
+	int j;
+
+	for (j = 0; j < irq_grp->num_irq; j++)
+		free_irq(ab->irq_num[irq_grp->irqs[j]], irq_grp);
+
+	netif_napi_del(&irq_grp->napi);
+	free_netdev(irq_grp->napi_ndev);
+}
+
+static void ath11k_pcic_free_ce_irqs(struct ath11k_base *ab, int max_idx)
 {
 	int i, irq_idx;
 
-	for (i = 0; i < ab->hw_params.ce_count; i++) {
+	for (i = 0; i < max_idx; i++) {
 		if (ath11k_ce_get_attr_flags(ab, i) & CE_ATTR_DIS_INTR)
 			continue;
 		irq_idx = ATH11K_PCI_IRQ_CE0_OFFSET + i;
 		free_irq(ab->irq_num[irq_idx], &ab->ce.ce_pipe[i]);
 	}
+}
 
+void ath11k_pcic_free_irq(struct ath11k_base *ab)
+{
+	ath11k_pcic_free_ce_irqs(ab, ab->hw_params.ce_count);
 	ath11k_pcic_free_ext_irq(ab);
 }
 EXPORT_SYMBOL(ath11k_pcic_free_irq);
@@ -636,9 +652,11 @@ static int ath11k_pcic_ext_irq_config(struct ath11k_base *ab)
 			if (ret) {
 				ath11k_err(ab, "failed request irq %d: %d\n",
 					   vector, ret);
+				/* only the IRQs before this one are requested */
+				irq_grp->num_irq = j;
 				for (n = 0; n <= i; n++) {
 					irq_grp = &ab->ext_irq_grp[n];
-					free_netdev(irq_grp->napi_ndev);
+					ath11k_pcic_free_ext_irq_grp(ab, irq_grp);
 				}
 				return ret;
 			}
@@ -649,11 +667,12 @@ static int ath11k_pcic_ext_irq_config(struct ath11k_base *ab)
 	return 0;
 fail_irq:
 	/* i ->napi_ndev was properly allocated. Free it also */
+	irq_grp->num_irq = j;
 	i += 1;
 fail_allocate:
 	for (n = 0; n < i; n++) {
 		irq_grp = &ab->ext_irq_grp[n];
-		free_netdev(irq_grp->napi_ndev);
+		ath11k_pcic_free_ext_irq_grp(ab, irq_grp);
 	}
 	return ret;
 }
@@ -684,8 +703,10 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 
 		msi_data = (msi_data_idx % msi_data_count) + msi_irq_start;
 		irq = ath11k_pcic_get_msi_irq(ab, msi_data);
-		if (irq < 0)
+		if (irq < 0) {
+			ath11k_pcic_free_ce_irqs(ab, i);
 			return irq;
+		}
 
 		ce_pipe = &ab->ce.ce_pipe[i];
 
@@ -698,6 +719,7 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 		if (ret) {
 			ath11k_err(ab, "failed to request irq %d: %d\n",
 				   irq_idx, ret);
+			ath11k_pcic_free_ce_irqs(ab, i);
 			return ret;
 		}
 
@@ -708,8 +730,10 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 	}
 
 	ret = ath11k_pcic_ext_irq_config(ab);
-	if (ret)
+	if (ret) {
+		ath11k_pcic_free_ce_irqs(ab, ab->hw_params.ce_count);
 		return ret;
+	}
 
 	return 0;
 }
-- 
2.53.0

