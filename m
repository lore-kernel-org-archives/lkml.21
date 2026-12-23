Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005889;
	b=U0IxMRDE5ZkHIgdcZNPJYEMrmBIH76QsALROoEl/JQVvqoFqLFN+2inhXcXlQyn2tDQD
	 YQ+Z7zo+cXrKwe57i7JjUfnmZuqTisq5JVkJkEzFDOymkl/rf5nZQBOTJOPByQayYvtpx
	 oxQ7wPeTx4/R4GHaZlF3GNeG1apmkTeZkCMfWz+puNyJslHC83xR0IFmwJlS+YRturVvz
	 ZlVnAVdG0lv0BqZtZZUI/gDpHAueIfuGOpMIk483W/BYQeSB9e79Sm7AxVG/fMI9YPRVq
	 0Sc20IQmaH0HtebLmdgS04ixNPTnKAIkjM6KtVoG6IVbrf9hrXN0hOGrEB4ckEeZadQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8roNMk5qSbtw9XmUvlrgMCVgrBNeihGnB1OfIWiQwRI=;
	b=eKfD5kZdZ1A9KSq9/vPzez9I0jKxWXU1faATsKE7t2lBIGQwUlrtnUTC6gd5hldQU4PR
	 aKPKm298tUuwreGQbCdVC95tB1C7cBt1Mj7g6rTScqfIw+SSOf4n4s5g0GPib7YLiQ2NR
	 pbNIbLLIwrwIv5G7L9ffOSiZuTIjuJJOkRqV0Klne1aqbweWn6UN18ycKc0h2NCh0XXFQ
	 PL9l76LHsnzoBzj8Vb0qrWZnteCTHn8ktjbh0VLv6PzJpyZS5PXf7y9nwUsSStMRr8arn
	 Sjf75ukfsB50svzZ8YtcxG5OEik6wnXZkchaCpDIvi49Mw+nIO1MULlYgh8i2ttZ5Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lfm94v5D;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4590606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4590606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lfm94v5D
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8664d69383eso1034719a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005888; x=1798610688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8roNMk5qSbtw9XmUvlrgMCVgrBNeihGnB1OfIWiQwRI=;
        b=Lfm94v5D2AInj+LWHl81w6tHWp3hF/llTD6pM2QPr5ukP7NHbShW4A+z/h5rmwWD9T
         YR0fYmEtqhmQVeIToFLdQOeipNXYwLEQVHaOgEme9TRh8W9mi57RcmjEqOXWQpAyNSVm
         YIBygbGAtBVwmX92P5tIbm/olPJBZQO4rh8+tYVHc9MsV/re2VbVx9U4eROSzZ3H+i9C
         YnAAGA+A1zoGpXvJs4kABF7UHIxNzOErua+R9tOUMyxyok2Ft5Or3PZTM8JosMpV5z55
         ezhBAEHA/Z2KGrzX9CG43EmOUK64uW1MNVW43mtkj2zs5LzicQ/mERNiFg5Dn7D22RIW
         zUkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005888; x=1798610688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8roNMk5qSbtw9XmUvlrgMCVgrBNeihGnB1OfIWiQwRI=;
        b=Ny3DrIoZX6oeAXlfD2JXnX7yBrrwhPioajN62RWjvyR8btOU3KaMKC2YX/WdJZ4AhW
         hwGPh9aYDea8KmXhVr2q+is0r8YdHeFVOx4VhnkLXvDTtjgdwnJUSN+mNxXak1DGu4oa
         DfYI2BbWAaqEPt76t/Xk88awd+uzUnyDoIk9FOSY950D+JD6Fmkqf2x8vfToOKyTiNR3
         qgtgNP6oAQlnPJWWPkR4aN5hPypsCfrRxggOt2w4njt4HYkkED+Fc/zjxxGGp5IYMySb
         fvHMQweM1IwlfFbTPkgi69TheSsVQjuZhYwup22TsP1O67vwrTqmuUDMAQvhnTWavpvL
         +Z9g==
