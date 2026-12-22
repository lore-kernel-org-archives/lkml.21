Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974442;
	b=RPBEYTLqoO5OI/g9/3Ib58DQPPX+ceslfsH0OQ14eOHt5MCRo9vhxNoljg/L134RZ7bg
	 LHHxmqNOZDkyUbg/MWYIFtbemxvVxTEoQy9K5wZszlg2D9wcNyLj6W07UuEOg705U2f91
	 EJgLRNd7KYDzgXF8qBI4/jjHO0hNwxsSvZ0Sw6K2Ewg5geKjSSzZWNEvK3FiNTKlO85Cq
	 jl7nWGZI48L3egN1eWdmNUN2ks/p8RWe/3biuDReaC2+/6dJzmFLY0ntayv+T/4NDIiqU
	 3HgVrYx02DQ3RAz8ZNsMIPCEw6UZMBH0mKerPHUEBjSRIGtXSN8Ie2nAJmJ70FqM+zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974442;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=YA2CdB/g0tZN3rNflT/oaBwyfS1m2b1xPKPw4jjzQ6w=;
	b=u4N0i/hxpRFX7lLm1o32aMXwcFdj7StIRfaLjYDIhbvXqA/QSwxbTcKW3dpK4BLgBVFZ
	 bvp2Farcwszb68vIC/nyzs2hfpjASnZIt+F5zV5LeogDwwa1GaUwFaW0UB2c5aJGTiwLs
	 OKCDgHznwJtoHjOxlXOeavzflbpJNPGsezHtAVVMI7ZXBFTctxrFwPo19Pv78Laqv3FdT
	 YYsgMFrnDh2qOcJNM+mjXiu7J7wZZa3FD5Yw9Y8Ktk7WBJDRhL2hAaG50fGbF1155cEMc
	 vVPLqINQPxqfdbgO07Swcg518kUz+HistN1ZePm7PxzHPPGzw048nyKjw9DcAOqnN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kmn.io;
	spf=pass smtp.mailfrom=kmn.io;
	dkim=pass header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=hx98+eWP;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=IpAN9R3y;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CC9606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38CC9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kmn.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kmn.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=hx98+eWP;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=IpAN9R3y
DKIM-Signature: a=rsa-sha256; b=hx98+eWPr9i4toDnDBPGjuJ0oqrrg9Hayo3jQ5IKPSdM5ec+SxcHHjyg5AVPbkXsZPjp33EdGnXlfPfUWMntWD2omIMwpB48MIdUBFnm/IQxoMVQ1ZqmyX1TvZ61ed2OAqAz4WU+H3fS2UJW5r6IzFQhm/+GhMvZzzlIlWoJ4SQEH49zU5YY3JBdgLltd8GMQPlJMDnZTz2fuEOOeY3iAmbsqEIIWwDiKwfxQx5a5ckcTe8uyuhREY97Jxh7tZJ/BFpHFSIu1paWlY/EHN9556eAieKHJPKnzloQ8ZhZPZeoxOJd8VKNqPzriTcuH7Yo5qy7WdwH5DveoeybEgdSig==; s=purelymail3; d=kmn.io; v=1; bh=1UJG+H9bQ1U3k1CI/tLTKjSaTk7U2Cspx5nKCzmQXLI=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=IpAN9R3y1A88pj/r89GyWVOlSyBpU8mYe9oPkbiwxdM2bNNwVURaYFINsWaADFLKqQqZbZlzwz6Gjk6n0ZgdSRpeVIwjAXkK3FCG+oIhZRjGXkoH8/vtB4mtI4YEr3GJNs284pYbsW+3IJLuLK0be+HkwvInGg8tfIg0YUugYsCHNNQSxAz8MUFhE79KAwWjKnGKuWmMltL7vBiC2oVoG7HJ1PiCpITmaK0mLJW9hB2Qpn5UzCgV27fqAyG0iNl93lWvOWYDeEGFYa2MiTd962JRSLxQ2oaSJEa2JWQBJsTV2lQ2KkLSP7DkY05YgD0BLwmilFrY50mIKVn9SskFTw==; s=purelymail3; d=purelymail.com; v=1; bh=1UJG+H9bQ1U3k1CI/tLTKjSaTk7U2Cspx5nKCzmQXLI=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -598162944;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 22 Dec 2026 21:20:24 +0000 (UTC)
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
Subject: [PATCH 0/6] drm/gma500: fix double frees and leaks on driver unload
Date: Wed, 23 Dec 2026 06:20:12 +0900
Message-ID: <20261222212018.3011767-1-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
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

