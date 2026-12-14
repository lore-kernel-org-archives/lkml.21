Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247619;
	b=1iNCrtMQGD3gJmVDgEj1yAW8GMuxiwNhE7lmn+ihSyrJvZbjYkQm3BODBcMSPDjjgUiS
	 LyOyfby42Ug3PFaowNQSd8+cW0UMc+92I56yT14yOGu+Ni2HIinRYgczt9qPAnBwCdV9v
	 C/jzkskE9/qSxEcQQdwDdi18WV3yL+Xy/NpmiBqDlk0BU69BxK4WC2YKghCLdYZHt77MJ
	 6tdKyebOrz0C0OkEjfp18yeQXzBZwwsY4P1+hgRaUB6XYJoYihGssEs+hP2qV7+o7RY0F
	 TOa6l5X00iId/zo1/vh/ORARZXDubhEU3lTfzDcU4VEnJsCcTic+EkfJe8u9L6z51WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QQPgHhKqMFrYddxDye28NSzHFeDKgFBcpKBO27Ls20A=;
	b=rIkgWj2JW6rhL/OH7Mt/+GjT/o0GKHkms4ryciIp7m7ODUql/9rOjSQpfwEzi/flPkRd
	 HI+P3aNqUVFbaESjP8ofRDA7y3wmVklOu71Rt/YWMpyl7F40Jbj+6F8Oii21KsJd8X52b
	 GUh17zN/XTACBsTzyrbBM3bUxPlmcRU3DhrJG4T+7QOSVQLq6g1+5z1NA8jhScH/r8nwC
	 cuk3K1ImClhJwYMOvRGUpyiCDXudd4wthPpD6zyEJkUoEb0Aj5LUFSsi2DLujLXquympN
	 t3zcN0xjhwL1YtS5eNuSW+5J5qgAc1RhgUU4jN4zucVMHfSClLrE3cIVCBy//6kbleQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zp8EwtGc;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBBB606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBBB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zp8EwtGc
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55b8cd4e2abso30725191cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247618; x=1797852418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QQPgHhKqMFrYddxDye28NSzHFeDKgFBcpKBO27Ls20A=;
        b=Zp8EwtGcZAeub2TrPNU0jR7P4U89S6W9S7j6oqjtyq2c2Z6DqUvTRVZI4vRAIGIgtW
         jAk8UimWq7eGlrJy7WqwPgqz0nqG2r1Rna5XJjv+qSr2yCla2VOWp2rLQtNYL+PJmBn/
         izfrV+ds53w7TfdW7ivo1Gi9GOkbXpE/FrjDlg+lmLbPgD8hQKKfrttYcNV/FHcPCMSH
         ai/UhegmEHggxC4dQiopiHBx0Otl1dc6L+8/5f8M+9TNMd5m7dlkhk76DipGst1bg3TE
         gOtkTs/v5tthA4JSmLdc3T/x47q5VAB8uSYoLw0PORryoffvb8P4j22XJawSiksESq9h
         /yuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247618; x=1797852418;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQPgHhKqMFrYddxDye28NSzHFeDKgFBcpKBO27Ls20A=;
        b=yraX+91CpoIEDTcnV+SCqRcE3jTS1CTQmgxEmTSDfrhqPLA/Z2UHjurIUJXg1TyL9D
         J4A5G3Mg1Zk8nZ0BBNTFADhoHgV7skkg1IDwQhrVSFfjPNoBsdNwTsUCbo51h/0LeJ8o
         NXlnCSTxAu+Rg9mxS+F5NEIA4qypFtsDXIh93xLyT2nGBL3/MA0CABkT36uXk0I4dGZ1
         +JeSScNDltM5vOCfTYwQpz5Sl7aSwIe21ej3ag4lwpCI0qsZU/jHqJPBZF1TOifqFNy6
         uBOHowEIgqseDn0aQs1cvIfC3dZuLWTWJrv7cyLUGkYTF6YiPifg03EnXQ3zLO+/yidN
         IOdw==
