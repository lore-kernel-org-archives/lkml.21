Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343037;
	b=r3J2SNkCIrmOe0cc5youMly4VY4btrjzBvb/FuUc847xcWOSwJgRBtAJza9x11ldC0OK
	 PNrsxpC5m/86z1cggkj85MVHRKfBCovyRMwUM3f1vYoyYttkC6xVHk2FGj0YOUm4rFRco
	 UKwJaDfaB2hwDR63k2SFSZhEyJWJSRQmDzAQwzcm5yHkKdxqvyqzIXWEqu3ogLxnEdoYW
	 dn9HPFZcTumTQ4eQ7wWXhp5H12B2l3BjUscQhANMvtYy4I464yco29R8TQDZBPMUjMSH2
	 oTwhdbusflyL3aNkHu54xekz5KfOjYCe3UuvQ8y7eCgPc17NcyDw0SsC3Td7Jhssx8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DT+qD6oxU62ZR2xXN6gp1qYTphGtX22GnTvPdz1QspU=;
	b=clyNl4wAi0Z4NUjYsIc4oT1voTvwaBa+URo5ZyG7Fs0cKlhtOhGlxnKC2GeLjpa8WTPS
	 UuK/wvdQFvKIVrKlzO2SxBHLkymYibHnYlMFQtTcRWt7bdC4rceEAiYtYngX/qwOIdFWb
	 5yygcmLo2KIForZDOP2F/lJGlWtgT30QxXQu9k9xB04hC+IVNrLKiZ0dnjEkrVKlDSnzF
	 mWlaQfbyGF+Se7N7xv2Gg5L/wYgHvIDyDkzrWXEd5rb61qIlsaXhZbYk1FIqMTCNOk1bm
	 Ch0tdzSwwiBl1+cB+D+Nd5u1tpb22aGLvcxGH0gKT1d6X5T2hrrENb1q8Kb8vBAZMZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=JjcfiiCl;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61314606A687
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61314606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=JjcfiiCl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso7458165e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797343036; x=1797947836; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DT+qD6oxU62ZR2xXN6gp1qYTphGtX22GnTvPdz1QspU=;
        b=JjcfiiCl4DBFVKVHJteqPoe0eOSDrxMIRY3K8hy9EOAxa14YE2DczJgrP2g+O2eOhX
         HemsUTi3qxjR+xdWjoS3SVu9LNr+R2nwarOeEyMHmIzIRRreVFUqmOjPYPlVdrm9V881
         X7PpuYNCCcpy4KuRlgK+79dSjHNakORXXBTbmzKcZWHodfNKUiypFoC8bNIL045GQ+Md
         BaPaHQx7Fkm19h72ZAY/3SQNVfg70ZHXp/MS2fQuhjkxNN8lVP1gT+kXWm4OoMHbQhCB
         VfIGGn3gXdq2X8td23F1qVGJIeq8kKPmMSrmu3All13sZBSkEGepzjSmeSVSDRZG2qIR
         yoJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343036; x=1797947836;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DT+qD6oxU62ZR2xXN6gp1qYTphGtX22GnTvPdz1QspU=;
        b=0fWabkGKcgfS4n3wb2TCOBF3ckqimhx94wL9PavK/8bOlahK+KYi2tkadMigQM+Yph
         XBFYbD9w6l6z3qs2OTSIoQyTpQ//V/t+vd/kWymMInzynpN9lroL25NtTTNIi0cG0BeA
         A4zKRT+s77nI6uDNFhK3NA90uhdPwpMxywnCRq1TDwWKrDks67aNbsqY7mIeasXcw8HZ
         uddzRJpJ+s+v3GOaheO2oN7tT2oxMVNEAos+ST+rP9QzeSjx69tGX41L6yCZulpaAOGd
         hMVroakB7/0RGKjDa2uRzTm7eFOilQ/cluA+9uWc7w4ewhVmHYQ2w8SjASttZIeoeFee
         5vNA==
X-Forwarded-Encrypted: i=1; AL+hErHa95WBwZO3IE80iohbL/i3gCuZhiCldboepaZUInunrSl9nQa9cC2r9kpdpWuRIaRqAURBr08cM4E3i1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcvJPTU/e5O7TQC/HaXhMSLXibi1w1JChKOkXLZvpBf6MiMQml
	/AmPA/h4sYXYwpEBP5ABymagYwTKFThqvBnEoZYNvwYZ/1hU1i36WQxi8Wye63Qghw==