Hi,

I work on Poulsback, an open source 3D and video driver for the GMA 500
and GMA 600: https://github.com/ishad0w/poulsback. Its kernel side is
based on gma500, so I ran into the same unload problems there and had to
solve them first. These are the fixes for mainline, tested on mainline;
they do not depend on Poulsback.

Unloading gma500 on Oak Trail frees four objects and one IRQ twice. On a
Fujitsu STYLISTIC Q550 the stock driver survives the first unload. The
second one in the same boot ended in a list corruption:

  list_del corruption. next->prev should be c192ea98, but was c370e918.
  kernel BUG at lib/list_debug.c:65!

That run was on 1223ebe9604b, a slightly older drm-misc-next with the
same gma500 code. The rest is from 9ca8ec2d6579. A single "rmmod
gma500_gfx" with slab_debug=3DFZPU on the Q550:

                                          before    after
  BUG kmalloc-*: Object already free         4         0
  Trying to free already-free IRQ 16         1         0
  iounmap: bad address                       1         0
  WARNING in drm_mode_config_cleanup()       1         0

"After" is three load/unload cycles with slab_debug, and seven more
unloads in one normal boot, one of them after running X.

On Poulsbo, a Dell Inspiron Mini 12 and a Fujitsu LOOX U/C50N, the stock
driver leaves one more LVDSBLC_B I2C adapter behind after each unload,
which still points into the freed module. With patch 6 there is none.
The complete series was run on the Dell. All runs used 32-bit x86
kernels.

  1. a failed Oak Trail HDMI I2C probe was torn down again on unload.
  2. the Oak Trail VBT data was freed twice.
  3. the Oak Trail HDMI connector was never cleaned up.
  4. the Oak Trail HDMI encoder was cleaned up but never freed. This one
     was found by code inspection.
  5. the aux VDC registers were unmapped twice.
  6. the Poulsbo LVDS backlight I2C adapter outlived the module.

The relevant log lines are in the patches; I can send the full logs.

Cedarview was not tested. Patch 5 touches the common unload path, but
Cedarview never sets aux_reg.

Not fixed here:

- The LVDS encoders, the Cedarview encoders, the Poulsbo lvds_priv and
  the VBT child device table are still leaked on unload.
- When the Oak Trail LVDS connector uses the adapter it looked up with
  i2c_get_adapter(), the reference is never dropped on unload, and
  psb_intel_lvds_destroy() would delete an adapter it does not own. The
  Q550 uses its own LPC channel and does not hit this, so I could not
  test a fix.

The series applies with or without the pending "drm/gma500: fix GEM and
SGX MMU failure handling" series [1]. Suspend to RAM on Oak Trail is
fixed in a separate two-patch series.

[1] https://patchwork.freedesktop.org/series/178534/

I used Claude Code (Anthropic) to find these problems, write the patches
and all the texts, and script and run the tests. The machines are
mine: I set them up, handled them during the runs and checked the
screens. I reviewed the patches and take responsibility for them.

Alexander Kamanin (6):
  drm/gma500: don't tear down an Oak Trail HDMI I2C bus that never
    probed
  drm/gma500: free the Oak Trail VBT data only once on unload
  drm/gma500: clean up the Oak Trail HDMI connector on unload
  drm/gma500: free the Oak Trail HDMI encoder on unload
  drm/gma500: unmap the aux VDC registers only once
  drm/gma500: destroy the Poulsbo LVDS backlight I2C bus on unload

 drivers/gpu/drm/gma500/oaktrail_device.c   |  4 ----
 drivers/gpu/drm/gma500/oaktrail_hdmi.c     |  7 +++++--
 drivers/gpu/drm/gma500/oaktrail_hdmi_i2c.c |  9 ++++++---
 drivers/gpu/drm/gma500/psb_drv.c           |  4 +++-
 drivers/gpu/drm/gma500/psb_intel_lvds.c    | 10 ++++++----
 5 files changed, 20 insertions(+), 14 deletions(-)


base-commit: 9ca8ec2d657977718af097b914509fa4fe7e482a
--=20
2.56.1

