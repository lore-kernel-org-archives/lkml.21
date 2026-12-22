Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976522;
	b=fdIVuFBlGl0x/qyV//By7A010xOzmfard/bK2kNlD5+GT/ZQQ6HOYfMMcpX8+qbYr6Px
	 UXECJLbPk4CqdAnGUDJ1dHpSzW42BCVU5IfE5gkcMUJFEXvlGVCYO4k3nSPCRHOREVjnz
	 ZlIwkgSVfmcOgwkr/gcc49GlYjXLPE7ElLQWmFWTRBZ//mgmHk+ffTwHrXsek78FJMVAA
	 rIOyTXtPN5toy4iDAezHsc4Kq4FWE2rMY5MUqGKMTWYMS+x1cPWEXOqRLwn2YXnHzmCfk
	 6Ru0FBKXBYcosnM2ulVD9Sc7s9DzMRHsMRne0JhdYYDliw/zuyEF69lT0Xf4qVMuGyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o0X9ITJghm9AXM9W/b/EjimmwApGDLR+sovlDoxNN4Q=;
	b=YH7V+SOTNQzYtNiGfQPaqXEMDXb1hC9iTW6LP2nZ2RK5Mp9Xxke7QyUIdjuUumTVyCTO
	 IM3uyQPSSKx4GIAO61G4OMgrKSAnxXmk0YdtFf691ZyVzbTHd4YVTQyfxcqpz3PElkcvO
	 84QXphT4kj2Uu9tMXQ7vORHaJ2KsqRuM/a5XVR17CIEYC2cxWt29qNAlYWCz0aDkKxv0T
	 99fwgQ+gBMJqPUFO+kNRKGXqgtcz0bCHhQjYdzvrGQKU4KG8coadfIdtafJidgT1gn2rL
	 F4Bkd4a0tnuZBjbdq7Notpl8hdR/iz62XrzxGDX0/uoSGU863cLhmWVipwgMNr2cMjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ufKpzAk5;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDBB606A6B5
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDBB606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ufKpzAk5
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2238627a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976520; x=1798581320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o0X9ITJghm9AXM9W/b/EjimmwApGDLR+sovlDoxNN4Q=;
        b=ufKpzAk5Dwiclc68Zh75JILkTg4iVWQHkjk7zdM67JTQzqSSkjbk4jurlZh8XpOcMA
         2VkeoOUEfDcHI5ruhWNTg92eUkU6sVQpmRnl0sS6IknPc3p7if54DO7SaQtw8IMj7Wp1
         64slW1lPklB2IUGZ9O0IhXjZT2QkDpZLLiZ3zgSLSfi421lm35erlpLczMOvyeufs2HS
         1I2f7dwX2ozoR8COUFVMUcJof0N1iucd5nujU/DtnD0fr5OkUFHPVGbc6Qyta7DcgCC1
         9b2y56YbPgwQZukwah5PJKPGgUqF674o3mBl/sL+TBUcVuU19/raKotcZD8Gn+Uj/Ons
         3UKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976520; x=1798581320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o0X9ITJghm9AXM9W/b/EjimmwApGDLR+sovlDoxNN4Q=;
        b=dKTO0Gwnks1V4anJj7YDZI4GiLNVwtq2ON2tF56Ot90EyF6+OqRuFTxLajXEsiuKjw
         TP4IUaj2jqTAQy3Sh5fn1GQGsa8WrFLjmLKKMOPtL2uEfxKVDSLSm37/bePKdSpYC65B
         6z6aabfLJ5qt/1amm6rOjLixCEgvd98advBxla/O+R1a7YEQFuRM1Cr6dtIPjUgJFn3B
         812W4mpY5ZIji3DTreeJ7LVDpU+JJj3lNheOIv7RT/MeVP8ps4a1KT8zla7kOveGP//h
         jaVLoiu9EQrljJz8UbRN9Q8CEZkSg/2FJRI6GZzKtZuRL7ZeXF/sneX6Q6ddBtJ/dFLS
         2AMw==
X-Forwarded-Encrypted: i=1; AL+hErHlc4SZ7ms2iBWzpZfKKXNL1YJriyycZURqbQhCqXyhXXmRc+hzE4+MB5cZkqWWbfztDaKRegSI0/tqg+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBgFat9srhycHCfZDREbOI8RWtEr5hHydKtYSUEGMGV1upiQJ3
	8V3ET1bUuO3eL5/1ZjptPCl5r+KPmYxecGvGVs3Bi/CKDVcdp8sKm+ICqqyCbfPGNA==
