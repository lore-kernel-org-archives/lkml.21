Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974440;
	b=rApHeMkSuhxB2t1IqZLjZD54yTSZO+DcSACp6vi+XJ3XT7eaNqMIMWPMwgSzTilQRM2p
	 1xEpMAxkcZOXdyshKQmYRdI7HfvrFVGe4Tw6ygjbbTMWMGM3MaAjUUum4IwIxLG8kWIBB
	 96SdzfuR2n71PVe8EG1f1mKFDsgUJllIGvY5AtQiVamT457/95A0jLzi6d53qxasuOtzs
	 Zg76JEavdZT5pkMYAQG6ruTFDN4fbx6V9al8LtlMh/RXrvuoLj+Z+joAhEV4dkjSohq7X
	 qaE111+0UKYlGEQlFzLO2U989ijTDj2g7ZxtXwA796+/+ZvsowD7RPwC012yVmMjjyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974440;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=mtMn1Fe5cAjO/aNC1nnYLnhvXQjFqFHAreU/UWCKmIY=;
	b=DDcJegHvwIuZfVJcQzUUB2dyjqVSPKL+IMsh0RyYCoed2pjA5kLLA/zcEQkE4azI376Z
	 3OEj7U9rLHRy+NXLx5vdKrMfg0k8jyZyfftsS481yt3uZSTgpTc+SKQctbRPr0+Cf4Fr7
	 fJ0noBJaVFHoylhvHlMPWOwKZJKHcyQSTVEyYxewAe2QMdNX43P+OR7uW87iz9VnRgHlT
	 Jq0Z5ExV5dmryUMOybR6LkELrCJNNwTPyxFf97zOCXAkTRpWAVw3ldhTLYnkDjp6cDV/3
	 HKN6t5D1al6pAna80HMbbwsQSyZgSbk4JARSafI8D+Jk7GrPZl/jvmppsNmxxw2/Q2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kmn.io;
	spf=pass smtp.mailfrom=kmn.io;
	dkim=pass header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=D6f3XLHu;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=MWN3jB4J;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6067D606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6067D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kmn.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kmn.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=D6f3XLHu;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=MWN3jB4J
DKIM-Signature: a=rsa-sha256; b=D6f3XLHuGD05VB6eZXEqlw+bNmlliVA20SgfxC2k7ztxIiBpP++gmVoqwTcNQUxpY6ER7oHIZDYip4GkFdD5Hgav+rTXMmXXhXguKUMpYlESkahA+1YsPnISMjTASibiMkVLqNIfwz3VSDEktujhYeNkVKlL7tXBH9NlpG0dMQKxkvYFLFDG4ApB5/Mjd0KlVUvZ04jNpHwA1nRzuM33lw3uyEXdkZ8Sgefz+fwtjypxr71oG708mu5oBeLs7IJV5BDvc2rb/4B39A14RAiXPPoZNGOuXbi9ylQrRNImyskKLD36iC/krSKDUr3HvgH456lQ8awhwxLjQomUUZTBRQ==; s=purelymail3; d=kmn.io; v=1; bh=7Skt57Gj0I6RC6o0cvhcIB870tDyBjgx2Mxa3hLvZzk=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=MWN3jB4JveQeFHTmjeitYd5ooClE/reguf+vsGqWhi/ZRcy1kaTMRJOwyl7Gc5Rj5AJCPQiPv3hK4XEM28NqrOFyNGAuGQQkygoc7WYmXpBVM/M7Ig5PTtc89vI3PjoaQgrqC4ZeuH2kJIttRe2FVIVwxYroYqY4kh1zyum6zgok0VdNwRzoQ3YqWuTwZhPpXGgW88M2A1v22t+rqsleg0U7VQk6uK7xI3u0ElXqB8JZ21z3YsXI+5DswUkZOG4WnN5Dkl2tOu3GoqmzIDjmpy+TmpCou5votrN0W03Jd8N7m1sxomOAHiG4LtrSmEPl7eWmkyMbvbQrBU00jdBSfQ==; s=purelymail3; d=purelymail.com; v=1; bh=7Skt57Gj0I6RC6o0cvhcIB870tDyBjgx2Mxa3hLvZzk=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -598162944;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 22 Dec 2026 21:20:29 +0000 (UTC)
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
Subject: [PATCH 2/6] drm/gma500: free the Oak Trail VBT data only once on unload
Date: Wed, 23 Dec 2026 06:20:14 +0900
Message-ID: <20261222212018.3011767-3-alex@kmn.io>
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

When the driver finds no GCT, oaktrail_teardown() calls
psb_intel_destroy_bios(). psb_driver_unload() then calls it again, as
it does for every chip. Since commit 4ab2c7f15423 ("gma500: unload
fixes") psb_intel_destroy_bios() no longer clears the pointers it
frees, so the LVDS mode, the SDVO LVDS mode and the backlight data
from the VBT are freed twice.

On a Fujitsu STYLISTIC Q550 the driver cannot read a GCT and uses the
VBT. With slab_debug=3DFZPU one unload reports all three objects, the
first of them as:

  BUG kmalloc-128 (...): Object already free
  Allocated in psb_intel_init_bios+0x399/0xb5c [gma500_gfx]
  Freed in psb_intel_destroy_bios+0x16/0x38 [gma500_gfx]
   kfree
   psb_intel_destroy_bios
   oaktrail_teardown
   psb_driver_unload

Leave the freeing to psb_driver_unload(), which does it for all chips.

Fixes: 4ab2c7f15423 ("gma500: unload fixes")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Kamanin <alex@kmn.io>
---

Notes:
    The slab_debug reports are from the unpatched driver: one unload, these
    three objects and the one of the HDMI I2C fix before this patch. With
    the whole series three load/unload cycles with slab_debug=3DFZPU report
    nothing.

 drivers/gpu/drm/gma500/oaktrail_device.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/gpu/drm/gma500/oaktrail_device.c b/drivers/gpu/drm/gma=
500/oaktrail_device.c
index 2531959d3d77..ddeab78d1572 100644
--- a/drivers/gpu/drm/gma500/oaktrail_device.c
+++ b/drivers/gpu/drm/gma500/oaktrail_device.c
@@ -466,12 +466,8 @@ static int oaktrail_chip_setup(struct drm_device *dev)
=20
 static void oaktrail_teardown(struct drm_device *dev)
 {
-=09struct drm_psb_private *dev_priv =3D to_drm_psb_private(dev);
-
 =09gma_intel_teardown_gmbus(dev);
 =09oaktrail_hdmi_teardown(dev);
-=09if (!dev_priv->has_gct)
-=09=09psb_intel_destroy_bios(dev);
 }
=20
 const struct psb_ops oaktrail_chip_ops =3D {
--=20
2.56.1

