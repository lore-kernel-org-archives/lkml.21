Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272024;
	b=GwLwXM4/10I7Flekm3y2hwhkyY0wR8If6eTqYtY8d620oMjyN1J6CCjVRM6Q67MtPROP
	 bfYyo2j6yOX/aaDUMK4tqehAEBoLM6hRonSgHxJispxNktuv/j5ghkt61zLkH1RSsd4dP
	 N6prOLGA+mXbXCQWCKx8xfmd+pXyjAogAXuDn9hiam5OfGwhkRpe5Za8ebL7egPODPl1L
	 4tZQil3/GTW2go6rGQsk46HHVPgh8ZXdkgdEhJjld+40r/OB6nCc8JoUx/T8650GNiIA7
	 MHskTMYJcRjhamJ4JJEFYOEZIsL4MyWXVx4dcOOGb6qhQAkKI7jMvb/Us9iz/3l1xUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=5ZwGUN35+xtKuj/rnTkFLO1ZvrzcYroiN1G6HRkJVak=;
	b=mTiGlViMczhnX+/roaMypGDiGAHKp69GOsPAM39HUMrPhL268yo/VBhxXDcqsOtWtfuh
	 PKhGBJ8XJLyIpV8GFffyJRDSY4ICX+R/n8ezbloGu7Uy+MPR0EX1NRJErSNYKuD6ayCM/
	 C//frYUMSMdx62h/g/QlCQwLYTW+Tg9JbCgJ+5N3uEOsiQS5qgHi+5N9ltKRgoewUYMyA
	 xtfZ04z/yIMGZKacO/fiuptbMPZ85v2LXg/wpwJm45brg9FNt9b8j1hvJWGb3nFfysry6
	 oZGdKrDtzYcwvJ6UIPmrt37AksyXp6OKToRw51NG9WnZXYPrXcd9487VS1Y4o4P+24g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KLtMC0Gx;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC83606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC83606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KLtMC0Gx
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-7044b48537dso3323319eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272022; x=1797876822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5ZwGUN35+xtKuj/rnTkFLO1ZvrzcYroiN1G6HRkJVak=;
        b=KLtMC0GxcNeMUlkDNHbG+MONn+BrVgmGTKePeWk10KldfdBcURCv3LbBgvdcOiuAPi
         PBpClqt25o+DGR8qFR82NjgJtF0JwD03Up+78SyeSEXS6yGc2+HnZ1vgaWtUwx+0ePWW
         4ilWkDaPGyKUA5KW0lkaiCadudVD+KH5ZbAb1BUsaFkm5BlEJRWdLfTdOQezDwSMEc8S
         cbVHnunfQHL8RSovKx2LhltqwPTUMwE4m8CBqKLxAmJrP7F8XB7Sqa5LVXJqcpKng9Yr
         gl38eL4L7oumpBUyJa1ApL6nU1wh2AZsYr/70j/0jdlI9t7u1RT3TlEi8ZfY5ANnk3rV
         P6wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272022; x=1797876822;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZwGUN35+xtKuj/rnTkFLO1ZvrzcYroiN1G6HRkJVak=;
        b=nxb6LuxtztGHjSIEJNlfJ3DP/oDRYYeWSCfxIs3ACh2LKYP1RNez2Qp3gw6snnVgRg
         fFZbSDbnbBI3znkbEyeT87gpVL2fRxMJDlsvKCJMjUTyovTpWVBlzrEojgnxu7taU+vv
         f4zjl7o6YapQ77sHWb206npTCWGwaXr+o+MABE2bDYGNoIOIt5OUjPputYYzjv45LoYl
         Wvu6LtkIrDoJrpEFD0XFSbDNMA/B/UorfW1rVFr1BToXLo2dzbW5x5+cl7moB+WiXkKA
         MNgn+d1jsbWWr8NShCUQnkJHODCkK0p3akEG6UkS0dWUxfGHymDIQDzbq20tUVbNBS0N
         +fqw==
X-Forwarded-Encrypted: i=1; AL+hErHH1wI9LiN1TIM5onVR7L483J2LUVzIQomllsOM5Lt0HDKN5y5R7LL2sOuKRngfoeIBaaXvNxSP5SxWDtQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZpZbM4lhusiKPR8jA+06/ejRX9wRZgiQDVfyIbRWWVbio9cKI
	EJFG5foRuj8XQ47Vt1QpGdAxemLGvLzs73jSkxZBg/uIf9C0tkMuQkZKYOFi0FLBXegC9oj+Rxw
	7SzblX5/UTg==
X-Received: from oasw1-n2.prod.google.com ([2002:a05:6871:c781:20b0:493:7af2:196e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:f006:b0:6fd:4277:16e7
 with SMTP id 006d021491bc7-71c5fb99957mr6276815eaf.23.1797272021921; Mon, 14
 Dec 2026 10:13:41 -0800 (PST)
Date: Mon, 14 Dec 2026 10:13:39 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181339.532706-1-irogers@google.com>
Subject: [PATCH] media: zl10039: Copy tuner_ops before setting tuner name
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

In zl10039_attach(), `fe->ops.tuner_ops.info.name` is populated with
strscpy(), and immediately afterwards
`memcpy(&fe->ops.tuner_ops, &zl10039_ops, sizeof(struct dvb_tuner_ops))`
overwrites the entire `tuner_ops` structure =E2=80=94 including `info.name`=
 =E2=80=94
with zeroes because `zl10039_ops.info.name` is not initialized.

Copy `zl10039_ops` into `fe->ops.tuner_ops` before calling strscpy() so
the tuner name is preserved.

Fixes: 2ccf5a990656 ("V4L/DVB (12461): Add ce5039(zl10039) tuner support.")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by code inspection while auditing a GCC 15.2 -Wstringop-overread
warning in zl10039.c; Gemini helped audit the file and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit test
calling zl10039_attach() with a mock I2C adapter returning ID_ZL10039:
before the patch, fe->ops.tuner_ops.info.name was overwritten to "";
after the patch, it is preserved as "Zarlink ZL10039 DVB-S tuner".

 drivers/media/dvb-frontends/zl10039.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/media/dvb-frontends/zl10039.c b/drivers/media/dvb-fron=
tends/zl10039.c
index 696831d7544b..da7fbb2e4d82 100644
--- a/drivers/media/dvb-frontends/zl10039.c
+++ b/drivers/media/dvb-frontends/zl10039.c
@@ -278,6 +278,7 @@ struct dvb_frontend *zl10039_attach(struct dvb_frontend=
 *fe,
 	state->id =3D state->id & 0x0f;
 	switch (state->id) {
 	case ID_ZL10039:
+		memcpy(&fe->ops.tuner_ops, &zl10039_ops, sizeof(zl10039_ops));
 		strscpy(fe->ops.tuner_ops.info.name,
 			"Zarlink ZL10039 DVB-S tuner",
 			sizeof(fe->ops.tuner_ops.info.name));
@@ -286,8 +287,6 @@ struct dvb_frontend *zl10039_attach(struct dvb_frontend=
 *fe,
 		dprintk("Chip ID=3D%x does not match a known type\n", state->id);
 		goto error;
 	}
-
-	memcpy(&fe->ops.tuner_ops, &zl10039_ops, sizeof(struct dvb_tuner_ops));
 	fe->tuner_priv =3D state;
 	dprintk("Tuner attached @ i2c address 0x%02x\n", i2c_addr);
 	return fe;
--=20
2.56.1.987.g2ec0ab4260-goog

