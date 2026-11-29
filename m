Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959928;
	b=lc9TwgCbCK5ohS8Ccko95GehGQYv3IFJVGlZrwy0DCWfnQHtFny4QcVCT/v+R1IZAhAB
	 Ds0kyOpm8lfag66n50jH7JuYyo+f+f1YtWThmb9sgU68kHM6U0uyza2L0ZVJeJ0nDt6vg
	 ON8la1hVabwjbsqm/oQoH8WNV4Hhi0lSQES6giKRWQHq/gGdij6hspKNEb9iJ7Jjbylvl
	 6ZoDlXnT9hRL4bTW0sjAAO280fXfL/rq4zcM0CxJghdA7kvYtQvkGjvJV+iMy6qBseJze
	 fZb56HnaYJYYTYoFNB/Oq3eDgm7hD434SpPPkHs5M+nIPKsRL+dkJ2b4Ci8ToQk+cBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ESNoaQUzmk1BkaQJ6FaZLHlIU46K3VzSfU9ga6HXVXM=;
	b=LGywKw5fbt+pLr0Hmga8kn6hQV4ZBpvGsngN0k+Xw0TQhBBVoVn2RqPpZRahkJZ7twdS
	 /4yLNqznK79trLMd2fKnaN0E/xFefCSSQjr9MrDdu+1XyxwI+SIh0hLZyVpLbRlLYDGYG
	 PCWnR0iNUVWnfsbb4K+OYi5TGkriOuwosDXTV07fWG7UWNqEJgX6Kduo0EQIMIcvasA6A
	 l6ieKpDnyB9JF/NP02bg18bHYD3RoDUN1Qak1MMpsg/RWQOChSSDHweC1apgSuhn2kptY
	 nOfr1GSsR4DoQ/LL4pKDvj3n/PkrWf7tkFg/fGRjhvFYtv16L+Ck+f1ruofa9fLkyMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UneobUT/";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7130D606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7130D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UneobUT/
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so5646527f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959926; x=1796564726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ESNoaQUzmk1BkaQJ6FaZLHlIU46K3VzSfU9ga6HXVXM=;
        b=UneobUT/I1DQ4ZeCqfQEfO60PeoODsxJ7SWM4YgwirXww4TotEcBMrokYtScQ4R0ZN
         vED325a9uRFXXJmuugiYsADTwYVOZ0e6iXzc48Kvqj9m5lhiEahF16zRMT0nb5+jmtWW
         ysVgOQhFgoN1g288tcia1LXe7cLATYNisItU7eX4/TwvNYNzex8kI3Iy8ppH4asAR0Ly
         mj4GBKhVsJO1pGdu6x2js2m6FT/q/jISH4O1oP3AbFH6ViQm7Uv7MqMLFD3Bg7a9Ob3B
         LNVflFSPloPxwBKwQsPht6O+wT+5hdM6t8931grvNWNQRxWmm6dcSEG4icaE+Maae/Pj
         rSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959926; x=1796564726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ESNoaQUzmk1BkaQJ6FaZLHlIU46K3VzSfU9ga6HXVXM=;
        b=H79MLUpEt3qik1Om/bC45qYAnvfrLK1TWqiftKiqk4yGV7H+WqGdzHWoKoodFjOKCJ
         YNKBDjaQrS2wd5NxMp584+i+sUgLuzxbEGM8tjJW+3Flp2UcyA2g8hpcYfj/GIxLrkD9
         FaSoIt9wX4hh5HomAxEwHWMRzq3+VMP3+WBznX0uamucGe/vprPoeCyggc2Wy0or8gwl
         M2nGp/JZPxbpazaB4x7/OSXwed+0hhidwm8tDEbztlm0PlAoDdu1jaaePyex9zrYPluX
         YCg4HT5JtwngE7M9vQuqp2ECZGO8VhZmFaqp/NBgw856QMiMuICWAYKZRElcO4mZr3lp
         Fh/g==
