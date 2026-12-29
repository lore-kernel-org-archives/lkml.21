Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524752;
	b=PNR9p89SgeHZG1/4eDYIer0WySk1QE/WPEKOhO6e0OrLF1X3jxzBUV3Nup+BSdT29k8f
	 hLYRESkKj7xD43KpTPlGaZQ68/qfc2UDAi5i+Q2JYm0nEdk6LvgjsfHPr8zkDjH2nMxRV
	 4H5tZMARdXmhemJBEbyr/Qnt/53ahlTCDzwd4SQM8yJk0a8Zv6pNaRmbPQauwTzEv5RI0
	 60cuNvvFp200rsDcSqeT22CoIZV8BqUpS16FV2A56uz5j0RZWRuqfSDeB3UL3MQzYyObI
	 g7HVE97Mh9ImznewRCJd0s3wigPNgDlFD+DJ9Up8c3eg6TPkQNAcTnE8bA6l+tlepJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LuPWZ34OHZoVsIxxbp0Ip5APDHz+I6lj9G+rGAgfHOY=;
	b=r53rOSBfmuuyo6XIZMFm0+t6qGUjMbAXQW1qrI8JDaZ0cJ3hX5fSz/tddGkZrxv6fCCR
	 1wZ63Tr3+E4Vs01S18IldEaHxMQKYhEN92+MZzAC0UylAg0Tmh3+uTN9mWhPUlKTexuC4
	 LC92udXfrQOq4c6o4AS7OYER9I2aAo2lgwRGri+i5XoWlTf3pRVGiNUFE/QXVGtcylH79
	 kg0jxzWjBuET3fdmB+VQ5TRo2/6Cwq5ktptjVE8Yi3ga6j2zJvFHf+/ppf0d7aZyU9A9G
	 K6p37EAqmwvEpKarNriyiAvXKyZ2BhItxKaBCXfuE/yiggyrSVJrmvNKQYywsHjNxwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Chiszjjr;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0587B606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0587B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Chiszjjr
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-515a87ee2c8so4039623fac.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524751; x=1799129551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LuPWZ34OHZoVsIxxbp0Ip5APDHz+I6lj9G+rGAgfHOY=;
        b=Chiszjjr+jVlEq9KZ6isbZdPRCXQl8uU4XpIwa2dnpMQ6cvVD9t/ssSxhVMaL0gxq9
         AYjZU/qYepYkHTokifsKbOz3/SufKDn558GqxvLbdR7bsmtmLm/K0haMGdxAHAxSXZAq
         HoQ85YLOqPBfy2VFwmajZeCnn28BUbB85AAICjv5S/2jjkmTBeTjBJ8A5WY+2hx9GrLq
         3KmOm9Ltp5RoUpvKVgtzXNehg2TJGiTUW+kyewAc70FsZznUHdMIVcZRflxBAVcfV6oE
         9C3TbcEh184fQD7F9O3eH5iyS/4dLQibacuk1I99vRti2aUQ8mycf1qf8YgPL5Or1QbD
         dzGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524751; x=1799129551;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuPWZ34OHZoVsIxxbp0Ip5APDHz+I6lj9G+rGAgfHOY=;
        b=lEGA5IxBA0J9mvXp+RCqPJm+vnj+wKNyvOlUzA2i0AWKqEVXDXFnsE5vh8ojI5W0jm
         6grE0rzFJE5vdh1fZB+apc1pUFIPqGlE7ghg7l8Ydjhy3yushxdJUyjpo0eKZpd8NC9H
         vTZIwB8woIGl085Q4ggsPXD8FN+in1WwdOtBGvWHRtREIHqJbIYl0YHOAeTbqVvu0Tih
         oILCHX+STerT5POCZHBC2MbcwbfiH0d+jBWQONCB/TyUa3CBs3N8t4ikl26Tte4UMV2j
         R75KhUd/QWgvJ5txb3A2uIBEY8BhSNly+4eZjkGVPWEKKv21y74etWXy9UPdUBQo/XYC
         /diA==
