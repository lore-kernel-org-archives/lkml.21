Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549347;
	b=0CIlQUXonV+2l54a8uF1fEyQW6M0f4RLoYGHTv1X7akzIkOLM8WA53v3DsOmqQGBmCui
	 XmsBcNpPnZuaJ/xRziP4gxhmR4GsV3bZPzFEI1pzRsiLpTz6pyOLD46DZkX9ylvjQxnMk
	 BdeKK6CBS/ZVTiJhgzAJed+2QwTrebq+uJeW9AVTOgAMQsnR6PSmcB7zJ9q/TL+ar/jn0
	 Ds7zb2ggqkmrH7+zwWV+QTxl5GuCZrlQrYL2JrewHVTGYbMAi6M88qh26ZJyY0INmvH5N
	 ac+DsT/BxBcWPzLyekOLcknd8Z+/cP2RJn7ioYFc4biVpxUgG+YBcO2aVwTykN9djaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CapZqSOv695UbBLoxK6tFBhfCcAiWBX9bfewsPslVZ8=;
	b=LzZMWe5rbp1vCEKyQZOuYw7aZPYnpI/QNzn//oopdgMo/jeoJ2VoUtrgZ/Nj6lgeRN2J
	 cD02S7STNt0k+FLE/fKAP2DOrnikVoBIgOB3lwMIrtt4GQqNDV0W2+he9vOZ+7M8a8G1H
	 uTYONwmWzgReNWI5v/DL199ySzungAEPqM3l0F5GBqCwM/qDjVQBS7MOApOwz8/n7AcgU
	 L6EHFnmKU4Hj/9Bi7Pub6AJNjGFgcepHjV2W4aQYDxUqcrl2ReKwB0Q5iDnyz8XuUHdge
	 VLIhUYVPgM5GRSkRMtSpQTUJwUX2msPk95zgJUzXM8CPdSilUSoeaL1J89L1tZ/oyIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wKn2352a;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DA0606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 09:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DA0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wKn2352a
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48df4f7ccf4so212926f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549346; x=1797154146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CapZqSOv695UbBLoxK6tFBhfCcAiWBX9bfewsPslVZ8=;
        b=wKn2352a8O0OnHq+WdSGwCBPglmAw2APqsWAGaOaFzR2Dxw7eMIV8guD/+eke6uzva
         Ku5ct2qIr1c7/VoB0+RsIcrmMHuniJFN0SkHugBn1KaSBdSHC+YDhhY29mjgezEZLO7T
         9RojTMMt2jLGD6o7PJxmbUfT2wh7vHLoGFulhJE/iVIruYn0vVaELlyyD3JsrDszwkBa
         8Wxyfpb5if4BCSCMiCfG/VW9Q7r0gl0cGyehC4IDK7a7CGEUH8+1St526Ig5ol35JJpG
         tNYdpoarINWQTDJyPmgWnW9UXxkAU+qN1JwY8Z0fG061ajU6u8NSqi1UV33UysESBknS
         wdYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549346; x=1797154146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CapZqSOv695UbBLoxK6tFBhfCcAiWBX9bfewsPslVZ8=;
        b=GHw/V0ip8vMOBT83aLjSZBh6oBc+I57k/BngY/c3wWmnLaYVEKtgVFr4qxdh2iIz47
         WOvv9msc7T1ZiKxNNAmPWKx5JcVTze36iXH0SH24s9nJPD0CEPjRK+ulJt0+80itXmjT
         YFyVlwul85T+TmZeWZ/y/afNa1GgO68lWmiaKFx3WRFdb7HrcJqMCJ1AbqJamp/ocsZi
         sY6WadQjROZWFd5pJBk0UXTIDHh7PFLSCWvnEzUYFb4wmuhmSBY2s/lvLfGLah2F63Go
         EOGP1vYfs5O9UyEebC41fPUEv1FykL5wUNLKXsnQjBhbvRKu5G3ZQPj26RFiMLa143cF
         VL6w==
X-Forwarded-Encrypted: i=1; AL+hErGLpTz6rLHYNz3wJojriUEXO+RO7Rh2sD8qWL1jvyCcJn6dcbXROKz0wzDUTMr+We9JAsLD/pSDjGSncd0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFql8hdtWOkPgYVtW5le3t6jhW7m8gGzlrHH6WSXBSmTLKLRzhK
	Gf5bj82nHUrrzjcWv6Cy4P3D+pboSd24ZSlaG51j5vsFWJXi4E/5ygvS
