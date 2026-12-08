Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742429;
	b=ea3uw+KNXs5Xpz7BgGubbNdBERNA9zfjNB7/WofifQL9QryVqJhDQH0SDzeChyTZylFE
	 uT6Jzlz1GGQ+yG0j1AiJC/R9QggzJ4Wj9gnBhA7MgQJjpGIQwhI1zE/q0vXsGfhaJ3xGS
	 Ybyr+TrVUeXH6rv9i2j1NMeDYziyhwGlfX5i7S9keA8JyfPWwREcnJX1ZFXNX7YPtPz3n
	 a4uL6ZIa1up4kV0gpaBXxUGT5jxWLlg5tDTLNC8qwPLBu29J7N41R7uNPqti0vixHIdZ5
	 OX80T7k250su1vebfklCGv3cUBMspb9whzdjXUnQf32xPi038VmRCW8SxJDRKK6arSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742429;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=gAgXNd8380MU/p/ZXQemXxLUmAPURODFJBJUEg9rMGc=;
	b=ZJnfAJSJaSXtaIP4E+7Pnntb3D6SjBXxMFYT2E3BsXUmwk5h+nz/EoH691BDT1G//rMl
	 tF4Wu1OrujTHfcIJH239dYxwRPiVeS9+dloiTGT7bcW1kJMoUnuAfkt+sZ+MXZ7NQkFBT
	 IZ1RxGR9JbeCDt9QOsHRPzGQetkVs8I2b0y8F/TZEnw5R+Ce/2uwZplG5CXBlzDGaa+5o
	 JhxbyAQM1bu1O9vGDED4d2fp9AdxAaUCcyruybHMXpaPyzBnKOO9MkwPknmAwWw3P68Pq
	 7g14SeDvNOOFqgqiTPiqKEYuiH1MmbVtwQ0QzWzCpC4yGd7pJTXBKHVBcDStDKx1j7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GrvDc8XZ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C4A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GrvDc8XZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A02821A19CF;
	Tue,  8 Dec 2026 15:07:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 73E6260259;
	Tue,  8 Dec 2026 15:07:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE6E611EA0861;
	Tue, 08 Dec 2026 16:06:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796742422; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=gAgXNd8380MU/p/ZXQemXxLUmAPURODFJBJUEg9rMGc=;
	b=GrvDc8XZ1IGOJKrAf49grrMudCQEQhtNa3Sr0hF9R4xX340esmnpiqolbXLJVF1yrbe3K/
	rAt616A4JG9kilRAIse0SCFDvE64eje1gZAjQQaAOmImftMtpzksyZ0wqZsBLDi3SWtmIS
	UEG3NEjrSI2TdSwvu3nV0wQ7IWp3cKpqQc4/TV33XNkET7n5Jy0sOaGE9vQ8r/tfB5NLlM
	adN2T0saCxIjNrPU+EPBcwzNBUcntS9///0ubSdXw/AB8N2u3PWyDB54Ot683bh1OI1NVm
	QWFQ8IRF4rEQqfWyL7T/uMpRxrp+wEH69g7yrLbvA16PB8kD/f5Pg+75McxjOw==
From: Kory Maincent <kory.maincent@bootlin.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Cc: Kory Maincent <kory.maincent@bootlin.com>,
	thomas.petazzoni@bootlin.com,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Subject: [PATCH] drm: of: Fix drm_of_get_data_lanes_count_remote() return value documentation
Date: Tue,  8 Dec 2026 16:06:56 +0100
Message-ID: <20261208150657.357452-1-kory.maincent@bootlin.com>
X-Mailer: git-send-email 2.43.0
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
X-Last-TLS-Session-Version: TLSv1.3

Update drm_of_get_data_lanes_count_remote() return value documentation
to match the drm_of_get_data_lanes_count() return value documentation.
The drm_of_get_data_lanes_count_remote() is only a wrapper around the
drm_of_get_data_lanes_count() and therefore returns the same error
codes.

Fixes: a8c56e00c608d ("drm/of: add helper to count data-lanes on a remote endpoint")
Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
---
 drivers/gpu/drm/drm_of.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_of.c b/drivers/gpu/drm/drm_of.c
index 411f258d9f916..3f1557b2bd6af 100644
--- a/drivers/gpu/drm/drm_of.c
+++ b/drivers/gpu/drm/drm_of.c
@@ -547,8 +547,8 @@ EXPORT_SYMBOL_GPL(drm_of_get_data_lanes_count_ep);
  *
  * Return:
  * * min..max - positive integer count of "data-lanes" elements
- * * -EINVAL - the "data-lanes" property is unsupported
- * * -ENODEV - the "data-lanes" property is missing
+ * * -ENODATA - the property does not have a value.
+ * * -EINVAL - the "data-lanes" property is missing or invalid
  */
 int drm_of_get_data_lanes_count_remote(const struct device_node *port,
 				       int port_reg, int reg,
-- 
2.43.0

