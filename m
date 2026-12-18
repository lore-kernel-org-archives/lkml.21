Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626641;
	b=rygwvykaCdLwjH+Yu/IyirynLWR3PHHJsvqArVz4LL88dlhkiyiCIwzQsdmI+2uL/O3h
	 iwIjLjxcGVVspxbw8m/hDAXvXuqFuofvZ6KKPADFdEUjvTaWMBrjnaa7MMQUEW/APP1PE
	 1Khz35JbgG3P5FyPs34QW52/abMKKsDkRXGD1nEhnAobIWvpYcDHf0lqMrf6h1f352HiZ
	 sxrNc4VfOimx2by+I51urEBA5G3v0Hnrw6MAkdSkX7NfhTCsRzExRsOblN6a/ZuC2ilY0
	 DQyeMNC6JIsVRgP6IwPYrpUZFtctJih9DyqdaWDD5pJpG7kwKLAmDw5aWTR77+nLNxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626641;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Mk1DD52Gim2WcVELjYjHdGmX/Pit3E6wopAhC+h+RNg=;
	b=oWiXi7GCfdUfnUvEZgmzoJwLSGjEvK5nX5Ch2z24SuYg84E8cHM5434X/GD2TfRLo6r4
	 SVYeHQrrpJVEXdvxcopYSFJfHKyAnZske3ITPMwouNyJ2lDSWbZHfnmwbsE2clQnOHG+T
	 J5OsG8q4nEfd5fZLsttk4LN1g6xw8C8OYRjtUgn2211gDuMl/Dd4ENFhE8/zDclnCnbvN
	 7P4rQw4vnBEXVeGuS6MT/2gNTmRBe1JaJHhep3fT+wQme1CgfyZbsKUTlXXF8lhe7N60r
	 KujN+Ssr5nVTfNv7Kn0yVsw4+bqBymkESvRHEDfILGS8QOwOGiTKtoiUQ6J2xFootHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cMaVR8Mt;
	arc=none smtp.remote-ip=209.85.217.98
