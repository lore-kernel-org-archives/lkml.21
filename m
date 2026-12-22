Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974446;
	b=yzEVaKf/prRYbr1biID1WR/qhNg+ybrxLPH51lmKrN/JlCuyCApjGRZQNy4NrB2pHgB+
	 dwswwqwOmYmj2vf9GXd2KYXOrEiQTZNtelOjJJk71j9vBXTWP9csI051foxMU6QeuJOAd
	 tRgv9bHnnHu4iXeQK447p/NJDXpatZDR2iHDpDgYxGKME/W2Pw6msVodUi2Gf0SFba9Bb
	 oNOAu0MfjE8hvtC6QJLiYyJhqXLJ/6cyNRBctGe/gEghJJwu9JQ/p2rFfn8zK4N7kSmwo
	 3YkebXwnIof9BSVy2gyrVMELzwIIvIeAhlnbUCsy+16dJorlfwQ8ZJVfn78yVJjZ+wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974446;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=Sja75x/c/ECBWem5FiCWe0qYoLGmBPiLd6vLdSrfMyI=;
	b=gjg0EiK+YThOa8jxd9ZwH7RfVqVRv8iq5nFsmtop2JxHPb0K45sNiLtil1r6I5INREQa
	 jMsFQ/ITsWfK+jzOGt+RcKcPQ02DkW3U2hwDCEcYFCvwNIze/71wnG2ZEyg3CUtPVW8A8
	 upNxhE4lnd0OLVUv13LTggYDVp/wOTQ0y3+Ke846D5jezaYRbYvs9vFFWGjE7pRaBrllK
	 9jO69+PD3aFK+Zlfwpo5p/b61XjH0YQiKI5Isg/6kRgsQjOiOwtw+uSck9cu+c/pYa09V
	 nrLS88PWVbhZCxJfDHI5gnaiyo4eIBtXi0vz7R1RFd5eHkuD4DGuHRFZgCllC5Ic9Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kmn.io;
	spf=pass smtp.mailfrom=kmn.io;
	dkim=pass header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=JfLtf7nA;
	dkim=temperror header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=Fr5silqQ;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3DA606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC3DA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kmn.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kmn.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=JfLtf7nA;
	dkim=temperror header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=Fr5silqQ
DKIM-Signature: a=rsa-sha256; b=JfLtf7nAXWi3mWn/JiQ0GtTvGjG2CfMDuvGUmS7ywDJoFjwl3A+/Bbs4oHsu0fxxP8T4AtCRYeJUxjD/+i07LvEF9OY7dAxevsE2IRDmBjS5dUXU0jLRmWYwR99Cex6c4EZx4xqSC90ARv3LDXHbfZhztgmoIhrp9e+22G85xWRBKleaBuqatqYN6WAeSrfaiM/eRQG7NOCP5cY8vpwi4w594wc9m04DOx/9FzFQAkVGHQovewYDMdlUW3JDYpCDZUII+erL+8JDN9tUdF/IVQfdexjkk4bWspHBTT8/ve9crM8wcxSbL8NZss8a56uUA5kHBLqqwh8r/WccbNiQ9A==; s=purelymail3; d=kmn.io; v=1; bh=hV2QJHM63/A1LecjuAek+Lw3lf9B46vdjzf1ITZFFIY=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=Fr5silqQYBDNsSNFQsSwpkVQ1hCvPuAxoT6Olv+x29K74pl5HXDNZQRXaDf42hdpBccjeBpC/3j1PzBwvNnqW2LDdKm/nLMapx7Mte5AImO6xMv9PPJnyv5lvkA4uWd4m0EUSejvjyIZfX8MNAVO72Vhu04BR+c4e5JzLjNG6vecg+JFyIXZZif1LP2KeRvIosM7GnmmSxakpzaHBJejmf2lcHKAvgVVE/tfyf5ay5/7b+i/mEt3P+GK0VVCY5LqB28/dy7bOxPEV69suQ/T6Hg+bvONtoaSbnShbva7LLje+UpO4FCEvMwAzNHBiCNeObOI6qLNQuMdMR+AecpZ4A==; s=purelymail3; d=purelymail.com; v=1; bh=hV2QJHM63/A1LecjuAek+Lw3lf9B46vdjzf1ITZFFIY=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -598162944;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 22 Dec 2026 21:20:37 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
	dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	Dan Carpenter <error27@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/6] drm/gma500: unmap the aux VDC registers only once
Date: Wed, 23 Dec 2026 06:20:17 +0900
Message-ID: <20261222212018.3011767-6-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222212018.3011767-1-alex@kmn.io>
References: <20261222212018.3011767-1-alex@kmn.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

On Oak Trail without an aux VDC PCI device, psb_driver_load() points
aux_reg at the primary vdc_reg mapping. psb_driver_unload() then
unmaps that mapping twice, once as vdc_reg and once as aux_reg, and
x86 warns "iounmap: bad address" at every unload (seen on a Fujitsu
STYLISTIC Q550).

Unmap aux_reg only when it is a mapping of its own.

Fixes: 2657929d4e7c ("drm/gma500: Add support for aux pci vdc device")
Signed-off-by: Alexander Kamanin <alex@kmn.io>
---

Notes:
    No stable tag: the second iounmap() finds no mapping, warns and returns=
.

 drivers/gpu/drm/gma500/psb_drv.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/gma500/psb_drv.c b/drivers/gpu/drm/gma500/psb_=
drv.c
index d17cb5b4a4bf..c9093a45c2c7 100644
--- a/drivers/gpu/drm/gma500/psb_drv.c
+++ b/drivers/gpu/drm/gma500/psb_drv.c
@@ -210,7 +210,9 @@ static void psb_driver_unload(struct drm_device *dev)
 =09=09dev_priv->sgx_reg =3D NULL;
 =09}
 =09if (dev_priv->aux_reg) {
-=09=09iounmap(dev_priv->aux_reg);
+=09=09/* Without an aux VDC device, aux_reg aliases vdc_reg. */
+=09=09if (dev_priv->aux_pdev)
+=09=09=09iounmap(dev_priv->aux_reg);
 =09=09dev_priv->aux_reg =3D NULL;
 =09}
 =09pci_dev_put(dev_priv->aux_pdev);
--=20
2.56.1

