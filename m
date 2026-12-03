Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288414;
	b=D93fcSeLiDbg7ODILQ/XmqF7x3dzvU7oMAWCIyPrgR9X9cjS5JHgpNDLxNJKcVbqT3rb
	 cNQ4/3HKYJJxNqnIB3IyKvfoz7uT1Mw+mHzWNHk4v3tehmh9p8RrnER9caStDmlZL5ALn
	 WekWVO0jYJu2kuddmovG9W9GG2+wMHmMaFsfgyZkWVWU8FV4wFDn4V/qp8oMgaHzlEYdN
	 /t4LTy3nC9w9gtzuC11i1Tqxz4v2vAq4Q6yQRkl+XGArjBeP2qN8kgod4Tr4OoRArMS5C
	 plaMxZISc4NJzw2o5vp8+SRk0vHr5ilXsT7YWnkLeGpV1ICFEYlgW9CIsgGF93nw7Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8p+g0JcsfL3IIWjD4oWN0YVfTIJDslebiiZFRNqZZnA=;
	b=jpaY0vJB5sNdTiOPxJjW+nLhhQSG0N0qthjM8KNlxONGDf0f+LtnUUGXDYL+OGGQ4ZTN
	 HoWMmctd5XMWZ7U4UjT8ZXh7xmJkX0b7x24I67qJaWoEsXY7BAieOG5BSZ7/nPPbIWOnD
	 eUB83K6+C3XrT+yRu+lZBXJ7E7MKRyv1cpJHj5U3+ptnxmzk8lI9NJ3vyjcgzuTV5bblB
	 8Du9XXRttk4Nm2PjQDe+rjW9p6PW/WfH7MnSF3cnh4ETg8Zhd1CYg0JL4aZwdh28e3VYz
	 i+RDSPsXbh7KydC+72Fmy+uAhnv6h0mT4zIsOM4B1ZXF0G/T+ySeuVIY0BrJqJk1OtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deMdYrtr;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D9F606A33B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D9F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deMdYrtr
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02ee04378so109701525ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796288413; x=1796893213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8p+g0JcsfL3IIWjD4oWN0YVfTIJDslebiiZFRNqZZnA=;
        b=deMdYrtr8CsN3mm47qwb3fWP8Xb7oQxrW7R4mneqrihQuFZe/pV4zZx5I/ptM8HGIc
         ZCMENZQ1RWpBtrs8SXgHDrD1YlNAJ8XOwvsVKe4JOkCPdxMoTo38onL7Wzdyd9tffir1
         HSmO9hIKz8E3r+SDIdbKKNrCOaYG+x9MHYS59IVhIkIIBiWdJGmjVhFfXPQ0o9wime3a
         LbMbb/HIZrf42sceETz+F/N0jH+FXfM8QzxzubFPOjNckCQWMfiimyOOJHCIx2LFU7KA
         xGx8TxMOukC3TxJtRGqwOSFxMSwTdgF1OLhQ/1VV6IRtDv+hXjS88LYPVzpoouUjUtpZ
         a4vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288413; x=1796893213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8p+g0JcsfL3IIWjD4oWN0YVfTIJDslebiiZFRNqZZnA=;
        b=Qr4BFH5zaSJxBcbtOzg6RWspiUqJCqHhBweccMtKjG7pC9VYtvSFCQIDcLUt0hAzRu
         V40gfuEv6Ov6c93kXRVEh2Q/DPdI0CNRGeZZNJ6lny7cdNmrv/erRdEP0EHgRSApq0SE
         lXnOyRPS3uE//9S1kr3jpVlbZOWWpktyNDP6pjVio+n0XZsBhKnjOs+iRvM8F/+8uX39
         ZTrIPAcqLZixi3ILKU5aNPKvV6AIioWiXNctyH08jpdoUHvTlVf5+mO4jQMxLtn6ULOH
         eUWz06anAIdh7CuPqH/UzeHVwOerhs77AeO5JE1SlFFD5k2zNj+Ud90vM7xsg5zuhVge
         MEwg==
X-Forwarded-Encrypted: i=1; AL+hErH0RWZCIUMTsT78Rt+5vwoM5C/1LsCLzQS/rCRUlyPl7Pv2isWztDPk2oqi5H1NZtHXq1ijE1Ego/2LKDY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XTpmBymiU5+XVUZcwfZYZ9eqiC7WQYRKXugxwsmd/whWn/4J0
	yYBZ4dadLB+1MuLWVdQ/YSq3dqmNdQpP6ITCopcWoDVTzAe0DY4SME7t
