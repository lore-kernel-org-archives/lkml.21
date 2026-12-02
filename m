Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196601;
	b=xWMcPNIJDRzkgXaSuO2KOBrQxdU27SDKZS71VOxd73LjhNOjaYBeQJq6kEef8y6wDxZU
	 bUndMnvPw1qCsKFOMMAa1KdVVVg83idFKSNmdE/AA6ZSNxk4wa2+sS63Srp0epPWKPde4
	 /LV9ZOgn330rxKIArYSfxUUanYjkkHrcTqaiOQgDjT/nlDQNAQO7TkHMtF+plz9bsiGxW
	 XZO6CLStEgLjqjEc2kGt5PVF03M6RKo/nNobM6OKtwgiBZ+JaI3eiQVDdabeIC8k1JWz8
	 iGC69nc0sbC2uOIP0gRhOMvI/OZ1QLV3QTpCbxsngg8xuesrpZVxj163ev1nweM9K0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196601;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bVT8fd2dhGGBd8EnKb8GZbwFXJ5lMyfVcDAMAuBTveA=;
	b=fu9kQNa5w6pzUlmRF6AzjcQuaImaRR+9dGs93mXG92JyUWsPUgxdtEaIlgVgElvrxoHp
	 z1tWoMzIGII0u08MCfJxEwZrFT96SxwIG/QN4/k000pj26u/7L/G6H0Ds/+i37mXWqV22
	 e0GRR4dppJgirqBlVN2ypjfIxRBWNPaX35Mzqqld6ksWJPNZymUSWEPlxrgOzT1sQK3oU
	 SqqYOQieRQBSHAzcXyLh4SSba5yR2757CO0L+bCsbH3bqeUq0wCNND7dh9eNMqO5yTgQp
	 IB7GJXN7pC4oyiGNESmpaLhyB2hPw875ODaj33ksxgH3WX/aK28xgy6ph3uf9p17oGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=MCMT8grl;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A591606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A591606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=MCMT8grl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796196597;
	bh=W+81/ZdWRXQapbV269LHAl5shQatqn8tuDvUB8xP1+Y=;
	h=From:Subject:Date:To:Cc:From;
	b=MCMT8grlA8uELrgWqTIcGyn4ngThYK+YymuKGN1uHQieLZKgX8cyX+uf731mb/J8a
	 fdXpaT7H8XU61pa9OQoqyv683acy6gxgKkcW3ejRIir7PBUZNYinhMkwbZzhoOtTLB
	 7++Hz2ObuiYWqa25HKEOrag71SmoSL6kaMds5tLc=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Subject: [PATCH v2 0/4] tools/nolibc: add support for fcntl()
Date: Wed, 02 Dec 2026 08:29:45 +0100
Message-Id: <20261202-nolibc-fcntl-v2-0-651ff5781baa@weissschuh.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WOQQ6CMBBFr0K6tqYtQcGV9zAsaJnaMaRop6CGc
 HcLmBiXb/L/fzMxgoBA7JRNLMCIhL1PoHYZM67xV+DYJmZKqIMUKue+71Abbo2PHRcAjSi1sGV
 1ZKlyD2Dxtc5d6o1p0Dcwcdn4JgI8huSJv5hDin14r0+McrluPqmKf98oueCFyNtStlpVuT0/A
 YnIuMHtPURWz/P8AbdtSxjUAAAA
X-Change-ID: 20261023-nolibc-fcntl-0eea08b0f897
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
 Danish Khateeb <danishkhateeb03@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796196597; l=1243;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=oC89jB7xvSDa3QdzDa7HoVeKOF4cBJ6WCn3yYAn9nO8=;
 b=rhf4SSHCidWfeqiqBDBqcIFMDBDdj80Ow4L0b4hllFrHNlbzVlUb64MIrsi5svP+XG1xvhS78
 jpy4dCM+gBWD89RgGNSwv1AKquOZnA47yS/dxknhIkfisGZ7hvxzKpf
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=



---
Changes in v2:
- Add functional tests.
- Add translations for F_GETLK -> F_GETLK64, etc.
- Make the clang --target= detection more robust.
- Link to v1: https://patch.msgid.link/20261125-nolibc-fcntl-v1-0-503d81db293f@weissschuh.net

To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org
Cc: Thomas Weißschuh <linux@weissschuh.net>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>

---
Thomas Weißschuh (4):
      tools/nolibc: derive clang target flags from ARCH if CROSS_COMPILE is not set
      selftests/nolibc: split out the structure member compatibility checks
      tools/nolibc: add support for fcntl()
      tools/nolibc: remove the open-coded fcntl() in dup2()

 tools/include/nolibc/Makefile                |   8 ++
 tools/include/nolibc/fcntl.h                 |  48 +++++++++
 tools/include/nolibc/sys.h                   |  11 +-
 tools/include/nolibc/types.h                 |  15 +++
 tools/testing/selftests/nolibc/nolibc-test.c | 150 ++++++++++++++++++++++++---
 5 files changed, 212 insertions(+), 20 deletions(-)
---
base-commit: 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9
change-id: 20261023-nolibc-fcntl-0eea08b0f897

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

