Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660001;
	b=cWr3imFjang5veqfWsCabamoInc5RFD+RuzjiMXRl3D+5slI5eCaDSe2/SRFaTbZq/1G
	 SHPRwf+rX1T98lYedGh99UL3pbSflPJ+xfC21Kn/26TUlDsMwXKCQLn1t7o4PFVs78nB/
	 +SuuVcx7/Uca+JMSWIj/3QLNxytr9nInza7sRck2Wc7FAgn0MFOjgMrYB+svMs3W6OiQA
	 JbhioZW2W48bDM/1datw+DYr5S0iiSjSDlFpqGNJZMQZsN6ylC/7Rf2zDoKwsLUgphklE
	 5OKjcTJWEPwbDPl1mjq420px9PZgoZ4ynweg6jBYRba37yF0n/veZWm8GN1eINMEVkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Myxu/QCNlCEwDJ1fSndX45kC9ciT+ICtzBmPgKV8yQ=;
	b=FmXzsVL7NlmpO/WjYipQcbbi6aKqwbC9QF0gyDCS/XuEkx5+WZknNdriQiCCSg0NtLSu
	 Hf8oRqbbZ6LniI8cXJlRjGGic9hnxLlrb42+0W4ytK1i+JaTK6XeHLdGNieKjS97qD2QY
	 GM4YJtfiEOiTlcg+x+Zz9aAFm/UPF9Z5+tK/c6SW9R2hdTtsMHqztSSEMkrq6+3K89QmU
	 PErlwrRJ7/DSap4w0SCMBtcJhvx+fMWM78ML1W4I8p4MIpK0koQVGGbJkSoHyn5zvQowg
	 7y088EHXaAtTykn9ju53zqBigB2RgE39r40JwRIN36Ug9kq6GYJ478WZmlhe5kwWMnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ASKS7yxK;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD12606A338
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD12606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ASKS7yxK
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a192844so388601066b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660000; x=1798264800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Myxu/QCNlCEwDJ1fSndX45kC9ciT+ICtzBmPgKV8yQ=;
        b=ASKS7yxKiO5C8Pab2p/cyP6UyBACZs6vASmzNoZ/ZXCV7qmTqwtc56cus7ipVXxPAs
         VzHpx/gSY13gpzJ4JvuqGO0NR5Hm+8yFrupk93H0swexgI96lui8cy7Q+Ioh5edQ4btW
         lsozxmrz8nzo9vbvIQXhe3bGu3e6hLCjkFmOPBHMvjjlBPVUqCjk4W47ksjC3MSAUJlr
         Sv1qcSXojTHKPWzlC9QanEINroevenv8xJGAA/fYL9n4bF/II2tlHmoNy7uyySJJwjR7
         Cth7+PDcVOEY+P5HzRSDnXt6F5jGkTgMPfVeqh0CM4CdTUD0PE1Qm+MbPrxJkVcFAvVY
         TGYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660000; x=1798264800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Myxu/QCNlCEwDJ1fSndX45kC9ciT+ICtzBmPgKV8yQ=;
        b=0Hq/i+bDDbuUxAMd+B6x9QMjnUto8/I5m1YywgqbchGMm/GQjQoZsaxUUBY+/+dXY7
         7d5sGTHVWXbB7vwawEE4t61kckit7nUl9pYJuX+4FxtGSlRagDlzS83QoktLnej3QN+J
         ZrDrLnSiGM75T1SJs25xQ40DpBsJnKNzGCovbVDY3oy6Ur2fx320LL8jAHfPPhqGkne/
         ZaXgZbG3qP4sqwMWqbFFZh/yKQxq4FjkEm2Zz4RRvQffI5xcUCHfOLrz6LKqwVmZufve
         YCpUsDh1UAGXCMY11Mgo2zipjiwRDZG4IlTfBbu7kwXIQwiwf3JUc/mR6INRDaSFzeCS
         0x/Q==
