Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698599;
	b=as4Ar0/X7yTD4PwSmM7eCighjKEHRhlria7g38VXHiuZ21TwJjp8IhIHnhwFDy9dg2x9
	 n4UWMcvR3DHpXaWUvvmw3l1Of30xsFksFaqJ2xOzCY1wnlAfLI8YzKmXEUu1quNcL64r7
	 +tw7crp7netQk9Gczqd6KDksrWchbgkxMPhX3yR3lb9EJVqiX05u4g7e8xnzjQtL+9+oj
	 ZcY/r3MKfa1+dDp81Ia0XwaVYcHv2yAuXV3g+7IS7yb+P0xXQ9vkkS/KptWgqMFydsxQe
	 NoxHpWu20W614NKXWWH1Y10VquNcD9SsxOZLRGebFIIMpGCIpPkdh3hwfHOTOTqarWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KjaHQfDQ/GSAJ71Y8NMq0zw76YVPvX+tIK4pRaE8ICw=;
	b=Pc5bnM36uckQBjY2iRQpBcHXs0OHgtB4arzE7HJKIxDg8Am2onr+BwPkcbgQRrGz3JqN
	 JEaK1QVzj45PiKNNH5+sUhzGB1kkw1yi3jG9HEZ2Iy/4OXhxac9DwMPy20tTy/GhkiRfV
	 mJ3wXj/SBETMjj4MVQOjEfnQr1+VrHxlxnlyb7UM3HSjCpz7sPv8fMokwnXjnZDHokcQV
	 Z4J9P3RZluKQvWMwTQpipT7gE0SesCbi9abFIBosQG60Ut388VuG6/fx409ciLzK4SLBU
	 RTGNN6EKAG13Z/Qq8fU5iEwTIEeXbAmSKz5vvLMK/hGNSZnxXnGQ2nP+Cx4FADxs4OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KV/ncTzu";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AA9606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05AA9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KV/ncTzu
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f76bb5e893so67719275ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798698598; x=1799303398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjaHQfDQ/GSAJ71Y8NMq0zw76YVPvX+tIK4pRaE8ICw=;
        b=KV/ncTzug9PQVbALcHRC9iDXl5C33DxOl/nm/o/85OUDImVp0S9Bi/hYS0gFQuiQPk
         xcKajgS+yp3FWdheoacN2FPrCxEdVKoLFgBOrpyol9SzX6TOmKPra+gWOpKwAxjWYetB
         7EZ2O3x1cz/3K5T78AKcnaven6SWeJsXr/LjwL+vshEnw3oeH3Vjw3TSQ6eONsVSTIFD
         JWYXit/b8AnjCNz/BYVEMC7QsaVhmCgExhXh0hUTRnr6stZhvLF114OTJs7RtAhjD5jd
         mLDNenpPJkTXb1uW8caf4kSjyt0HHgGFbYZ/WmM5AAE0WqAfL0Ny+HM/ckO+2Xd5+egB
         fthQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698598; x=1799303398;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjaHQfDQ/GSAJ71Y8NMq0zw76YVPvX+tIK4pRaE8ICw=;
        b=DSf8ImDZntRDc6iAYdZ9a3waFBAARvpPRtrlLnn4zObSz8nGxXyoVuekXwqhbI6DGm
         kMlpXdhRqBYh+YpfdKVLR6UJRajuCuC0GLrlQeTLOj9PBMpTXu8PL+BC3/pv7sgjcqZV
         zfOcp4w74gNKDQ1ZxBCKyszuLXiyfcDrV11lPreVsGy60EAlnfLRjMSsKe59OYCiwdMk
         FUyhKnIG/5XoPOjJSz2Ejshdgqe7uC2oIkXv7UEJBaEdpoZR7KE2N9P8/Pm2bxi6k4A4
         JmkXqJKhNWlyrQg9vnCW9miki4Xkhhme5s5mKc6+LT6aD6+ep70F5eY2m/z+K4XtS1KB
         pJtA==
