Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800880;
	b=LoNMoMyCNrU26PjQtGEfvNxXdHlnfRlt9JkhQp1jX8XyZY88Q0CVGzJZf0r2PKH6Ukan
	 CHjq+/DBzQiN3rMCH4ditYIcH3uSdOJgQcpt240GbAW9uBOkuTYW7VYmwuk5LHNyzmVb4
	 I4qbfPiZG1RCdqcU/j50647DEgthrE6vz++zCc3jfX+aAaZQmNDRS4yvar3LZ2eQd7/Cs
	 4XOC2/pjDaTeKi4Rxxib0LD7PztJdggj/E69XEpUf0MBcyFkKZIvQDfZRoLkp2stgc3Lq
	 TZ8gijUMa62q9mXc28906mbb2oam2T2r/8oQvoPV7IVUxYUavJGUKRiT9H8blMEzA7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=oujTlT0WHYZRvmGvNGR4nU0/exL8CWtiB8ToJa4sSzE=;
	b=nYBSUJTpsOmVedXdzNOTk2YPSS0WodEK3U1psxD6sMQ2EHP1UIwUyzrfwNVdZriKn0YS
	 PZI1FBUPrcy6wXAQB7STYC/IGY9WfOUJuba18gCTOMi++VrWQVktPDJ7zKjw8zY86CS0/
	 hzyoAnb6t4bC+Z68zvS4X+TDoaBObxLbIpJDBvKHDQShGmnlVAEaNcf270/nSXkTOqnuh
	 EmCrHex55bATRsoSyQGNdCLyeu41K9icbRXJ2Qyr2qXyBG1VQwEjwls9kUoXjetgodLts
	 JJb+a29EGr/Ais6G3yuWsbYu5NGSK0FXIC2afQIUNjfn2cFXdT10Uk1hY3YchiG9/2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX8j20sJ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A14606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A14606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX8j20sJ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso4682495e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800878; x=1797405678; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oujTlT0WHYZRvmGvNGR4nU0/exL8CWtiB8ToJa4sSzE=;
        b=oX8j20sJu90punQWc8D5XZ13WiZ3EH1QzxXZ+l8ro3M5A/xZsvhUAa+53+ErtduzFf
         aVF9qJpfk7B6DhwH+1YUfcU76SWfFGWasKk4ZkR/vskEK9/SLD+okDdBqfkLYu0blUY7
         7zCnotayDlgpV0kYXDjjQ130IeQCXr8CpD1TfDDTTxaHJPAzq5qRdSU15ut7KbTQ6PKH
         MgphU/oqPKsILHuJ29tylCxSxZm15aILmMjVET1nkKf2uvYSTDypkGoH1bAd8CJhIoc/
         MAFA3ReMeozw/Q9Ye4gB8cuevPJaX9HOOMkWcLG3g4lGBNv1AZKaXj9UoiPdRQdozWjg
         fxug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800878; x=1797405678;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oujTlT0WHYZRvmGvNGR4nU0/exL8CWtiB8ToJa4sSzE=;
        b=uiVEo3krNKm0Ra7/7jIgTko2iijOgg56FbTqO7CtIgoOb6EOTCl/eyRKifn2Pynld3
         D7CXAeKBNhzPecMLJHSnliwJTqijRXg+2iyOFO70Guuz6tVgX7zXWZSa/yaNkbZ8E05V
         4QM+Bggyefc857BX9rW39gL2iwEAzLUCExANcrASyAl29h5bWO2p3r5wU35CJKXR6pZG
         QhcUeE1jibF2heDcP2HUWlx7BwObWdG9Oqf9TzqGCgE3Nb/rsKtGym30MX5ZdB8zsned
         42QCHvGiraVDShE8lJFh4ZM750uX8R27MvohyzaacEMoI76Zww3t1jRZjpGQiM1+uVQl
         8vzg==
X-Forwarded-Encrypted: i=1; AL+hErFq3eWqY+UpwZhmJkdZ316nmPoH3WW+2wGnKhm6agW/lUXR0EkeCiNF8yOtJbyrJBorXhkut/LC8Hk9YWs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JUhVXUg5dE9raHnqNkl0Rsx1z33GVpoPiu7FBESQxeEtc7gIL
	A556iXCT0UrgZpJ0v++i1rahgmSD0JGZD2TlU0h46XPq1XBuiDcjsUmu
