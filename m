Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659154;
	b=pHG3xrZ0qeqDX7qA/JBdnXZf2hCtZbEMlrT4jqRoo9YRkiautEGHI4ZEEI7M2A09Lacs
	 m9gS+T9fElSrmZMsxG+Dsxal3t3KMedW5epoVMH7l3RDkIksoNxZSnQZaBg7txrDXVFDD
	 zy4r/03uPnSD2Re2CGirYFm9rUtkveaMOw0SDeogMTroGVBR+6rhYPT7O0nXhqdMs7ZNX
	 QJdgAWVLTfscHtNU9LqsFPfNlppA+EyhWJQaCcN6tMqvqh4lDMyDXipOhlrlSrvgWaWDI
	 EczynKf/G2SfwV+5d0SFo4kCRXAtPAlzTcdykemG/u/FfE6CgWaQ0IJ13pdwq8XaajA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zOuUR9SlKKCu001r3FHorZUWJisRBqMHbdFWjbd/QTU=;
	b=Pq1WYdnurNRkrEZ7WrcBOzNbeMj+tJSpFYffFUonUHJ0pRdvLITFgPB0FjKFLtWafLjq
	 u1rgwSS3gN7fo+4/OnnUG2N9u6UFQtXtNyHj95R5YcCN5rlNtjn9B8Ut7hiFramD7NHyH
	 ARRDlotTCC8S+Ar2nE9V2+eFBc0OOaufFNjRADxrH8iRI2VlGXxHUlQB8aJASERlnGcPO
	 dYImr5RS7KH58Rojj3Ii/lnGbMV3ubKQa4XIk5uSWD7zhzHmF0NE1IRat8l9sI8Ug2Zrz
	 zvQbX3/6TFP5rjmTCUNUdMglG1pKQ1Mt2/zt13AZ3nW9hRcgMRkKL4pYvDcai1tgX3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfPpCOcW;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED5D606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED5D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfPpCOcW
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso51289475ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659153; x=1799263953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zOuUR9SlKKCu001r3FHorZUWJisRBqMHbdFWjbd/QTU=;
        b=gfPpCOcW4MONbrsFnXFFXHkXjKHLfb6n4cZylYWGN1EU5SaVkXQbBiEyNL1CAS/6Jk
         GNrt7gP8kZnkmBkSAQkeb2WB2Q+johe8PTlORMbvgy5v4POMbkFXs6CHE4f90Qy/i+QO
         +TGnMYaNQiLeeNegASHsjnknOlVodflZA8wr3jLARdEs45iZnpkppR9/d4FcpnEVHicu
         2ZCLx1AGkVErBtxSsESqrlK2tbuTx7a5Gbas4j/EyVWso7t2kCK9mBPH4Ftx0Clpe9xH
         IMx2HvuGXv0JPsCGsjxKw9P0gxuaZWeKoyfSv0ULkkNILeNWE1rYBrHJXqXO0XRnMiZ2
         rHog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659153; x=1799263953;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zOuUR9SlKKCu001r3FHorZUWJisRBqMHbdFWjbd/QTU=;
        b=T3RcWMz0bBjot52/QqUSALrJwMOPPQLsZd838jhya4QpHffBUBAYjAdSQyJQOodk9/
         zOrNjby7yS5/2oYCoP+m9llROG6Y22XvlXL96T4x1yWORnKJB+q60VAwEmitbgr6eLY/
         n0fgt8RCPqwLBdeAYJmZWcxEqhPlSLh/k+daOtxNycYT6kqKTT8nM/M3/YudF+BZAGiH
         2srpBDgPWoDdcFDfAcQFdpqCAbkgcXfjMu4qOgTSwFFRqsf36cEJbMsym8v9dEOXWeRJ
         8fLqPTbXpHqhYocMvzrzmVGBle0jDEHYgINofgd5rkjlaDLvj2om8RhvD61fwCWKPuYx
         OKpA==
X-Forwarded-Encrypted: i=1; AL+hErHFsqMOWpOONM6CPL23cLGYjWLyWzPM4T8beoHqJ1n1fJ237ir4QMl8D1JtIZKgronqP5LUC2BbJYqr+p4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGebhce4c6GBi8f63lZtfrZ0NrOo57JsVSaF0nUtTS3T7xsso/w
	rYNRwZ2KCwsdDusIPPELWSuTCCgPdR8Mx0lwJOMPRG7oJIOKLIbgHbNH
