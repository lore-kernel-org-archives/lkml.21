Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970815;
	b=ROjmlWTcDSz/Pd/3PftAWWavQ3cU7QEmqGM7oRoBSmyDwxJYVp5WQ9AuR/Q/Ftl838II
	 gJBCO0uogNNtLvrilBV0Vl3tfR0xVxsTvMAsJoQke4DRHP0mt1zA77goQaq+xyC0FVN5V
	 ozOhireya33B6CGjHKH43ItP6NLWm1AxTQzEjHEDJYMySzEcgwSsAssatlIpjYgLE5JoU
	 TM+gIoGeo9tTyAz6Vw6/3Sz62gi/WQEFSZACjJvp7fhHw5MPFfDCZqD/pIfVSIjlgaUFb
	 uPmCPV5l+laBn5VIpvVkLEz6e+H2MPE+aT45O3Mo2mhrLPvYdTtUob5oc63zam4AUxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XSWMmnXYakOtJTjnPvyJ7KggzkJvb6ejsnCevbnL2PQ=;
	b=dz2i+hgyfQdTeUStBm7q6zgqTCUyHbOCe2KwiMFX31GBtZ2dGIUIldllPbH+1RP7E/Ar
	 T/PbfaSAgPFytaVaJEVX0nwf4D9mTSnv3PVs4uEmDL/6ODeJNR7tpxQQm0KSfTgxYFLQt
	 XHCylZyXDlQpdTsJv1rDaUfVzyIOU4q3ro2JstusIFYuAew3/U1YM1PGm3kEbbK/oALOt
	 jcotqcxD6Dd9sCWkgR0DfWY2DGlvlFuwuPc2Fv4TMx/0PAKNMvbPH+XPStYUYYsdKR912
	 srXXkeEKhWc1eKxlgL/UK4rV1j7Nbxups+pKtriOKnSVfsWTr+rbNBbF+wivj9xPg8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJY0jevO;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58650606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58650606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJY0jevO
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so1254011d50.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970814; x=1798575614; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XSWMmnXYakOtJTjnPvyJ7KggzkJvb6ejsnCevbnL2PQ=;
        b=RJY0jevOHhFC6Vj/jqA4KFV3M9YyJQe83EaWga50CRNhcS0xabL17p/5KP4uuOA7EW
         em9Ou54/9r9lFYoCW2aQsUG31lqEq5mdMG+wIXUNspN1icSRFh+xNw+MRGfQ+BPFQPKb
         ZhW1U76e7PlrCoMFayf/pWVRKHHYsXQOl9qNOME5tcIgw0IRzRyaYJkqN1DDKaGKdNts
         hH3rf4K81AUhuxdBDkVNzQB27LUcsFyAGCxL9e/cxDimtf+Vto8BIN96adJPLpNmtOCN
         wpjvlRk2KHwsUCPKlHjPWnMboHYX1PaQeJfYAkM8khFr8PZsnp5c9HnO+gwkjfuOyF5I
         Zm8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970814; x=1798575614;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XSWMmnXYakOtJTjnPvyJ7KggzkJvb6ejsnCevbnL2PQ=;
        b=r8G3LoYpgA8SLW+UJ086asUFZUkcUA/3YwwMIeVNeshRqy4szpqOSPKKn2r9F1ISeX
         KY/8Gzui2cDJnaL8n26Z899lR3QTH7+eanFbNWKs2is/FcDQfcHPWFj+RtD/ZZtDqXve
         SRVoSCwnJ6vxp4JBEtcPjUQ7kawcc9EFAIgSA3Y2NyHNOfqz2GSQ5QeCHrkL7U0frQ9u
         Spn5I2BVAstnYmpSYM9z7ToYtzCV3BM3aqPB+7v8dblwhuQGVqrb1dk1C6M5PYQi5lye
         xrkpOKj471emy7WHQbNq60w6nNNNNSWxSzf86Mn9MUnRlu6rmlOHkFyRacBmeeC1rvAQ
         ZQ/g==
X-Forwarded-Encrypted: i=1; AL+hErH4QbTi9HmxSkr/++Jf15GnVKH8XkwYeYlMZ1nkhI/j3U2ma/f7nsWWoc7jEuz/cKUUcLhV96gKStGJO9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuNCEpMkZtWFRFW2LrIncw74cgxX1VdoTGGfI0C5XfqGbwarZi
	9FmUmqsp1SynnTmsFtX6xES0orTfnDb1YObasrhLGvyIBpMTq7nE+bg9
