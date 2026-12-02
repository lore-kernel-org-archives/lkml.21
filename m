Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205893;
	b=QmAV711U1rCJH9UfmEWWf0cvJs8WqP6kdrtEGSkUcpK5XgAnIOMz3rdUIWsewpu/JYW6
	 yKIAQaYH2nytEjdWradn1Fos/FTcbakq9n5Nw6n7yuiv/5iic0TDAETfm+S523Y1sb4+h
	 TzrNssVUytxnS4pXH3cBsyXrfbFdx12wj5a8YCvTyOGj7uPElLOJxykc+k86yyqRaYoW6
	 0vRQZbtmGmQNd7ZMzQWtHXb/X7BFZw/rVLlnelbfy2W4od89ODU/TWbHgnxAGiG8rHIm0
	 O4+rgz6lauqop+FN4V3DA9yykHyzaU3HyKcyZ5idNBBDCrwUejneB4NnZNPnaqI/nmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8oA2xoEvuXrGHU98UfwVV/Lgag46kmukunR9dTr/sK0=;
	b=vyLshfi8MbrQBL/N/KfKqpyWJsd+FNUjR8TG4AdsPWvv8lwn2hQRKuDss7CWhOEyUFGK
	 +2qFzMx/CMp+2rlfvR687Qy2bpNgFX22FzQXPpsrN+mnpIW7HvdbHoOzfB1o1TQQVeuxm
	 fSzW/JsSkSUs4tqBaJhJL1Gvw+6DTqcFZuhPie/HfsZwEjKXPDkI+QvqdehKl+/Dqtfv7
	 uh8sjhVAmIzJFAifo4Oqetx1zptzR8QFtrHhd8izUMcZA903qCvkso2ssW0XDujdHzIPT
	 ySUdUQhpKKSJIgS0aQRcC7d49h2O9TR8wDcShutxA/bigWE0OqUCJ/W9Z6IHHAjPs5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=dAbVh088;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1F2606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1F2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=dAbVh088
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b467581b98so119117815e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796205891; x=1796810691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8oA2xoEvuXrGHU98UfwVV/Lgag46kmukunR9dTr/sK0=;
        b=dAbVh0883DfZF7QmOOBY8XbTrLrpiHCc9Y3+Bs7mBaGdRqSghwShppt98f23V51WPl
         LkFG/htNHn9y1wWkrETuLNyg2R34KfzBIOGVC/c8b4JvPZf+NWzwA0JK6YLAnRVZZGlL
         wLIsCOrf/8ah2/ugajitIltITlBZxiibWnOeM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205891; x=1796810691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8oA2xoEvuXrGHU98UfwVV/Lgag46kmukunR9dTr/sK0=;
        b=irconwpooM26tCtNURqWFGK0VUP/XHIOgk44I99UOOyCBela3y1Bb0e2c4cvzVf/Oi
         6uPNNbS+b/crhB8eVh2sfUsJHdg//SzDWh2MRqH+2dijndLqMBhWCbU2cvHbjupIBdUg
         QvRPCH1ipKP4uOVkEKuKDKJSZjLCL9thzHSRX/EBW8cV/+bZkOXN/w3PPPYDJT1LQU/X
         jNSF+vg5rRAzrTYcXg1I46Aks4fK0t45/3zfPgdXtZUQIHUgx34RTs3XWpzzCg7MnvbL
         iuqq8IUdxMFhLTCTjLDOCsiWaM7fTQZWwJlU0T7S3oN3aFamY/yRij2YaoWn3sqm5u7L
         iOKw==
X-Forwarded-Encrypted: i=1; AL+hErEz4Oe1GG63Sa48bMUOzIHg9vGVIXfbDehfRhVfKL9NI0P1CQoTPRrW4sXVp5VSv3Ib6olOxqdhZEJMWSU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8O6qDFgpTPlr0QG81Ntw4uTLnRTAhv1qCkwQZOalqCwQztQFbL
	vex3XNH4+d4uScUKTpQO+75Pr5JWamKOfTFNeGT7fGccYshg+K9bUC1VRcx5nGcI1+0=
X-Gm-Gg: AZFdTZcR07/Ete9zit8voi2QzCH2gpTyPkgUJbsyOQyipjO8STUAw+HZpbNU6naQtZc
	fw9kAbJHPvZuLbs93sNkdGpbwsZhUJCwLyTZqNpNE72Ap69rSIpxyT3CEvSQuwhKgZvN0IA/kyw
	6luuM9iEEO3yh0PksFBHpjjXeBc/O14yuYFdi/VIeWehK7Eiy9ZaOUACDZY/7N6uVakSqupPoPw
	k8BQxhw5nlYEoUPvehNWfKQkMuHxAhZ5SfFECcIBwyWwl5TnfrKGvMsrnIZx9vMB5wSiG3q0HGy
	Of3ujFYJon6ZTE3nozrNt0Z9ZUEELHw5toJdsrc2qFcnny+x0zbwKNe5Ec18UXCtoMT2KaFdGrI
	YUfEaC1ICe9zq8K86T8sH7ljVUtmoEonbkRvpVgNRijFB8efeInnBx/iN4pQoITVgzzXBdIAsvE
	odVEnrHfgoQUyY5DL/5IjJZBh+P7Xs9Vejv+Q3WIziEZLZ6riWd5njT6gqTM+bemzjatxF3wqZx
	1qCwL+0Pr9AFTSWEM1Kx3krqxjRFWTz2bSYfqPkcUXWIWlIbDp//pcVcqG1+Uc9ZsP72aw9UctK
	6Qp4EKKIXEzd68qyuWSvRR2XgvFJql8JS8nrlwR5831bO6LXeEOmseKDbOKMz6JUvaXeFmz38Fm
	K93Exyi8JXoj8tRU6YoXV
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr777367945e9.27.1796205891161;
        Wed, 02 Dec 2026 02:04:51 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1337258585e9.6.2026.12.02.02.04.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:04:50 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	simon.holesch@bshg.com,
	Valeriy.Yatsenko@bshg.com,
	linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] drm/panel: synaptics-r63353: Set the refresh rate to 60 Hz
Date: Wed,  2 Dec 2026 11:04:22 +0100
Message-ID: <20261202100443.565075-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
References: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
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

From: Leonhard Hesse <leonhard.hesse@bshg.com>

With the current timings the refresh rate of the Sharp LS068B3SX02
is 65.77 Hz. Adjust the pixel clock to get 60 Hz.

Signed-off-by: Leonhard Hesse <leonhard.hesse@bshg.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/panel/panel-synaptics-r63353.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
index 685ffb2df37c..8c545e822296 100644
--- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
+++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
@@ -182,7 +182,7 @@ static int r63353_panel_unprepare(struct drm_panel *panel)
 }
 
 static const struct drm_display_mode sharp_ls068b3sx02_timing = {
-	.clock = 70000,
+	.clock = 63861,
 	.hdisplay = 640,
 	.hsync_start = 640 + 35,
 	.hsync_end = 640 + 35 + 2,
-- 
2.43.0

