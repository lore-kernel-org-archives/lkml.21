Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608259;
	b=5mXqmmQLF93Je7hPoxt/bvywZgwD67QUOm6h+r+yOKPnQOYW7NrnEfiM2kl2P6z9rwqz
	 Kvb8edNBUdJXVwE9Ip2OaY9rR93rKHwLwKWAEupRUbANp7BNe+Na8TzJ3FCz5ONUbK1S8
	 jAWgpXtJLZSBgztKz9FKLTpMoT9taJRvjCv2rGJMxpouA1Cf6B46SSOsevoQP+JO2ejVf
	 Tl81R+zaGkfEH7aOt9+HliJzN81H9SBSzW/SIhorBtrS1hGvFoEZkPJ9CYGgDCmTtUmIQ
	 kSVXfJHqEmJhHBN5n0YnP/D6xbNvAPi6C81Y7/zV1Ku4KtjyzirexP0ZPLX9QD35TeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608259;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
	b=LQ0O7tjq32EpawIgT632t8/r8zsD/Wpry7q0zSpdtfjgy+rL9j8TynCE+sHIiR+8TV38
	 AUfbdJ7khpTmtMn6/bsfoNDL7RGBjCWxdenRAiaAjZqwHhe5Yuh1TiVDW16wieU2FdulQ
	 ZHdPDFBuH5JTqg6C45sLsyN+3hFVL34ldBZOOE7Z//LPdzZw4M06HHinVAS6444zoFyo5
	 5Xregz5/2uL6j5nMxJavKKmKOtBXc83wWsXMnAtNYyxXf1mFw7NvkM6iQCAfCXdF4OxDj
	 lenQcGZIIH1XJ2pmSr8X0YFPwOVzKqkgd/UugnkBg6HuNqSArOtpLGlmRD3WD1Add2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dba735RI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mcMk32Cw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D49606A682
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D49606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dba735RI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mcMk32Cw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608258;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
	b=Dba735RIIwI7CSZTSNuScIGyKrnhqyXWpiFQkgwEwJZnvTPnMIqma96UTCx3w8V1eteu3G
	dFr/cQV3ECPVLSgz9m8bXYxB0KaRLHlok0DuHcBYmbt77z2qhHe8gmDbzkodQ9oi6NSS1y
	dJqI4+mpWaBmShtMWLjL44EJPz0ROhA=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-692-z3O8h6u1ND6lzDJ3nf95ZQ-1; Mon, 7 Dec 2026 01:50:56 +0000
X-MC-Unique: z3O8h6u1ND6lzDJ3nf95ZQ-1
X-Mimecast-MFC-AGG-ID: z3O8h6u1ND6lzDJ3nf95ZQ_1796608256
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921286add9fso61143356d6.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608256; x=1797213056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
        b=mcMk32CwvG6MNzIMBB/r5Vr31iBjrm9AIqLQKYofps5DPjPG4OhwVmZFbjHbWWmE6p
         AZw0xjVNofGs/vw9cYSywKxi9PrHKSsW08X3atBlCvegSjbVsgGdryR3uZQRioUlCJwm
         ko9KoRu5OAz1vmet9iT00zbc9FZTUT1cWvQ7gI0N8XlOVzo8pMh30Qt3QDJwXFiyN6CA
         B7gq1+dHwmfztE79ILhlOUWBDsUObQYWIrGQgYxmsVwG+ztdKMyK+V83JD3GgPrBfUxx
         XdcFpt5tIvn1OnqUsUSlSPat4f3Zyzvnh/XCDhg1G7NsdylKzgiOxfQB3F1uOu8YefYK
         W+/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608256; x=1797213056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
        b=V2Hyu4gWkMc99sbTm4yCUcUzad/ZK/QPNAwgm9tzLnPtiGeh7A9wsKRU+NLb6bFIJq
         /kBRQ3MmVnOjJs5nncN4kCPnNNVYlhN5VhGiWNqPSPA14R10qAyK3l6pqYCUNFu+9aBj
         NCUg95OoY6roYctKytYijqqnP5rnm7hAKVEnc8/0I8EgUiYCrwOl0ojdvhvtjP5a4lDW
         pidAx1yGEzZb8HRgwWnw5fuMy54KH4zBXZrpPWgZCpEAJ6ug05CdTmFJO5AeuNAx6z3X
         VzJIEx9yh5d79KBfOTkQsxjzg6zDLz6cTY6BNiVfVyU7ZMrR7g+Lkgpcl8s2504C+tsM
         X3Bw==
