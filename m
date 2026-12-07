Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676562;
	b=5dR8bXJTUW43AaOLNZzy62+ebOnyRfbnPL2r6BkJIQoxwee5ZG5iI/R3A9o66JMdTOoP
	 QmQWGTfVY/J9gKXCTpxJ5jx24WsEW0scFZo5/5H0yQpimH1XDFBjXCAwHhIolX0BCjBk4
	 +OpTf+m7mS5juxOXsYwCwPJnWwk5fVRukC4Yya7706E+JJBOXeV+EwTrXL0x9mJ1vaVqG
	 i5hS7czvkbZowWYJsOWX6sanxrkB+5O74g725KHEEqljAEparBpHishhwaswbvUDWN1Sl
	 rsJs+sB8nJVd8XvKP/3XL2zLvnRkGNF44sg40GPX5zM3QfLOxnZPjN62DTT1D6SLQAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676562;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fxnWd8mXQ912DhTFOMhIF8xbe00wrdc/2Zex9aGo96I=;
	b=HqGNjig8lwX4U7TINMkA/VY7t2ZH6GQX9QR/Q9XsanN+UJn1oxV3QqktgfIfSQkesifA
	 yzRt5b7sI8VXQgFAPAVsAdRPDAOTg4rQXS7JMpiC00NuivMjC1SmkkL5tkz91h7MZ+yUz
	 bA4m3XqwJ/lmQXS1hXQtbwSF7kWGgS+PKxd/1Wk4AMO9VfFLQV5XhgkMkU5kt2XyLBUz4
	 pPpemu8yyx273IPEzi8JqQYRQY4DVP7Z/BDDhxFHF/DzsKN1x8cfZY1F0H67GgRj4BZAj
	 gzoodwUX9w+AEyv3jROGt1mYuuMhlAgT2oO5EzN8dVJrMYWTJ0+LXlA80USxnQ0Db3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=eU6yqTiB;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1AC606A681
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1AC606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=eU6yqTiB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796676553;
	bh=oeYOF1qK536NqCS0LsHP1+HcqC60k74QJPUqnt+Co/Y=;
	h=From:Subject:Date:To:Cc:From;
	b=eU6yqTiBDzohGUjrL4UBkjB7k+T1Pp0jpzEshwStXD6k1kf7XiKGPu6IzJLoprKxy
	 EG3pe2tbtyjDWQ3WlRGm7zN+KgmmVNimBmWefbbduT9sgJCakyFJh43pIn79bcTZ6e
	 8JfvE1RaTIUhTAq7SgWF+9wZELFWbHZ+e3DI2aHM=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Subject: [PATCH v3 0/4] tools/nolibc: add support for fcntl()
Date: Mon, 07 Dec 2026 21:49:08 +0100
Message-Id: <20261207-nolibc-fcntl-v3-0-71bcb94f63e8@weissschuh.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WO0Q6CIBSGX8VxHQ1wKnbVe7QuBA9Bc1iAVHO+e
 6htrro523/2n+87I/LgDHh0yEbkIBpveptCvsuQ1I29ADZtyogRVlLCcmz7zgiJlbShwwSgIVw
 QxesKpZObA2WeC+50XrMfxBVkmBmfhoP7kDxhq2njQ+9eyxORztvVR1nx7YsUE1yQvOW0FazO1
 fEBxnsv9aD3FgKaaZFthDR+CCwRyoIqVVSciqb5I0zT9AYztJHYFgEAAA==
X-Change-ID: 20261023-nolibc-fcntl-0eea08b0f897
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
 Danish Khateeb <danishkhateeb03@gmail.com>, 
 David Laight <david.laight.linux@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796676552; l=1612;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=UyR//sBYgnwale3DduwvKOwVkq+z7OltJiv0uGzlka4=;
 b=hCr3khd2JM7OABJuuJ3j8tGTVlWct378y5VU4wHBUj7KesRAAkouFgAm5uoSxMbUtBxnNKgm6
 gNxE+EihEl1Du0ZdI/2o9r0CzFfwFHnnpEvBDtqMrRDxZXCwQJNuihc
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=



---
Changes in v3:
- Explain flock changes better.
- Pick up tags from Willy.
- Prefix macro-private variable with underscore.
- Rename the selftest to make the SETLK focus clearer.
- Handle disabled CONFIG_FILE_LOCKING.
- Link to v2: https://patch.msgid.link/20261202-nolibc-fcntl-v2-0-651ff5781baa@weissschuh.net

Changes in v2:
- Add functional tests.
- Add translations for F_GETLK -> F_GETLK64, etc.
- Make the clang --target= detection more robust.
- Link to v1: https://patch.msgid.link/20261125-nolibc-fcntl-v1-0-503d81db293f@weissschuh.net

To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org
Cc: Thomas Weißschuh <linux@weissschuh.net>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: David Laight <david.laight.linux@gmail.com>

---
Thomas Weißschuh (4):
      tools/nolibc: derive clang target flags from ARCH if CROSS_COMPILE is not set
      selftests/nolibc: split out the structure member compatibility checks
      tools/nolibc: add support for fcntl()
      tools/nolibc: remove the open-coded fcntl() in dup2()

 tools/include/nolibc/Makefile                |   8 ++
 tools/include/nolibc/fcntl.h                 |  48 +++++++++
 tools/include/nolibc/sys.h                   |  11 +-
 tools/include/nolibc/types.h                 |  16 +++
 tools/testing/selftests/nolibc/nolibc-test.c | 155 ++++++++++++++++++++++++---
 5 files changed, 218 insertions(+), 20 deletions(-)
---
base-commit: 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9
change-id: 20261023-nolibc-fcntl-0eea08b0f897

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

