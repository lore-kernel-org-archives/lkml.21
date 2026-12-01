Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147978;
	b=5svmuzMDDkvehanKlp3nN5F/efRGtwlUyhJHiiWJvzuixBd8OS6zZ7EdjW0pozlzBKMB
	 noesH+u1VkJyBwU0jG4hgUZSRwao6ko1G/IwENE7vmr2h57aI3PT7EF1GYxEj3hH7JSXK
	 6rTB79XixaW1H5RMZydVqtRNkInfdVJMaPeDQMeTRuKCFhRTTHcPguUXJNgY5OTqr2/PU
	 kiE1lEDsAJb0Td2sABQqD2+EsHCoyunjvg/OI7NzwDENIsH0ND79CmG0RepWF0DMKMiXT
	 uzYduT9y78if3livvALk9X7o2XUN0hOiSM44tHMSmqUZfJABRtm0rAqr1Xtgo2moNaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=BHFZjJ1Q0grrlmBX2kwyVnfV4zpNHcK0zgRGbtE9i3U=;
	b=F0TevEzN/wrOAflzwP52MPdV9gXo7KcLW+bfM+tV0U383QREQ56l6ybyl6DMaNclmtp8
	 L+NzVk/Ne5jxvfp9cgew9h+Qiz2xIXMkgTDZ6hYYNcZ85oprlbZlAehXlAOtewmPLz+Ju
	 qF6YDzrJhWjQL6S9SyJwFHwwNo0dSZIg2sfLtojXEWWD+K+80CAoe9FwRuLNwHM+ucgYA
	 Z5Vxbzce/apP/Fl4M7/zJYrFPyiBdY9HwXCVgjV0w1Nq9GyLGDFfpQgJEp5vaT1s8u4hd
	 Pg+D4gZ+OxoJFqbbJ+VvaFbL5225WqsCI3hXaJvqdvtenu+lJYbmx7dq9mR/GlMLF2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HhA9MHpa;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C697E606A330
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C697E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HhA9MHpa
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492f0a1b685so8739384f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796147975; x=1796752775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BHFZjJ1Q0grrlmBX2kwyVnfV4zpNHcK0zgRGbtE9i3U=;
        b=HhA9MHpa3T9yhWPa58Yau3HfmyBkZTY6N02hYN4YsbvRoybadln5V9UkzZ7FAtctEk
         gjTS4gf9MzW6JKu+pXS3iDQMItxCTQioZjfxAIUjXn+K74eN7Ue2/DEeQZGxpbqjJ5Jo
         UqWRRttLDGpMEs+D73JvZLSir/Cw27vLVnwSIm8g8udvo8i5LiariYA+tzrDFXxEjYeS
         ITfvvcIJOV5la+vGy/VLbbcz5s5R/Z9rdSi0Bw5T7YH+XXu98pL8Ed3Clp50RfNwchME
         KguwHp9doKcRVR07SiwDQ2+CTqzbNUbDnvaOTcKghEhcxxtUU4cFyY23PpgR5zg8ZuT2
         0uLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147975; x=1796752775;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BHFZjJ1Q0grrlmBX2kwyVnfV4zpNHcK0zgRGbtE9i3U=;
        b=E5ym3WaknA8hu94AVgaMcO/i3aq85hxl6UCuH3YPa2HjOJ+IPOsrsiJjSY4ympZLaz
         X8c1Y06gwM78jTOMKjEp89PwyVVmM3SmEyIH5rfeepBArtQTAJ81V7bP90Duezo2qf4a
         SBJ/GkOhh3PcbGYkPbTr11GBEtqMFDfNjsK+rplyDpxHAtDl0Qn/yD0qNaNFMAhJuSFU
         z8yNifd1e+7DLy0YK6fmebF9nDhjiKDKbJPBn104GC1ic9u0/dzr4Y74VgqrjF4ioIj0
         3VvDUN1XwXDYq3mw0gWLW9X82SulFBhZDBhKPnDxzNKd9GlOGy7ksGU4w/3o8axKy0Y+
         sidg==
X-Forwarded-Encrypted: i=1; AL+hErFH4/t2zkCdcaVB7bu1NKU7imQ69mmbpaW/7IPoLg8ipbul2NEp5PTlj1tU6LNzGKTMpoWxidGOes4yugM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9d23q8XgBfyvdUVMGsnb8SBcuG7Ei55gng72+qD4Fw5PxjDVwq
	ENfJUwH1XnxpsDkSk5NdVoDLnWoq/cPIV0sXQd8udpURqljCG9SWMPwl4SjVGtwX4WKdARZjmZC
	DG7Go
