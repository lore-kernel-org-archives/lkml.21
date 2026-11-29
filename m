Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911062;
	b=dpgPX2o55uc5neC4hU423qk2kcew1W7joyQciDvESZJe2FYGM5NM5enRorYnJmXNAyIu
	 t4/utQiI3ed/q2KKzVXY026fXoIvnZiJ3/lKKFvRP3ToJOV/Kw6HWsBGHFFYMIh86tMaC
	 IAwxPyUHajdddvLh7hCwT2rkdmh+qOihdWS5FQ7uTHPABTKB7oqvS62Lh+8ajUlGa9sAO
	 lDkajNDXQNavxVayyeEwek6D3K9PfYcoombyujUONR+LjJjt8u54MWjcFN3roGYgu4Z8p
	 pZH2SKdpRG7LkJhlDqspNLusOfonFfqlKIHYaPy/R+lHQzP9ZqUDVUUEUVaSgae/oyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
	b=hPSPoFb/nzgp0gj+To2cb/j0ZZPT5hXlv+8yqCNgMrvWOz/qcpjQ9qkPr3Usn5tD+Jel
	 1NupvbgnBKHatPu6dg2TVgYgOKlawSgA9K4rtXT8JT3LZ1LAP5c281bMmUifZDm/YveEW
	 +cqssF9vL7Z0I9JOTMr+8Uapl9A3Z1D3ifkBVj61IlsZ+fRYoL3yxTn0GWZoE8Tpt/uUy
	 mu1nTWnRldRVTSBChnjm1/0jYY+kioaruJL9B5Uf2vzt9hRljek+xasVHCoc9YTtXJxY9
	 nrrJ0OmdWOwNgZwxTPnT4dw9mZ2/yzGEL9gwCa7xDWS4h0RAevrhUQsygKu/DF4/I4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3RfQrDB;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41CA606A321
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C41CA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3RfQrDB
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dee593f18so8785349f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911060; x=1796515860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=E3RfQrDBQ1XYAB+SKRhKSU4j5V2EdLmi1Ppht4X1/1UJOT4hARCMd7zXJEThR3Z0rP
         SR0DjYskOPiAUdcNIwXiZtgBwzduECITOw+HzhAJALvTUFx476Mfr/C/2oKDOrTCjIQk
         I0c/P7stAV4As7KBzi1dNCCO3Lo9QT5gE0Q+K9WfCiUtMKIl/zFBAvtNbLAk8HRr3Ifg
         eDUjxvOByahv3YcLm5dleRmurAP6rxFEYysLJUPaXdfxej5DkFnyQJJRsimYWYckjHQQ
         TRqJmCtIn6Gyzp5PH7H1nx4MGrVQNOH7nSd4ENO/eowgrO8liByGS1PUqG5KQs6Q+si4
         2FlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911060; x=1796515860;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=D6fBPiyHJmNDOO93A/IkevU3TItrIeW7z4pID/r24YZ60F7PBeg3cx7uKeVcv25U+K
         NXUGDajZxV8TnU1o/v3uoVE4Y3l4yjeXxLwsYKqcCHufrl8PAHZS8RzpK0BHEVBdyrRI
         gwdqtricFZlcKFk5dTduoWhaKu5stDToOiQwQUdWMVjqaMOl+T0b+H088qTyJilJRTk6
         52vDYenPiEpEi4Iqqj5Y2f9k1YOXmOveBO2CWBtcz0v9KfBSxJjjunl6mzdtbdd6EB97
         Zx+URWqxrMluOe9Lml0s/fsT/WoizmghnAp7I+o21Gk2d2zzJPwR3JIkjRfAVHi7eMBa
         9N6A==
X-Forwarded-Encrypted: i=1; AL+hErHp9d79GoRmjdtcer31kqTkBbECiSVfXga6/YvaXHELs2gbenmulzuJeR8HhHMoBBuXNSqyAK5SJ80aGkw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wH3rFbGpHY2BT8eCTclkKvDiaM+0qG0Cq7DlOGu+6AHdCANcW
	2aEyYAMDOgQKkTiJRzxcARnvbd/m4BzgmkK5z6IUvAClAHzqSXGw3Sni
X-Gm-Gg: AZFdTZfW7iqvp0fPoSjzOGzjzdTbEXhi99Sh/pAx1TjhhbrPP3cflIMzz+Idvd6RP+k
	UamD++DQ11SrUD7InLvPnAjsok4A1QMgr1hOfp4SfN4uWoc2+BT9O8Wu/jCzmj2uigopLq/tTMj
	SLtVzTFprmTR5J0Icw/p1vmQi30Uk3yC2Pne8rMyZThujLX/mXoOrOPhkKNkdYxRTvRS3BJJsfv
	7VD3t/3LGksBol38igV54Qx0EK4JdrtRc+nenOhMTFpu5X1hgmmXl3WrHGBygY/s5gvrQf0LVPz
	Yp5HMiPCNkes+qckINlL72HUK/yUA+X3uewZbPXygbaCXWQE7m6BibrhG+6WcUOjO+ZV5Xymd6c
	y+z4VbZH25Ge+tZrEVdtAMuh8EZp8X7OPJ3O5lS14Ma0QuLX2Zq11akdO5Kb5bW1vZDpFD0hVvl
	223JyT1L0556noL57bYjvJ8JJtu+eQanxjVS3qiV3VXVq6HZeGEK9MZM10DJkD+hBdxfCqkNZYG
	fyClZlyKs63HTKkZ8vsgfaQFh6IPBpBV9fs2VqecQlWUyLkX4cGcKjbMysKEVSisxdq8PCDYNd9
	nMshUlg0aRmCpwkisXiUfykYgSpVgxGnT2oSk19exUs4YO+mfZvK6lEvZD8cRzuf6hL1Hrbc7yL
	EI7daAtHug3GLrGK6NH07/eFsNIuHZokGc08gQ+MYQ8+6MOs+YmQxyohx5viuSB0GpFwxlAR1Rd
	/bdygd
X-Received: by 2002:a05:600c:3511:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bb88828304mr610231205e9.34.1795911060047;
        Sat, 28 Nov 2026 16:11:00 -0800 (PST)
Received: from kali (adsl-94.46.190.7.tellas.gr. [46.190.7.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm874384555e9.12.2026.11.28.16.10.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:10:59 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: linuxppc-dev@lists.ozlabs.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk@kernel.org,
	conor+dt@kernel.org,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	maddy@linux.ibm.com,
	sashiko-bot@kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v10 1/2] dt-bindings: vendor-prefixes: Add WatchGuard Technologies, Inc.
Date: Sat, 28 Nov 2026 19:10:53 -0500
Message-ID: <20261129001054.1546828-1-lefteris.koutrakis@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the vendor prefix for WatchGuard Technologies, Inc.

Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..898bb9396454 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1891,6 +1891,8 @@ patternProperties:
     description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
   "^wand,.*":
     description: Wandbord (Technexion)
+  "^watchguard,.*":
+    description: WatchGuard Technologies, Inc.
   "^waveshare,.*":
     description: Waveshare Electronics
   "^wd,.*":
-- 
2.53.0