X-Gm-Gg: AZFdTZfbUBS6Pdzxn8Z+zGDRy8D/+VhS7jg2PhPQmuFDJ1XIpq71vQ+RUpzvpptNLtM
	bx8M4/6oyONvy64OXtzBvkOv8KwFr64IVJ7xeeyguZkBAtR2oNb4ks9iA2dmkP/hPjV9EcDd8Ua
	R8haaD17Gam4OE20nWHwdFHaq5M6gfH2mqQWwEwlrTkVUTYaghBOUoFSdjqytyTlHEYzf0AlXIF
	pIn2UK8aLXLOm9LcTwNwChSYRcpi2CTFat1FFs+wICM35t6bedVZxn+FkWRSjOgWv/MxZzJk6/c
	oSctbnNlgAdPyivmytxrsQjLRVYmy2SlxGW89WdgYWrFKu/y5p91DXIc/OgCBhqd4OuOjBK0Gp4
	dsMk4/7+ZZJ5gbuioQKoXVd1BBRJ05O+f4xcBsLz8MaUBXJueu28fdejGcC9Y39QSrQErPiy9Z8
	WWEX1DR5sBKPnOkQQWUiVs7hvEdgosHwjw0bURKfMtApUJKYVCDnau1mt2hhlq/2CSZmHb2oUOH
	nglsHIUe7c3SxufDitYK0PrzCa557EDTNX+ekyu5mm/mHgbqtCFhn0vMuqOYPwql3LA+4v8vPCG
	fNT/kDcqLFVjm3KPNXvSGs7H+bGJI/ORBMiioe043hH4/mIIm3ievg0LgeRs
X-Received: by 2002:a17:903:984:b0:2f1:7ce0:9f41 with SMTP id d9443c01a7336-2f17ce0a08bmr47797285ad.35.1796288412908;
        Thu, 03 Dec 2026 01:00:12 -0800 (PST)
Received: from localhost ([112.204.100.142])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f03f147a9esm213845645ad.72.2026.12.03.01.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:00:11 -0800 (PST)
From: Alex Yeo <alexyeo362@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: alexyeo362@gmail.com,
	zepwu@foxmail.com,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Kenneth Chan <kenneth.t.chan@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/2] platform/x86: panasonic-laptop: add CF-SV1-2 platform_profile entry
Date: Thu,  3 Dec 2026 16:58:55 +0800
Message-ID: <20261203085856.1005881-3-alexyeo362@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203085856.1005881-1-alexyeo362@gmail.com>
References: <20261203085856.1005881-1-alexyeo362@gmail.com>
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

From: Wu Zhipeng <zepwu@foxmail.com>

The CF-SV1-2 exposes the same CEFM/EPLE fan/TDP policy pair as the
CF-SR4, with the same boolean mapping (cool = active + locked, quiet =
passive + locked, performance = active + unlocked), so reuse
quirk_cf_sr4 and add only a DMI entry.  The remaining combination
(passive + unlocked) is reported as CUSTOM by get().

Measured on the unit (BIOS V2.00L24, i5-1145G7, EPP=performance, turbo
on, no userspace fan governor): the TDP toggle is the power lever (~10 W
locked vs ~26 W unlocked) and the fan toggle is a temperature lever at
essentially equal package power (active+locked 9.96 W / 50 C,
passive+locked 9.95 W / 60 C, active+unlocked 26.32 W / 84 C).

Notes for this model, because they do not generalise: the SEFM curve
bytes behind the boolean differ from CF-SR4 (0x00 cool / 0x05 quiet /
0x02 in S0i3), EPLE/SEPL select an IETM table PL rather than a fixed TDP
cap, _FST[1] is a fan setpoint and not RPM, a nonzero TFN1._FSL override
masks a profile change until released, and the EC boots at CEFM=0 /
EPLE=1 (active + locked / COOL).

Alex Yeo confirmed the cool/quiet/performance mapping for this model on
2026-10-26.

Link: https://lore.kernel.org/platform-driver-x86/20261025191300.1259541-1-alexyeo362@gmail.com/
Link: https://github.com/numuly/cf-sv1-2-platform-profile-evidence
Signed-off-by: Wu Zhipeng <zepwu@foxmail.com>
Signed-off-by: Alex Yeo <alexyeo362@gmail.com>
---
 drivers/platform/x86/panasonic-laptop.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/platform/x86/panasonic-laptop.c b/drivers/platform/x86/panasonic-laptop.c
index 06b45043d81e..cb0b9bd49e38 100644
--- a/drivers/platform/x86/panasonic-laptop.c
+++ b/drivers/platform/x86/panasonic-laptop.c
@@ -332,6 +332,14 @@ static const struct dmi_system_id pcc_profile_quirks[] = {
 		},
 		.driver_data = &quirk_cf_sr4,
 	},
+	{
+		.ident = "Panasonic Corporation CFSV1-2",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Panasonic Corporation"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "CFSV1-2"),
+		},
+		.driver_data = &quirk_cf_sr4,
+	},
 	{
 		.ident = "Panasonic Corporation CFQV9-1",
 		.matches = {
-- 
2.56.1

