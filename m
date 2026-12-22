Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974444;
	b=WuhV0e9OIdYVZgw/s6diRIWqc+pSdW3lUNaWRyfM/CsPFE9rgvp4sXDMlR/waw5ettAN
	 AZk+EO21Hiy+mfvOZDk9SzvbTfxk90wkkw7CFK7WH751SXSbkBL3XEVOKu/ifQTihnGtB
	 bvFox4laCmrIs5n6g5VS0nVxurIJHy8pHYMqh/Eve/xh0BQlXdYBQ1b3W6kuJkIBDTyFj
	 dGjWvFulBphwW4zcDlom6vZ3qsiSPWqpivAOXMeBF3tQgDcymAJ1WkyNNrQTPg3yzz3+M
	 8qupwZf5GthLL3vqEqzSLi/7IBvXVl1e1upDMY0OJlDQ3rCELiSFHl3Bap7z0nkygxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974444;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=iDgE/4y1LPj60z3UYA4mqClq6My6OxIkD+awZVsIsCE=;
	b=MElno9KSokmkWZ8YJ4MWgP8kmA8vyNWj01vpxJIdm0rnPvinhFn7QErerW2LdIZSWICk
	 RN/5Dtb1dIb4FPLudB5RJz7BGxGDerSHjEkkhyfJ1sNXDUXYosywJTh0EPpsfyXwiwCKD
	 tDB9V+8I5p5m9o4V6CrSPTnC+2gfVTcj+dJPWIAePivSxspCI8QPl33XhkrO6f7jBa5HY
	 d01qUvjdLdWz+ecJhBeHpEcHwHLblxuyPB/4hBS3VEi04LTO7XucPqEKNnF4JFsF0Vapx
	 S3bb7xXberNzD+BohMcfpoz+LBYnlcArhK66xNicSmjoBCyge9+9brVUWv12DKdUXMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kmn.io;
	spf=pass smtp.mailfrom=kmn.io;
	dkim=pass header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=lu4HzZi6;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=i2m36+cY;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEE7606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DEE7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kmn.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kmn.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=lu4HzZi6;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=i2m36+cY
DKIM-Signature: a=rsa-sha256; b=lu4HzZi6k/rlDxuYLrPCVktl555oiKqNujaab4InwEAwz+IG0GGHOGUTacqQhOr8uxSGIhDVmP9K6OVvDZv+frUYZuYl29/Blx7WTCv088j81bZO+fTCdimKQFofyhv20tqznz3xVfwzmNfMt6uVqWTic5DQPlN0SvkBUgWq9thn6Gaswd3dJ2dznJcGjlKVkuKPbVxqRDOAJGkbuowL7c+L/YCiVo9CkVfs8EpJnMG4g65pT5INfaUobBRi9ksV0Bgt63RgLjRdsOGMpdbpLTNU3EvdynGU9OxWpBcdrDu2riN/xBQjseh5rrCDAqA5DR6TE9CVpgrEZUcFE+hV6A==; s=purelymail3; d=kmn.io; v=1; bh=93fbA18gW9mKQgMD5iRtt6dN61NRz6lvs/k5cdNsK7U=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=i2m36+cYpoJdOIuILQfkkkx0cMuq8jEe/5dzXMEvVMYeHog3TgF5qi+ummGoYksIJ2Bdupwh6XVnF6o/gDFdNMn3yqLweJYtkOKNLKwA+9wZkYevMbfpGM7bB7kDTaQZnU1LrsaBynpzkSlunJqCr+Eqo0NZzcajUGjc8OaxeZipByrorjYM6VSMJnGU0XMMeUjnv351jcasSHom1eq7sNJEakZYGqOr2rDslYKX2ktGsun9qbIR3InBQvzTnvuhFRW+E4fQJg7A0dc66C6R/VU/lpKPbnvwtBFtXs+F4gwvvqOXSIL2+i9+MlqL5ILvsf6ayTNj14uRoGmIYxTnfA==; s=purelymail3; d=purelymail.com; v=1; bh=93fbA18gW9mKQgMD5iRtt6dN61NRz6lvs/k5cdNsK7U=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -598162944;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 22 Dec 2026 21:20:27 +0000 (UTC)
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
Subject: [PATCH 1/6] drm/gma500: don't tear down an Oak Trail HDMI I2C bus that never probed
Date: Wed, 23 Dec 2026 06:20:13 +0900
Message-ID: <20261222212018.3011767-2-alex@kmn.io>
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

