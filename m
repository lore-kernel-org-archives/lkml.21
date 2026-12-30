Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630618;
	b=disRdx3cJHodQwQKyA+CkwsrSsr//TQTNAO9JO5KoucU1YTwuv9Um0nuk4XN2o/PgId0
	 +1pahU3kvV85cq9iuk79U9M7bgKtCl5di+HpsTHUYzALi28slDceYNeDjliQoAKUUXuvY
	 cCqNbaDROMDzYfoJDU9T0wJvAXN9NXzCOghy7Jx16GNTVqE0eswWVHgd2K5peQevin2t0
	 /i+SHLjEbe/p5aLa48tDJp+AgIwORfxj5oEKtz6xb7gUi2XEbF+k/qJW8uoAMgLkbYuir
	 fOCAYhwxdq/t3NUacDfSQQ7p1k7LZ/BG/zNtXh9FDNtJZE4a+69Mnzk+LfCtaI/JZew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3YYLTTKLHfWUxkptYISmIf/IuKFDhyNF222nVrn/9/Y=;
	b=4fh0mJnPGqnYYyTHvszYG07fpZtjQTRmN7sdAMJZ+yyp+IC/zVSD6DG/hdX6R+/cZTYw
	 N4iSn9ZlhFDPXHka6LV11/tbADCngyrcKRk3bDeZn1TVwEQTugktDwwHSaVQzPBNczoDM
	 wnRCzDh7yX4eGiM+tynvHDON6qxH6uQfJdhGJ4rIAgAyYg459XE1T/rg8a0McX/DJgGQu
	 rRzgv0axTljC0nkB0nPbeG3Glr2F6jREYM9CagxhZIBLiaMqC4ELhBiLAmXJrtW2EOXzI
	 b1jglM5WRw7880wkR5s2a+eH91WZjIWOElH8mtqTLQrvhAgT1v223kCNSkKzVXku9Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqmPiisS;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8C3606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E8C3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqmPiisS
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f151f8c807so4114290f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630616; x=1799235416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3YYLTTKLHfWUxkptYISmIf/IuKFDhyNF222nVrn/9/Y=;
        b=gqmPiisS2MOfb2kd5eBW3p94SL8GG0W9X6v9ylIFSjKooxMUqVxLImdCwqHjOryJ6D
         y5kTX54ix64C+p65fNxx6rpBeYmekFf9hqJyOPEWKZkSrjsncePMOKpDVB8aAX8ON5Yc
         GnE0OpvD7YD3kJAEKghV0AkY4HeqfFeOByDnsD4iJOhJ55/wZGNG7YAvvC6fodC7M5Ni
         40A2fVl24RaSdgmlowOc807cyJoYLqwKik+RETqRx8ApOnpyHadvw7gDElkmD2I7s+xa
         TsbEDCU93+v1pG0hEVWc/ZHom2XKM/LFvZRODCDAf2Tm2TMYUW2ExuosMgVhaCuR8Fdu
         vksw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630616; x=1799235416;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YYLTTKLHfWUxkptYISmIf/IuKFDhyNF222nVrn/9/Y=;
        b=LBLjNhoGbP1UQgpbVRfaDjLQFDlNE9mqbxUpk2gx6amTyixXfbi8s3nCJ8iMk45FmH
         YWFf+9VaX2ALn9o4ArI/QSTDkGwFftqGWuLw+jd3GWW5X1lJTJqPxgIgbU+2xlMwCGV+
         5QK6x/k6a6zbQYItXlmw3W9gt/0etX596dVWL5gAUwRd72iwpCH4jFz+V5EWM0I+XS9u
         w9AUPQH1IxdCwRe3Fj56P56HK5/PkeGWOcz3HvMzMe3z4EDgijQXaIqTuHpPwYsPii08
         4ug/RyU74LsylvsLcb6hKR2xlvSfzwBi6i882tVO3RRIZ+orzyCZ/v75rmNlm+wCG8dU
         Cicw==
X-Forwarded-Encrypted: i=1; AL+hErFY3Jo0a91iw/3lZBuhHPPdPO+mW7LTCIz+zMows93wJq6JSKMjPJW0aqWiIhoQr5aUs+Gj/faL7IAX5jY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfNKC4k1expWg9IU0lwQLSvN8Oh0x9rC7jwnIlPoq5NPIYDU62
	7DYHUgG24vC8niGqZNwt7vIrVa/kGUtq7fqVeWSaa0OvosIhNDZ7bO1O