X-Gm-Gg: AZFdTZdHOfGD0mid3XO+5+yLS+HfULr08OxkShgD6aTTkKRG0z3q7Ynys3psOzj6QfI
	VWC7hUq1wR56+e6GaN/mSdqOxPPNIq8wshW6M/iMgW2gCX1viqlEYYV8f0Zg0lTEePaRiLZrNQb
	zJlXREe0c0TeLIp9r8lvhcGhBpKQSUEvE2H1niPXg6PHALx1cAuiYGrNX4Sm1CNDoinYholYd3Z
	ud2lX5w81dAsC6Wc8Zf47yWPqotKMunnNcjys26X+DRh5hP7qRhdjdKtS65CuYkIjrUWKfgJpJW
	0X44ILtYnc4Ce1lb1K9FJ5REtlZwL/LuqmeUIQyfI8H/xARmJfruONgFOWjclVU90MkiTGzOyXf
	TSpzZDqAFYmF9wlDaYBWuq7LUfq+SQaImG3bNVe9dLHrY+w80Xl2CnstmQh83KY/22b8Tv52lfQ
	hZY/d0RZQQqBjFV/KwwFDFqz5KlOP2GVmAoMwbNjBcN7EdKeto+NEMN36e5SyHsi6wPEYKZ0Y32
	1K8MAQUeek1MLPGaUPPIa7wmsrrRJkObvdM3A5dqXrp0gAWt4HPZft0KZrzTd+lASArwLOgYHBd
	b9Nh7KlCjsw3xFvmjvkrp+Bz3qdv+yjivRrPGtfdtq/fI9+CsG5Hzdjd7E8S4xNSzr2FwU02X7f
	9db+c+8piVFo3h90zPHttv7HwqcwjxxsdETUtxTddnR+VqOclJhHfyL1ThWkAKdw=
X-Received: by 2002:a53:ac93:0:b0:680:cb3d:1a06 with SMTP id 956f58d0204a3-6820ebcc182mr956210d50.110.1797970814393;
        Tue, 22 Dec 2026 12:20:14 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eca28c3fsm45818197b3.39.2026.12.22.12.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:13 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:13 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/5] drm/radeon: bug fixes found on an HP C8000
Date: Tue, 22 Dec 2026 15:20:11 -0500
Message-Id: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3LQQqAIBBA0avIrBtQEaOuEi1Mx5qNhkIE4t2Tl
 o/Pb1CpMFVYRYNCD1fOaUBNAvzl0knIYRi01FZpLfEwWFygnDDySxUXS7OP3kipDIzrLvSHMW1
 77x/FRC0pYQAAAA==
X-Change-ID: 20261220-b4-radeon-fixes-96e7cfc40014
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1992; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ZYmQw3dqGLO5LWVJYiWR8LAdQ2R3eXpm4dPfzuYwQtg=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btcsmbT3Y0Sp6tNrW3Stl9U8mNSUVu84o31intsHk
 cx+gbycjoksDGJcDJZiiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGDFwcQrAVE/4zMiwK2s+w4v5bUsvSzcG3zskYKN0hf0IX5Mx0/wXt3uebW/4yfBPXWP34Zi
 1S3qVVa1UNrRIXLu6fPo3zrTjKf2fLHcbxBxkAwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

I found these bugs while getting Radeons to work in an HP C8000, a
big-endian PA-RISC workstation. The fixes don't depend on each other.

Patch 1 matters where CPU physical and PCI bus addresses differ, and
patch 2 on big-endian. The other three bugs are not specific to this
machine.

I tested patch 1 on R100 and R200, and patches 2-4 on an RV730. The
R300, SI and CIK changes and patch 5 are only build-tested. If you have
an SI or CIK card in a big-endian machine, please try patch 2.

I used Claude to write these patches.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (5):
      drm/radeon: use the PCI bus address of BAR 0 as the VRAM base
      drm/radeon: byte-swap the CP read pointer writeback on big-endian
      drm/radeon: release the GTT test objects after a successful move test
      drm/radeon: create debugfs files in the device's debugfs directory
      drm/radeon: free saved ring contents with kvfree()

 drivers/gpu/drm/radeon/cik.c           |  2 +-
 drivers/gpu/drm/radeon/ni.c            |  2 +-
 drivers/gpu/drm/radeon/r100.c          |  8 ++++----
 drivers/gpu/drm/radeon/r300.c          |  4 ++--
 drivers/gpu/drm/radeon/r420.c          |  2 +-
 drivers/gpu/drm/radeon/r600.c          |  4 ++--
 drivers/gpu/drm/radeon/radeon_device.c |  2 +-
 drivers/gpu/drm/radeon/radeon_fence.c  |  2 +-
 drivers/gpu/drm/radeon/radeon_gem.c    |  2 +-
 drivers/gpu/drm/radeon/radeon_ib.c     |  2 +-
 drivers/gpu/drm/radeon/radeon_pm.c     |  2 +-
 drivers/gpu/drm/radeon/radeon_ring.c   |  2 +-
 drivers/gpu/drm/radeon/radeon_test.c   | 12 +++++++-----
 drivers/gpu/drm/radeon/radeon_ttm.c    |  3 +--
 drivers/gpu/drm/radeon/rs400.c         |  2 +-
 drivers/gpu/drm/radeon/rv515.c         |  2 +-
 16 files changed, 27 insertions(+), 26 deletions(-)
---
base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
change-id: 20261220-b4-radeon-fixes-96e7cfc40014

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

