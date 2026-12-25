Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239173;
	b=LQxVpnEIoTqTyicWNnWJuiHsMMeGedz74gMcFWvdSpE3N/jMUbosIOW3tB7DbRco8DlI
	 NsclOk5bKaRmytQSxfTs1+bZJmZsFhvy1gaE++YArSoHjsnYaSiSkMD0qe9Xdo+3R88lR
	 H/6Tc7ASG1l7vXv6qdTPwDXdP+u6Wp8tZ22bkjr3Wks7+2z4iq0p5+jeLUrpZ07vCZS0b
	 oQeLivi/ljNGoEkzkp8sFsMVZHlsX5B2/tlVJpRCL+N7EhLD03qj3vsQrqw6d/kuO50XF
	 ToEaewSjhPtCfnd3XQJ2bljrOOdPGkOz/ytVIgfkmkxFgKZgGtBO+RR8/0XMH9yYwhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239173;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=5Iwb/FWPZhEzgD+UWFfrLqaZMpjno1+3/II+lyOR+3I=;
	b=f+6J9vkhDsuf96y0ONkNHcjnOc7/ZRg11pfm8f41sp32IAYjbr9E/fyARrb0WDf07qGT
	 lXRznpEcIMuyEMCmeYwkc/z/j34lgzA+RDck0wpNUQiJXOgvFgrFZRw69zkOnTE9+kJf9
	 mWeb35UmwjfJJhx2Umndo4DqqNMruPueJZDWYVrELjAx08UHFegUo5Fs1C55eS4QLOpKn
	 hnu1e4WH8rMSL98Y2BfPAL4l11f9m8jR+hPfRTdLH5Ag7hlcPGQFNb4aZp4BHPc+vILn2
	 7XLnW4+ytoLaYM8OZpzS1hDYb3x1l7vmPN5ZLhS/zKEOfMICdSxE4Qa8Q3nrMC+2iKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=T90pRbBk;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BD4606A31F;
	Fri, 25 Dec 2026 22:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8BD4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=T90pRbBk
Received: from abreu.localdomain (dynamic-077-011-039-177.77.11.pool.telefonica.de [77.11.39.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 989464C14F521F;
	Fri, 25 Dec 2026 23:52:47 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: akpm@linux-foundation.org
Cc: linux-wireless@vger.kernel.org,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] .get_maintainer.ignore: Add Wey-Yi Guy
Date: Fri, 25 Dec 2026 23:52:38 +0100
Message-ID: <20261225225238.344769-2-pmenzel@molgen.mpg.de>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798239167; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=5Iwb/FWPZhEzgD+UWFfrLqaZMpjno1+3/II+lyOR+3I=; 
	b=T90pRbBklX5TFmb72j68qHq/u4NaPBMu0za28OO+WgTgZmKJpdS7ua0xQozqyzJ3bVv9fnHpaP8+
	DH2k2tMuH5pyAa9S3V10ed9BeR20/MEmKqKrYCyNLnFsQxnl4liDVszWAZhUB5KLAxuJs6PSFH8xWA
	rErlaQNkt2ix49y6ty30u6qLiZVQK1PwzO7k1CycdDedtqHo/xZUGDoL/mpJx28frqBxKylS1FZK5K
	eWYDlQqDYOGWAOjBI+LdDfjeVchu4ZtqAzG5Ub8hcyKP5Xy3Vk7Rv1RjAHT6QsSuurvhYLFK4aC5Zu
	iJsDjcd68X7PijdG9Eu6CXfUx/kp6v/A==

Wey-Yi was removed as iwlwifi maintainer in commit 6161b02b934b
("iwlwifi: list Emmanuel in maintainers file") in 2013, having moved on,
and the Intel address no longer works. But Wey-Yi signed off almost 1500
wireless commits, so get_maintainer.pl still suggests the address, for
example, for patches with a Fixes: tag referencing one of them.

No replacement address is known, so an entry in .mailmap is not possible.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

 .get_maintainer.ignore | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.get_maintainer.ignore b/.get_maintainer.ignore
index 230b001d7f249..7c5e5481af36c 100644
--- a/.get_maintainer.ignore
+++ b/.get_maintainer.ignore
@@ -11,3 +11,4 @@ Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
 Marc Gonzalez <marc.w.gonzalez@free.fr>
 Nathan Chancellor <nathan@kernel.org>
 Ralf Baechle <ralf@linux-mips.org>
+Wey-Yi Guy <wey-yi.w.guy@intel.com>
-- 
2.56.1