X-Gm-Gg: AZFdTZdCxhhiVR9SfHqhihOBx2aNMSdPlGNHhbE81oTAH0JYhZ8ID0y2t0WXxNB1Llr
	qmHcOlsq7T5nH92ap/dHBie8tWiYW3ISUQjy3HQBH+PKcv3ajScvJP4WCPF8IwaTEOlf0o+u9Fe
	ymhUb8/c5RwBxuGXPJ7ph8PQCjWSzEZ/nlZ1Lexh0PoJuTn+2d4mmcjPYI28PSQ9L7iVpndjXp/
	CP060ycA1edqGrVHsKoix2RaG9OaaqeLVAIOXfkrcb0XCmdwTFaU77UkJMmzGwL10lf5TRdejvz
	8u1LvmnvnKECc2csEidYPax2Fg6al7fnsREEjQPXSY9jNoiwmK9aIZ4Q6Gw3f2CTEgaOQGKQuKw
	xsvqrLAV89/QDSWwKShVIBGJJRDkPLp47VFtWGm7z8QzrFwXImvoPtF0h6ZHi305yTh2hmDgIIn
	j3yk/eIY77tFBjIDJZROA5vnLjPEswPENGGS9DEVakqCGDqiUdy6iEdc/EnDXBwttWWhJaKT0NL
	HiEDXF34pDcm3CIokDxp/ke2YQL/ufl/zL86c4Hx8x26TfL8cqKWeBp03HrbT7RThsmLalADFQg
	ZI3Eg5S+T+dZdC+A/ROO+yTZHmx+ah9HTr/v7A==
X-Received: by 2002:a05:600c:548b:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bc0ed3a0c7mr32915275e9.28.1796800878523;
        Tue, 08 Dec 2026 23:21:18 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm4376523f8f.52.2026.12.08.23.21.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:21:17 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH v2 0/4] (no cover subject)
Date: Wed, 09 Dec 2026 08:21:01 +0100
Message-Id: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WNwQ6DIBAFf8XsuTRAiTY99T8aDxRW3UbFAJo2h
 n8v2FOPk8ybt0NATxjgVu3gcaNAbs4gTxWYQc89MrKZQXJZC8GvbFwjU53Fi0VUyiBkc/HY0fu
 oPNofh/X5QhPLtBgDhej857jZRPH+i5tgnHVNLW3DNSpj7/2kaTwbN0GbUvoCDRFjbagAAAA=
X-Change-ID: 20261108-lut-4fde3dee44ce
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Arthur Grillo <arthurgrillo@riseup.net>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

Four patches: a fix so that a frame uses the gamma LUT of the state
it is built from, a precomputed table instead of per-pixel
interpolation, a KUnit test for the table, and the CI xfails that can
go with it.

apply_lut() interpolates every channel of every pixel: 2.36M per frame
at 1024x768. kms_plane@pixel-format takes 160.1-167.8 s and
pixel-format-source-clamping 78.9-83.8 s; both are Timeout in
vkms-none-fails.txt.

A channel value is a u16, so a channel has 65536 possible outputs.
Patch 2 computes them once per LUT change into three tables (384 KiB)
and applies the LUT by indexing them; the output stays bit-identical.
The subtests take 9.70-9.84 s and 4.87-4.90 s.

Patch 4 must be merged with patch 2, or the subtests still time out.

---
Changes in v2:
- Rebase.
- LUT_TABLE_ENTRIES uses BIT(16) (Louis Chauvet).
- Re-ran kms_plane@pixel-format and pixel-format-source-clamping: 3/3
  SUCCESS each, 9.753-9.903 s and 4.870-4.902 s.
- Link to v1: https://patch.msgid.link/20261108-lut-v1-0-f762d70ae4cd@gmail.com

---
Oarora Etimis (4):
      drm/vkms: use the gamma LUT of the state being composed
      drm/vkms: precompute the gamma LUT for every channel value
      drm/vkms: add a KUnit test for the precomputed LUT table
      drm/ci: drop the kms_plane pixel-format xfails for vkms

 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt |  2 -
 drivers/gpu/drm/vkms/tests/vkms_color_test.c  | 54 +++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_composer.c          | 47 ++++++++++++++++++-----
 drivers/gpu/drm/vkms/vkms_composer.h          |  3 ++
 drivers/gpu/drm/vkms/vkms_crtc.c              | 24 ++++++++++++
 drivers/gpu/drm/vkms/vkms_drv.h               |  6 +++
 6 files changed, 125 insertions(+), 11 deletions(-)
---
base-commit: c157bf895df548f74ff90cc1ae63067ee5acac68
change-id: 20261108-lut-4fde3dee44ce

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

