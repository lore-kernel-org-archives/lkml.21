Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380196;
	b=QDjjwmDWRz4c1wptRUryZlz+WcB9XrgMzVmbXFfbLPOJleFtIq/52/ommZ8xpLrBDjw8
	 ww2Q33ZyCJZgmaTKhohsJr8ArbSR6xcLaAWrSe3x75m508uYg6Zfy/x1107YleDOdy6Wq
	 IGhTt7YhnnDNu/87XWurob2nDpBH1tXlc08thYh3/T7sIBI+ZzV7P0bQzebVwe9yeV8CI
	 s6Tycwnjy6XCd7aQU9jhqXPPkDUQr2+dsqpoEUMpd6iIADoALrX7VHR2yCN1nSg1dGiBL
	 EdwA0YS3p2ZYr2Vq33Z0xkUG6GcTCENKF+kymIb5E0glUV4ERDZaCbKHd8Z9HBsKD9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380196;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
	b=MLp/ekE7BzVTkyctnzU10C+BvmDLIz1K3T5PHhPnoXRlh7SBbMv+OnilYOIlM5BRcBie
	 WueXmb3iTHoF1YjJRcVIpBGvws/8X9iuNWz6nqfdzcyD1KwG2Vupx7sc85z3j8yUBOUT7
	 iwa/u6YAvlYDdugQ5vtFWPL8dXMnCUhTiUpUclSrbCev4jVlktMxcLNdOmbgMKfWdTLAv
	 ub1HOBt6ckFIJXxjQjh74BzyCogAHZXSCsSkgJTm1jVeuM/5uXIDne9V14Bq7YYmGpg5p
	 sxv85oen2dpg+P1xZrYvtESJnl8XFFqRKDcSSbA6utWtaMYABrFe11kKcUkMLXuz2+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Nlct/AfJ";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rmla99HC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8CC606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D8CC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nlct/AfJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rmla99HC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380194;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
	b=Nlct/AfJgWGQt/JlMwQr5KSUfhZMjba3uh58VTXeK0j+HcSCvrSqEt94uKySixrg/Q/duy
	wSwrDzXuFuyLiVa1/4upijjXtMCVOOVBSm+dypjhBLiAnQJkLEd2IjGX3OIXV/uhXz1zND
	qLkMbFT8e8LBsosWOQZvFZNxsNHYsy4=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-486-ZAwHfq6tM3upMW1JqT_qJQ-1; Wed, 16 Dec 2026 00:16:32 +0000
X-MC-Unique: ZAwHfq6tM3upMW1JqT_qJQ-1
X-Mimecast-MFC-AGG-ID: ZAwHfq6tM3upMW1JqT_qJQ_1797380192
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so2340456eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797380191; x=1797984991; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
        b=Rmla99HCwiuNmN+Lj1+/2j815JXS3dnEDbgIQNiIre9VgzHXk86UcC8CKvRJ8o4SOC
         INKELzMy1XjT/GVJUJYcPTZz3aMCO8aut4bJ/icuZBRQ5UUWzJXJJf79N3E0jXNng7b5
         W2KcXzFkndhTPzaUKR/Zqn9H3bU7155wnPmnVsezhza7pi4SC1++9ZRiXZP/03Td1Hko
         mTMTSlR04ra0gQiGKoEtGjGCt1caPUhrobrsBM98V69yV0/+Ss+LSXtd23ofxG7Ly3e+
         KkPPEmT6M5tOfgGfNp8AJgynHQsg1BzY6TjRg+cQ2idzLTetXFcuBLn22VVt0LikUYwt
         0CsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380191; x=1797984991;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
        b=tmQ1aEFt3mloc+wARRD4uZ8YS9vMl2ThGXl1xX2//GKX7zhKx61ngocImNV6fGSQ2c
         3Iu0Z65zcEWGvkmK1AvSumtCyq+lAr551pMBWCU34QmeRSR5fkJf7aL06JwxnPU0n/5j
         fE0EJxcfnd+3oiNC25TGnm7T2QcIyEAHSqiXcM7xTByvMLRdb2W2MuL7xwoIr3Y3mcAa
         KhIu56kEpV6ufPnca/Aky1SDXI/XPlZOHvvCuS/BGtuTAqIyYfeQb27Xlq2KivMaE9sl
         K7wPj7FQBZgKPKA0fvbMglTbGSrus9ghxujsOwmAMtkJhBWMYptY3vtX8UmdhcBq2T60
         xLKQ==
X-Forwarded-Encrypted: i=1; AL+hErEyddU8ZfiBDXwboPhN6ywtxJbf6cZWLid7Zrf3zEwePd8SVcYo14oq4CwhjARyuYOIkvVXz3yaDAlbD9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy/uj1RlteAFeSr4yxTwgCNlK69jz1Xu4Fo2y1GTOddn0GNqaA
	tziQAubfPUg+zGT0C7hT9iLfXvARC5MW+VYo84nlFWkNExxxruIlr41ZQK5cw7mvXarNem8Z/gq
	kBEebSKCXLehAXMnU7dN55F0gcjXVq3Mi+Aj+w3wNWHBt4OslAv6vVmlib0lxtrTfJw==
