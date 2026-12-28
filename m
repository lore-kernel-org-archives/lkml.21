Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468687;
	b=bPpmb78tpxe+uyIjStKqlKXvdRppHpmJ2ST+Lxn9dWsKykXU0ewC6R0NH10VaNfXFSR2
	 HJUi4FzWtNLACgVkH3UNlBo2JMZuRK67R+sLhYRLiCQ/D633tgoN2ZMDNrl05oygSeBnj
	 eabVzO1gjkk3yMQWxXpZ4Ksy0VcFmr5NeJLNEOcrGJu08bESvWjZtpfq3tmqWvCDLnn28
	 TNWJ72A1pN9cOVpYb+tOBAl25k8AiIsWa/K5gkGJeuxyM0nXJ814LTyOunPCoL6uUVFdg
	 AKocwsOEoYtdhR+RMgNsWuxUc16pwhhWrXs97qTGurVudEdY5Rq7vy2OhkCiTMlvYkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W6gk9uZvCr7ndI65gnV9pkNGHQYvi8fNoJeImKm36HM=;
	b=wQjuuzPfthln37hvBs1zxCi2kVDtnJcPisIKwKpvBxoQ6ACBzD6c7FOANU5HEFggeZhR
	 FZv7fvzDeiDNebM1jwhs/bNt8ycSJGAUZQLKhUDfkCBBQxMUws2p6OJ9Q2QuIiupgU/1Z
	 v/FWm80lrSX0djfFPLL0he7ry4bk3hV+z1Or3r16ygo9Ri5lFY2P0hmPOBu3QZMzxRk+p
	 X8AeEdCYeSIGlDGeOFSTTTA1b2cbKN7p5zfkRWzWBmn9wPv+KmDyEOCfRxJKDJKwnqKct
	 gmCXTtroc++9bvjBdT3AYlLHtVTiycJnYLww4zrQnOZU0nTSNrBnvgI2FlmFfe1Uv7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vi8Y4eTD;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735D3606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 735D3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vi8Y4eTD
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so48604335e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468686; x=1799073486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W6gk9uZvCr7ndI65gnV9pkNGHQYvi8fNoJeImKm36HM=;
        b=vi8Y4eTDP/juniIuSTYr9sDuceCNc3q4F9y8nU6NL4v7S3OcfAvVFVwWlUq/EnCS/a
         jjk7jiZAYVatNaQHJHjRZzOp9OEOR/dJnj4qA3wFaWwgFAITdoQoROWHi3OWSuepPpYi
         R6y7f1cdLH8ejpga9eP4OnJT95JSyYoNWm1orQtp/5Ixi4fv8rLbHlnWEs6qLEp3KCYc
         u0MGcQvEBnjM6CjnRYu/zn+8KMhuAIblMADpGfFUxRYt3X3+jfL6DYvfD9cbyda7FVh1
         3ZfjXPgd91f275hRDkkHDI166lHn+bzRTtbDHDfnflTUWl7G/ynJUitSi0SW2qcqD+Rz
         HJLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468686; x=1799073486;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6gk9uZvCr7ndI65gnV9pkNGHQYvi8fNoJeImKm36HM=;
        b=c4ZcYcP2pC6cHSQd8amTOMwKDh4AKoIHM4TzlrG93JZsy6j6Jd1a3leTNCwMwNPApv
         Q1DydtIcxyfMBdzT5e9PipRicT5dTDfasb8vhbqlePlZt75XqSMvYLJ9eCOGyJ0LlrKg
         x1a4zad5G1qxoaahPw64eURBCYVSaA5RIM8vYJjiUjV3K+IsoiicFeOhRHhVImuPHC6a
         rCK8cxBlzEq1LMe25ND/k2UobB1TJgRApiKpHrMAR4dVtuJAmyjlcpZqSXvNTPkoUvWD
         8gGMWoKtN5TNazLtf4fzQhKfsWTR946RpGCgvKq0JLwaJc9dVvVwocGUvQTovte4evWq
         kjIg==
X-Forwarded-Encrypted: i=1; AL+hErG8Q7erhwTu9QYAvodL6U1dN3KhQf+FPPxdsTBrqw06GDRkdw4bTGhxM4/uNCLYX7zefDUwGYYZHtNpdKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2Fjl3SUNQPy25V/K7C0DVx3nk8T+ZFUeNX9aVNbkOmYhBFqJu
	l30uDwWybr1SAeY8Na8nJiSPsNbNThGJJGtzPeY9c9shevHLAAwMZUpi
