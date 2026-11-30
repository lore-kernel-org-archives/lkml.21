Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019218;
	b=G9pYpzcP7ixp3pjXHg6jRpFFjW4+XDq4I7s1pj6wb+80M52baIIQAp3Db6ozwbnSFRaf
	 OX/iZ40kAUvzCQplfagN3K5FPabPcCu7gUcZgxGvn1xYC1b1vmzEjreaILX2CMD1utb/R
	 XGSHT4P6zB1N7pN/lr38AkuJt50Eb0S6IZJRY5bS12qLrxUodbFXZLrjzBLX3qkVbtoGa
	 +Z5fCp3MI+YUQpP3/1R668Kv0hrv8fktIID5XTNNkyroJmswQPmOuA8+E0vMb/SLdQwMu
	 BTLSvOvuFu7gWR3ua6Ol3usuzeBdVdJ/7czYSiSheFl8HmbMr+BO9T1GNaTQVSHsQiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pQvNekDyyTpnxSw7BDEveN/eFnmwM9iY7GVQ0pzpt+k=;
	b=jLWFAfKGG7JbsYEoHXa2+1G1MAJCGx7+9dckJaenu9tnm4AwhPt+Y+6XcECvRYreOSbz
	 oiZ4aYUy/T8wTfgRig8UBGY+uVh7VF0HPNON1VjuQyacTcrJcCJtQ879B6PUMtMrH7Av4
	 r27HAf7McT4vmO5oJ1+ZfMZtZZHkG1c83/5nGmj5IL9LT7cCIQzgeVdGsTGvgK+9bvUt6
	 +E2R5HXq9edsFXyWx10LU+Hkg01doI3kP9iJs6jC4cgeWSbyHWxymoQ1KgGw6VgszBt/U
	 TaNMhn/vOrioNtTI8aNtH/9LtkoErKd24VDxsFCHsmQAr5xMsjVKvN4OLuoYXaP/tSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9M5WiuP;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD55D606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD55D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9M5WiuP
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so3205472a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019217; x=1796624017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQvNekDyyTpnxSw7BDEveN/eFnmwM9iY7GVQ0pzpt+k=;
        b=K9M5WiuPlrePdvHS5WzCVOV8EKEPwpNamVnolZLG97OCaPH3I5+9NOUl6ThqirbrGA
         0J7gS9aQ0qJo9ox+FdVXgFcp+zsRaVhwDBynMBwi3NX8QkPp9L3kV7Jjy98qhbxrM9RP
         riAb1SWwEWUfX+UUXhvdUIGY3FcQSWl5m4+0CFcSsWnXbKd8kUQ7M1B6Kca3TBzBknQO
         z0H81sDLN/N/4/v5ZaWPTWzCFT3vAc+FMnir5mk2RDt0X1jpmRrbSvYfDaKdZicfxuw0
         I2gh6VUJjAvEKH6GENfvRcU27+AkEbEVPEDuTq3/g9Ai8oO7zO+dHlScdLg9Nbm3ZAQA
         zHuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019217; x=1796624017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQvNekDyyTpnxSw7BDEveN/eFnmwM9iY7GVQ0pzpt+k=;
        b=YIR2Ml8VhCXsW4pfFx7V6yxbzLmKVQ3AnOa5NYv7QBIlXspLmXtRrN/bSCHWLgqv8u
         0n45XyLF0kKSpmz9447vLQy+4mLhw92/qADJOTkeCxe/VWJNN5p5zkDmNnEK5BQTBizd
         yAOpXuU0TUVcrses15cCNEuJkwNOHSmYmEUylJrodIzELqFO/+nWffozU5kG1UwxNBDS
         Ff8RhK/wNHSTG/GXVW3SF2ivBtY9pgQThuUPW8l7K/m62w2t358noHToFUT+iXuoJrRo
         qL0+IdKjZyqZHW5vubG6wi9liHe9SbPYzHJFy195nFIN7U/HX1jRWH2bTlNJ7kl+KoGo
         FBbA==
