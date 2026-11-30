Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057104;
	b=F78nE8tbZpg4E9AtN4zGirDdrmetVpyvpIeFUaQ9zF+PSzy8T7INXjL3Fp0EI2x/+dm8
	 IphHz/29AnwSZIjOhvZo6Uhh0I1Vr2jKEEWhVrktNN8eM1e7xthvfJ/H5HjKNSrRIJBCf
	 yNVO1JDgPEkDB6UyKznc6spUWgn0BAH9CpoUEuqUMSSlGbDEcSvc0+IyQIsBR01Vxm8ac
	 bVG3ey29EzUbvfD+DsArc82c+xSv+6MRcrdHhtrCDbGywgYiep6jrWQ0kGZuQ2w9A8XTt
	 Mry4YIrJzYLy6axZVN1sgwmNtMdpijLlLZVi32/aL1OuHKi1gdo2SIsmR51iMPRccnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=odNXaPZ4Asw4kkaQbFAKAmp65Ukmh5UkC3mU0mEIyRY=;
	b=YGTNxiwWRv71gKJFNJi06pES1CCTY0+5cOgr2auIZrJZ1iedlcHGaeYn0zj63fRAtHWH
	 olH7jDdgd7O2fALE3NkfIeV8ts5zyISrH0cMfgF7LPEgC+XHSKYkMZxzms3Qp9M59G2eH
	 JMvIc5OI4qcE1FKTPLAaN+bdavE3izCOWxsRNPhXaNoXYjJ8unDWrij+3BhSTWhCg3o+h
	 hvkXRHOU9OyZNFrVuuv2ZjpA6SB5zSwXwQfuzM8/Z+SxoeXNIda7JtzMlQkPHfAyn2L0N
	 yMuJCyWigyKVJU4N/sP+advLrcTxgga/+MOPM+Q2Y5vI+5a374MfUOg2tRZoVXhhkKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrJ78JpT;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFDA606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDFDA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrJ78JpT
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-4b28d7c729fso8193582b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057103; x=1796661903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=odNXaPZ4Asw4kkaQbFAKAmp65Ukmh5UkC3mU0mEIyRY=;
        b=CrJ78JpTVlgbU4izuv0TJbrjVaBv+hVwKTGWucYyHEbrLOFgpG+VQQE5w6munGRSvm
         JPj9DtGZWK4PawZxx3NnXF0r7M6K5Cppy1nRFuxnaSZMGPH+EnwcpWlKD47eQZWO5LkB
         r/9Lmz2/4sy5UFOYFGhyYH9XpTDtAbM+tO9EIOMZH+Z5W3eRqsMuSAcxr1fNLUHbAY82
         iOYxm+cb9Pad5EC6Kjrpb2w9WU/g0vmwXC9CVKpxvREYX7O+CcFF9RA1ycBQBzsPQewq
         TltoNxiGnQ6xoBHNQb57M833+qCOgpm1xzwQRyr9AbWkOfUot/1tsJ9kXQellhOBcTOb
         dzZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057103; x=1796661903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=odNXaPZ4Asw4kkaQbFAKAmp65Ukmh5UkC3mU0mEIyRY=;
        b=H8ltnSkcaw+q9QzfgdNlf+YdthKXoQBT64QjQ47zXjigbc237HREEwYgae2NRQNz5t
         5RJ1m5XiO21OksO+Q/Z5/bnoGauzjGWFLFLQuc7YA/1GYv/MOoRlicFcGA+jWwE7HZFr
         Xv5yYdFXFsi1bRMfLJ2lh+ZgtySNZcNHQZIocL/GjusuBk/UfRuT8aHvqyA0Fq7SyhvS
         SSBtJVIR8MqrkyEFhcSPBFuFyVq5555PbXeN+BsZBIYxSsrZoFkE+Sqk47iD2v38mhl8
         +d2HDukdVtGzCfw5of4FQhah+3FvQBxpIz75TFn0wKbMiVd87Z0fJ3ebvrHzmEQUV6kb
         mPwQ==
X-Forwarded-Encrypted: i=1; AL+hErG9twTm90HOXlnQ1kDV6x+1JaiZOiu5YifAWqQPH8xmX5ryrum/Y2Pwr2WgcdjNg4NOoxer+T0TiJWWrEY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nWWfzDfBErMNwcBUZK1mfr8A+/mW3iYkzV5yXCrIS1aOB+ZfW
	WzwW4XuOZuPp73yheQ0ICVndKkbnsF4b7Tgj4xc1wOZHaBzGygKDfUuZ
X-Gm-Gg: AZFdTZc+UKQ/f9pL9Gj8E2CKoPWO2ZZ7CsWnV+euhOIv6KrNzeFuy1VxU3Ouv4oXNPt
	HNyxtLav5yNCc9ubE/CajF8mpvM8Cy4W/P1pMHNhk2J+m1JBjysgm7riG+U0NLJ7aqDRN7dDvQ5
	IjjQiJLKKo2qXymlJw5wsXyObQlROhE5SHoZjjHc0FePETCMTwnkAnp9ckI7uJU/CeLgc/Bc7ak
	JUJaWx0G8JvZEmIgAtFOoCHAjuEdo8NrXZQuXZd9HA4IgHS7JRT72zxixN/z2d6LhYh9GRSSNNU
	1ZVVtGXJWI/QMmOG1Zd9XhDa7AsGlxmR9DTep87uKzNzClwwRFysDdmC61S04fVrgsDpbQAhDQc
	xdvRKD4bJaQxKlmP23it+Yfkq6z3uy395OPlutaaPNlusKZyrbXpezP5pY3EJxV/Oqsa8T3AWnN
	7Hv49NxWJue6C7IDPYAXpCFyFsNqQaCxS7fm/7RzCs2/YxY55orc00rvD/poOBgey0A1iqZoAx9
	vKp1svakk51lOm9iy4QwiWrjMJizZXqgLI5HfCoEYIIer1Ukkfdy2TBkHyDZE8qRZL4NruuW9Y6
	y3SXE0Vl3FmKlhNnuBlFqPDKkOvE99dbJa9sQ8WcKHz/nQ==
X-Received: by 2002:a05:6808:1992:b0:573:fc:19af with SMTP id 5614622812f47-57a089106d2mr36355264b6e.14.1796057102940;
        Mon, 30 Nov 2026 08:45:02 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:02 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 01/21] ALSA: mixer_evo: Remove double end marker device list
Date: Mon, 30 Nov 2026 10:44:08 -0600
Message-ID: <20261130164428.2930348-2-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

The evo_devinfo array accidentally contained two end-of-array markers.
This isn't harmful but not very clean. Remove one of them.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index c327b82c8d2d6..26846108a3e1a 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -196,10 +196,6 @@ static const struct evo_devinfo {
 		.usb_id = USB_ID(USB_AUDIENT_VID, USB_EVO4_PID),
 		.controls = evo4_controls,
 	},
-	{
-		.usb_id = USB_ID(USB_AUDIENT_VID, USB_EVO4_PID),
-		.controls = NULL,
-	},
 	{ 0 } /* sentinel */
 };
 
-- 
2.47.3

