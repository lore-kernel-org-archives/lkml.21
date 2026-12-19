Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719293;
	b=ujZp8Lm0qLoRQfQ5gBBXnKFsqAAMOdZBb/ToXW8bacUSCIsSNu9BTAIOpgqarzIYYUZn
	 /dS9HXEi7DKwohCULBWS2B1N7njnEPUamDGU6tw5is/RSaxcrqSKZN/Rbxm6SFucQY9le
	 Jitfa6FyTz1oM++n++LEzLhFpETBekrSk2+ULW2pqIjXObHHcErzDdTwViQhAxJqv2iYi
	 lTaUUHJkYqZZsz1g8PepUs6gS2GDdLUR925TCNF+NK374K4fALB/NUa7zLNY+mIw47ylv
	 CZEY84HK8AKu0uVOx4Bm6f8idvz5Kv76/A7idcce1xFCmYsA2rvcXR5svkccDqSNX2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719293;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZHTBhyTPlNnDsljFBxxKSvcCNB/2725JAKDa3KiSV7s=;
	b=4m+uTyC1ZKCE/l95pB5TQwRgdxTcLpsWTfdngRmEw+WZ+lqv1j1qJcmlhJUqAXdCL99d
	 8dm58rwtH57L6YZmZ6Pkw3UvS+sa/c8266ifcU7gG01LI9ozLzsMUI/2ZNDShquhFDWCE
	 o6c02GYDqLaMc4iTahfPKKOX5gD/u2bH6Z2ZnsGgYGHJ6YGIhCw5N7ROdk6sU6rJqGmVM
	 ZjxXh5npy7nNmOBh/r/yX9hjL4KspQeIBhUvoOs+miDVD7z+ulPsP9zheo62gLmchNSvM
	 Kr0s1BsiS8lKMhd10EPIsBrUVpFDs3h39cm8CBjfDBUe3Jh4gAbMaHnaXc+zvPU5Fmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=eZGF+w9a;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6886E606A33F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6886E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=eZGF+w9a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797719290;
	bh=6jes0PF9Q6eky6tgzabPRNE3STbTG1QbdjX2Y/22oTQ=;
	h=From:Subject:Date:To:Cc:From;
	b=eZGF+w9aRpF0sQdOWFVstbTPFjjIOB3jX8OFbIzICllqA4G3HlevCVJ9mbvCB4nFn
	 Xkojv+mcCmN2jPOJrXUvi4tYS+0OKis6zksJGLNgb2XsvJ6/yQarrtbpYpv8DLRdDU
	 q/smtvK84XkKMrc0+r2bvJNoQZ6qZPT6nEjqT91c=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Subject: [PATCH 0/6] selftests/nolibc: fixes for some resource leaks found
 by Sashiko
Date: Sat, 19 Dec 2026 23:28:01 +0100
Message-Id: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBAF0KuUWTtgIi3qVcRFM/3V0ZJIJhWh9
 O6munybt5AhK4zOzUIZbzVNscLtGpJ7H29gHarJ733nvDtyTJMG4QIrnGFpzgKe0D+N5SCnLox
 DCw+qwStj1M8vv1z/tjk8IGUbaV2/3E1mNH4AAAA=
X-Change-ID: 20261218-nolibc-test-resource-leaks-c3c96bfd5e2e
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797719289; l=922;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=6jes0PF9Q6eky6tgzabPRNE3STbTG1QbdjX2Y/22oTQ=;
 b=r/njJq91vdsyRfRA/+lueGnawk3A2zX2uqxQYna00oFrey1QR2UjRHcL1yvA7j0U1D+qsIuCw
 yamNC1946fdAjVwfso6ijkKEo+/R3OsrRyGp+OPJ4x0hEUhzXa/LJA0
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

Various test cases leak file descriptors and memory.

Fix them.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
Thomas Weißschuh (6):
      selftests/nolibc/test_malloc: always free array3
      selftests/nolibc/test_mmap_munmap: unmap the correct mapping on failure
      selftests/nolibc/test_uname: always close /proc/sys/kernel/osrelease
      selftests/nolibc/test_file_stream_wsr: Close the fd when fdopen() fails
      selftests/nolibc/test_file_stream_wsr: Close the file on all error paths
      selftests/nolibc/test_dirent: Close the directory on all error paths

 tools/testing/selftests/nolibc/nolibc-test.c | 44 ++++++++++++++++++----------
 1 file changed, 28 insertions(+), 16 deletions(-)
---
base-commit: 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9
change-id: 20261218-nolibc-test-resource-leaks-c3c96bfd5e2e

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