X-Forwarded-Encrypted: i=1; AL+hErHewqLxh302+Cd2YbsUnwVRC0vRH9S6hZ4/zBD1+0zBiLu8oxIIWVs1m/jtjGkIzj+RZ4uMvkoOxQ/1zBM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRcuvABH5SSHrymXJMKcefGbPVWPcJ9fypRq1MaIr6TM8wUW7b
	HGSa9GBoKUN5ws+3k646Q6OcJCl68im+e0XsrrNYBUh+JQbAqw7H0e8t
X-Gm-Gg: AZFdTZdbq8scMrbWNaaC1N3vG6Eg0rlEZhTY2aqufH59P349YsPpolyBRXFc60ISWvn
	NPjcaGhdmaHz2RBT+r54bCcYM+hwQEd43VqOWbn71aYASxRHWItBJmQ7OKrHgL4eoAVJoZnRlE5
	iTbDjL5JEUYNE9ijuat2xkcZszINCERSfrVD20mZEwq82Sr/LBDkXK5FgwxGaxOkNKZ8KEZvRVq
	C2jnbyqq33quFhGCa7juNwf7ox65CSKmTcj8yd5sV4c4QR8F6u4oj5ptgiraUxXD2tQAgo5HUD4
	gZi5PLAI0a7Va7OfWFg/mMG4UqHCEHIvoSjEKBF1u6+W+MJp3GuaEfRlTDO00Trp1O1H6sUA11H
	/nnFk9fll4yRFYBCYulwYllL8K78unkV7TPcZ0MWwSKdBWB+P2g5dlpmBiHauW2qVGfgtVF46QH
	NDfL4vEgenYYc5yqRHBnbx0a6aO9EwJYr3Kw524KVRF4EGox26NhqCf7WSb0QrVwDWjwKi6gJ6y
	oI+MigDOUByBfDTEGC3+5Mjfgw1GvugnDLpqeSV4KbCfMtIzA+VajwK1Rv/NiRjxJ8Kf3wkCM3K
	P6ATiEeDKyr3xYIrQ6JuyPB4reKCJERSRChvgu0HjFLzxZDIGMOTkL3ehUSABBY/ekSRBzAxcu+
	NGCgJf9oyNuA3x070EFuNTXP/eHkrKYrJ/rr4phQxozB3zRG+eEAWf/nXPUWejARn2+gcZD2X+5
	cW3xSt/vfWChfVXXuzT1HB2A==
X-Received: by 2002:a17:903:b0e:b0:2f7:349f:a746 with SMTP id d9443c01a7336-2f7722fd226mr262456595ad.16.1798698598349;
        Wed, 30 Dec 2026 22:29:58 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm243924195ad.2.2026.12.30.22.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:29:58 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: sre@kernel.org
Cc: wens@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] power: supply: Fix AXP717 voltage and battery temperature limits
Date: Thu, 31 Dec 2026 15:29:48 +0900
Message-ID: <20261231062950.815-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

These two independent fixes address power supply properties whose
reported values do not match the underlying settings.

Patch 1 corrects how the AXP717 driver reads and writes the power-off
voltage selector. Patch 2 converts temperature limits from degrees to
tenths of a degree when the core exposes battery info as properties.
They can be applied separately.

I tested both fixes with local KUnit tests in QEMU on x86_64 and i386.
The AXP717 tests used an in-memory regmap. A software node matching
the Chagall operating range reproduced the temp_max error through
the sysfs formatter. Both drivers were also cross-compiled for the
relevant ARM or ARM64 configurations. I have no hardware results.

Coevon helped trace the property paths and flagged the AXP717 field
handling. Codex assisted with the fixes, tests and descriptions.

Carson White (2):
  power: supply: axp20x_battery: Position the AXP717 power-off field
  power: supply: core: Report battery temperature limits in tenths of a degree

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
