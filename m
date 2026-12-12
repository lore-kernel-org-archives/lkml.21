Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110718;
	b=eGNsrHxfg3JKsPLRnZ+Mz+eG5nHJH6+ifKI+sPhEg+oRUfkJA8XE/YObBjpcIWWnRoHD
	 N+IYCpyO5VvFgulAjTJGF1xP0k2JOmE83BD7iXkl2RkAET4gqzvFaZUpHsTyZmV1hLRYL
	 NOQcv5plo513lfjrE51h3O4s2mJzAlCmnxxqea1M9qX5ZBoxf2ooz2mUjw1ohfziO16/W
	 ld/UUG+zaAmbQNB8RkoG7hpq/+LDKHuzP+zrejHjO1Fd1Hgdt8qVqcsCkG5ncDM7TZxzA
	 RnFJChCmtji7POUU9OB+vDwjCnGlyGgeek/nTOQuSKHKRwbcXlfvf0b+VRyS0yv46gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XwsnZZBeTwJkNGytSqhdhnmzthExGEJki6MnMCwMbwg=;
	b=b11G/CWTlc8X9xQ6Y+88kKO0tAauoBWvmmV9Gug3t+lfzm6X/nkGXoHYoOMUvsA2B2ok
	 9pjVzH5Cg3W8ElOymkTSLNiJrjVMEJ72samzts4bQNpBn5+cnha9ffaaOhwPYOqpvCQnb
	 kaQ0cMvLUaQ8/4EDDZ2F6hnTD6zhZzemAY/Kjh0SKjwwfsPAGUNVjji5Nsr4RC2jashT6
	 hSHSkJuMocdU0eUtuKEwaAD35YGWT82Sp5C+ns83cSfYclFjfsGjCajMNxVzFVrxriRpu
	 poc9WtYSOkm7o0nBFI3q7stks1O1dA0AZBX7GagYi1FA4bAol65WBHZRM2pR1b1Xs/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7FJ7BGg;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9BF606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B9BF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7FJ7BGg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49a357e48a2so127282f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110717; x=1797715517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XwsnZZBeTwJkNGytSqhdhnmzthExGEJki6MnMCwMbwg=;
        b=V7FJ7BGg22+FSI+u1lt9vh6KAlEb6v006e484ogrqsv4OCbnxUOEkiYK6fMgKBuVIK
         8+e09ebSG4ZlZyqr9Xjp2B75uP3UFsodFnGs+mmdiDytkRXbU9POh0dsCFy8FlIMQQwB
         6wOW5t23Jy4IhgvRkXF70Sl31gV+J1/v1jI+1trF+Yuaae9YYNGOD81IfVv59FHoJ5N2
         FWhCLpWV/v2CKth7pim7zcN/lzSrpR5REySrNmdC8REPcAC+LuJR9I3TrFZnRoah3r9T
         NhU9NLJvbtDbLrPUiZGyeLRd+CX0Aw45keZoiR92G1h3kl+gbB70gcBiNO1qKUtfTHTW
         xt9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110717; x=1797715517;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XwsnZZBeTwJkNGytSqhdhnmzthExGEJki6MnMCwMbwg=;
        b=fmpVj7dRwYXyo+ng84jJAuV/w9GFBQ58xl5yJFGWGunLd9NCdE9Q6OFrLjQgSPQ5lM
         iZyj1Fve67QQXFkhezGUxA8B4uW4VAia95iJilJApzA7DUZ1nkny0tlC9E31+vhNoLUK
         O59ghznqeBNDWSaSXdx1qWjYmR4hhjmgMOj51DIXSjS8NBGxyiUpfuhMVqMgdqqPbAFo
         pIjKBivzKZiv3uXBOU9JVCejJJTZ/+TgREVjZ8hgbPKnzWvgNdhFSERZu5Hxyd9OLeDP
         ym6pPcdHC80wod9LznrFhzQf9CQdfOGgf1JpRs3bXdayB9zmESIikmJJetgx9xVhUmBs
         fGAw==