X-Gm-Gg: AZFdTZftS33y0PR6CnzlU604PAW9BE6E/JzzG8YDCJL5KIBs/WtvBDIQFS13XgDJF3f
	nr7OiRRSpkI4gnTbCGAgE+UM9Nw2ImJFG07BAdzubPNwN6V24Z1CktualD2Cd9M4HSKnG9F7lxy
	H+mJ8cLFeOHX3vSQGx9ZdJ/FFJY5uFtn38cXhhvJa8pt7p5bAnyI8GYH8ouEYGRBbfYLWQXyivy
	KwxMMz2XGyKEqd+k08TVPisaT081co4s21LXNmb8OZe2djx2eZla/JZNO5cn6XEixsM16apBZbk
	OOeG7JlL07XaiTvWCAo+i+PjPzbZ336Thqc8kDk5GEjobVBrG6ot/rwjUEdsUVutW45xOQ5D1OR
	tNqvKGNkCKxuY4kFxiJl/2mBPhw0Ut0avBAHXGUmt38aEaxiSpvaUJSAEde026OLdidbQXrIV7q
	R47SXMGa80B17/NKaZOVc2Frry3/RrZKZuakVIHNquczOI3mf7oQ/zLzrxtjJBiyPwGHrsoZJbi
	THThsiaPph3QNnAytjIATGE+GX9yM3je+qW5+xFS39FffZQjyzp3voZUiTUKyLI4yS51yjs/Xam
	pPsV8JcxUX6DOntTOhpzolUZmB+dZJB136IJAdwpSBG8J50UvAjRcGR5X1FdIsJ1EGYitJFBQ8x
	mdmHGdScsYJYaeen2Yek86iJLXXTm24XpoqTGX2kCGRiV259SofI=
X-Received: by 2002:a5d:588d:0:b0:4ef:c756:a418 with SMTP id ffacd0b85a97d-4effe8ba4a6mr40318132f8f.19.1798630616354;
        Wed, 30 Dec 2026 03:36:56 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm43038996f8f.43.2026.12.30.03.36.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:36:55 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michael Riesch <michael.riesch@collabora.com>,
	"Bryan O'Donoghue" <bod@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	imx@lists.linux.dev
Subject: [PATCH 0/3] media: Fix HDMI capture with the TC358743 and dw-mipi-csi2rx
Date: Wed, 30 Dec 2026 12:36:51 +0100
Message-ID: <20261230113654.1816893-1-b2rancourt@gmail.com>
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
Content-Transfer-Encoding: 8bit

This series fixes three problems found when capturing HDMI with a Toshiba
TC358743 bridge on a Rockchip RK3566, through the dw-mipi-csi2rx and rkcif
drivers:

- the bridge loses one line per frame at low resolutions (patch 1);
- no frame is received when the bridge uses fewer data lanes than are
  wired, as with 1280x720p60 in UYVY, for which it uses only one of the two
  wired lanes (patch 2);
- streaming does not start, as the receiver cannot get the link frequency
  (patch 3).

The patches do not depend on each other to build, but patch 3 is needed to
see the effect of patch 2 with this bridge.

Hardware: BigTreeTech CB2 (RK3566) with a Geekworm X630 HDMI to CSI-2
board, two data lanes at 972 Mbps per lane.

Tested on this base (7.4.0-rc1) with an out-of-tree device tree, and with
local fixes for two rkcif problems on the RK3568: the width of packed YUV422
and the vertical alignment of the first frame. At 640x480, 800x600, 1024x768
and 1280x720 at 60 Hz, and at 1920x1080 at 50 Hz, the captured frames match
the source pattern. Removing any one of the patches brings its fault back.
The scrolling fixed by patch 1 was also checked with the unmodified rkcif
driver.

With the same changes on Linux 7.4, all 36 modes offered by the source PC,
from 640x480 to 1920x1080p50, gave a picture identical to the source
pattern. The fault fixed by patch 1 was also seen on a Raspberry Pi Zero 2 W
with the Raspberry Pi 6.12 kernel.

Not tested: i.MX93 and i.MX95, which share the code changed by patch 2,
links at 594 Mbps per lane, and links with more than two lanes.

This work was done with AI coding assistants: Claude Opus 5.6 and
GPT-6.3-Astra.

Benoit DE RANCOURT (3):
  media: tc358743: Limit the FIFO trigger level to one line
  media: synopsys: dw-mipi-csi2rx: Use the active number of data lanes
  media: tc358743: Report the link frequency

 drivers/media/i2c/tc358743.c                  | 20 +++++++++++++++++--
 .../media/platform/synopsys/dw-mipi-csi2rx.c  | 15 +++++++++++---
 2 files changed, 30 insertions(+), 5 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.98.0