X-Gm-Gg: AZFdTZe43l8ty2ZnXXdAx06QHxmfUHMH22CjwLTxymh7Q5TJoGa18JvFM2N2tiqc8CU
	kxTirJ4bCPbj7JvHkF0B1HGcLFqxVy9N+tAGuYTCc7J+XZk3+lml7boUAqQ+XNrjK1FrsP5PldJ
	1Q+e41ZcwDk4u87F2Q0ZZwdi3uC7pGKPNCxy9ok4NDKOcaxfxSfCujkcW9x/RqvEJ97ea4v+bkg
	Ia/ndn1gP0wqlAYL5RBUkn2zkb53QHednFoHnnQH/TFeVWUWOBOlc/SAvcmTpoiTecOLmTCtxVq
	d6LkzUpqhbP9MAlaQgH9ajHdaPRFPy+hbHtgWThg0yhnlakNJiNYkEYsZdMI30hJR5rjHdjK65B
	KF0XTdqSv0Ol6ZvvA6Ivydbj2IxBFber29UpGtAZvAiE+cXbgDZcMk5Kwuoh7Ke363tI0hXSaps
	QCvKJMrlyEOtXL8kN/xgNquyzGUXPm6exzpmV3VT3pTeUAAvRWe/Q4pOKo/KStWfXT3NHWa5ADQ
	9yBdS9wF3TSzJ2p5CX76BT9nCpJvDiR18kKI4d1B9RnfMs4OK90UXtEZkNuA2asK468pc9vbkql
	5TQVbXb6pNSfvtl8hOKRod+g2BxicWHtv/ntzX8xVTe1pg==
X-Received: by 2002:a05:6000:230e:b0:4c8:1a8:1fb4 with SMTP id ffacd0b85a97d-4d42db336eemr10296817f8f.4.1796549345569;
        Sun, 06 Dec 2026 01:29:05 -0800 (PST)
Received: from Termis-ROG-FLOW-Z13 ([5.156.12.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm17925421f8f.57.2026.12.06.01.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:29:05 -0800 (PST)
From: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>,
	Mario Limonciello <superm1@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bin Du <bin.du@amd.com>,
	Nirujogi Pratap <pratap.nirujogi@amd.com>,
	Benjamin Chan <benjamin.chan@amd.com>,
	King Li <King.Li@amd.com>,
	Caspar Adriani <caspar.adriani@proton.me>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Arec Kao <arec.kao@intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	platform-driver-x86@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 2/3] platform/x86: amd_isp4: add the OV13B10 (OMNI13B1) board configuration
Date: Sun,  6 Dec 2026 12:28:57 +0300
Message-ID: <20261206092859.29516-1-saif.elden.hatim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aw84eTXIVXvRtVKy@kekkonen.localdomain>
References: <20261103155313.114347-1-saif.elden.hatim@gmail.com> <20261103155313.114347-3-saif.elden.hatim@gmail.com> <aw84eTXIVXvRtVKy@kekkonen.localdomain>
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

Hi Sakari,

On Tue, Dec 01, 2026 at 11:13:29PM +0200, Sakari Ailus wrote:
> Just a question about the cameras with AMD ISP4 -- the isp4 driver in
> upstream doesn't use sensor drivers, which would be consumers of this
> information, at all. Is there an intention to change this?

That is AMD's decision and I don't know their plans, so I'll leave the
answer to Bin and Pratap. What I can say from the code and from this
machine:

- Upstream, nothing reads the endpoint properties: the capture driver
  does not parse the graph, and the ISP firmware sets up the sensor.
  amd_isp4 registers the nodes and creates the sensor's I2C client,
  and amdgpu looks up the "isp4" node for the capture device, so the
  nodes themselves are what patch 3 depends on.
- The clock, lane and link-frequency values only matter if a host
  sensor driver binds. That is how my out-of-tree setup starts the
  OV13B10, since the linux-firmware ISP image does not support it.
- Pratap wrote in the GZ302 thread [1] that the sensor-agnostic driver
  will still describe sensors in the amdgpu and amd_isp4 tables. If
  that driver stays firmware-only, patch 1 can be dropped, and whether
  the endpoint values in patch 2 are still wanted is up to you and AMD.
  I am happy to respin either way.

Bin, Pratap: could you say which model the sensor-agnostic driver will
use for sensors like this one?

[1] https://lore.kernel.org/all/lWYl1YJwDSh-q2Ew2f8b0BweQ4V-SUnPMSMurU5gT1LkqVdrmWFunj0sSgjC7m66bORBAD_jRCFTt1_ZOkotOMukY46rI4ayYbIfPQq4E9U=@proton.me/

Regards,
Seifelden