X-Forwarded-Encrypted: i=1; AL+hErFOOr7D3ylGAoSrz3Tv/k+etnAAGC1LQs0niBN3LDDMyY69V9NOsu9xpy4R4quc7O2P52mhTVr+h7YBg/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFwXelngR4D4fXyuiheRnWLCjSnfbMSelpNe3zwyFu/KVyq9cE
	wiHK7BM7F8z75XJZ+iv/DNdFN8VCrceTDWl9suhIrKZcqOcjOD2cmeM0
X-Gm-Gg: AZFdTZeT2NO+zGF4eUVSla1TYM4Qd0C6lJjBgQvk0o5ijdb0i4Fmk9V0VQbxLKdgCEy
	Lb/cu0yBXWGsADymoVwe5m36K1D4NVV9yToWHZNYxwPinWnHaHq/HV0+dwOPUPT3dx6QHOcTXiE
	2hpRziuztSkBVk41OHUc3BoFm/rAhQXCYr2gG8eKJ8IIjBPl0aXYbv+KlyP0neSSOGeA4sN8NAO
	jD78KcWdkKGznGP1eyCl16x1Ku7YBbtLqjW3phcGPG2wyDWZSFPGoBO/9REpJp4Vk8K2qhtfvPP
	V4L728nveIAMT3exmeq5TAyniIpTbo6HJU6mZ0KB593H7HfQaWOCgi2LtqrvmamlxPFmXOB7elv
	6MyrPgc3o1qeXKoaMmcip471qhS15g9YqRon0rPsPA5gg/luNYCDILeQkUw57F4A4XWq/RLWu2k
	K99BW9TBEG3msQm0DOQG3namv5XydBpSdEz8yHoEnWDoAal5Z6S3sXyoNJmX5sHJldoUXutjzDJ
	Pg4nLhQ8z5Z6gDqKEWjvsgVfJWnOrs0DmfKMQUVdtIAVacIc62tw8jxvRI3jrnMH7U1TQfR4BaO
	kMCL9ME5R9AwuRB/TMBf0Q+FGT9yh8iXJAP8Z34oPxqcHiTE5BizgE9B8XgKecV5H6hYVTlJSg9
	HLkA=
X-Received: by 2002:a05:6000:2912:b0:48e:6675:3a77 with SMTP id ffacd0b85a97d-4e4b36676bemr5754252f8f.3.1797110716843;
        Sat, 12 Dec 2026 13:25:16 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:a5ee:2a7b:8661:5c57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e6194598efsm733224f8f.7.2026.12.12.13.25.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 13:25:16 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Sun, 13 Dec 2026 00:25:12 +0300
Message-ID: <20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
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
Content-Transfer-Encoding: 8bit

nfcmrvl_bulk_complete() and nfcmrvl_resume() test NFCMRVL_NCI_RUNNING
in the wrong flags word. Patch 2 fixes that, as v1 did.

With patch 2, nfcmrvl_bulk_complete() dereferences drv_data->priv on
every completion. Probe sets drv_data->priv only after the NFC device
is registered, so a bulk URB can complete while it is still NULL.
Patch 1 closes that window first.

Compile tested only, with W=1 and sparse.

Changes in v2:
- New patch 1: set drv_data->priv in nfcmrvl_usb_nci_open() before
  submitting bulk URBs. Sashiko pointed out that v1 widened this race.
- Patch 2: same code as v1; the changelog now explains why the
  dereference is safe.
- v1: https://lore.kernel.org/netdev/20261209213840.37140-1-ahmetbilalyazicioglu@gmail.com/

This series is independent of these nfcmrvl patches, and they apply
in any order:
https://lore.kernel.org/netdev/20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com/
https://lore.kernel.org/netdev/20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com/

Bilal Yazıcıoğlu (2):
  nfc: nfcmrvl: set drv_data->priv before submitting bulk URBs
  nfc: nfcmrvl: test NCI_RUNNING in priv->flags

 drivers/nfc/nfcmrvl/usb.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

-- 
2.56.0