X-Gm-Gg: AZFdTZeQHQkglZPTE/I1JHC94DIMFXxma6oZZF+6EGESez0HUzorA7YEBM2qGbju9Nk
	aq4BVPw2htJMLPxBhVy2zEYz57A0aJowE6xCcdCuXCgdjuffqENu8jA17eye+n4aqpurzIaxKhr
	XW0z44eHMpLlOO1IbQMgpwVdrXDfuHATArh/93r8w8TcKHufCSXctelwtVAr6Sf4BUVzRysLvv+
	2Rnjfkf0GchUjjxsUmGpRDAIY4plyQaH7hOBsNc/OfWTNVvE2pOqkCLX0F0raNy97+3RodozRVg
	iRA6wNbuGggYHj+SWIkCxoYv9Z2ZkRbcvCIBYmNscTo3dGtj/UBFBt0EfBMR39Q6CZVDcV0TxKg
	FvBGeHGr4DQueqZwAIkyhneOUHwycpw2tZb2bWlZZU0nJMDflYUEnTTbwLdQB0XIyzuGB1bmQQP
	MaXyKbS6fIHXgtv+SBtw3M93vTMW1aLpl4Kunp7solXmzTk/TQmMlEk2XI1s6r4tUAeS9CtV9hb
	Oj6xXPkIZnBCfgVUfv799Y8QuXJD9vhTZEoLIlf9uTexTIVNL6eUTqA8DG6pWepdsNc3T/nsfsh
	QkD46Udpxhv0LGG1pg27lbtSKfrZQ2apsauDy2cdP12Z7Yb7se3q8HciS19OtnERMVdHEHrInq6
	oMCVA5WGM2Y4BBT1OxMcCpzz3gNqe9zqtRtk2e4I+mHl8Cs7f7+0/8pnYN4mhRd/G/8cS96D5Ae
	LGZ5hS2z+ZorkAWIqgI7JMxyp5RqfdxWqqZh/SyobpM1Nf7THqgC8OzA==
X-Received: by 2002:a05:600c:34cc:b0:4bd:bed9:22bf with SMTP id 5b1f17b1804b1-4bdcf8c0d29mr304765355e9.16.1798468685561;
        Mon, 28 Dec 2026 06:38:05 -0800 (PST)
Received: from sergio-82n7 ([134.255.160.181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm35128959f8f.36.2026.12.28.06.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:38:05 -0800 (PST)
From: Sergio Melas <sergiomelas@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sergio Melas <sergiomelas@gmail.com>
Subject: [PATCH 0/2] hwmon: (yogafan) Fix Yoga 7 16ARP8 fan count and add Lenovo LOQ/Legion models
Date: Mon, 28 Dec 2026 15:37:53 +0100
Message-ID: <20261228143753.1545747-1-sergiomelas@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Hi Guenter, all,

This 2-patch series is based on hwmon-next (cc8579924):

- Patch 1/2 drops the unused second fan channel on Lenovo Yoga 7 16ARP8
  (83BS), similar to commit 50c9c7edca13 for the IdeaPad 3 15ALC6 Ub.
  Checking the service manual showed this model only ships with one
  physical fan.

- Patch 2/2 adds five dual-fan Lenovo LOQ and Legion models (six DMI
  entries, as 82WM is sold both as Legion Pro 5 16ARX8 and Legion R9000P
  ARX8). The paths come from public DSDT/SSDT dumps (linuxhw/ACPI and
  LenovoLegionLinux), checked against hardware manuals/teardowns to make
  sure we only expose real fans (for instance, skipping the unused FASF
  field on the dual-fan Legion 7 15ASH11). No new config structs are
  needed.

Best regards,
Sergio

Sergio Melas (2):
  hwmon: (yogafan) Drop nonexistent second fan on Yoga 7 16ARP8
  hwmon: (yogafan) Add support for additional Lenovo LOQ and Legion
    laptops

 Documentation/hwmon/yogafan.rst | 19 ++++++++++++-
 drivers/hwmon/yogafan.c         | 48 +++++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+), 1 deletion(-)

-- 
2.55.0

