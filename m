Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078742;
	b=tO99FLM//DkV9qfcXrCmUa9HuIRXBKUZ/6TeT+teZJyFv6qgjcXmdExNxCzTOy25HjTM
	 mXTYstxSva7BdSjoXF5vALT6mn9QaOHC36gNpCCCGfcAL+idIfO1oebTqVetcDAf/VU6W
	 zgh8F+N5QHZw5gViZ+j0qMMQiAgUYKs2kCo41KbLUH/TMkr0Jr9qUDLsbFjZAdiQFcdLZ
	 jcuYlit5wDRqN0/mh0kvM5po4ODvSWFcARFZM8KyzLhb6x/TQTmaBL5BTc+ADPDgB03Cv
	 FDObU/Q+TNb7QfkSL+QtF+b181qloSzPKtz/Caga2vba4iFSW+6CevlF0tS2xmAFxkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078742;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZncpNSkEwrtoqDngN7M9hFanvzo9MoLGdJl99tddkBI=;
	b=V4Knrsdsi35g5BtIETZipfQE/J060729NTzhdMX+Tj8o5LxzYEYowcG5rzlti0hO78bZ
	 3JVOLZ1z8OiWFCd0frFPoRpG70MlDkFqVWQX1TSKskgbGBYkEUFvdsVA/IfdalsKatxwI
	 Xp6VSpESJwEE4lFtSsJodqGtTqcx8Tf7FRBZasCrUi3pSuzfI9O/W3gkWpXdGMyq25FFi
	 hmBqQkGP12829Uu/Rv8x9iBYXp05OeEt8eb0zsC+hWyelaaKwAKtJ19Q0awIo0uB+n1xl
	 03p1mWKmwZqIfk0r1jD3E+Tyu1GxN3eFDKGU2I9ghYsd1UWu+0YoB+VVGqwMSbgw6mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maintainer.cc;
	spf=pass smtp.mailfrom=fe-bounces.maintainer.cc;
	dkim=pass header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=JnnCKfOQ;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=NKP+Z8dj;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B7C606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=JnnCKfOQ;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=NKP+Z8dj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23;
 t=1796078730; bh=ZncpNSkEwrtoqDngN7M9hFanvzo9MoLGdJl99tddkBI=;
 b=JnnCKfOQKfB2a7WsV18IyGQKS1TSqFbT5v1AEQbFoH9gvCxXdR+CXqRKOT8NDgb1LyM4qhAmD
 HM7Hiei5MWf+033nBb7FXK+Tlh0i/TNvnELxNY+nuo2CklpiAXzJQyvhr8LGMeKT5ckfk1MwjoQ
 dnJGdi2+RHmIfTswaml7m1I=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796078730; bh=ZncpNSkEwrtoqDngN7M9hFanvzo9MoLGdJl99tddkBI=;
 b=NKP+Z8djjUQVYjEtXYl99eIrJfeq9rm+AEPQWj6rqRK8lmGYeK+MMEa7efcC5Fd/sNXKcMP67
 +ysijggG3F3duatrKhdY8TB1hog+fpYSMl4Ip0mXU1B9vX+2aPHSZBSwgaBF5FGpi4DLAqV37qc
 gfwgSvEnv6KE/pPOrMqcl28=
CFBL-Feedback-ID: 6b0dfc87c9c93dac61dc6fa8:9ed79c7a200fc3566075b4f0be77e0cc
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0dfc87c9c93dac61dc6fa8
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.40
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Lyude Paul <lyude.paul@maintainer.cc>
To: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Cc: nouveau@lists.freedesktop.org,
	"Lyude Paul" <lyude.paul@maintainer.cc>
Subject: [PATCH] drm/nouveau: Update my email in MAINTAINERS
Date: Mon, 30 Nov 2026 17:45:25 -0500
Message-ID: <20261130224525.188618-1-lyude.paul@maintainer.cc>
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

I'm not using my Red Hat email for patch submission or review anymore, so
let's update this now that my maintainer.cc address is finally working.

Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0afa391498d0e..9965093264303 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8574,7 +8574,7 @@ F:	Documentation/devicetree/bindings/display/panel/novatek,nt51021.yaml
 F:	drivers/gpu/drm/panel/panel-novatek-nt51021.c
 
 DRM DRIVER FOR NVIDIA GEFORCE/QUADRO GPUS
-M:	Lyude Paul <lyude@redhat.com>
+M:	Lyude Paul <lyude.paul@maintainer.cc>
 M:	Danilo Krummrich <dakr@kernel.org>
 L:	dri-devel@lists.freedesktop.org
 L:	nouveau@lists.freedesktop.org

base-commit: 89e6c97edc99949b51aad91072caf61b07bfde66
-- 
2.56.1

