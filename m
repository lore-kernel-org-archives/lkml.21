Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765535;
	b=pRIWTP/pmd6yHAgPmVkSU9unbyPQ91EFiRbi/0AIxNCIPPvMSubFBxEu91CgtM3bqcJu
	 uF2w1foBE8BVESGbvqTdzjLVwj0Ylchz9WToLfdHKMIAOFHTfHiCEPftGcsvIbT6CZHFv
	 OJAQCjHxoi98rHz3HU4dVR3w8g6vbkJTEMdyGLsfwr9vX8YglnHNBvOtiuwGXJrFlMhdJ
	 PnE+ml+Myf4aWMNKP3+77cWwzn0PqlKBHLakE79Z5FPQO/PgeX1Rw//JIDuLONiS5OeRE
	 I19/vWp/3ZYiI/MIcCUg9AKSfHebD8n+lFEWV4VkCbjQ3DkTazTRDcWmn8SpEG1iHCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=FoQy2lRJJLX9fYfLpJGHgqNor9f4EOZoV/Yj1rhPu8o=;
	b=WqZssqg7x2nxnEE/59A+c8sgP7QamAoeBNNlvr3RB5yfyV3OsOqyS6WSzfOvwG/ghtP6
	 3A8bWzcJ4NznBIs08QnvSxB5v24kurRnQ7tLCjVdUlJvlRIOfbhSHP9xSGh2G+91KagDZ
	 UMWM8GVVsL1U9ECcS5yIx5Kk0/rzVLuc4EdfigkAWVUxifZptj3hJYKB+ckQzCYWIx6a4
	 DnU3YUBL0AyLD7jwkm598eXYfITCtb3iTZjSPC6LYT03mjDhSVEimswn6ry49cyLhO6Wa
	 sc5AlNP4wBRIagC0Td7Jvw/neg+Ew1LsQ3jvGW14eCm9Fu0xC9q1PsEXwQScdvM+t/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bff5kJmm;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6366A606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 01:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6366A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bff5kJmm
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso59632125e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 17:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798765534; x=1799370334; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FoQy2lRJJLX9fYfLpJGHgqNor9f4EOZoV/Yj1rhPu8o=;
        b=bff5kJmme2Wr8aOWLc84ieZj+DOhpdrWa1s8SOI+mLiQirOyeB1xSgTOgnyQNxTsCD
         Idkhkats9xTSDHuNydPzpHQUpmf/ZeBWVuuep1eAp4lAOz9/I8iXJFW/notuNCoAuSRi
         5I53bg5RNurrw76pfH6QymoAdesdzf7wsWxdbmdn1VkaH9T043huEtAerSwlWmb0pv4q
         wAejpIiGWr8R8MRaE2zPadPBFMLFy/od3Zr7mK+cmjKm4qha7yrR6yucLKd5k3QMlI2U
         nutysvR6J/8nN6rs4XpDDkBTesnag0tN6pDwEQ53XDiwPFBOeiY6ABuffJFJWY713dc5
         Lclg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798765534; x=1799370334;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FoQy2lRJJLX9fYfLpJGHgqNor9f4EOZoV/Yj1rhPu8o=;
        b=HqcdOwy5LPDgqsb1NRdh1L68E+fiQyaDiKVY3S6HIGpgz4ZKTAZyRNCbu5IP4yc0+M
         BI9ROB2qfWM+Kt/b3K0cJut8Upp4O87OPwZN+rt6e2dhzLoZhVLa3Dtk4zMlHdnXZU6+
         otmFqd2drPiEopad0B/fc4Cf6+CZRXBFtJn3q2U9AYIfdFQQD1QxBERBWtavf6Kdg3Uk
         QydE8uR97cIwewEcqYyg2zQWPiWwE9JgygP2+4PvX+AqM5lb1RUQTXeISR0VPu2uwigo
         dxrisuYhFjYaMLVnkkeIQ9dYfGiM7Q6Rvt/h62ka0kbeeJoIumo/XcjvqepuaMeb7qvH
         HulA==
X-Gm-Message-State: AB4q+uEnRIyLN/7yEUje7TNHrnky8r30RU4Ib6gN/EyxtP5dAAyD4Vvx
	MflJ97WD3b7hFsAjSB+M80MeDZihv7OiFXEFFQamHiC6KGzyVeiTjoWvvMilG/f7