X-Gm-Gg: AZFdTZeMplFbBF6RUYb1DJiPHEHU+he8uPZ5JiE9Bqr9e0CxRLHW5cLR9ePU7UtwgRx
	71fgZn3Ti163uhFZNmfVldLb2GaST3b860LkcpcwKpN+pLMbTscQPjz4arV1jLifLQbMu4vEagC
	ufRD76Rikg8PR4okSk8QTbE9tPQUh8IQmyIJSPcav9i38VowTkWRDrfthap2+3LQffxmJv3tqhR
	AMu6Im1t1o9SE3JkaP57QUPtOtnf02gDFRRnflSZY19N98Xg7uoqWEkBk9iwunz8AygQ4UdE/fb
	vKulaeMu5r9m7bu3LDmfFc6IjVLAepHOwdjksIR4egemEcuIW3i0MSMhPEP99vq+QBDkyf2VSln
	govsqBeXu6m+dVGrviJOo9hZdqNP2/yWHwxOCVqHccLrVEvR+PHjtiuVIpy3CdtskSyzNxp14om
	i90hPg+jz99Bco2gdPX8/7mLNhZ1QfgKVUKo6Ynzb4OFDDOQVDnvPHUTFuxCRGb2zylA5h/xgUp
	D5RjAJipDehO7MbRyZG1OLyMtjmYScEu/2JsfnDFJUrqh7ebS7j6zITyn3MNO3efWUgErumhyO6
	gFTA7mda4xm6yfpXJulIw7852GjsRbET/aV/XD726WQjNGo++KoyWsdQMP1wKFMPpan4wZEu58Z
	kJc1sowi2B/BgI9Y78pSRz1ikH/u/1O0h9yJkSm+TiZ3gnbhH2nmxthhB0oopwi/JcxJyXuzkOP
	WSyUKNlMQKpyq5LnBYdVhDh3rTpQyE+jgBwWL2gjbZkndgyL/+j4+8hyFLBiyxkUbIqGz2AH4er
	aiQDHJhUVRz+R3HUIES1DUhwonIXUb3/a6UYq/GHHtasglAILcot3n3qED5KAnuZB49M8GU+FIG
	snSDYOaMMh6cilyDmzlGT9QvGVEHEG8=
X-Received: by 2002:a05:6402:158e:b0:6cb:7a4a:b955 with SMTP id 4fb4d7f45d1cf-6d2ffda31b4mr2086558a12.15.1797976520508;
        Tue, 22 Dec 2026 13:55:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:20 -0800 (PST)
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
Subject: [PATCH ath-next v5 11/15] wifi: ath11k: free the queued QMI events when the QMI service is torn down
Date: Tue, 22 Dec 2026 22:54:53 +0100
Message-ID: <20261222215457.2646267-12-julius@bairaktaris.de>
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

ath11k_qmi_deinit_service() releases the QMI handle, cancels the event
work and destroys its workqueue, but frees no event still on
qmi->event_list. Releasing the handle reports the exit of every server
it knew, so ath11k_qmi_ops_del_server() queues a SERVER_EXIT event there
on every removal with a known server, and the event work stops early
once ATH11K_FLAG_UNREGISTERING is set and leaves the rest of the list.
These events are leaked.

Free the events left on the list once the handle is released and the
work is cancelled, when nothing can add or take one any more.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/qmi.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 3ce7c4e5c51c2..4a3837958e010 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3361,9 +3361,18 @@ int ath11k_qmi_init_service(struct ath11k_base *ab)
 
 void ath11k_qmi_deinit_service(struct ath11k_base *ab)
 {
+	struct ath11k_qmi_driver_event *event, *tmp;
+
 	qmi_handle_release(&ab->qmi.handle);
 	cancel_work_sync(&ab->qmi.event_work);
 	destroy_workqueue(ab->qmi.event_wq);
+
+	/* The handle is released and the work gone: free what is left */
+	list_for_each_entry_safe(event, tmp, &ab->qmi.event_list, list) {
+		list_del(&event->list);
+		kfree(event);
+	}
+
 	ath11k_qmi_m3_free(ab);
 	ath11k_qmi_free_target_mem_chunk(ab);
 }
-- 
2.53.0