X-Forwarded-Encrypted: i=1; AL+hErGHFl25/bh3xIG8INjXjpBxwSqbV5DEFvy8vhV0g3ygGHsOEegTQf4oWXuVivE5gSlRAWH3soQuCnkdccg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/psaVKWXnjrbVh3gPVE+wl5U3G1klRyh3ys0YRH9efmGoE+IVC
	3ou8atia3tO58PsXet9Qci76/AJNDUM4ALoddxAW+gOeoP7x1w+2i3r8
X-Gm-Gg: AZFdTZc3bMYW8NLh+cIfQQZ+4XHHMMjMLoJaa47d2ewRIpBvqXUexHySz16+878i5If
	gdNnGFdy2hYHQOyRalfCULdsM6KeKKKNQDYaiq5zjaiEVo1lGBkkjjwrzov80Fpcx/jTwyj6Tej
	IkuRp0mfixxCVGS464cCzPpVGM3VRy68x42H7bonCVVPMeFwEMV4GYyvGvvJ1BV+HOsDBKqDmDN
	1fmmSAomLoJGQxFNIdTnddtuYzkE9yh8RDoauVkFRpQcghpkO2C3i6dfjoUeEo49IATrBveyM9h
	SCAxG9iyOkeN43ZxK5DewTh6eolRJspqxSfip6meGmSMAREQVnecS8gDXmD6WKxjZKU8L9Ta13R
	AC8o/BXB0SsJtx0S44kAitfzdkHRtbbFPIMr5FmuXkg9EOh0A4ulqjRnAHbpMLNmAPD4y0FNFIs
	3LWL4WHlVb1KNO8SRRYigHvLH0WgbxK9ck6rqHsmAtLxFAZFdlL0wIw6pflReOXTMaOaVzBd9HI
	32r5shPQ3nj+pxYRHml4oijpcebW78J2IH9PeZ3uu9BUzFJC2nY1opO+GOZvL84LJFd1pGrpibv
	L2RvT0WTT0HONwhWhZGgjyGr8t/C9I47Pw==
X-Received: by 2002:a17:90b:3b49:b0:3ac:b048:fa13 with SMTP id 98e67ed59e1d1-3b41c9beaefmr33572838a91.67.1796019217019;
        Sun, 29 Nov 2026 22:13:37 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b704cfesm19935389a91.1.2026.11.29.22.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:13:36 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: robh@kernel.org,
	leo.yan@arm.com,
	james.clark@linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v2 0/2] perf: arm_spe: Validate the filter configs per-bit
Date: Mon, 30 Nov 2026 14:13:29 +0800
Message-Id: <20261130061331.90095-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Probe the supported filter bits of PMSNEVFR_EL1 and PMSDSFR_EL1
separately instead of reusing the mask probed from PMSEVFR_EL1, and
validate the inverse event filter and the data source filter against
their own masks.

Runtime-tested on Cortex-A78AE (SPEv1.0, which implements neither
FnE nor FDS) and on Cortex-A720AE (SPEv1.2, which implements FnE
but not FDS): the PMU probes cleanly with the per-register
discovery in place, event filter configs are validated per-bit
against the probed masks with unimplemented bits rejected using
-EOPNOTSUPP, and sampling is unaffected. Only the FDS path lacks
coverage on hardware implementing the feature.

Changes in v2:
- Split into two patches so each fix can be backported
  independently (Leo Yan).
- Reword the PMSNEVFR_EL1 motivation: implementations are expected
  to use the same bit positions, the practical benefit of the early
  mask check is reporting the error at the first opportunity when
  FEAT_INV_FILT_EVT is absent (Leo Yan).
- Group the data source filter check with the FDS presence check so
  that config4 is only validated when the filter is in use (Leo
  Yan).
- Drop the Tested-by tag (Leo Yan).

Ping Li (2):
  perf: arm_spe: Validate the inverse event filter against PMSNEVFR_EL1
  perf: arm_spe: Validate the data source filter per-bit

 drivers/perf/arm_spe_pmu.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.34.1