X-Gm-Gg: AZFdTZfQkUGI7AejFOmPsCQFKupo0DNjXntpomj7SG6l2o4w9hfaB+IbAQMix4mHBhh
	10csBygptfuZOeimI7V0W1XuDdiGOIWjfBTRxoJvs3gccHcsflfHiFAqPJVUNLkhONmCf5kaeoq
	x6U7uiU63P/3Wx2EjOjh5H5fZmIjT91UKfKzDuACo5KoFpWdpRjcny/9m9jRSfie+fJWXt1Yqn1
	wgeCNmbVFXp/zyx8uYuGXQAKbX22JGvGEZABstAIZzNEACsxoQdfmDlkL0jJerWuoUjHA2lLz6s
	AG23k3648B+yPU+DwewQOtgf4TpSn0++kA62uHeKQbrjNEoGwF9mK7AGRBX93YtCE7IWlf/jr56
	nbzX76xDYaZnSxERj1+C8qKZQ/flnAUpNaDqXtWzfuuwH4rx/NI9HMlmJO86bl15rKQnrrkEEzO
	TQnNw7tXVj0klzkpUpX8+V5P4H3P5un0B7O2vh8W4WGJEevNYl2Ru0rKF9ZB2PHryAbLcPy8NDY
	NyCfa1bdleZUTX01ZC3pQ86J14bs8K7F4dP9OSKFTPAW8kFIpXGXMkIVkTtAU3EpyRXslMqzUPH
	n6DcBITWh3neyDdqJjbCUVgZ9vatw+RdGG1QsgCYW4Qi0Nh2Z0T0zog7gHY=
X-Received: by 2002:a17:903:4b24:b0:2f8:2a9f:c28a with SMTP id d9443c01a7336-2f82a9fd624mr70731055ad.43.1798659152880;
        Wed, 30 Dec 2026 11:32:32 -0800 (PST)
Received: from Arvin-PC.lan ([2001:56a:7f05:d500:970f:9522:a715:8755])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm221637325ad.39.2026.12.30.11.32.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:32:32 -0800 (PST)
From: Arvin Sonuhi <arvin.sonuhi@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/4] media: cx25840: Improve CX23888 analog capture
Date: Wed, 30 Dec 2026 13:32:17 -0600
Message-ID: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Attempting to record old game consoles and digitize my old Video8 tapes
with my Hauppauge WinTV-HVR-1255 (model 22111) got me digging into the
driver after observing how much softer S-Video looked under Linux than
under Windows.

Using a set of test patterns generated on a game console, I found four
issues with the CX23888:

  1. Changing saturation and returning it to its default value
     reduces color gain.
  2. Fine horizontal lines lose detail near the bottom of NTSC-M
     frames.
  3. Vertical edges appear soft even at the native capture width.
  4. Color transitions appear about one sample ahead of brightness
     transitions on both S-Video and composite.

This series addresses each issue separately.

I tested NTSC-M and PAL-B on both inputs, including reduced capture
sizes and switching between standards. With the patches applied,
all 448 individually numbered rows of the NTSC-M test pattern were
captured in order at 720x480.

I tested on Linux 7.3.11 using my separately submitted cx23885
patch [1] to enable the composite input on model 22111.

As noted in [1], v4l2-compliance stopped at the TV input before
it could check S-Video or composite. The stock cx23885 driver
lists a TV input but reports no tuner. My final test kernel
included local cx23885 fixes for this issue, which I plan to
submit separately.

Neither change is required to apply this decoder series.

I'd particularly welcome feedback on patch 4. It also affects boards
that feed baseband TV to the decoder without using DIF. The HVR-1255
uses DIF for its tuner, so I couldn't test that route.

I ran the hardware tests. I used ChatGPT and Codex extensively, e.g.,
to compare captures, Linux register dumps and Linux I2C write traces
and to help write the patches, tests and messages.

[1] https://lore.kernel.org/linux-media/20261227051630.8301-1-arvin.sonuhi@gmail.com/

 drivers/media/i2c/cx25840/cx25840-core.c | 44 ++++++++++++++++++++++++++------
 drivers/media/i2c/cx25840/cx25840-core.h |  2 ++
 2 files changed, 38 insertions(+), 8 deletions(-)

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