X-Gm-Gg: AZFdTZdE5d8buAH5R7ILZuTQiLcGQ/wLgaDAiAz5jG9Na3uQ0Bk0petlzmE6PZSZUCy
	hQJt/wTMmLHY0W+GbQJmUd5BFNuOS0TPCd8629RbgfsUMCr9AsYTifM49x7OlJ257qRhQMxJipX
	R9Hn7u8g/LhTVq+SCR80rBVD3Ka9WWWdnrZLRQ9fP9ZZdhmBBiD+LeFTBj8LZp81e6uBzplAlvz
	XdKOmJsy3aOGN/O6HJreRXxWUd5A14aRM3VI8S1u/T1KTX7IxB1rNEWiZfs1vf7n+dVG0GMR57m
	EPOwH5ktihFEIsLn1JVqRAa9/rfwdR3n3ISABNifUblFsyEXep367rzCIX+8ojBDrHHsaPLDyXE
	Fkvp2Dzz+qt1M06Z6ioYtT1usSKZWw9E64fEgfvsq05UYyq4caydeGmRN8nmZtebO5IbOWoeRmB
	aUDT+eQ/RwdHmUioPkmlGnQqUCQB+MceIIRcUFp4zXrquI0Ry6rxJCsHL2zYG49ACsSfX3Kc7gB
	t9DEs3xlsIfZSobypUe5FmLBlnFK3FriDtf04nLxc64XoLTVskCxyjx3fXWsfPuuni0r7qz/04a
	uUJLKdoFMBRqIwPbgdUoZw7xdbNvNxAN1ofvlvo8zvD+ps1kfMPEN+3iFw==
X-Received: by 2002:a05:600c:a46:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd834864cdmr111465875e9.29.1797343035855;
        Tue, 15 Dec 2026 05:57:15 -0800 (PST)
Received: from [127.0.0.2] ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm69309285e9.2.2026.12.15.05.57.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:57:15 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Tue, 15 Dec 2026 14:56:08 +0100
Subject: [PATCH net-next v3 5/5] MAINTAINERS: Add HPE GXP UMAC entry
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-umac-v3-5-8197af91cffb@9elements.com>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
In-Reply-To: <20261215-umac-v3-0-8197af91cffb@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=860;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=MNbD0XF20lzvtk9lTA/WVONPqwIrnVcmdwP3Wjevj3s=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrIUcWg2VrwzGZTOfLEeenBewdsJDx6Ao2PMFmA
 JFMTK5paWiJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayFHFgAKCRBimpLMgN6T
 y0PyD/sFgC2UBYsdNwJnBmM96la++kfTXoRzvs07KgJaCGNbVQcZRFhBCGkBGOgPcwdESCWz0zh
 I/nBkTPiYv5n3lLFL74gQrrZ4I1D5fSo84FkxhXNLbBiSxfGt4iy2aBCspakz7jdOaZxn2thsUP
 WS7UOP+y42V9gQYOvVoHjkxhk2CUqmBP5m5a8lW0dk/x0Xanx+PrWMGMcrsTSmtE2LoD4NmaWvt
 fZHqqyvTiqsAvmBP9+ynIyF9J95uG4ACxm9d3aB1+IeM+ad9PSi28lllemrTj9xeO3P1Qyle9NY
 TSBTw7Pga1yCtwHnmjjJ53guZ9ato+9iOqa9/BZGdEt1N1AtYmLhoHE7QFI/kpsjd4v1e6J2U8K
 uhhqCt/Lf+JWDQzYTsNFxne9AP0XI9iFxkFCSwocm56IlbT2chpTtPSidHnIUnxbLSq1DQl56Wp
 T6mdeTpyDjnCBo2vCUDp6o579VqoxmGCIqBbQiaNqjNHdZGWdtC3bIDGg6edWoa7PbwG2OAk9Vt
 1odpa9nv0c6cShSJ8FobDQWUBZ0ii2y7oAcQrqstf9H8x1IPBptDbiXPKFdYNNhOoPy8p247oJh
 oyiRd7QVpkjFtNArGjaK54+wmjBq88TpazPiqHL/im7DuLm7SRMjWM5ZMhJpQ182y3KmjR8rsX6
 I6p1LAXFlSbOJDQ==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Create a section for HPE GXP UMAC.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac..d0dceeccb91e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12281,6 +12281,15 @@ S:	Maintained
 F:	Documentation/hwmon/hp-wmi-sensors.rst
 F:	drivers/hwmon/hp-wmi-sensors.c
 
+HPE GXP UMAC DRIVER
+M:	Michal Gorlas <michal.gorlas@9elements.com>
+M:	Marcello Sylvester Bauer <marcello.bauer@9elements.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
+F:	Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
+F:	drivers/net/ethernet/hpe/
+
 HPET:	High Precision Event Timers driver
 M:	Clemens Ladisch <clemens@ladisch.de>
 S:	Maintained

-- 
2.56.0

