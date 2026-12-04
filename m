Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417519;
	b=VnI0BgTHovGeNgSEflw6V6FztXLNi6MyA7ZgC7Iw5tUImJWBb3s1EAzx156GMoDK7f/4
	 Tpt2YsZ+GOQTAOtbaoZUPfnGp9P8HTWWOE3LVo6Rk7KNbumov+JHkuVZW/xDu83TA4BJC
	 Q8MdK0OP4y5D25j0TKNFY4haWlf8mLSNCoOddEiM2O6Er6xGUaUp85rh8lwWtq39UTaUd
	 SFIi2pIpUIXKcRwrz3PKTlwAes6owZa04E3WxdNC2O85jGU/BcZGjC9HFvN1B/s2StikL
	 I9MPzMpVs/ceyFRnQ3adyXjRvBD0z3u+MQag3DvaxKlSr/nrBTt2psq0loDI890EKLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=oP4d1hNVZ5jicqRii3sFxcl7frBLNH+aQRDCI/sThFE=;
	b=4EKs62c3bfMegQZgab3/4LAUCbmGR9KsuH4gMNRSTiSa/MvGxgM4r0aLqu3BxRpuUdXC
	 uegqtUAJduyZZo8oQHxSZZOKX7CBrqPetku0gO+cz3941rMOQQGlDxBQ6U6j4W2+RgwdU
	 bqQaO5MQZXbOxSllUR+vp6vzMyCt2QhYaD/0knHKVUVUvsZfjMZAyEkOgCcPgTGRQt/u/
	 N4gOEYzv1c+iiXuBP7kVj2812SkyUK8cfusI2JLXNuSkVmHP1vGOy4he5OnCkKAu2rYsd
	 gZu8Xqf6B0gIJJDFCXVbs80rIYEWoIMGoDLcA72hh6lXqAkV4yyIfUugIGyRSX6bTLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D6bfkm++;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F96606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F96606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D6bfkm++
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57eac2a0602so1324648b6e.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417518; x=1797022318; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oP4d1hNVZ5jicqRii3sFxcl7frBLNH+aQRDCI/sThFE=;
        b=D6bfkm++ejfF0pChmUQiHZJfJhLZMMKthEZVcd49BynIXuFdEq8evPibDkRWK19Nm9
         iKnWqB8wKIgOXvp0GQzfxs6u7W2bmq8TV/SA/KaGAS+bymQn5cTCVtbTA/089xkoR/gW
         93izjvnSF0RhImGz/p0FeriqRM7Nlq8xlh4F27cAOvoI/9Me0k1+abONPIyoIo3uehBY
         b9BIv+gyigM9MoMmmpW7IrrENMQJv99fC2mqTIf/kmUxVkEPVIXd+K2xikkVPaJTE7iA
         ic1IE0CyoaQrg0RV+Bw+CFE/rAzWkRpaLUgy1sbTG6wCdGpHtCZ4pvf624pNrg8ETxeG
         sqtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417518; x=1797022318;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oP4d1hNVZ5jicqRii3sFxcl7frBLNH+aQRDCI/sThFE=;
        b=qyrjDEZ+5OlMsts0XVLjIfBreBp/9HYTVbbbZo09ESm0Cmv92Wa21cdERtayYZVNiZ
         VqB+nLPgIG3A4l8YGrpWuJEdwDmhqTiixMR+UuKDAFpsOzId8D2FQiuuj8MMoarUgvSL
         d63oMeMXtRuYm5mbu3pOUkMB18ApPKFdOGQuyHiNEdIQj/bbOo42+2GpMih3A+7X8phA
         JD+u/zMkWcO+q+AoLLT6lORgLF+MAzAvMZf0WmZoOeVllH1+77yia9CTcePgjBAHf1O6
         WgjcuQPksdeANiStadnzNfEDQCbrD7fqrKjKbSp0BkKcusB8hgbEtoWpZAo8ZiYJyP9s
         MF7w==
X-Forwarded-Encrypted: i=1; AL+hErF1zfVua1q0FwUhzFNOM94Zh8Ad+mbXObgVtbd3Ufi/nbm4kWhpExeNVIPEF5xurrWZNcf8dC0oQNq4zpE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5GKL4G2jJR4tgZv7/g3+7RZgCD64Ttx3kvN7folXTwZYlBAfg
	cTvEIcbKkcV1B8RktFajcHmI+lCqX0XpC7yjDoul6tqkk2xBrt5lZiGUNzIhW7c5lBG1k3IdljT
	ofg==
X-Received: from oixj11-n2.prod.google.com ([2002:a05:6809:8b:20b0:4e8:4d95:8ae8])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1924:b0:4d5:27da:a495
 with SMTP id 5614622812f47-57f207ed10cmr3361901b6e.47.1796417517460; Fri, 04
 Dec 2026 12:51:57 -0800 (PST)
Date: Fri,  4 Dec 2026 20:51:36 +0000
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
Message-ID: <20261204205138.874599-1-elkin@google.com>
Subject: [PATCH v2 0/2] usb: misc: usbio: fix fatal URB resubmission and probe
 maxpacket bounds
From: Elkin Cruz <elkin@google.com>
To: Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Changes in v2:
- Patch 2/2: return -EIO instead of -ENODEV when endpoint maxpacket
  sizes are too small in usbio_probe(), per Sakari Ailus. Unlike
  -ENODEV/-ENXIO, -EIO causes the driver core to log the probe failure
  via dev_err() on a malformed descriptor.
- Patch 1/2: unchanged from v1.

v1: https://lore.kernel.org/r/20261125222828.1452483-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

Elkin Cruz (2):
  usb: misc: usbio: stop resubmitting bulk IN URB on fatal status
  usb: misc: usbio: validate endpoint maxpacket sizes in usbio_probe()

 drivers/usb/misc/usbio.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