X-Forwarded-Encrypted: i=1; AL+hErG+359LsIV/HojsNqPtlI3EkmyKubcWTapvguhLnWbBYqcURlwAcEE25heoK96vyatcoyAmsS6CTx+/B9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM8ZkVpUfwNi5QKAAUiycxZqriVmNZ8EhTNIWK8Fq4imDSitrw
	t+TfcRWxruDTP+LT2U9SgwmW2KLKkLCfiNoNt/b47iOoJp32cryImP54
X-Gm-Gg: AZFdTZcS0tOaQyztMkLAuvbQQXDnMfiNhMJSC+V5OjjACPzklMQIshFQWLRpXJUavE+
	/25lTT5hciOqylVw8iFy3Zkep82gcV2bzwedneKWO7lprrPklQXe3T/O+Zr8bDNU/oRG5Qbth07
	3DHI+Nhn1jWBhcqBSx1R337XqYILsDYMcq/l5iAdJvOVBteSiHTx58pqlUmnUPlktQqtpWFD7Ks
	6YAs3UP8CHV9MulLJLV5w435+aWrrmBhEiXAZHjXhEu73IuCiZHoB4qboNyFAnkMyxV7oMvTdDd
	CnrXWnqad7PorIdu0tyzDtVlN96hmGWOs/pEmpdIyCn1a0wLo+5TEMxHfUMdSP3Z2DZcmsIorQa
	GWNUV4lbb/hwmEF4LCRKWjGkaq81Sijf1G3+yyRpFmVVjmUJL7OiZ1cGUEmPxZRpDP5mUqpq+8Z
	Z9EkdKS2rplJTtvRR1RuX5/jPq+2Rcbn/8NCw7bP+seh8IUfJyTiFDUSKXkeoV9R8zeIMdWGjbj
	eDYBkOpBLkqKW31w7KtGkaeFnwX1/IPePUDj+foTOybpZrIvN7LPvgpyVI6cTzDoxChXRUF+SFC
	geeG2IivaPsRr36Lmqn3ZB5sW5zu5DFLgNn+bmIvDKss6f3QiaNrHPp/gYsoK4R9D3PkUQ5b8Pm
	m/e8dGzBacTw3QnY1AFIRNRNxDDZpjNqDendFTupF/eHplEEW5RwyGumlNsDML3lVLbqewfD3wm
	m4Mo35wSI/Ojtr1QPeK3cU60E6c08R78EZLA==
X-Received: by 2002:a05:6808:5395:b0:586:be71:4deb with SMTP id 5614622812f47-589a2a29970mr4122287b6e.20.1798005887848;
        Tue, 22 Dec 2026 22:04:47 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm8851113b6e.0.2026.12.22.22.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:47 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/3] ALSA: hda: cix-ipbloq: Fix teardown and runtime PM
Date: Wed, 23 Dec 2026 06:04:18 +0000
Message-ID: <20261223060443.2802765-5-oss.patchbox@gmail.com>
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

On the CIX HDA controller, codecs can outlive the controller buffers,
and the probe and remove paths can leave runtime PM in the wrong
state. This series lets ALSA free the codecs first, rolls back the
clocks on reset errors, and keeps the controller powered until ALSA
teardown is complete.
---
An LLM helped write and run the tests.

Tested on this base with KASAN in a QEMU/KVM x86 guest. No Sky1 system
is available, so the driver was bound to the registers of QEMU's
intel-hda, with test-only changes to the register offset, the access
width and the interrupt setup.

- Unbind with a codec: 44 KASAN reports (use-after-free in
  snd_hdac_bus_send_cmd) before the series, none with it.
- Reset failures forced in probe: the clocks stay on before, not after.
- Probe without a codec: runtime PM stays enabled and the clocks on
  before, not after.
- 24 unbinds with only patches 1 and 2: 3 clock enables are left. With
  patch 3 there are none.

Built with W=1 on arm64 and x86-64 with CONFIG_PM=y and CONFIG_PM=n.
CONFIG_PM=n was otherwise only run in a userspace test with stubs.

Yuho Choi (3):
  ALSA: hda: cix-ipbloq: Free the codecs before the controller
  ALSA: hda: cix-ipbloq: Disable clocks when reset fails
  ALSA: hda: cix-ipbloq: Balance runtime PM on teardown

 sound/hda/controllers/cix-ipbloq.c | 62 +++++++++++++++++++++++-------
 1 file changed, 48 insertions(+), 14 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