The Oak Trail HDMI I2C adapter asks for the fixed bus number 3, but
gma_intel_setup_gmbus() has just registered its adapters with dynamic
numbers and normally owns that number already.
i2c_add_numbered_adapter() then fails, and so does
oaktrail_hdmi_i2c_init(). Its error path frees the hdmi_i2c_dev and the
IRQ but leaves hdmi_dev->i2c_dev pointing at the freed memory.
oaktrail_hdmi_i2c_exit() does not know about the failure: it frees the
hdmi_i2c_dev a second time and frees the IRQ again.

On a Fujitsu STYLISTIC Q550 bus number 3 was taken in every boot
tested, and the first unload warned "Trying to free already-free IRQ".
With slab_debug=3DFZPU the unload also reports the double free. By then the
object had already been reused elsewhere, so the second kfree() can free
memory that belongs to someone else:

  BUG kmalloc-64 (...): Object already free
  Allocated in kernfs_fop_open+0x2e0/0x3b4
  Freed in kvfree_rcu_bulk+0xda/0xe8
  Call Trace:
   kfree
   oaktrail_hdmi_i2c_exit
   oaktrail_hdmi_teardown
   oaktrail_teardown
   psb_driver_unload

Clear the pointer on the error path and skip the teardown when it is
NULL. Also free the IRQ before the hdmi_i2c_dev, which the handler
dereferences.

Fixes: 15ccc39b3aab ("gma500: clean up error handling in init")
Fixes: 1b082ccf5901 ("gma500: Add Oaktrail support")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Kamanin <alex@kmn.io>
---

Notes:
    The fixed number itself is left alone: nothing uses this adapter today,
    oaktrail_hdmi_get_modes() returns a built-in EDID. The path where the
    adapter does register could not be tested, because it never does here.

 drivers/gpu/drm/gma500/oaktrail_hdmi_i2c.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/gma500/oaktrail_hdmi_i2c.c b/drivers/gpu/drm/g=
ma500/oaktrail_hdmi_i2c.c
index a780643f25aa..24fee0b8028a 100644
--- a/drivers/gpu/drm/gma500/oaktrail_hdmi_i2c.c
+++ b/drivers/gpu/drm/gma500/oaktrail_hdmi_i2c.c
@@ -325,6 +325,7 @@ int oaktrail_hdmi_i2c_init(struct pci_dev *dev)
 free_irq:
 =09free_irq(dev->irq, hdmi_dev);
 free_dev:
+=09hdmi_dev->i2c_dev =3D NULL;
 =09kfree(i2c_dev);
=20
 =09return ret;
@@ -336,9 +337,11 @@ void oaktrail_hdmi_i2c_exit(struct pci_dev *dev)
 =09struct hdmi_i2c_dev *i2c_dev;
=20
 =09hdmi_dev =3D pci_get_drvdata(dev);
-=09i2c_del_adapter(&oaktrail_hdmi_i2c_adapter);
-
 =09i2c_dev =3D hdmi_dev->i2c_dev;
-=09kfree(i2c_dev);
+=09if (!i2c_dev)
+=09=09return;
+
+=09i2c_del_adapter(&oaktrail_hdmi_i2c_adapter);
 =09free_irq(dev->irq, hdmi_dev);
+=09kfree(i2c_dev);
 }
--=20
2.56.1

