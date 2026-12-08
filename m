Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741866;
	b=r+gPslCVDLI1WdBcgIGn6SL0o820+4UPhyT/6WCxVZ6T8skms472FZo1Y79SSsRkF6GW
	 Un2EJuoBpcAkQW0fe92W5cVTxSykwQBfYxHiVgMBOe2rXLY8kgk++auOuu5yJyzkoLx40
	 svvg2Fb0D/2XdQRQ/sygnbZZW18zWK04m0kPB1om6nMoCbdojh0E3ePW3zsc4euicjxN0
	 Kh+7mLwO5JaQ8J15oiKMuIe6ruaegd36LgUCXHeH1mlXpx0Y2Jumw2wmY2I2KHfHqUZDJ
	 POiRcwm/saCy07kjEnfie+NqAQCJl9P/SCZxFegbR16RVzQURNoIfrMhVvM26zPinXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=XVSUUJxBlA8dKyOeAxInVEGg9k2JQG1WRF9t6adbNWM=;
	b=E8/5b55t8Swo1lrfdSpkvvpdYrc/KjjJHY8w/a6qcxTLf+Fw9LxIaRd3R/qpvaSq3QWg
	 RJV3WKekaD2LIbHhk2VogorI8ax0ld/s8uAs419HPZrrmTCdVHJ8Ko1KDHVbe5OYEK7M/
	 bLP2laI8trDWXYVfjk/Umi+BEzKDEZ/PqmtaSRVVCsczBDTxKblZqonWiN79QLu56rx5Q
	 +H0a7zrj+pBgAnykoKYFcCFyThSpZWMAWAPCFZXmCnLbYor7C9M18qs3yG4Gh5dWmExFE
	 3lZPpmbuDJQKuiGKdDk4KTYO9zHJtJnNVnNndaDo78zb++WG4CmsihDd7BF+JEMaMcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZtA4f91i;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA650606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA650606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZtA4f91i
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c554240d84dso226223166b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741864; x=1797346664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XVSUUJxBlA8dKyOeAxInVEGg9k2JQG1WRF9t6adbNWM=;
        b=ZtA4f91ihG2zaNMrAwz8MtDgJA6HqX9jHYa7AO3a5GWAStVMXoD5nGh8rgvfJKV3Ci
         X5B0OKtPaqHpqTEXY2lE8oMkUJ1jCdjcW8jih8/vD89rmySmsNzx300g5PhlWznmNdV1
         bGDDNm8zdjUU5wcO+RTG1c6UieDDWCYD5FIx28j3p3zzMEuvlK/ukjwrN8u0uDT4+bXs
         /Del0JLOatC5p42d/kLyc5TzUTT2nseXdngU67rDM+4FDp6DrpazhAQv09Te4WvFy9Jr
         3hQnNSQzh188zTqHUNh3Djw2ZkJuduGNTvlOGNSoLKMNhwaVa0ov4rsG6cUOuzTvnuHv
         JxZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741864; x=1797346664;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XVSUUJxBlA8dKyOeAxInVEGg9k2JQG1WRF9t6adbNWM=;
        b=V0mN52Ym2NeKHvIgp6tYVCSCZTMYs8DHtoLrE9f8xBq4g47LFSLtfDYt0WJEvP9CC2
         e/kxYGAJt1ICaK6/ob9ZEtxqB0jzbbKOVgS63/t7wOC4FVAV2c7bJJQ2oWY+L+mhcRlk
         72ygCqyrbFYsZampSqW8YMrdNbrB0MJAE+IWbIs1ybrNDWGeWZydVktLdPuidvEnATPI
         9MYXTb/9aRXGJePMcV5uJ9BwdvYE0yEX5mSNTJvxdR3Y2KzKxlp39pSqPHt/5A7FM8jP
         WJjwKE75yLw0R1azy/wXr02CB/3pr7VCYfrwQ+ERyu1W3BdgudvpB8n4nBCCkupKlTpU
         0Bfw==
