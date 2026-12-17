Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535809;
	b=MKnR77pfKWojfXnINdmzzXN5DcJvd1q4DeO2qFoAo43yEzvw6nAfaCr4NiRhpInKw0MR
	 Qhzgdkc5VTjWeHiZFiEND/GqD6QsXnC2A/VbvNZzM+RR6A6XSA7zueI4lc10HA7/7AJjI
	 +rZsYRmPs/brwMvBclJGmCBLWONt7A11T5Nbar/bgD0KoWxB28lSGet4lxeOrlst7lcJk
	 8tOutEwVxGTPg5IaAO0mC3YXMYBY0one45+DmOpZ8zC2eOJFcQc4In2EkHS0R5xa7rPom
	 o5JnfNIp86VqB43lz3QOsWFYF555SSv0POzSU4kb7OGcUeuo+4L4bsZDzvuv6PCCvIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
	b=BjPWgjJ9SK7PrDozV9JWBD7gk8GcFo8lQduN9Z182qnfo//1BgGs5/TtoRbPTkXd+Ufp
	 NDvpeNOL3Wh6x1RBfemrZnVRYHHvJ0QmsS9R3j4G+U/6CibpgXeDZHNVqAMTo5p9IDUyR
	 zTY+NtNfk/AVHVzyNDbja8uAOXPcRwy+aXppR+/9L9YWg5fVTk5mRNWPbHCTSIDEfpHKJ
	 oqm4bL9bc67YEUtqX/7BItSAaS6S7Fe0DIPWJ7ezZU2n+N7V4DUW14pj6XVNDkZhYybGV
	 HkSUbCE2kSNOGa1lrJPucRFeyqKQ4wkZNq+B2fLBzYjXmaK98/joeNUwEZ33aaxkHCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjj9F9Fa;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EAB5606A69D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EAB5606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjj9F9Fa
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso1348274a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535798; x=1798140598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
        b=Cjj9F9FanYlikzG3X06yGWzCpROAYeOeiOAykfvcHnwrG34iOEZlR+7w/ALV6XmjBL
         oaS/Bz43RYIGuzOPF27BHU0OI9IyMb53mZ6e70J6wM7bCkPOtobUco8M5K71hLqkjwob
         4lCjaVnwyx0PGd4RMMcl4H8GqM2FXNWXVJCevjF6IJLxeXGBJp/reS2BGTrcSeo1Ylw5
         z+rpSFHv02D0Iqb1OaIExd09TPkmIojrXfonmO92ceJ2qzYQbQRMwdQjjA0JNPnMilq9
         efRLzRjAhpk5r3/PjgBEZJDey3fz6p3MAyJQYaZtCPwh6EzMpu7XJuBIJMDnE8HPpaBd
         BPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535798; x=1798140598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
        b=Fte3BshWxKFpCh4wBAyYd4+g9NRdqzMHdruy+VTHCzxuBWVevYOUnvuvXJm7wI0SBA
         gZl/eJPvEG360fYngcufUOvm1RS5XFDxpvi1HMOtuJrUso4sPd8RS82Oay0kpSBh/pj2
         6TlGnKSRG+BKVDuyFV3XuLbMrQQ9sKfMMgQeOgnzzSTYf4VUbue+t0Vl3ogkDIrQtaLS
         m882jNKrTZt07smJHExXvHY7K06aMC11FHtL+w+cEv1uK3S1luZTVLjSTExO5dRcNYOa
         oB6PaJ2rlhtmrWOtlm0k0lUy9LBpHqyOsi6NzB5xif5xs3IkH1Fyte8DHwbHJ1Bm78pT
         47Dg==
X-Forwarded-Encrypted: i=1; AL+hErEdOuvXDSIgLCNp4vprI7dA2XR791W2zNPe5daNt9MsxJ5AhKCLbsQhDUWTyh5VVlh7FOQKT6Jtm0b72sQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8YZLKFndYEWSuFIEtrKpjctt1k7IRHLLRbFWHfS5jKfwM4RKn
	zyMlqvVPoG7neO9OxJU53SEJ+VwE1mPk+Jc8kMo6r0vHMlvNcJACcBxu