X-Forwarded-Encrypted: i=1; AL+hErFf8GYTDXy3uvANUGOxOHlhewbYeHbGYIbILA3NNjO9Y/U+7TpZT+wmm6oAOz0hF/3AEHKpSCr3UX+bqSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa/5ARKmIvjYnk9gAK/XeV6wk2I4qyzLsNcPeaR8GluRAUFzip
	sTQMHTJb3Ij3sSrFscXjVDjpxcmOTsXpkhnODYjRKZnWa0jLQojA5I6SMSxQhuiC5Q==
X-Gm-Gg: AZFdTZc4Lj5TtX7lQHJjbbsjnmN1ILb91moglYMgnNm3EoZBE179PnAIj/Fo4wsQ3IS
	hW5UIUqlrVd2yCAVqC2TxD9QxI8bdsxCh29T/eCLhrxgvsvSwDb0o2WJWgTC9nawaZlgD83ym/s
	Hcn9yufjqLb0XbXreMgBslhac9qe4jVaMUoQfonUWBdLrlkVSOxkuI47NErvGJ6d53OrUgXzlmu
	AQHLSjQNl8KHrF/CchCH3Dm1X72ZuC8O9HzepBlZizfdGNnVLgphh0sVwHfdwRrF4GwchOKdsPK
	3cOH8mKDht72EKaeLKq7Q8V1b9T7F6L3M6P8k+rjZw3jufSdcumMWMe7k+ALZbB2THFzd9TKE0v
	iBcf5QqYL55pGuzNlCIGj3nKVB28FEDesGpRXMJA9RBCfr7/xi4BG6TtielxPe52uREziJ2L3hi
	djbzSODME45jvLLZ5IF9cxa2ZF+WKkpOU9IujOGzsfWHaGJwUug8XHa7uMl0sGROucSuHe0EiAJ
	8fpveLQyY8Ln4TgtjA3v/TszGFNQ5fnBUP/SI19c93QKE+cIM3W3LufET1V5tulaKsW6Jp3Ft7o
	nStmzbFNx0BuFalof6elYKlgQ2uyI+owvNkN3we+LVZNDNbWys3l7Hqn/uNXjAWNjj6hqFp+3eA
	ier6JCx1ySXWq7vggZLiBNDPLkKjDyzFn4P+QcgkFpgaw6aYlRlBDscG3rA2+ucw+aedd0yxxex
	SKoWx6+B3mxu7UtfitGMzItDwteeHnzwWAJNIS7cJfu/0vbZ+KfD9nkTKndT/qnQEN8WY1I24p/
	344DI7MvepMOcvePgJrqreMKSFgUc7KBtOKapOVs61yYYCZ2vEkujoruqBzSVcIfbJf2bus/mvG
	4G3gUQnFPuCCn2VUl2j3L5FbJXKgqu9fKg==
X-Received: by 2002:a17:907:9624:b0:c54:e209:58bd with SMTP id a640c23a62f3a-c599c7a5b3emr24863466b.48.1797659999506;
        Fri, 18 Dec 2026 21:59:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.21.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:59:59 -0800 (PST)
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
Subject: [PATCH ath-next v2 01/15] wifi: ath11k: free the IRQs requested before a failure in PCI IRQ setup
Date: Sat, 19 Dec 2026 06:59:42 +0100
Message-ID: <20261219055956.3803827-2-julius@bairaktaris.de>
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

When ath11k_pcic_ext_irq_config() cannot get or request the IRQ of a DP
group, it frees the dummy netdevs of the groups set up so far but not
the IRQs it requested for them, and the NAPI it added stays registered
until free_netdev(). ath11k_pcic_config_irq() returns the error without
freeing the CE IRQs, and it returns a failure of the CE loop the same
way. Both callers, ath11k_pci_probe() and ath11k_ahb_probe() for a
hybrid bus device, then skip ath11k_pcic_free_irq() on their error path,
so the handlers stay attached to the interrupt lines after the probe has
failed.

