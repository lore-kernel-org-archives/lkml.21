Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376101;
	b=XN6Z3/Ny21sZNzId64XocXYjvJeXNdn4nF9uUjzqOwOkmwFEffXNqT4/QFb1VrTVHtXD
	 2yMFJhpnqfi/jZ/scx7QmfsXZDi4D7KbVQjtvHa2xcuijhmPd9seG1EmzIE6GwDNgmsjx
	 ISPJVHAyr5ING3QmqT/l5xm+C2b+I+1FVa1jH0OvDIUh5pDTBL2MYiETxm2scUubTILIe
	 0BrAjohVVYCiHYioiNfBEvNsL+a1VXPQefAaZ0OF88dqx8/bUZGHinpYM4InsHZe5Ic4n
	 dymjRTFOqwiBNfkxjfmU8f8BZe0OWZ+SDrLrDFWKdAB0371emwqffZC0AFPewviWGqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r9+RUQRuJEaS7zdhJpae3hY8rQh8jcQrKCmgDToiy5c=;
	b=yjjivTpdebBCM8yNPbTLtAvqD270FLCDFvDSc5LPDMKnbg/t3Lx/qu/SkpxT5O1wwE/8
	 ON2+rjiGd1ht0CoGuBY5NpJNdXWmtplMTqrqo6dUKP4l5znfF/3s7S28XjNj9rqEoPr1p
	 v5jtYlfBbGdElwP3F3xcgyrhMcdhtNAM+8edgcGn/VMDijxE+WRFhyYd3D6uZ/Tjdw9SH
	 fbnnAQ4yGq3jXN9UV0NpyzonJQp/E3H3axluBsUHTLxXd3QCRskdOI107VvQ41soqlkwF
	 SNDDrZkcwordAzZSC+a4aGknOhAsHIRjWgUvhj89faPhSMYDYhiXY9NksyJwFCXPrcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YRbf/v2l";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF81606A323
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF81606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YRbf/v2l
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38adbe81e8dso5598070eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376099; x=1798980899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9+RUQRuJEaS7zdhJpae3hY8rQh8jcQrKCmgDToiy5c=;
        b=YRbf/v2lue48ejybAVGpX7aUYpSmJ6RQ6h1UTpaY+OgqwEwIO6JOdouQzHMVDvZV4y
         dU7WH/zh4YWAwcT5l/GfMeiYcYdkjmhM7Gh/QIistWuWhi4eUipwf5h+LKbKaU1/SZVQ
         D5DQdO1EJ2rWucXTj7WdR4IwCMbOmCC7AEQrSbPcxleoOGO62ABSdIRYuZwzdHTbOpX4
         5DgJdxOSjBWYC34jopxcP2rISO/T7Vpz1wfR8Dhrmj0A3Ct3W0hXU5l2qG7pOiTFIEu9
         vO6IM0Sq/gJP8PPSfMWBKcLAFcxR9ZLe50xrXLjvOKZzc1VZ/bTfVXtHnG1UEDiDtRSM
         Rh3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376099; x=1798980899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r9+RUQRuJEaS7zdhJpae3hY8rQh8jcQrKCmgDToiy5c=;
        b=LoquMrp6xyP7UrlAn1AI2t+YDluPZghFFgqYru8uq/m6c7zpfsf+qAE56uVAvuLrNU
         iqzm/clTDLEIlPEhF+REIV2pDl9pwgZvIlPSJdfzf5VYX1vHa6S98DUgumRuSUqE29tH
         gMwft8W4BkpyG+ixlwF9JnqzoX1Xl6HMGpRN7T0MoY2wecKDSgsz8bhCH0VJrj2iq41U
         mRIJ7Uk4r272EWdF6408Ibtk8Y/H60iwi48eUEmqzKqfCYHtQikwzyVZ+ROIALutikKD
         tFs5Vm5EV6fr5lJNvx6DNzuXQn4QuN07z6luEPfQ00BR0benAe9Sg45MMHaUm3i1hbpJ
         0kug==
X-Forwarded-Encrypted: i=1; AL+hErFBCpHhrdCyBtKrJW83bQRq+yW5+kBEFu+zi5Tf4LLaRkcgLZ729UmslbK6Uw/RiF6elC4tqj9ENX5P/kM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEALPL8eOKWjzrkT49e454V39l9Bqmcd/PrMP6oDamdGGpId5fs
	xt8aK28u43U0ZuK61W2mjU+VwVXocf2VopcdenNV5MokQRxahrpwqfn5
X-Gm-Gg: AZFdTZdhhJsA0735248kp5JN3ypoIcBBS1Hha55pWhCCbIkuUGQNjRhbWuXtt1Da0Il
	p8+yeURf5yQ3EBBEPa519ZyaF6TAClibs8Tx0In28nI3Y6iCBLwAduWCcid4Fl4FZnAQ8820UXs
	uYmmH7uGcLlMJUeT5l/1FlrYFo8YAsua66vfFA0D/ObbU3wDkAx02j2OVTgSJg7JQz98fd1+VzM
	8jXYiZyc4ydWSYCkvj8zrjC5gNcIn3iK+835HhK+LN02/gomhCDwOhyy8XD4UgSJ8iF0ZHVbEq3
	e1jtDDK2p3B7v3xfJT8qObdOrjHKs/V1wm6jorNn9V3cFE0V9uBqYn1mxu1iib7M8eF5cMc1+Zk
	rAcMWQXA74JlWdBnStgYXLGh42ZsRyDBP7djesRkW837nAfUMgeWA7+LR/cUDE8+1n1dMg5Q3N6
	7z3jvl7lwKD+Z51T6QpgUxAiI7YOsbLYrawvSFcW9iJYJgSjO0j2gVvs2QkuKZR3PO+wEbvHlhc
	RFzq2sWakeDSdhSK8pVI8KvMOvmQeje6YhPmNdS1EMzE7jKblG+zF2d+b6PPF3t/pohg2nJy2wu
	eBK0ERuy9ba5eAtadiLt9LQD8HV+chlvNBkWpgnGTVSdHId4Deayg9wH9BZg+2+eKoAMDkAE4Dl
	aADsMQ+4UdqoYeMMOtMdlcOfF7BriU2Fv5DSjHMXHFGAGrnNjnsDJu94QkOSCmlWDdL6L+twlsE
	Gc8BsHm94unQ==
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr27992983eec.14.1798376099377;
        Sun, 27 Dec 2026 04:54:59 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:54:59 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] dt-bindings: display: panel: samsung,atna33xc20: Document ATNA60KJ02
Date: Sun, 27 Dec 2026 18:24:31 +0530
Message-ID: <20261227125433.396-4-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227125433.396-1-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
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

The Samsung ATNA60KJ02 is a 16.0" WUXGA (1920x1200 pixels) eDP AMOLED
panel, found in the HP OmniBook 5 Laptop 16-bf1xxx. Like the other
panels in this binding, it uses the ATNA33XC20 power sequencing.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 .../devicetree/bindings/display/panel/samsung,atna33xc20.yaml   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml b/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
index 27536eeaed8..1f5548e6756 100644
--- a/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
+++ b/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
@@ -37,6 +37,8 @@ properties:
               - samsung,atna56ac03
               # Samsung 16.0" 3K (2880x1800 pixels) eDP AMOLED panel
               - samsung,atna60cl08
+              # Samsung 16.0" WUXGA (1920x1200 pixels) eDP AMOLED panel
+              - samsung,atna60kj02
           - const: samsung,atna33xc20
 
   enable-gpios: true
-- 
2.53.0