X-Forwarded-Encrypted: i=1; AL+hErFMM6onSSBFW+NE3mpfhYwjpuUofvyqfgdElkWoDxRfcNMjiLuGv928m7m/ONpV8MvQPZmIKb7xTDDgzGI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GCEis36V+kM1ilORfdDRkpZpLbWrGIURtzH3Yly7TTCRElUBE
	br/nu8wbZFq3HDXEiD7PoJEOCjDlOsmQDD89Iu2CONAu+2O8DZXV/TTz
X-Gm-Gg: AZFdTZdIkQQgsCQxuylyG0zPjlpNIpQHphFRqqyKSI8E0m0+Yr85rkiEuBJvX618trc
	chgXtsrCCKORLRtQ0e25AXdocF3NPFBm5J19rDW2OANYLkhIiWTJO6Tf/dszHQnqjm0vT2EYG1P
	7HqYZ0WHFe4+SWafRLU7eJa1SNB7FkxKbHhP1cI+M082aB93C4g0oCyUWVOIxLaFGFJx+i8rqfn
	duii/BcmQDt71K8XGA+FZ0ncoGs57pMQFmIw6HyjeknxW5TThMXRUzmwbHOurJH6xbQubjNm/NI
	spz46aVIon19rPrs6ztqO2BxZzRGk5vkl3t0dh/m415ae7ewQZoiCqcJNLbKbCItZ1cQayVhmOR
	+olI/JrkMO3OilvtsCD9I3/IshElq5Z3i7CK1TRWfmMSd4odCpAUANoFRPdXZz9cPd7NqwikfOc
	H3wmfKMDLitXR6gtMoNoILn0bVLD2sGVclMmppsSWyl/H/l5SspsiITDdbAMPcRZ5bTrW0b79Vf
	B/Jjdnw9nrfyigvb+ZZaPUd9vxAdblQaO4KbtHz2qQT7iQuRVtbu+rs48xYl0hF3DWfc66ZSTW3
	pPYSlwSTZNPiIdFIkMUIz8Qp2Ch5kUxuFF+w7DFEg38oA9tFzjg8cx2y
X-Received: by 2002:a5d:4d4a:0:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4abb5fa133amr42707817f8f.57.1795959925740;
        Sun, 29 Nov 2026 05:45:25 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dcf9sm57880432f8f.32.2026.11.29.05.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:45:25 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Sun, 29 Nov 2026 15:44:37 +0200
Message-ID: <20261129134442.579-2-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261129134442.579-1-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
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

When the remote service goes down and comes back up before the register
work runs, the work finds the service running and UCSI registered, and
does nothing. The restarted firmware is then never initialized, and no
longer reports connector changes.

Remember that the service went down, and register UCSI anew.

Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 2696e0b978f6..053571027182 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -77,6 +77,7 @@ struct pmic_glink_ucsi {
 	spinlock_t state_lock;
 	bool ucsi_registered;
 	bool pd_running;
+	bool pd_restarted;
 
 	u8 read_buf[UCSI_BUF_V2_SIZE];
 };
@@ -314,18 +315,22 @@ static void pmic_glink_ucsi_register(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, register_work);
 	unsigned long flags;
-	bool pd_running;
+	bool pd_running, pd_restarted;
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	pd_running = ucsi->pd_running;
+	pd_restarted = ucsi->pd_restarted;
+	ucsi->pd_restarted = false;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 
+	if (ucsi->ucsi_registered && (pd_restarted || !pd_running)) {
+		ucsi_unregister(ucsi->ucsi);
+		ucsi->ucsi_registered = false;
+	}
+
 	if (!ucsi->ucsi_registered && pd_running) {
 		ucsi_register(ucsi->ucsi);
 		ucsi->ucsi_registered = true;
-	} else if (ucsi->ucsi_registered && !pd_running) {
-		ucsi_unregister(ucsi->ucsi);
-		ucsi->ucsi_registered = false;
 	}
 }
 
@@ -354,6 +359,8 @@ static void pmic_glink_ucsi_pdr_notify(void *priv, int state)
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	ucsi->pd_running = (state == SERVREG_SERVICE_STATE_UP);
+	if (!ucsi->pd_running)
+		ucsi->pd_restarted = true;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 	schedule_work(&ucsi->register_work);
 }