X-Gm-Gg: AZFdTZdYPlxfgcn/st/v1/BZGbZHc68iyDkO6zJwKU3U7gyl001JUB+SxjEe6YVT0mg
	eQW+NIthe1tTvMAcc3D40vnk3OiBrBhWxqZzZmZrPz0TvDg7c2jCDAZOgZQ5BY+qTQHek/RcwJc
	F1sx/vpc7y8yyCnkz4/1h1LcFJ53GwEjcF+uOJYes2fa0jrLzRmPDFZRqJ691NY9Z7xAw+ftNfH
	tODV0C4lhNiZl7woOTt3WkqykxML521BIf+6KJNDM//piwOPS7ttj46vETG1+Ak6PGr/r5juZ0q
	zlvInxy1fIdI3ZgCNjMDrrIewCKI0U53nBn0ond9UOZgpx6ubQH9rPmRgrBlp0q3lVoTcIJNBbT
	Mbq1cAKtatAWbdT2hKGfp5Q8MEeRDQfwsUOqwzjmttB+CoFr3FKNF1xvyPINmv4ckwd+xycohEE
	whfJOZKjp+M97nd7yOdNOyUC1YNUw=
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr323425eec.10.1797380191433;
        Tue, 15 Dec 2026 16:16:31 -0800 (PST)
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr323387eec.10.1797380190879;
        Tue, 15 Dec 2026 16:16:30 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:30 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Subject: [PATCH v2 0/3] dmaengine: convert to subsys_platform_driver() and
 subsys_platform_driver_probe()
Date: Tue, 15 Dec 2026 19:15:56 -0500
Message-Id: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQ6CMBBFr0JmbU2nKBhX3sOwgHYKY0IxHSQSw
 t0tGFcuX/L++wsIRSaBa7ZApImFh5DAHDKwXR1aUuwSg9GmQNRn5fqaQsuBlLwamUWhsyUWmGu
 PJ0izZyTP7z15r76czAfZcetsRscyDnHePyfcvF+++M9PqLQqL5rIucbn5G+RXFePRzv0UK3r+
 gHYOZrRwwAAAA==
X-Change-ID: 20261105-dmaengine-subsys-1dc716130f14
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Paul Cercueil <paul@crapouillou.net>, Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Zhang Wei <zw@zh-kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-actions@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
 Brian Masney <bmasney@redhat.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1581; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=vWC1hF9/D8PQuS0lvw4agVr53R92crZh0ACLAT7qYsI=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVb/iG/sudOjV51aGcPSVrPdc53O2MkjKX+b5irev1p
 J3cEg/6O0pZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZiI8h9GhhOavSzh3xTbFz6w
 rvXfEuImyhRbs/CEhFnvnvWNbtO8exj+1+r+n5flZDt3Ssx+m8bFvSb3HrctPvS/lashXWDGFaO
 FfAA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Reduce boilerplate code in these drivers and convert them over to use
the macros subsys_platform_driver() and subsys_platform_driver_probe().

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
Changes in v2:
- Rebased onto next-20261215
- Link to v1: https://patch.msgid.link/20261106-dmaengine-subsys-v1-0-780eeddbf3ef@redhat.com

---
Brian Masney (3):
      dmaengine: convert to subsys_platform_driver()
      dmaengine: convert to subsys_platform_driver_probe()
      dmaengine: fsldma: convert to subsys_platform_driver()

 drivers/dma/at_xdmac.c          | 12 +-----------
 drivers/dma/bestcomm/bestcomm.c | 18 +-----------------
 drivers/dma/dma-jz4780.c        | 12 +-----------
 drivers/dma/dw/platform.c       | 12 +-----------
 drivers/dma/fsl-edma-main.c     | 12 +-----------
 drivers/dma/fsldma.c            | 14 +-------------
 drivers/dma/imx-dma.c           |  6 +-----
 drivers/dma/mcf-edma-main.c     | 12 +-----------
 drivers/dma/moxart-dma.c        | 12 +-----------
 drivers/dma/owl-dma.c           | 12 +-----------
 drivers/dma/sa11x0-dma.c        | 12 +-----------
 drivers/dma/sf-pdma/sf-pdma.c   | 14 +-------------
 drivers/dma/ste_dma40.c         |  6 +-----
 drivers/dma/ti/omap-dma.c       | 12 +-----------
 14 files changed, 14 insertions(+), 152 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261105-dmaengine-subsys-1dc716130f14

Best regards,
--  
Brian Masney <bmasney@redhat.com>