X-Forwarded-Encrypted: i=1; AL+hErEgLFcNdBOZGv5uy/7ZVIdjPUDQRrDEcsZvhNyFIzNyONaF6tkr2nxWCj+xxjLJlCQ/exL2Bxsp7U3bQqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbPTkEBzyxlFcWli7BpOhnraMJZxaY2DI/raOIws52FtN8vWZP
	unqgRTWBreAtqPNmoLwu4P9MZaoUvoPSIvnrWmQt8vw6xDikkbTxA2hv
X-Gm-Gg: AZFdTZeNm5+08tHSNRRhA0hdCRla7KTtWMa8JDjP1No2V8pU5LueyM92XaW5fXQchgY
	yDpdd9v9LSPORniNfl7JJSlu8drFbcdgVwwd88q2m+yGqO533PcTgojebHrMVXFitYoBK4RSdk6
	iHD93FSbPpXz7YMO6KABPWJoUgvOGF9iSNCl1kvDSceSi7995nfFBO/bbyAutxPKdu6kwnNAB2+
	uUPDhehfU5En1HpQCmUNeI1QSFo8TWg6PTx0Q1wQcsK0wjVxJG2S/0qMojHXY/aPUkRLrXTQq1z
	fCYfsF4Tauvi9kYkiVAYvXRueXxOvcWWxzt24b0v6gHkhqyvfcqnv6MQQAHeEsSwbMHg6u9L4kX
	JlOGK1owEHkkkt1PTsE9Bc0Zli1h29rLIfBhHNxQEuwYQUgprbOL29cj0VS9LEttVbWY0PKXmIx
	azn37ZinSfVhnDeC68iVlvabx+5+R9KBbfqmNZWwjZsmrJuErAwraQVAJyDVi2r9oyfRi4Mb2Hm
	L8EE1/gHxpQck21Tw4CwuyiKK82x1SouJQrpoEdq2QDbPZBReGI7IDizld23G49pOzVNOjdAnh9
	3ZEHoNksQas/PsKabwBNQb9s6Ks6qHmtON7ByTgfIkh+CMMKB888x5XYV611MO/vNNZLnEW6eeR
	JH7JMgSeSF5wsqMeHaZpI7XbYrD9gdOoLUXo9+4jYw0gsOsqScnT4bX03oAWTc1GQnHuFlPQfRH
	bLl9uffLBCFXLe
X-Received: by 2002:a05:6808:3c47:b0:4f4:6421:5efe with SMTP id 5614622812f47-589a2d3d392mr17465464b6e.36.1798524750861;
        Mon, 28 Dec 2026 22:12:30 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad355sm20861218b6e.5.2026.12.28.22.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:12:30 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Kenneth Feng <kenneth.feng@amd.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
	Le Ma <le.ma@amd.com>,
	Tim Huang <tim.huang@amd.com>,
	"Jesse.zhang@amd.com" <Jesse.zhang@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Mangesh Gadre <Mangesh.Gadre@amd.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/4] drm/amdgpu: Remove sysfs files on init errors
Date: Tue, 29 Dec 2026 06:11:46 +0000
Message-ID: <20261229061219.3917775-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Several init functions leave sysfs files on the PCI device, most of them
when a later step fails. After a failed probe or an unbind, the show and
store functions of these files use driver data that is gone, and the next
probe cannot create the files again.

There is no reproduction test: they need AMD GPUs, which QEMU does 
not have. All four are compile-tested only (W=1, no new warnings).

Yuho Choi (4):
  drm/amdgpu: Remove the gfx sysfs files on init errors
  drm/amdgpu: Fix the cleanup of the XGMI sysfs files on errors
  drm/amd/pm: Remove the device file when tracking it fails
  drm/amd/display: Remove the s3_debug file when unbinding

 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          | 10 ++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c         |  4 +++-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c    | 16 ++++++++++++----
 drivers/gpu/drm/amd/pm/amdgpu_pm.c               |  4 +++-
 4 files changed, 26 insertions(+), 8 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

