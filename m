Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=167.104.49.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974449;
	b=XSImvDEj79HW+i7k/h1l33/ciTJlzaf8qJdcct7U/88Bi1vL9l9QKwBeuadHdVN2a1OX
	 aGUAoN0DMCt2Z8CaQF6nzLRwceTtAi60zUrGKo7w7PVDK9h/7r/HIouT+4TvbaC7swVsA
	 5q2rR/jfawHIZhY5O/aPx4RWHfW5+6c2AjYqkqclFauWNN1klMul2pV6CmsWy1CXB7jL+
	 lfVJ0QyL0LwJ07jePTO06BkASzWAclkIiPeJQ61llYYOAvphOvhIolK9Wp36WPbkyP6Yc
	 0KduDAs6lTFpv/wjxX4F8ZYI7majTyUbZjBN3V35laMYKIIxtNdNiTFj1c0fIJOS9xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974449;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=mBcOp4L718izIK8skl8ApPNoe5pyvJtQs1oJ4V+NvUg=;
	b=V3U9wOENN39IvCxe5/05dZQ+tysMbdZnVYou7ddsAaQeorZKd91LJ2i4RR7NXL/slHEE
	 2CZH/BcJy8p7svIkqDOJ6NXU+oq0jLEOYYX4JwCKT0nui0Z56YNZ1GaP9m9jYaFzxGcil
	 9Sz2F/xxstp3hzjSMqBs8WIHxkanSZuWzrTf7un4y5oniStLxcD9xqdNgG3SRvWPZcBDs
	 gGTM6JSfiKwm5ha7kwHRZka7b7ZkECWNORYw0kY7iiI+muKmn0uyCXsDLYPilM3TfFnaC
	 rVdZWO01Jq4/wtS658gjEVzg/y4Cavlmn2zEDSC3wsrafIfwlp6So+tX/ERVSYYs24w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kmn.io;
	spf=pass smtp.mailfrom=kmn.io;
	dkim=pass header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=f2u3uwZu;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=h2HmRlif;
	arc=none smtp.remote-ip=167.104.49.21
Received: from sendmail-50.purelymail.com (sendmail-50.purelymail.com [167.104.49.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCCD606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCCD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kmn.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kmn.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=f2u3uwZu;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=h2HmRlif
DKIM-Signature: a=rsa-sha256; b=f2u3uwZu2nY1JkXnFmb60G8lQNkfECgXvpHKTneUukRucthSikzrhhFtPErIkrCffZUofov8pxP3mD+TMOpEriYDrbNYt7VV6IgD1qzpdXpnDMWa0LK2qrcFXKqa9Pd4JR3HxjfVWeqL48GcWf1RQGgdkWQm2/CwtEomgR6bFqgElNyqwGNgm1UzYF+3RHwdLBesmS7+7K7sU3IInnSx4l7HFEWtVHzkFc6RrGa6sNjK+MjWnA99i+lTK1oxYcpUiyIuV2h/TIsbCGSsCEimSvsQz4msn3BGT7nPYIrgrMHpZOsiIYhbOdvUrv1dPlP0wonluuk95n+ytCyUO4p4Xg==; s=purelymail3; d=kmn.io; v=1; bh=mBcOp4L718izIK8skl8ApPNoe5pyvJtQs1oJ4V+NvUg=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=h2HmRlif6rE3hgsscyPJ4eDuz05qYBC8ni39t7Tpqcz/TsfEVGKQ7G1lIxSorpjErpthU3TQJI/Xg6mbW2Cms2bPBo+cAahwShLE6VPIEB5r8MVZSokqZkbfVyh92eHKawCJ3PWMl+a7PqH92KACfWFjrxDE4Es0iBFAvIpchh5q92iWHD8kUAUpd384P4RlPPXuzna9RHxjsBxbjg9Rfvhju5H3qQ957SaGTrvEABvzVcDB94qBp1CNg3ngAzmceLcqzrxH72Eu2CilTOaRAcfBWPGkUCu8ejc62bZ3kNm94geKNXOqPdeZYzX2gos883+DrMqLA1wNeo2aWeFOyw==; s=purelymail3; d=purelymail.com; v=1; bh=mBcOp4L718izIK8skl8ApPNoe5pyvJtQs1oJ4V+NvUg=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -598162944;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 22 Dec 2026 21:20:34 +0000 (UTC)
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
Subject: [PATCH 4/6] drm/gma500: free the Oak Trail HDMI encoder on unload
Date: Wed, 23 Dec 2026 06:20:16 +0900
Message-ID: <20261222212018.3011767-5-alex@kmn.io>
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

The destroy hook of the Oak Trail HDMI encoder only cleans the encoder
up and never frees the gma_encoder, so every unload leaks it. Use
gma_encoder_destroy(), as the SDVO encoder does.

The LVDS and Cedarview encoders leak as well and are not changed here.
Some of them need more than this: for example, the Poulsbo LVDS encoder
also leaks its private data, and cdv_intel_lvds_destroy() and
cdv_intel_dp_destroy() still use the encoder after its destroy hook has
run.

Found by code inspection.

Fixes: 1b082ccf5901 ("gma500: Add Oaktrail support")
Signed-off-by: Alexander Kamanin <alex@kmn.io>
---
 drivers/gpu/drm/gma500/oaktrail_hdmi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/gma500/oaktrail_hdmi.c b/drivers/gpu/drm/gma50=
0/oaktrail_hdmi.c
index 50bd6f23072d..92f3457f09bf 100644
--- a/drivers/gpu/drm/gma500/oaktrail_hdmi.c
+++ b/drivers/gpu/drm/gma500/oaktrail_hdmi.c
@@ -609,7 +609,7 @@ static void oaktrail_hdmi_destroy(struct drm_connector =
*connector)
 }
=20
 static const struct drm_encoder_funcs oaktrail_hdmi_funcs =3D {
-=09.destroy =3D drm_encoder_cleanup,
+=09.destroy =3D gma_encoder_destroy,
 };
=20
 static const struct drm_encoder_helper_funcs oaktrail_hdmi_helper_funcs =
=3D {
--=20
2.56.1