X-Gm-Gg: AZFdTZeYPGCOKLmMQsLFowdAUie8TSvPSz/9AwsZ5mvGAq1U6sEbNOcd2Pw+qMYZBFV
	CJyLGA5mzTPawqLY72u39gAnyptznPVxB277ThpwB1rR4UrhhN+PbB/eafdLyzQG4acH8LhOUlq
	ecRzHM9+Jtb6XwKzh0AqgBY2dYIEClthjMtmEKBiWRLqb/fsg9vZv/Blt87/uaSluttuaB6nOsk
	gUvSKaHv+o58OIAgrpBYYBVaKy7/dZGt+Ga3mcpHhgJZppiD1ZoiBgXm2vi54UTG1OXorseJb/j
	h6JcuglZCEp42T65/qhvxNIHK+Y5EewUusW77sbzMpgVLpO7/oK4+LTVZ3O0K+z5+GFmQpM2wj1
	AlX0p7cBwlE2xS1gJBEaZ26QXw2nCE7SelWXzCtH5PXOxwDMBiodpNFRgQ/alpvV0ZWMJVGhKHa
	qsfV2k94iq90QbvwlBRwCsgwhBmez8egWZHZyHdJ3N8gq6yLY+PNfGBj0Svud9m98iesrby3NES
	v0sqvUAwU2Vnww/zCzD5bd2uC5nd6Ojtw6pptiv9z5pd7sWfIIiONyyCSvyHhjJzl2G+TvwGah3
	v7UEnAewOUzsA5ZEmIDguwFjFaJaIO7ZwUzGGOruLDlcHNAVGQfYVQXYgA==
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr509724625e9.27.1798765533782;
        Thu, 31 Dec 2026 17:05:33 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm63257994f8f.13.2026.12.31.17.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:05:33 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 04:05:27 +0300
Subject: =?utf-8?q?=5BPATCH=5D_mailmap=3A_add_entry_for_Orkun_Emin_Sar=C4?=
 =?utf-8?q?=B1?=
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
Message-Id: <20270101-mailmap-orkun-v1-1-9af245e73a26@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw5AMBRA0a3IG2vSNn6xFTGoeng+Ja2KROxdM
 TyDey9waAkdlNEFFg9ytJoAEUegB2V6ZNQGg+Qy54ILtiiaF7Wx1U7esEJjolLRdDJLIDSbxY7
 O71fVv51vRtT7O4H7fgDylBobcQAAAA==
X-Change-ID: 20270101-mailmap-orkun-8ce4a51bf264
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798765532; l=1130;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=V3D218itZxDao9ZTGyRBEKYLVaErmywZBpnuQRhw4ek=;
 b=18m2/2xlCKEmVWzIbT4FERsNAk3pQtWQ3MGNjuUskTymV2Up1/KcVDF0nSZ2TjHb/WM97JYo0
 5+jSk3XCqByCHPg5fSlcGBAi+upbuSS23VoOebdP/Sm0YGi2YVWY45r
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

Commit 1ecc5b7c95ae ("nfsd: unlock the locked parent after crossing a
mount in CREATE") went in under the handle "orkunsari". Map my address
to my full name, which I use for all other contributions.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index d7a430ca59..c2098d3a73 100644
--- a/.mailmap
+++ b/.mailmap
@@ -839,6 +839,7 @@ Oliver Upton <oupton@kernel.org> <oupton@google.com>
 Oliver Upton <oupton@kernel.org> <oliver.upton@linux.dev>
 Ondrej Mosnáček <omosnacek@gmail.com> <omosnace@redhat.com>
 Ondřej Jirman <megi@xff.cz> <megous@megous.com>
+Orkun Emin Sarı <sariorkunemin@gmail.com>
 Oscar Salvador <osalvador@suse.de> <osalvador.vilardaga@gmail.com>
 Oscar Salvador <osalvador@suse.de> <osalvador@techadventures.net>
 Oza Pawandeep <quic_poza@quicinc.com> <poza@codeaurora.org>

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20270101-mailmap-orkun-8ce4a51bf264

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

