Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976518;
	b=4j8GvmBD2ZwgAfnVZAJQ82n1BWSRQ4AsvLqZKR7f+vpo3QNFcw4oVXq/R05kNyPuemI7
	 Yhv8rhY0Wf8rugAyLWe7IlvfMxOeFSn8l96TEvneEFZ4k9v1mmTYeoWZUVhRQImbKVtfO
	 3kFiGdc4Zf0qMIycU4NKjH4/Inw22PZEvNWQ3iSiCz0V9IczN2cEyMLUJ+FNFxHMRhS/D
	 E5uYi7gP1YkO3SxrQxqN0iJzd0adNCP5nhH3Oi3VtumfTjm5gaMoJOWKT3c6M288MO05J
	 tdqcvQivInTTywcLAUdFG4x2HykHCVJWJIkgUC0ot62JznSna9kZJbVeGI67J4pHPyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I6Nzqv9NS8BKE32LjaIZi6ubHG9sq9Sw4ipQyRiO9MY=;
	b=gggxuiu7jDxFyQ0bl2HJGSzm5vZOPsnNU8wdcXk8aZmk7LvzUZD11bbUgOYUSKoJsZyO
	 l+V98DNO8BdNQXmHJ1qB1jcxfVuVOYOBd+F850mRjWW21tF0I5hHbRBziCE4baQvmbLzl
	 dO65ZmVwyV576g/U7KcDs4fawCSQpYJyRlpe3XB/m4uiSFGDTmS9mwT7GHs5MU3omQ5ZV
	 cx3U0XV12ECsUohAgpEG6PO8+HBLtmGiNWYXGFVerYkIi0N7XgX+Jd6mlUqRE/C2pJDYp
	 YWY1Bs85V+8+wSW157FrmTc6GJ/n172ywiv2P0/3mPV4klf1dmm68QgwoAD73kkkQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PJdo+Vcr;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D85E606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D85E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PJdo+Vcr
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so1360047a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976516; x=1798581316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I6Nzqv9NS8BKE32LjaIZi6ubHG9sq9Sw4ipQyRiO9MY=;
        b=PJdo+Vcr8yDzRbcM+M7Yw4+eWnxPhlYPXPDdwaeDrloO4eropaUbhEgnVfXHnKsiLq
         WMhM7mU8xVAfBZ5aUaBv6eqy7LgjivXLo8v2AH8HVeZD9ZW/6VdVOktQOHsmSIJG2dJ4
         eB8+2WcqsYPfBkF56atKNTvtn+GCWoAvSpf2sm27/n1tPNhdc7Mys9ctbKjYlgaKejSC
         FEjB/h1Mcfyycc/nQnOMhEQuyhZIT+K316Cn0ENtsKRolt//IzsGu6XvXmK8KGwIKmIQ
         4RJR8La7EHE7ADfBwVzjr5IRF5uuVp+8IWijqRmx1hD0A3QSiFmcOHf498FCMv3veQwU
         2SVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976516; x=1798581316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I6Nzqv9NS8BKE32LjaIZi6ubHG9sq9Sw4ipQyRiO9MY=;
        b=zYJXByEgw8eaAm2Hks8QYp9GRLmF1LtxEC90wk7prqMEuyRpFBXhx9PEu7VxVwemHV
         peeR0zANSnfKwgVG6KSmm+K7WXlJ0bLbtWsOowjlJ3yNSDHCaNgxw3r4tAPVGxGXqcW7
         sF01DBahhCUH9CnwsUyikcAMI3G0sStYjAEgKEjXCf40SOv0+BiNzTV8HAXp3aE+ssgw
         OGVzClYEZt96BCsB9MJEtqkG+lISvBhiirvFiyt1N9ihXCDgtQN8fqCF5KlFlAlzozZo
         0atdA8Kjlz7X0R6LOirpk9jJ/x5NzLKYjFgbtDYy61DNaAC7w2bpK5kBdbPo9ybZN+M2
         8YWg==
X-Forwarded-Encrypted: i=1; AL+hErFvlal+AbGkCwntCT8FoUTt71lrgjakoa9xIpqauJi1lBD8+V8pJvrihNf+7iVswVZbkvj+Dr8oVIiw0qo=@vger.kernel.org
X-Gm-Message-State: AB4q+uENvrOZ4pz0acGSO2ZPENKhSFM23s3dzThu9dF2Fbp1fjJ7ZSIN
	bCX289jYRARN0jMfuRL4eX47907P3J4RmFIO0BB3wzmrx2a1DFsfsFmyPyFgbTOB7w==