X-Gm-Gg: AZFdTZeHn8P65i0fM+oOYNTCs4o0vfPFC/ImypogtmOKMDFFuZOsBDbLftxPpatwlPg
	7dQzeisqtDjf/pFkZoweF8e5D2O4Qr7x0895gQ2sg0/gaouQUam95oDSW4LhL96IQ9crCeriBGG
	3yw9Q6x3U4xNw6z2Jn5v4Xy3HomKdTlZkf0Jq2vlFQBGlENfyn65sKCahwcyVJK2FmUstzv+Vo8
	Bn582uLd+x3c8PeGsaZ4zWoYaXQ+2E7p6g4B/UQrtk97aojM1/yHeaEKiuFFcxdkemTLq5qXfMJ
	cr0QAkrSafIGvzFpR0ZBZT4WGICfn6r0wFAfc6pHi9BEN1zyCIy6dXiIMmIIU/I/8Zji+G5IIE7
	sDfA/ShKb9+eHGCj+ucsOjwmOhDdWQiElY3T9QRfSs3x1ekI4FYPjQWUYZDmX11//mCLHgCjzKK
	Ikr5UVwj3cuU6UG58r3BWp25lyY259jLiMD90TQei06uZkcd2NqGdyL5n6oPxNrGCLy4zLEqU4m
	W/pnmBP1sdPrCqthhill7WQfXLTK6DN+0l1o5b8jYeEilCtyFbc8Ds+553gmn+yUuobrEJrJtCg
	Y8esRs+31uMqwDRbX/sXV67SuFYxK4pFNxSqgeqOOfX9vP+3h77VG9l3mam0iHiVgM0joi/yxrY
	c1gfK3x4CWIgGRbiesw5vLfx3zVcTQNANvsubyLwrAMhPPrfYRD/QRt+E6dJR8JYaN6Tg0REakB
	PTfIxII/c=
X-Received: by 2002:a05:6402:1e93:b0:6bd:304c:688f with SMTP id 4fb4d7f45d1cf-6cb3548300amr1819828a12.8.1797535797584;
        Thu, 17 Dec 2026 11:29:57 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:57 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	"Chester A . Unal" <chester.a.unal@arinc9.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-usb@vger.kernel.org,
	linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 0/2] usb: xhci / MT7621: optimize USB 3.0 throughput and latency
Date: Thu, 17 Dec 2026 22:30:24 +0300
Message-ID: <20261217193026.24565-1-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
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

This series optimizes USB 3.0 (xHCI) throughput and latency on MediaTek
MT7621 SoCs without changing compilation flags, disabling features, or
altering block device max_sectors:

1. Avoid two redundant uncached MMIO reads of the ERDP register in
   xhci_update_erst_dequeue() whenever clear_ehb is true (every xHCI
   interrupt handler exit).
2. Set imod-interval-ns = <0> on the MT7621 xHCI DT node, eliminating
   the 40 us hardware interrupt moderation delay per IRQ (due to MTK's
   8x IMOD tick) that stalls synchronous USB 3.0 Mass Storage (BOT)
   command/data/status phases.

Tested on a Xiaomi Mi Router 3G v1 (MT7621) with a 64 GB USB 3.1 flash
drive (SuperSpeed BOT, O_DIRECT):
  - Raw sequential read (256 MiB, bs=1M): 103.16 -> 114.41 MB/s (+10.9%)
  - Direct file read (256 MiB, bs=1M):    111.30 -> 116.93 MB/s (+5.1%)
  - Direct file read (64 MiB, bs=64k):     59.83 ->  98.13 MB/s (+64.0%)
  - Direct file read (16 MiB, bs=4k):       8.76 ->  13.39 MB/s (+52.9%)
  - Direct file write (256 MiB, bs=1M):    58.61 ->  77.16 MB/s (+31.6%, 1st run)
  - Direct file write (64 MiB, bs=64k):    12.20 ->  19.65 MB/s (+61.1%, 1st run)

Herman Semenoff (2):
  usb: xhci: avoid unnecessary ERDP register read when clearing EHB
  MIPS: dts: ralink: mt7621: set xHCI imod-interval-ns to 0

 arch/mips/boot/dts/ralink/mt7621.dtsi | 2 ++
 drivers/usb/host/xhci-ring.c          | 8 +++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

-- 
2.55.0