X-Forwarded-Encrypted: i=1; AL+hErEqEpYFs7RotAhJV658tUrbQhfQviy0LEIct8TTVyJKtg6ABMR83lQU1HWogaMNjgFAwNYwwmtzbBrcFYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJzj8do96Kw827NnCC0foV4eYryELslBdKzggr8HnIFZu+oqmS
	1iapj2OkPNdUXRcEM2NVHtIc2NvqxHEqc1rApto2+tH00xssN7m7Zik0
X-Gm-Gg: AZFdTZcbQyyoOw8BkzkEDX0znWbcxnwN/dMbav53qsUlRQKgHq3rVtD3FLMNAhrzIPc
	KSuwyzvi36kj6edHNawZUI3CUX6wXp5HMdPcaMRSbNDDM4nPaL2k+9ubni02RjHPTocoMCupuVJ
	KNYwWQ58WmApOZNBuq8zE73RnQ3NxoCx6c5Vf2Hc0XJxPZyLJMnR663LPI/h6qC+ehmNbaGWGYB
	7J056IpucDDuYZijJmceGl+GhURMlWjZnNvhEop28a2RMEUqAfY875hzWob6/hdqwwyxIowLjT8
	58ArJVUmr2YcgdEg0yQVKk5bimV3V0jXdTUK+YoR33FO7zSYLKt7s/dMOkPdb3fbAVHz28pGczK
	hC8Mof6lBOGGe14rnyWS8ECRAfLfuHu9cHN8U0CpatH50s2TBCeFvg2WFw2fhxe9GWiGHCtKtRe
	AXXnit2mp3ceU1iJtMs1I7EFIr722aQuZudGpQkKNmcXX7VPZAF0T2Qeni8iUXM7fwz92WmKkWc
	U+AdVcWkTdk0EiOBlYh6wifQwrRq6vE8GJhOtUazZ0V7+VT0KdT4YkWTkQ0/pn44Uy9s7wU3TdU
	89T4D3x3J5EX71pZagECj0B65SZHwD2V0IY1MayQFoldugt6L5oN9DMu/lhQHP47vr8g81NyS0z
	p5aJgDua32Y6Azo9pWVdsrY8DIu7EJjyUsjPLUUJ6+5ISiP5DfiQ=
X-Received: by 2002:a05:6214:5705:b0:921:7e67:bab8 with SMTP id 6a1803df08f44-923f5e1c3e2mr128252476d6.37.1797247617918;
        Mon, 14 Dec 2026 03:26:57 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c9b61fsm33618546d6.41.2026.12.14.03.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:26:57 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH v3 0/2] ALSA: hda/ca0132: Report the front headphone jack
Date: Mon, 14 Dec 2026 07:26:45 -0400
Message-ID: <20261214112647.1442693-1-jdsangster24@gmail.com>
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

Hi Takashi,

here is v3 as a series, as you asked.  Patch 1 takes block_report out of
the bitfield, so that clearing it can't undo jack_dirty.  Patch 2 is the
ca0132 fix from v2.

The series is compile-tested on for-next, each patch on its own.  The
ca0132 change was tested on an AE-5 Plus as v2; v3 hasn't been run on the
card.

One thing I left alone: jack_detect_update() clears jack_dirty only after
reading the pin, so an event that comes in between can get lost there,
too.  That's older and separate from this series.  I can send a patch for
it if you like.

v2 -> v3:
- New patch 1.
- Patch 2: clear block_report without checking it first, and drop the
  comment about the shared word, as patch 1 makes both unnecessary.
- Use the Assisted-by tag.

v1 -> v2:
- Add my missing Signed-off-by.
- Only clear block_report on a jack that has it set.
- Add the test result.

v2: https://lore.kernel.org/r/20261213164849.158186-1-jdsangster24@gmail.com
v1: https://lore.kernel.org/r/20261212183210.3119608-1-jdsangster24@gmail.com

J Sangster (2):
  ALSA: hda: Move block_report out of the bitfield in struct
    hda_jack_tbl
  ALSA: hda/ca0132: Report the front headphone jack after a plug event

 sound/hda/codecs/ca0132.c   | 9 ++++++---
 sound/hda/common/hda_jack.h | 3 ++-
 2 files changed, 8 insertions(+), 4 deletions(-)


base-commit: e6dbeaf573d11043052c0ea0dbfeb47885263aef
-- 
2.56.1

