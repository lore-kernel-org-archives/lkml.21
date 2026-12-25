Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186369;
	b=TpPwR3X6XmiIJKz73jQaB5l8G9IHD6h1MDDOaY2mSXW0/YGxNlTyiaDimDZ9YC1stwyF
	 L3QldKsn5If5sCFeUTLR7C0Lgp/dMCQqQAAtro41Lb5UD11xshBFZEX3I9HNLK0H3HdZk
	 ezbdwYTEidvcn+rh0BBqpq36TsrNpocxWJA0Ng4pWefMSUFCGV+7w0pca3Al5Vt46sKHM
	 N5UlG97LdnCJkjixE27DKUvV0blutvppbJZ8JbvMuSuavx53ulOtA82kUoQvgpL9mKfIu
	 jEJos55MyWo9m8ol2DOrBYpoZHIJzyNY/Afa4Q36eYD2/KFfqlRkV9If94jMuLuthPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=cqksbkjucNtGEMtYQZXQ2RhPEhtBj/YakNLynI37dIE=;
	b=F1j4tJUB0mXQ2N0QUK/8ZJS1lVF9Q2kNDaI0tPGi2LDTr7bru1y8bPU/DExh78yu1jNs
	 D6INpJO23yjEr+drzwf9KWl9Rpo3jOid0JTxr2GMnbkmq+d/b9xUOsuyAtqlW1Fw9C56h
	 Od7VTI+G0f4chLxbF47cDrU6fYX9N3bVALCuVSjfj7fa+olyKaXFkJQ3kRhlhT7FOpx+6
	 VfJj+xLk9VZR7n5nYB1g2GTptH+bR1m28xZhRXk85BWYWCCoQgLn8OkIM7ANt3RDIE4fd
	 sUb87vkhaeLJ6Wr96JFfUOxS7Ek1SqTTVE0fP87qPEjiqCzaC/7nry6TEv30hjfluTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l82zaYd0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E6B606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14E6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l82zaYd0
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d26094beso28031517b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:12:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186368; cv=none;
        d=google.com; s=arc-20260327;
        b=OqKyAxoybldsP3bvCPS30jyZNYWzqPV6INtLdfCp3BozmOS4bH8hClsJT30YdHhXOF
         XEc+NL8b6cmDrG8spBlPtyV+PAHpri5OWYxEGG9YeWhIJc5LCoTC4uW8QsPsnKJsNlmv
         /8ndu4Qhu2Ecm3SorAqvrhQToRMxXt18hY0lkwqLnK57CT3nfbu1rzQK9EC1zKxFO5hB
         FGFwqbxjiwaI87FWJz+nADEM5VuthENz0imVR7jZTQGRccyHGa07WyX6f/DjrIXjRmjQ
         EsoENM9qXc5i9V/fi6vGAot/Za1QK8Lw9ZuxZaPO/UhQhpCSuiFjBYCijSwOsI/M91eF
         T6rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=cqksbkjucNtGEMtYQZXQ2RhPEhtBj/YakNLynI37dIE=;
        fh=zJxe+Wr8c5InRLuJAoWjRJxH12SHiq7LLvcfiSgmV6k=;
        b=KnvIXVHzulMFoLdj3gj1hOZJUn6qPQr5gLZ7XE5+Qp9kXrLBuAM1gFy/r7xfOANA2J
         0m/xC2PZeE5O9EUmc8iidvgC2NFwAhpOXbLbaOsrneUwtqatRHxUEBjKD9TZcf4oHUFT
         aggcJx1WRO/k/lloZYs4kX2Jb+2GrCp3Y01b/MNLRspStm5/lMG1JguaVqeUGZDEbkvG
         81elCoK8sFY6eWBrPM3XPRyL3rXl3oTptaho3Jlel9S72s6wvdRR3Wr8qq1ozkaPyXPB
         ZQTHizVogchD891nPD6ivE1O5DxKHCqkxsNeP9ZgZ6epUlPd67Z1yDblOEgqUK2ByCrW
         hcYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186368; x=1798791168; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cqksbkjucNtGEMtYQZXQ2RhPEhtBj/YakNLynI37dIE=;
        b=l82zaYd0S1kRZ4i0tP2IkuU7YtWIIp6oKbS2HrxfqgLQntvMnRrmdo2ZIplzahd+P7
         S5KAmZ2bd+P4B30kiSK8JyGNrlivIR82spTJz3GThkp8vPKte/9TMW32W9sgC6LVfLlw
         2H58G/AEQzC5KnRgP8QYLrNZVd8CXp5tadlF2RGKogq9sRijmG1hFdF7LJu9unyps6vp
         bOajJis7PH4HtzDe68Yatp4tdUAivrq6VUACKdqYjBrJmHWdHPI5xx+EB57HBAUaUChi
         IPd0k08gmtGKENGI9h2Z8S/x+tzrAptEdgsNM7MlIB5TcwOBhZbbVVKaTHtGy+aQRoPW
         WkNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186368; x=1798791168;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cqksbkjucNtGEMtYQZXQ2RhPEhtBj/YakNLynI37dIE=;
        b=N847mOTq/4IxnvB8W98AF1vYf81eeoHedKnN9oQ5Tcbdjq9K5WQ700QqMHdCuSrNRy
         qR9E61480ODk2ePOvkeO5QNQYB4bUX9+8RPFEeI50n25to4CFnDWeRa6qS/VllpO39x5
         DLHhG6vTov0nGTGsWOplpKT2IzzD9vqa6ZdpxReCewdtu6b2yyVIdM69tk5HAKu7pMVk
         +ZgfCiEbbZIz01nOjZ3IdS4lAmdVFEf+n4dCtv3khZ26fPgz9JoAvsIrSQtYHN5E6Vc5
         IXe4zb8hqcfOO94GZ98Iqehufc72lsD93YmHHtSlrq+Ks3D+YqTsGp/W1KiVinq5A1sR
         jNmA==