Unwind what was set up, as commit 8ab38bbac022 ("wifi: ath11k: fix
resource leak on error in ext IRQ setup") did for the AHB IRQ setup:
free the IRQs and the NAPI of the failing group and of the groups before
it, with the IRQ count of the failing group cut to the IRQs it
requested, and the CE IRQs requested before a CE or DP failure.

With a single MSI vector, ath11k_pci_probe() sets the affinity hint of
that vector before the IRQs are requested, and __free_irq() warns when
it frees an IRQ whose hint is still set. Apply the CPU0 affinity before
the IRQs are requested and set the hint once they are. As
irq_set_affinity_and_hint() did, go on when the MSI controller cannot
set the affinity: the vector then cannot move to another CPU either.

Fixes: 7f4beda2ba03 ("ath11k: pci: add HAL, CE and core initialisation")
Fixes: d4ecb90b3857 ("ath11k: enable DP interrupt setup for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: set the affinity hint only after the IRQs are requested, as
    __free_irq() warns on an IRQ whose hint is set; reuse one helper to
    free a DP group (Sashiko). An affinity failure no longer fails probe.

 drivers/net/wireless/ath/ath11k/pci.c  | 27 ++++++++------
 drivers/net/wireless/ath/ath11k/pcic.c | 50 ++++++++++++++++----------
 2 files changed, 48 insertions(+), 29 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index a163168f36176..2668472fda192 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -943,7 +943,7 @@ static int ath11k_pci_set_irq_affinity_hint(struct ath11k_pci *ab_pci,
 	if (test_bit(ATH11K_FLAG_MULTI_MSI_VECTORS, &ab_pci->ab->dev_flags))
 		return 0;
 
-	return irq_set_affinity_and_hint(ab_pci->pdev->irq, m);
+	return irq_update_affinity_hint(ab_pci->pdev->irq, m);
 }
 
 static int ath11k_pci_probe(struct pci_dev *pdev,
@@ -1096,16 +1096,20 @@ static int ath11k_pci_probe(struct pci_dev *pdev,
 	if (ret)
 		goto err_pci_disable_msi;
 
-	ret = ath11k_pci_set_irq_affinity_hint(ab_pci, cpumask_of(0));
-	if (ret) {
-		ath11k_err(ab, "failed to set irq affinity %d\n", ret);
-		goto err_pci_disable_msi;
-	}
+	/* The single MSI vector goes to CPU0 before request_irq(), see
+	 * ath11k_pci_config_msi_data() below. Its affinity hint is set once
+	 * the IRQs are requested, as __free_irq() in their unwind wants none.
+	 * As with irq_set_affinity_and_hint() before, an MSI controller that
+	 * cannot set the affinity fails this, and the vector stays where it
+	 * is: it cannot move to another CPU either.
+	 */
+	if (!test_bit(ATH11K_FLAG_MULTI_MSI_VECTORS, &ab->dev_flags))
+		irq_set_affinity(pdev->irq, cpumask_of(0));
 
 	ret = ath11k_mhi_register(ab_pci);
 	if (ret) {
 		ath11k_err(ab, "failed to register mhi: %d\n", ret);
-		goto err_irq_affinity_cleanup;
+		goto err_pci_disable_msi;
 	}
 
 	ret = ath11k_hal_srng_init(ab);
@@ -1126,6 +1130,12 @@ static int ath11k_pci_probe(struct pci_dev *pdev,
 		goto err_ce_free;
 	}
 
+	ret = ath11k_pci_set_irq_affinity_hint(ab_pci, cpumask_of(0));
+	if (ret) {
+		ath11k_err(ab, "failed to set irq affinity hint %d\n", ret);
+		goto err_free_irq;
+	}
+
 	/* kernel may allocate a dummy vector before request_irq and
 	 * then allocate a real vector when request_irq is called.
 	 * So get msi_data here again to avoid spurious interrupt
@@ -1159,9 +1169,6 @@ static int ath11k_pci_probe(struct pci_dev *pdev,
 err_mhi_unregister:
 	ath11k_mhi_unregister(ab_pci);
 
-err_irq_affinity_cleanup:
-	ath11k_pci_set_irq_affinity_hint(ab_pci, NULL);
-
 err_pci_disable_msi:
 	ath11k_pci_free_msi(ab_pci);
 
diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index 2259adc3bbdc6..b3f6bb5d24e67 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -317,32 +317,41 @@ void ath11k_pcic_get_ce_msi_idx(struct ath11k_base *ab, u32 ce_id, u32 *msi_idx)
 }
 EXPORT_SYMBOL(ath11k_pcic_get_ce_msi_idx);
 
-static void ath11k_pcic_free_ext_irq(struct ath11k_base *ab)
+static void ath11k_pcic_free_ext_irq_grp(struct ath11k_base *ab,
+					 struct ath11k_ext_irq_grp *irq_grp)
 {
-	int i, j;
+	int j;
 
-	for (i = 0; i < ATH11K_EXT_IRQ_GRP_NUM_MAX; i++) {
-		struct ath11k_ext_irq_grp *irq_grp = &ab->ext_irq_grp[i];
+	for (j = 0; j < irq_grp->num_irq; j++)
+		free_irq(ab->irq_num[irq_grp->irqs[j]], irq_grp);
 
-		for (j = 0; j < irq_grp->num_irq; j++)
-			free_irq(ab->irq_num[irq_grp->irqs[j]], irq_grp);
+	netif_napi_del(&irq_grp->napi);
+	free_netdev(irq_grp->napi_ndev);
+}
 
-		netif_napi_del(&irq_grp->napi);
-		free_netdev(irq_grp->napi_ndev);
-	}
+static void ath11k_pcic_free_ext_irq(struct ath11k_base *ab)
+{
+	int i;
+
+	for (i = 0; i < ATH11K_EXT_IRQ_GRP_NUM_MAX; i++)
+		ath11k_pcic_free_ext_irq_grp(ab, &ab->ext_irq_grp[i]);
 }
 
-void ath11k_pcic_free_irq(struct ath11k_base *ab)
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
@@ -636,11 +645,7 @@ static int ath11k_pcic_ext_irq_config(struct ath11k_base *ab)
 			if (ret) {
 				ath11k_err(ab, "failed request irq %d: %d\n",
 					   vector, ret);
-				for (n = 0; n <= i; n++) {
-					irq_grp = &ab->ext_irq_grp[n];
-					free_netdev(irq_grp->napi_ndev);
-				}
-				return ret;
+				goto fail_irq;
 			}
 		}
 		ath11k_pcic_ext_grp_disable(irq_grp);
@@ -649,11 +654,13 @@ static int ath11k_pcic_ext_irq_config(struct ath11k_base *ab)
 	return 0;
 fail_irq:
 	/* i ->napi_ndev was properly allocated. Free it also */
+	/* the IRQs from j on are not requested */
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
@@ -684,8 +691,10 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 
 		msi_data = (msi_data_idx % msi_data_count) + msi_irq_start;
 		irq = ath11k_pcic_get_msi_irq(ab, msi_data);
-		if (irq < 0)
+		if (irq < 0) {
+			ath11k_pcic_free_ce_irqs(ab, i);
 			return irq;
+		}
 
 		ce_pipe = &ab->ce.ce_pipe[i];
 
@@ -698,6 +707,7 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 		if (ret) {
 			ath11k_err(ab, "failed to request irq %d: %d\n",
 				   irq_idx, ret);
+			ath11k_pcic_free_ce_irqs(ab, i);
 			return ret;
 		}
 
@@ -708,8 +718,10 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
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