Received: from mail-vs1-f98.google.com (mail-vs1-f98.google.com [209.85.217.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF23606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF23606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cMaVR8Mt
Received: by mail-vs1-f98.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso643618137.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:44:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626640; x=1798231440;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mk1DD52Gim2WcVELjYjHdGmX/Pit3E6wopAhC+h+RNg=;
        b=gut6EMBrcoGJrzyk/CgYkalvE/PzrrHy+sev/kPPfZLWjKpbse9x6q0Fd0KgQ80NHw
         3QQdI9CpOn86eFw0iysld3TMyfLsqyml1R2LZ0dUj0KphQ0A88HGmaB7b5Osni0uyoPV
         h0ZCORZ7n3WdZkL3Pv/mGZ0dH2K5/khqtW72WD1ADYDcx/laqxC/ZcTTgGApie5lEFtl
         HDDBqnCXbfephhQ5+pVcXwCjnN+Nu/XB/ZO65KhHbuWOOPL2ozjkZ4xinkB4Y7WgAi78
         U4X9w+gWn9YIUcUI7DgJjjk/rxS/FfUpf+XwaTobf90lZ7YdtLbjzwOXbfFo7r5qC2l0
         QybA==
X-Forwarded-Encrypted: i=1; AL+hErFnzhuv1rlGZYX+nmXZg7KELl95BXTbF3+3SuifD3EuMjxu4ERmH0sTP4JsVLAHONkLidscwEPXByZCKng=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpsdsbiJHD7GuP3Q47YOKb284ODQuhKWlxucifP2DBhv8KXo5N
	HkPrf8oxiq8/3I7jMycIHw6L8dzZTcBwKwWtZWiQmtaMkCEF9RYAlwtNihAIGAeo2dPogPbB/l2
	pr4mb98+MkHZV9TwzF0fLT3o3ZjMbgAAok02oLM2sb/dIps0/7q6QgPCyBGrhX88fYOAZqG5JOe
	oNJxfjuzpFrsP8Uugtq0nu/HkusQ3UmBg63L2g2CawnkkV58X7RImXf6R2ArZ5iymHFNpVl+7jd
	ee3UEgzOYmpK0pD
X-Gm-Gg: AZFdTZdTPnO939EHvNMfsOUuL9K6J5f6mbr9vztg98iMKCYCGJIhgrbpNWNlYImiW+L
	Cf8TH/E49xma7yx5YfwZxs0a2QazUhW3QJtNe7B92YZ5Q7jFkAzH4sRKZKsDslTspVcOL97/nQO
	oiMV9Ll6dkcf/8Nf7HXiBlW7wfyMIK52PrnkrGLTbWzOc7LYsTmDzefs1zJ/fBkBn7JeJn9lGsX
	jGVxfjSYxQhr/BvWiWfcsbICSV1+hAjxvdw7loId7upHg77LAp9rXUswWsldi9M4hDYfpifB5Mz
	dOHSwq2IPpQOeJyVnG2XmN/sHjhZVqbDsdabR/oQhHAkdlZdHXkkq4aKIVwtMfXELrdsXopAsEx
	mjSEGtjfHMw0d4m1UVZi1D45q2o0Cxe/p813vUvtXuPnD0nNrbaOhUNJcmcdTohIKreM1O20y0w
	L/9vM0sqZMi5gqPRSFHAych9veBd8FSTwKH30FdfgOfAVKPQ==
X-Received: by 2002:a05:6102:41a5:b0:7cd:3218:362e with SMTP id ada2fe7eead31-7dd6c3016b7mr2911201137.29.1797626639623;
        Fri, 18 Dec 2026 12:43:59 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a17f0d769bsm589466241.13.2026.12.18.12.43.59
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:43:59 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a66so5524370c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:43:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626638; x=1798231438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mk1DD52Gim2WcVELjYjHdGmX/Pit3E6wopAhC+h+RNg=;
        b=cMaVR8MtL6Iwi+7jUEs29uZl9UU54PiUCATeDW0AzyMgbMX3x9HmIkHmAClBmtiYA+
         Rg82x1Bt5dAEprnfzY3CzBbRmkQwu619qcu6E4oNN0pE9+teShrmkIFQ+N5pEnUvyBCv
         YNeFoJsO0Ay7k+7C33FDPt4Gy0o/tui4etIiw=
X-Forwarded-Encrypted: i=1; AL+hErG/herDamoCd6o01ydovHC5XD0N3Bs+2+fv+Lxxi4f64GhV4uJ/mkm5psq3ISnVHmTtdsMQHNwurefPvFE=@vger.kernel.org
X-Received: by 2002:a05:701b:4519:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1bc0b673e60mr5915821c88.24.1797626638478;
        Fri, 18 Dec 2026 12:43:58 -0800 (PST)
X-Received: by 2002:a05:701b:4519:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1bc0b673e60mr5915789c88.24.1797626637773;
        Fri, 18 Dec 2026 12:43:57 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm6803093c88.13.2026.12.18.12.43.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:43:57 -0800 (PST)
From: Kamal Dasu <kamal.dasu@broadcom.com>
To: linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Subject: [PATCH v8 4/6] mmc: sdhci-brcmstb: Switch off the CQE for panic writes
Date: Fri, 18 Dec 2026 15:43:38 -0500
Message-Id: <20261218204340.226441-5-kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218204340.226441-1-kamal.dasu@broadcom.com>
References: <20261218204340.226441-1-kamal.dasu@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Allow panic-context writes with sdhci_host->panic_write, and set the
CQHCI panic_disable operation to sdhci_cqe_panic_disable(), the
counterpart of sdhci_cqe_disable() that takes no lock, so that the
command queue engine can be switched off in panic context. Without it a
panic write is refused while the engine is on.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/host/sdhci-brcmstb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mmc/host/sdhci-brcmstb.c b/drivers/mmc/host/sdhci-brcmstb.c
index 7c17a3cd6a6c..cccfe2aa5f31 100644
--- a/drivers/mmc/host/sdhci-brcmstb.c
+++ b/drivers/mmc/host/sdhci-brcmstb.c
@@ -330,6 +330,7 @@ static void sdhci_brcmstb_cqe_enable(struct mmc_host *mmc)
 static const struct cqhci_host_ops sdhci_brcmstb_cqhci_ops = {
 	.enable         = sdhci_brcmstb_cqe_enable,
 	.disable        = sdhci_cqe_disable,
+	.panic_disable  = sdhci_cqe_panic_disable,
 	.dumpregs       = sdhci_brcmstb_dumpregs,
 };
 
@@ -516,6 +517,7 @@ static int sdhci_brcmstb_probe(struct platform_device *pdev)
 	pltfm_host = sdhci_priv(host);
 	priv = sdhci_pltfm_priv(pltfm_host);
 	priv->match_priv = match->data;
+	host->panic_write = true;
 	if (device_property_read_bool(&pdev->dev, "supports-cqe")) {
 		priv->flags |= BRCMSTB_PRIV_FLAGS_HAS_CQE;
 		match_priv->ops->irq = sdhci_brcmstb_cqhci_irq;
-- 
2.34.1