X-Gm-Gg: AZFdTZcUFe53ugdoEOkhUvW9LLjVmGOWwPZFt937XMsrDgeJpOFRNgL4LzwyYzA1SK3
	H5bAmCbzk0xVrtrDfCXdFjw5eJyoNom9xEN60Xx53pJZgbV+4ghqcjj6w6cWAJae1bCRfgteXUa
	Ld/bbxpM3awhW6XdZzlq1zA5coRUVzU2YefV+J5Nmd9//ggTRMAahmlHnuS9QdHjSVcq1s2FrNf
	4yAa5HnuZyAeb8vU+5gWHvZnf+UVmIC+quYyIHwiaoUILHV52PAmRGj5GRLc1QVkFS6H5IEeGgn
	zh1+u2DssExlanCEKYvCLaVA1L1aif0UpzW05hdHYMofF6Qt4j+7zEh2PhFKfED9q68/Lh5CB5n
	LetFniaLHe0bkblTlh/3QW3L0ySpqvUSCl8dhh7Su9Bg99fKS/j/RyFIvSJcLrK4lhdF3OMO6GV
	wHkd7KRlY1wOXXOW+ugdh0Yy8JMu9AZrQ06w+/ELNxgWXzFCHlb3N8xjv6j2uvnCTI7m0K6Jzya
	CGGIusq45UP2Z6s0ejUEe16jeRsoaa1BBrkRG4yB+Nh7DD9LFJ/eoYscUwdekHS1NDBuOS47Auq
	tdjT3U/ksXAglsfgwhvlfujk7MK/CiSU+f4c4WrMA0Jq+lXY+xmCpBk3Q/nE7Cu8T77awALwnI+
	7oh4lMs9RHD+RNA==
X-Received: by 2002:a05:6000:178c:b0:4c8:1a8:1fb7 with SMTP id ffacd0b85a97d-4c801b762dbmr12220061f8f.10.1796147975195;
        Tue, 01 Dec 2026 09:59:35 -0800 (PST)
Received: from localhost (p200300f65f125a080096efb9fc8f47fb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:96:efb9:fc8f:47fb])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6b110ba3sm60019282f8f.35.2026.12.01.09.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:59:34 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pwm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] pwm: tegra: Cleanups and .get_state()
Date: Tue,  1 Dec 2026 18:59:10 +0100
Message-ID: <cover.1796147495.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=913; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=LMbdZuP9GR7fOtx3Id/fr0eDZXed2owrqcJIEpiMBWw=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrDwrv4MwbvugXQ1+TBqr6+636CxXkD9dWwY9u/ B38CX+VA4yJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaw8K7wAKCRCPgPtYfRL+ TqoVB/413UVlEXJkibox1E5cW81VyKOkuJJ6/91VeLWRzUh6mCjbzdWTvfofZlDh/SdyIWXkSIa rSHqMVPufuyvA1f27ibHPEBJT4gabcCyC1tSHBZWbWrudWiVlWcti2+dfDDAWi62DGSzQFCL1Y8 +wcU+8PZm27YTveCMR/+JN1TNx6hGdIDq/jx+xJFElSokZpKLeOHXo6hjk8/yBrk5A4T/D9q1jY oOjczkEwgJGii8NI3J9Mb6H/OPrUAq7+e963OIR9ZInNiPiMMxMZm610WLyXv9MgN7T9/VDOpe4 Vd6JBt14i5rLx9HawBL/oF926P5biMNEu0KeI2SJhKoeJPVZ
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Hello,

compared to v2
(https://lore.kernel.org/cover.1789741839.git.u.kleine-koenig@baylibre.com)
I dropped patch #2 ("pwm: tegra: Check for match_data being NULL") as
this is addressed in the core hopefully soon
(https://lore.kernel.org/all/cover.1795171088.git.u.kleine-koenig@baylibre.com/).

In patch #1 I dropped the comments that Thierry objected to and adapted
one error message wording (also on feedback by Thierry). I dropped
Mikko's Reviewed-by tag because of these changes.

Patch #2 (= #3 in v2) rebased cleanly, so I kept the review tags I got
for that one.

Best regards
Uwe

Uwe Kleine-König (2):
  pwm: tegra: Make use of dev_err_probe()
  pwm: tegra: Implement .get_state()

 drivers/pwm/pwm-tegra.c | 85 ++++++++++++++++++++++++++++++++---------
 1 file changed, 66 insertions(+), 19 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.47.3