X-Gm-Gg: AZFdTZe+I6MrZGyaAlQW6ZeNPAFyBoFNgG7v90PnC/c4yqIdZI25mpbDtFVdmXlI+A/
	zoE65fSoha3Dk9/iZuswXA+rcwj/fHP/eUcnU2dm/IGkYLNECLONCbFKDdJ2W5o6wFsQ1dimHDG
	XrIPFEMvCEZiTXSJt1NpSZwxokSED7hEYeObPfBnC0wg7eWwnv0O4YAbU1GuCQScotcV2VfYnht
	WkWWVApJdsJjo5oHyFA/aNC307sQYSJD0eFoEqnrkIeelPFReE0VI0HrBxynNC3J5c5czwNjbuh
	0F8PIePd6GRnvZZrUPeJk0uY6M6VdabIR7r0N+4fo5KvprK8DRggUCOwexkIyGnfRXcYusuQuUi
	tXs4s03C7WeJZAiTe+4Tn1hZ7ZCEclaO7IqZT1ip6MA8H2yUse6oyGLRnm6+b+TpzovM4HJ/mtE
	qZUc4vZMn5pHU+37Lj4gF0DusObCMyvT91bTs5HON1sxaVVKmaq0Sfn5ab0R/Q7xkr65y52avCd
	RP66/xzukLbFEsSt6BK5aGlt6DoVgvy7BhiSkwe9UmQnDf1nIG5Q14wR/qrJvdc83SVwFHkRxIR
	Rz1uKKrd1giXVYzKC7gag99mgactXa7rZJ5RT9RXdT+yf5hvv5JZ8Es4MRDfeJRiFu1JxOn54QW
	scAB47M2kshkE0fMdh5lpIw7zGnfOiGhrjZel9/M5/hx/7a0Ee1DZltMtxvvQLVavEgjLbKXCkQ
	MMhBex4jVH3FPKK6/LScOKIA6EXpL4EAC/UbxPWyiItQv2C91ZxdlGnpmaXQ4KssGo2VhlzNcdV
	l/CMB5R57MZh3zgzlatQfUhVjs1AdxR+9fssAPF8Xou9EjlfpmNDLSAO8jkPvX/w/EKowl5J17N
	nP79CsBTV2AVhYR7+venqriIpt/Ds2B1
X-Received: by 2002:a05:6402:11ce:b0:6b6:ef7f:600d with SMTP id 4fb4d7f45d1cf-6d2ff8cb660mr2157372a12.21.1797976516078;
        Tue, 22 Dec 2026 13:55:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:15 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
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
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 09/15] wifi: ath11k: release the QMI handle when the QMI service init fails
Date: Tue, 22 Dec 2026 22:54:51 +0100
Message-ID: <20261222215457.2646267-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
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

ath11k_qmi_init_service() returns an error without releasing the QMI
handle it initialised when alloc_ordered_workqueue() or qmi_add_lookup()
fails. Its caller ath11k_core_soc_create() does not call
ath11k_qmi_deinit_service() in that case, so the handle's socket,
workqueue and receive buffer are leaked.

Release the handle on both error paths.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/qmi.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index aee32aec8732b..3ce7c4e5c51c2 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3334,7 +3334,8 @@ int ath11k_qmi_init_service(struct ath11k_base *ab)
 	ab->qmi.event_wq = alloc_ordered_workqueue("ath11k_qmi_driver_event", 0);
 	if (!ab->qmi.event_wq) {
 		ath11k_err(ab, "failed to allocate workqueue\n");
-		return -EFAULT;
+		ret = -EFAULT;
+		goto err_release_handle;
 	}
 
 	INIT_LIST_HEAD(&ab->qmi.event_list);
@@ -3347,9 +3348,14 @@ int ath11k_qmi_init_service(struct ath11k_base *ab)
 	if (ret < 0) {
 		ath11k_warn(ab, "failed to add qmi lookup: %d\n", ret);
 		destroy_workqueue(ab->qmi.event_wq);
-		return ret;
+		goto err_release_handle;
 	}
 
+	return ret;
+
+err_release_handle:
+	qmi_handle_release(&ab->qmi.handle);
+
 	return ret;
 }
 
-- 
2.53.0

