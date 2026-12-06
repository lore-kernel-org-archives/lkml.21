Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598286;
	b=NN0U2+Mw9sJ/OFt//jnvAbUdsf7LF1vy7NGa4Ppfo3ceBTO5YslfsRsX2KfKbHv5QKdK
	 iL6hqFUGTjeAMXtGu2eSttb5bbsIrIbYR1JzADFnUZA5bR4TctfGoD7nUplWcChgAM6lQ
	 kTk9Fklh74+cibWLcLYv26/yQOR6MaKmJfwPFJ5hd8FCoSUTnTd1Dxq1yekB6/LaT9w/g
	 XHfH7xqHQFp4Pxy5QaX9sv7N/vqQ19c1u9iXWd1ufSBUvHT4lKEft74RUA6PRMZE/sHi/
	 U1P+iGDOlt/dcB3cSX1hbroiUOCoMUHtsV66MA6kN/46GwAe7DoSQv3VfsNMPIwlRKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NbEd3Lyl9Tvknjpr1bcvvFJFctKnci6h1SjS4E6DF6I=;
	b=1i5ZVd5kihd9PFEZBapb8M4cbxNjSTvzuyUznlQG8uXIZweVPVZmDWrKJ0262ZoBcyBq
	 Es68xp87OQWnBkOg7p59FKj824Y4aoPO22QK5MBdpNpn9tMavSNYV4N9LqACSNrwlJeEl
	 tfK1GMPHVVIJVrc6+qmTYjHSkNG4kKbFmDBXXYZbm2Q/eu6HdQdP8Egw00sCySbmJy+Jo
	 dCQFFT9StysecceBxBm0TpslcN64q3EIZlQfaUSbAG9oJfj/UMafMUJ2nUnhxJZr63EWu
	 KzLf4ZFzL2EWKk/3D+5vDGNBqPv2CvwkZ2mNYZvgRJ4pf8F97unPWFF0FA8dWE8REKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ULBk0yED;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E70D60A261A
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E70D60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ULBk0yED
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5545be0390so150870466b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598284; x=1797203084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NbEd3Lyl9Tvknjpr1bcvvFJFctKnci6h1SjS4E6DF6I=;
        b=ULBk0yED2iY9Bsf78wlkRHf2BAU46riI8ynIfhu4FFP/uUPN31pwzD2yNhncnlHvHP
         5v40tTwc1PLShtfMgjUqrR3zo4S5yhio/0z/PZM6iWWE3IUaQxl0viO8SMqypj//cE51
         0xS4CvNv3KiIeZ7eEHC+f2n4p73tgBneRr2hew/1dftRshdqXVB/Isq0NxSybHd/Vnyw
         jNq8IVkoWGloTh1m1wJjVna9pT5EY6BOTOIsRPjMpWeHnOkC9/qXb62ps9ccCqLwdo8+
         UZ4/ZdX7fRDF7Q28wGMHzQhKDXuHYBRdnX70N91NKuNZoCuozK85gXRvm4mcGMqYIx1A
         tT3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598284; x=1797203084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NbEd3Lyl9Tvknjpr1bcvvFJFctKnci6h1SjS4E6DF6I=;
        b=NOgqxOObHct21rE1TCVwQ7CuYPkssid19Mnv71U7IIxfVw/Akm98I+9Agk/LhxdRuv
         wV1IOFRa5G9jt8unlvemLrWcJ1n5HlRuRWEtMOPEXk+CzO7YMXobcnlDvxnGeobWluEV
         YsUTLO4YzNK9GpOAHS+JPPxZgz/4W1QQeLqc4a/2qNwqQYpV8M6rjjPrLEhfqzVgSmBM
         z59b2e2jByNNYVjSV3Tv7aPpQwsz2muM1sebbvWrvHBIfH8cmLQQospSgV8u6YZVhj6B
         hbFR6F313thqm3F9++SdcnCqmnynhxMnT3RKPcAd8/l5BaEPTiWK8xcajT0J61oizByG
         nNFA==