X-Forwarded-Encrypted: i=1; AL+hErHfe9JcyMW/VOvOkWtK9eHN56QYRRafD+VP8139/xKZ8AzM/NVMYrbPVdi4yeXEjj0kc0UH8kUNBNybk9g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ALJ0xCsOyX9IAMFUROFuJjl1PPcwP+lveM/GrcFpzkr1jdDdq
	y0m+HVXXhVSam942Fa6rAqsGRrCCaIhXt5kNAQB+ni3fZ/1cfCW7Y4rdYP3k6NpLXKMq8y/h2Vi
	ZFEu5me9Fw3JHxGoT2fhGR2gxuy6cfJDIiGOz4Fh0GbR65EdmyZ1A2yQn3unC2PcPLg==
X-Gm-Gg: AZFdTZcHniZQLXv9K0Gu2sx+rYV8h7BTJyZS98q+DB5ImLwrQ2oCKKT2FF7jNbQtke1
	Z1dLlsH1Z9QBbUyOxI0aOc4X4okRVS7wjaTOydZHnOV5IZUrWOPchTa4xFqB7+2UQAEYjcwDyO8
	BkIihSKY2nbtnwG2PYAVYJUxiLI/l+Uvt0hYR+BivFkaKgKYt5dZAipWYBLwvpWM8b7Jodfy7nx
	tfwNefPGsFpqUD/g92mLRZmOOMGGudZaxM3VdiIriWpZWKIXmoHiNUVM9SrrEA/J+6IbmwYLckf
	Jnf1bCZcNpMZDljCRUo9rRPSCGuUgARnXbwYLMXWiGYY7aMU+xbHadh8RV9+O2woARDTPwn0pxD
	Ju8wydnLU7kbWvY9n7Y9ttqv4lS8100XS0Q9fklabQhwtBKu75FzWseWQpsUvlGE4QmgSKbhiu7
	SCHYIc/1ThvAFw3K2OEQEEeC4Srkt1OI3jZjeHCPJSrtOeiUo67nG6EGPr
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277872585a.11.1796608255649;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277871285a.11.1796608255060;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:54 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:41 -0500
Subject: [PATCH v4 8/9] interconnect: configure all providers to use
 dev_shared_sync_state()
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
Message-Id: <20261206-clk-sync-state-v4-8-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1245; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=S31xnCOz9xauZ3M+xN4gwMnEe3rDF7yPNUYA47ZAChU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBG6E7lqzJax8+9aJG39x65UcOSYntnTlwalnbyx8n
 6CbzMsg1VHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBE5i1lZJjZsudh67SN1RzL
 E2SPHY40/LqOv9qKcZr4/+j0FfrhD3oZGRb0OzL0XEmb6ba9V7nRyGH+fOd9G1a9kA8w1nadxdz
 PxAYA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Set in the core interconnect framework a sync_state callback of
dev_shared_sync_state(), which is used instead of icc_sync_state() since
a single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 88b9f5552587..ac719026edc9 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1203,6 +1203,10 @@ int icc_provider_register(struct icc_provider *provider)
 	list_add_tail(&provider->provider_list, &icc_providers);
 	mutex_unlock(&icc_lock);
 
+	if (dev_set_drv_sync_state(provider->dev, dev_shared_sync_state))
+		dev_dbg(provider->dev,
+			"already has a sync_state callback; it must call icc_sync_state()\n");
+
 	dev_dbg(provider->dev, "interconnect provider registered\n");
 
 	return 0;

-- 
2.56.1