X-Forwarded-Encrypted: i=1; AL+hErGGTdL4HuhWroX7C19BD76KAVc87CmD5msJP/wWS/vUeIgZyaVxYKmhpk4nbNIThQHen9HJ3Ggp/wbuggI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PFmtSHQpDtPhfZJT0OevUbD4m0jTPg2zcaZ8CuOB69ZU8/WdH
	26EYmqcJfZfyR+AprQf9JOb8mnka4a3McohdNzBm4qYHWd+XSqAs07opPKTgN0z5dio6a+vYgfl
	vKw==
X-Received: from ejdf27.prod.google.com ([2002:a17:906:85b:b0:c50:adbc:15ed])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3ea1:b0:c52:3373:80bb
 with SMTP id a640c23a62f3a-c5261a3b450mr905691566b.6.1796741863884; Tue, 08
 Dec 2026 06:57:43 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:46 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAK4aGGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3dySVN2k1JKS1CLdkuR8XVNDQ/PEpETztEQLEyWgpoKi1LTMCrC B0bEQflFqYSnQ3BKoYG0tAAw83+91AAAA
X-Change-Id: 20261204-mte-better-tco-5117aba7fa84
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
Subject: [PATCH 0/8] arm64: Optimize PSTATE.TCO-guarded sections
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>, Peter Collingbourne <peter@pcc.me.uk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

This series is a collection of changes around PSTATE.TCO, aimed to
increase the runtime performance, simplify generated code, and improve
readability and maintainability of the MTE support & KASAN integration.

It is extracted from my previous series [1], which I'll abandon in its
current state. There are a few more changes (patches 4-5) and [6] was
split up to simplify the review process:

- patch 1 (based on [2]) properly unmasks TCO on user MTE toggle
- patch 2 ([3]) only toggles TCO during uaccess if needed
- patch 3 ([4]) only clears TCO based on a KASAN state invariant
- patch 4 is a pure refactor, simplifying the nofault macros before 5-6
- patch 5 moves legitimate kernel accesses out of nofault TCO sections
- patch 6 ([5]) further simplifies and hardens the nofault TCO sections
- patch 7 ([6]) introduces set_pstate_tco()
- patch 8 ([6]) uses the new macro to simplify the KASAN TCO integration

[1]: https://lore.kernel.org/all/20261107-mte-kasan-split-v1-0-d84ea5f30f94=
@google.com
[2]: https://lore.kernel.org/all/20261107-mte-kasan-split-v1-1-d84ea5f30f94=
@google.com
[3]: https://lore.kernel.org/all/20261107-mte-kasan-split-v1-4-d84ea5f30f94=
@google.com
[4]: https://lore.kernel.org/all/20261107-mte-kasan-split-v1-7-d84ea5f30f94=
@google.com
[5]: https://lore.kernel.org/all/20261107-mte-kasan-split-v1-5-d84ea5f30f94=
@google.com
[6]: https://lore.kernel.org/all/20261107-mte-kasan-split-v1-13-d84ea5f30f9=
4@google.com

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (8):
      arm64: Clear PSTATE.TCO when enabling user MTE
      arm64: Skip TCO toggle on uaccess with EL1 MTE off
      arm64: Skip redundant TCO clear post-kernel entry
      arm64: Flatten __{get,put}_kernel_nofault()
      arm64: Limit nofault TCO section to single access
      arm64: Check MTE state only once in nofault access
      arm64: Introduce set_pstate_tco() helper macro
      arm64: Move arch_suppress_tag_checks*() to kasan.h

 arch/arm64/include/asm/kasan.h          | 15 ++++++
 arch/arm64/include/asm/memory.h         |  2 -
 arch/arm64/include/asm/mte-kasan.h      | 64 ----------------------
 arch/arm64/include/asm/mte.h            |  2 +-
 arch/arm64/include/asm/sysreg.h         |  2 +
 arch/arm64/include/asm/uaccess.h        | 94 ++++++++++++++++++++++-------=
----
 arch/arm64/include/asm/word-at-a-time.h | 24 +++++++--
 arch/arm64/kernel/mte.c                 |  6 ++-
 8 files changed, 104 insertions(+), 105 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261204-mte-better-tco-5117aba7fa84

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