X-Forwarded-Encrypted: i=1; AL+hErGZAJQ2gDWlnnQpeCWBUm6P1axTcHwSNxPisOyIop7v8m9fdUJQ2VXvSgJBDgYyFnvIm1KOkhNcDrlKzHw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bljlVQBN1YHf0npTn15PXfCwK5m0tfdu58rcEYM8+UN/eXC2U
	8qLxPjsDZ1PTtbPraX6TMpNwktsv8XlSdGBIOGBbQZ6przGRUOE7UTIM2cxWCw7gnQ==
X-Gm-Gg: AZFdTZcCsFVSWBqI+2YQ3C36W3Agrjuemqa1/qI+BMNbJc7tlmN16ZuDJUrWwmFOdDG
	zjM4wlJcCY0FzO17Z9dZxlDrk5i4CAm/8jiF1/Tj/BeJY//89wRylNDBNg2rC9fS5KVVE07BrW4
	X/haIjcPAPqiyh8/i9fFE+wSLdYevzdDK+Le/FEcD0U9pa3b3tbAw2VfcHqHzAAUdNv20CXsCS5
	HeJgaDCIeFPBQ+TeuYlL8lhznBFrEUNrJW+g3WklV3B1KeqCk4PLFwtVaQyukWz1+y7kKFFFbJw
	RkjFKgwNRoVlkJgKT6UT4og6aXE9yoF/wV2HrCVbPeEtICf7qhYHMM0lUgDFfJCkEvC5SnoTGtf
	bKlOpYCOI6lGXZ5cjW2zZshp8NHKW5swLJWdAERj5OHbEAT46rEF3Fe4zwh1WOTJQOSKnirvO/a
	I6+kERHcWt2xadsRegDxwovRKGvuab1mXKmNvDPXo8Qih8Mh/IArW9ziFrv0A179CqQOU07YgNB
	/h5wfCJOpwoJCqO40lp/v4xdFP3VzexBK5CFG3806FhWiocdlUGWHsEi5cm40ABw/cJTeX/UVpd
	3hoKFArfsWxAjMt7zW14eM6uGA2JfME+XtfFniMd0tcLGP8zKb2NT+AOO//MxU0ecBnGUnbZ6nT
	O13/vnww/afS8DIv8JUbYDSP2EIMH10876UPW2DDJx+NOiNSx/Qbofkb1KNIQMejWMIFISrnfTA
	H2ESGyjpdyssd788Vi6H7tyQTBJJDLSoEHS3ynczu1vjS+xaFFG7TWWgwt64M8qzv3mKlAYHJas
	p8LTNwuKXxzF9cCIGPP6GyOyZ3NKRTUgGUkc2iFQb4TUb5aKI+0dusgb9flZkyovFVXcxyMXJNX
	uUC8GkJ0qY3z83sKNnR3Wd+dh/LSFKtWYpsEMseI2/w=
X-Received: by 2002:a17:907:fd17:b0:c46:6a50:40c2 with SMTP id a640c23a62f3a-c52624b710amr538773066b.39.1796598284495;
        Sun, 06 Dec 2026 15:04:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:43 -0800 (PST)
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
Subject: [PATCH ath-next 04/13] wifi: ath11k: cancel the restart work on PCI removal and shutdown
Date: Mon,  7 Dec 2026 00:04:27 +0100
Message-ID: <20261206230436.620621-5-julius@bairaktaris.de>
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
 drivers/net/wireless/ath/ath11k/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index a163168f36176..772eaccc758ba 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -1193,6 +1193,12 @@ static void ath11k_pci_remove(struct pci_dev *pdev)
 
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
@@ -1221,6 +1227,8 @@ static void ath11k_pci_shutdown(struct pci_dev *pdev)
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
+	cancel_work_sync(&ab->qmi.event_work);
+	cancel_work_sync(&ab->restart_work);
 
 	ath11k_pci_power_down(ab, false);
 }
-- 
2.53.0