X-Forwarded-Encrypted: i=1; AL+hErEYpul2QXcY5Br89wJwXSyknP/HdlthAgeFqwHUlv4OoenMtSbdKbH0KA19h+/9xyyPTH9VjpwGCJishOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBaOBQHZ8BNlPhsdGbm2uhPslTjiBd2hEZOWlu9fcVnQMvggKE
	BTBPCjv6fxn5VGzPgSUm1Nmw2THNKuHcznOycezHFzk6JrvIANufAgYea/ZrFxQPvHTXA4MfWV+
	qoaCA5DgIJLtNkVN7jvPqUQNTROJA0Z8=
X-Gm-Gg: AZFdTZdvvMS4yOyXAtrVQvN2BqZ8AlWG8Xk/VpkDbg1Jj0djtDI8i/YqaMYxAke8jDO
	7qtXdS6fjj4kLPZo/Rq+Y7Egj5Ycs4YySzU01nDderf/kEdogsVGnPb+5Mu1MtVt/svYNoWZtRb
	4JwwpNy6t04Pl7/nvMe3//ljfqfJ+LNggmNwIz15Iq3Bdlqj3U4o/vzdKznYJCO2uuDnVMYcXTr
	Vz0HC4elj1DC44gO6svKB6fO+sflnt1ClmDNNTaBicWAh2g1XS+Vkb7Aha2RZH3rvtoD8WuV0mi
	yiSWuDtD7uEL5oHj/tCl6rW/pzLqLwZE8V9LgP6u1XqpyhfGjDOQSpoxuS9HvRT6ak14SYlfbOn
	DCzcsKF0wnDbWq0U+Vbw2Fccm54cO//DQCsenC9shH8d+gom8WjoHDV3Py3k=
X-Received: by 2002:a05:690c:81:b0:8b9:14:1c60 with SMTP id
 00721157ae682-8b9192989c1mr44987857b3.41.1798186367997; Fri, 25 Dec 2026
 00:12:47 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 00:12:47 -0800
From: MuXian Chen <a18165943161@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 00:12:47 -0800
X-Gm-Features: Aa3M54pceRlg8lXagbU2dkmWHi78YVSRnu6ZFpLZeC5cKC2jnRO_bvSYPMh8yt4
Message-ID: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
Subject: [PATCH v6 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

The ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec and
no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is a
template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

This series makes the existing board list -- already maintained for the
machine driver -- the signal for "a consumer is wired", and declines the
device when neither the list nor the AcpDmicConnected property says so.
Nothing is enabled, mapped or initialized and no register in the shared
clock domain is written; the PCI core suspends the function after the
failed probe.  Boards in the list behave exactly as before.

The reset timeouts in the work item below are not fixed by this series.
They come from firmware: in the AMD CPM SSDT the ACP and HDA _PS0
methods set their "present" flags outside the lock that protects the
shared power-up method, so when both functions resume in parallel the
power up can be skipped.  That is being fixed in the PCI core by
disabling async suspend for the pair:

  https://lore.kernel.org/r/20261016135042.44914-1-diogogsousa@gmail.com

On a MECHREVO JIAOLONG, with the driver bound, two s2idle cycles with
pm_async=0 show no CORB errors, while pm_async=1 reports them on the
first cycle.  Not binding the ACP also avoids them; the reason to refuse
the device is that nothing consumes it, not the regression.  The two
changes are independent.

One report for a board in the list (HP OMEN 16-ap0xxx) says that
blacklisting the driver, leaving the function without any driver, caused
hard power-offs within two minutes of boot.  That is still being
investigated; if unbinding turns out to be unsafe on some boards, patch 4
should be dropped rather than kept as a workaround.

Patch 1 is an independent use-after-free fix in the teardown path and
can be applied on its own.  Patches 2 and 3 are refactoring only.  Patch
4 makes the probe decline unlisted boards.  Patch 5 adds a read-only
module parameter for boards the list gets wrong; it can be dropped if it
is not wanted.

Tested on a MECHREVO JIAOLONG (rev 0x62), which has no DMIC consumer:
two s2idle cycles, no CORB errors, onboard HDA and playback unaffected.

Changes in v6:
 - rebased onto the current ASoC for-next; the board list carries the
   entries added since v5
 - corrected the rationale: the CORB regression is a firmware _PS0 race
   fixed in the PCI core, and this series only avoids initializing
   hardware that has no consumer
 - patch 4: the commit message no longer claims to fix that regression


MuXian Chen (5):
  ASoC: amd: yc: stop the shared IRQ before tearing down platform
    devices
  ASoC: amd: yc: share the ACP6x DMIC board list
  ASoC: amd: yc: ask the firmware once about the ACP DMIC path
  ASoC: amd: yc: refuse the ACP function when no DMIC is wired
  ASoC: amd: yc: allow forcing the ACP DMIC decision

 sound/soc/amd/yc/Makefile       |    2 +-
 sound/soc/amd/yc/acp6x-mach.c   | 1057 +------------------------------
 sound/soc/amd/yc/acp6x-quirks.c |  922 +++++++++++++++++++++++++++
 sound/soc/amd/yc/acp6x.h        |    1 +
 sound/soc/amd/yc/pci-acp6x.c    |   36 ++
 5 files changed, 970 insertions(+), 1048 deletions(-)
 create mode 100644 sound/soc/amd/yc/acp6x-quirks.c

-- 
2.98.0
