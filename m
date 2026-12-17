Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531294;
	b=iOwc725rlRJsaLvAWHZ7PvNN0P57fgH3iwCwyDSpkkFh7CSmWkxg/6o3F3CK+09E987J
	 2nc16fA9q7pPu8AJuG9SoNpNYGwLGFjvmPVx8j5ktNm1ann3/xEt0L+mdQXtrmAqHuLIQ
	 XRjoW20SLcE0NP5Koo/8SkypfklI5r+98b5lxRCZRnXxNvYOIdzNf3I847JRt8mzWGzY1
	 8fRtThmr55ycHhS8obQxo3Uftevl0LE+ot2wpCSB97kGoAj/lilxH8IZlBt2zyLwJPdj1
	 6EShMpKf0JihmXRejNgCqRvLMoQ0c/Kyhyv4c0wt7usGgsP3KrmqvbPh2e4ztzJK6oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=pTQ7gztaTwoSNok6J9sU/WYVv/xG7xewx6Yizzy3LTA=;
	b=1k5Yon1XnvIR/qAFDnMYmK4AnMcHlWERiaIAhwcR81FfRYkNOGSgwZsxGWuMx+2TC5v2
	 Qvk8LfbYFRd2qPNfALxuDCribjyBmvEmFauhrPUKNhfCKwCtIMt8mRkNbTMQnJWENTZv6
	 tTUzAK5oTiCVaFF5O3kOuLw2NL1uq3c81GcQ1+izfZmHL9K4V0saknNQvvt6y8driILSt
	 1GF2jKFmCEui2oLDyYIDX45GYtXhPbFNMLyy204uHQn2hUDtS/GaFQrlmOc+AhOdD4KD0
	 fKgg5rq1JNe+ipyFbduzJdmpP4lFhILcpO2wsF8nbKLLcSPYGf1BFdr7In/QOLCLGwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=koiR6Jfy;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11357606A68E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11357606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=koiR6Jfy
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d6036854so2650052c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531293; x=1798136093; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTQ7gztaTwoSNok6J9sU/WYVv/xG7xewx6Yizzy3LTA=;
        b=koiR6JfyigxDnOq+2OJ3+0fg12KdH/2OR1ckOfCvkqXYCt2xOl5hVeWDDmaFRu6Dec
         gZ3sV8qZafhBCakT4TAncHBg+fTt8WcxX0z2JmcOADwOJJOCkMwMxMQFLdFTWVbSzPVe
         6axGx17zsJ3gbzIPDYm80xWELKsP01nHtbXrRDYVtbSzz9KqUY2O+faYgWaHTUCQJswt
         6douKqfriuT2oucCMGrUVZ5hptqqLI7fweRH1wzi9Ir/xCWsdpkigaPBm9K5DFXQ4Qmt
         q4E0xJ0eqwqBjnLALHvjHL+xNwysxn6N64hEfjmQQ4BfqLCIpspabj4FTeOhX7V2oa2e
         n+kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531293; x=1798136093;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pTQ7gztaTwoSNok6J9sU/WYVv/xG7xewx6Yizzy3LTA=;
        b=Epy0/9l2k+vYKIjkhpd+JTKGiR+FmsvpdVAkUsdpXFM5viahaUgxVDz0XLCA1K1lhl
         dnzfd9YFaPty6K+KvreMcTVku/rJVu4U1S4lyGeMMLLkrWYztAhknrgGvxVdhZqtS5Wc
         6QumatuyjCNFLOBFvvQrrDqDPoKS5gPCkITLoPAQnNbc9qZaT/gqD4UqqmUEEPxuIjbs
         WoB+IaGrTrRxYjNxwYcF/S142yScPKSVA8OyD/mjlR/eBpfkhAgxvTpbf2OYfizSlqcI
         QSSDuTVDXxDYpdwy5YPgTbPGkLnM0+dnHzWUb/PWTSjDa8hxHBsd++lNKA0Zb/5jPJjb
         U/0A==
X-Forwarded-Encrypted: i=1; AL+hErF3HieXrZzQoW3sSsigrcC0bR2EL1PGru9rUhu6JRSeHJ2Do44QyWKi09Dw9kyy9dCQoeo4ePScq3LI+2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8VhQgJppmNoJ5upOTGsN6LNcqMXGeDwGg5hmheKYRC+aMyN4o
	jPyIKCQIBjiHGoWWVX0xmEqgmfblsv7zsuTkb5ZIl5M1Kj/ihCojfws1+dVmI49CT/nfyztD9uk
	pYAgB/E9whdqD4A==
X-Received: from dlea1-n2.prod.google.com ([2002:a05:701b:4201:20b0:1b9:56c:17f9])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id a92af1059eb24-1bc0acc866amr2410931c88.12.1797531292874;
 Thu, 17 Dec 2026 10:14:52 -0800 (PST)
Date: Thu, 17 Dec 2026 18:14:51 GMT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-ID: <1797531291.series_1_spi_aspeed.v2.00.elbadrym@google.com>
Subject: [PATCH v2 0/2] spi: aspeed: Speed up SPI calibration and avoid wiping
 slower timing
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, 
	"=?UTF-8?Q?C=C3=A9dric_Le_Goater?=" <clg@kaod.org>, Mark Brown <broonie@kernel.org>, 
	Cooper Huang <cooper_huang@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series updates spi-aspeed-smc calibration to:
1. Iterate HCLK dividers from fastest to slowest and stop on the first
   passing divider, avoiding redundant sweeps and fixing a bug where a
   failing faster divider clears the timing field already calibrated for
   a slower divider.
2. Use a single 16 KiB read pass per grid point during the
   AST2600/AST2700 2D timing sweep instead of 10 consecutive reads.

Changes in v2:
- Patch 1: Updated commit message per Cooper Huang's review to accurately
  describe clearing of the slower divider's timing field across
  AST2400-AST2700, added Fixes: eeaec1ea05c0, and added Reviewed-by /
  Tested-by tags.
- Patch 2: Added Cooper Huang's AST2600/AST2700 EVB calibration timing
  and grid comparison results, dropped the verify-and-retry loop per his
  suggestion to keep the change minimal, and added Reviewed-by /
  Tested-by tags.

Disclosure: An AI coding assistant (Gemini) assisted with drafting and
compile verification; all code and commit messages were reviewed by the
author.

Mo Elbadry (2):
  spi: aspeed: Iterate HCLK dividers from fastest to slowest during
    calibration
  spi: aspeed: Avoid 10x repeated reads per grid point during AST2600 2D
    sweep

 drivers/spi/spi-aspeed-smc.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)


base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.98.0.rc2.307.g244b56dba8-goog
