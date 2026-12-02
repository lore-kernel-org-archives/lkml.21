Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232071;
	b=LSJoBVsyQyX3Igqsz/dBu9+kL8ol4s0eGdv+URSGPO+oIbi/xcvyoyEGj/EhbfBpjCQn
	 o36rQCm8EbEubmAeoxIE9lYT+lTO6CFe5REC4mE3iGpItKU4c5ktx/xtOklfOskK32M9T
	 1gxB7LpA4E91yx1LlsTAHUrvozzq//VU6vj7WtKdFG35FAHgSM6SHLFIFhjDl1ECGS/AV
	 kLkMsaAAUcMzaKZRfZC9CuVEyf/Xwpg8vOnwkGEjcy/bsziK+DtT4wddy3P6BHqw2hD4H
	 ZDeiGqrbH40ap2jETCKfrNR7BIEdTtwxoWsZ53ZzQRW7Jvy0r+PgH1IPwNZv/c1J7/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232071;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YrqeLSTH0tUsbc/S9YmoOk6IdqgOtijIY++bWUEUsvM=;
	b=nOqc+BRnJIKAbzgCsynfjz0/eckpmYPlPYByU9k0+KFvbUFTRm74OBbaiZZMLlZg63d5
	 sd86XW6AdbxnNDtaWt1ncVFQc52en6t2riOpn0sA7RRVzmGQya/DSD+4A2UMvCJiSEK53
	 Godat7V1zIzJSsqo8YGJOni3KZmBMXh77MK8PJnGPPPHLhI2lKEUxgx0Apffvw/oNqEd1
	 WB5Y2FmZoaeMTGldZpuc5jBzLA9TVvYyzps6N+3r3UQQ02IBYzFgwQai+8ySX3dME0m3Q
	 dIdA/AEp+Aw5OAO1dc4ZfpbvLN84Y1TO9a16IGj/MXREk91SPHMcig1rVl3k1XTphoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=mm5lOvtl;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05BA606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05BA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=mm5lOvtl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796232063;
	bh=5+jlQdTFVE1RJt4qGeUfPyh5RXbNASUGTuNv1ZqMoyU=;
	h=From:Subject:Date:To:Cc:From;
	b=mm5lOvtlEfdLEYGszhte/qQLQwo85vBASmE7uYdYxtEWTsLh4NbtSPo0y1ruiWt/y
	 FShYjwG9jADVzA3fMhCKF//5UHBN6SamEJyLQGmHpgy9tkz9ArBHaqsgT8jmEI2DfZ
	 lQaDA5H+LB5qSXY9I7PUA56H65tLDJ6JdhZcWGN4=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Subject: [PATCH 0/2] tools/nolibc: add support for microblaze
Date: Wed, 02 Dec 2026 18:20:30 +0100
Message-Id: <20261202-nolibc-microblaze-v1-0-795490036c34@weissschuh.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBA0as0s5aETkSCVzEuAAc7TQUDapoS7
 i7V5Vv8X6FQZipwHipk+nDhFDvGwwB+svFOgm/dgBJP8ohGxLSw8+LBPie32I0EamWCCmh0cNC
 7Z6bA6+95uf5d3m4m/9pH0NoXtbpTJHUAAAA=
X-Change-ID: 20260429-nolibc-microblaze-2759f5f297fb
To: Michal Simek <monstr@monstr.eu>, Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796232062; l=838;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=5+jlQdTFVE1RJt4qGeUfPyh5RXbNASUGTuNv1ZqMoyU=;
 b=bk0+lXXse/DLiJnFeHcwHfUoiGuKeM4eRYDyuaJiSHWdg8rlcp/gNsVPhbQlNCqfL+AHoP3v8
 quv472tp5l0C1dQEvIulSlUYAoqzSIAM92NXcumss/UkC3K59bbfqqc
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

Add support for microblaze to nolibc.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
Thomas Weißschuh (2):
      microblaze: Add a PetaLogix ML605 configuration snippet
      tools/nolibc: add support for microblaze

 arch/microblaze/configs/petalogix-ml605.config |  12 ++
 tools/include/nolibc/Makefile                  |   1 +
 tools/include/nolibc/arch-microblaze.h         | 156 +++++++++++++++++++++++++
 tools/include/nolibc/arch.h                    |   2 +
 tools/testing/selftests/nolibc/Makefile.nolibc |   7 ++
 tools/testing/selftests/nolibc/run-tests.sh    |   3 +-
 6 files changed, 180 insertions(+), 1 deletion(-)
---
base-commit: 90c1d31dd9f1aa06759d39472c12ef00e11b6420
change-id: 20260429-nolibc-microblaze-2759f5f297fb

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

