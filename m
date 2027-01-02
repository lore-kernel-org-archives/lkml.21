Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888956;
	b=Szre8mkvtpoXvzp7HJVJh5Z04Z6VjhajDVgjm+eIEx4q6lgjzDEEdpMEB4dCbAhn3X0P
	 wLQuJ38Snf3m3E0PN08GzrWDVFXCF0aGUF8QilaQD9MtJ9yZFcdX8i+5SF4V2gYxE5V0L
	 dHA/AMv58nang046r8h1nZ1Gn8cSikys0qlAayFLR0kY/3qiu/aPBxYPxF+Tu00LaYRPS
	 FftpehHR8maGaCON8162pDbUFLMQcedtqlmbYpEX1LxtQySWwDuKmGTMyDQg1N3PpxzJC
	 nCKE89y7033m1+VcJEJsqYgfs4jgOg7kK57gVaHMZdOj+Hon2O0f5Q1ZQfJKUsdundA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y5u1F5Pga+n8MU3tPrfOufdYIDVxsji1Mz+HmrSyCTM=;
	b=gPcZcHL0FdljuH4HVFwr0lPRXWrTxSATD4WBdDFumSyHKzdaQ8J0deRNomsExP1n4TaM
	 /Ta/uS5ueiKr08JOJo9y7lCQBKhAYD3Xh7VPmrKnlQt12bKw4cKw3WEKDrwO/+dtb1mqT
	 S5dXABGFLwB3xtyPSA5J9TVIwcv3DZhl9JJEis6zbNQfkljDZgQYOXoLQk88fhde2bYMD
	 nPF/1tRip/ribDbVErXZGd42NCBY1UoQnAw3W4OgiFPFW93GnBTnlTNLc1LihOMhyptQF
	 reDlUeY3uLtHeloJfzhJ3CxOOd/K3w2p4pfReDxnyMt9ollYK7kKH40mus0fNpoSWmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVkEERbi;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9006606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9006606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVkEERbi
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so12592955e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 03:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888954; x=1799493754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5u1F5Pga+n8MU3tPrfOufdYIDVxsji1Mz+HmrSyCTM=;
        b=rVkEERbiNRlVPxU1FyqGrpzxzManlDu0eWLTsOZKQIH+2xMTJxGnz8d07NnWAMefl4
         +/TVpSUndGgEVdP60b3yp3LUstcHrRKZNeqdNC2ieO1iibYHlTw/Wuc63EEgP6e6pFlZ
         ZauonTtPI0ZGQtqlF9/4Mmrt2q1FfN7xylCo0Zv97ygeJ/qRIAylwvzS1lJHKy9DGa39
         lFXGU+lU0HGexPfnXsMVIMrMv29sSYIqp2lzoc2DqQkSp8n9+vAOjjr+I4xfGICET8SU
         IF0pLVckHdfENbr31CC/suWTzAZnOK8G8loVbYZo3TJa66ajZS1kChlFfJwOxumDKZt6
         3NSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888954; x=1799493754;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5u1F5Pga+n8MU3tPrfOufdYIDVxsji1Mz+HmrSyCTM=;
        b=ngEW/QWia4ccM6KqXccUx6NraODLbFt9L3mn2rxlf2IvwYwKHG2TNBeIhlfQV3Ys1M
         kYocdjhm/IwE9YmTcHXag+GAd3pbNde5ELaySIUKR0Ju1yJXID64GcadaMJpCiKOxm3V
         J9uBa6q/cwoBNuPvIrxOwOsxZ49XtfJPoNB20xHUvDXd+lIhUC9KW65DowBPMr5WTPxg
         Fxu+3fJwlyBbAoDIB+xesA1/dZrYd8yyUclX5n60JH6Irmu/VfOKV7AeL2rmXj3wdTgQ
         fzvNYJAwy3VFQrcY4HHGJsyG+8x3RTSywCYMVDYTutbiCga9sR04SvSuHVcJVzrgnYfD
         VD0w==
X-Forwarded-Encrypted: i=1; AL+hErE8kZc692Bnu8eC5x2/loPs4DoiHeH/6yP+7o1mAVM3R+jDzX/9WhQQYA6Iv2G9yNDhnIjTS9wyOktaZzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFilePenlg19hK0tJG79eC4HAKgEEM0qT67b9wk/aycA9fp5ZFM
	QbzjV7pqHGJMx0j4QidppbqU3RCDk9zHbMgIyJXvlBo1HPw039j0lmLT
X-Gm-Gg: AZFdTZd2K4PL568eFf/Nv1UiRQfoJIYI0I/21SF79qP+Zu5GWXiuj9o+vED088UpC4r
	J+dQ4WbpEWv4NDkBJvNgZfzUJfz5aeKkitOqGz2kwUhvX78IfK0GJ+I/wq330M++md3ScUIes96
	L6BbVq5GIht9mUolm6JXe3KBmnrHS+IeYrGR982wK+E6yDmWd2V8KkKQo/VE71whlQSXnaJV9qY
	43oXRoVholO5MVSuRpmpyQFzPi9wvZ3gLigcNJcIIp/PF/CozmBeUwwhbVlMfEV6evpganVjOMR
	b1MC70NRIxTNytTg36O4m5sxn+ySyh435ZvW3K5UqDGNkrbXsVyVjtRJTRfbQ6i0ELRAlPi6OQG
	4Qa4kcYamTbNEMoyNmChEh574d+aPnFZGkJAUQBVdAjd9KmxtN/4MpmHfrW4VkMoz4FAh0MPsdd
	EUmcHSU4MyZeR0WyOZ3ylzPkSMfTylGoHNATmnIrn9Nw4gKFBnuJK2zacD1MFsQZ9363cVpDr5k
	aKdODLrSDsoLGt+nbg08lJJuGA1CqabTnEoeigyjo7Uum18szzIPOPdmZGn8EMECjtrX6gFb6ce
	JWAG7N4UOg2VBfvsAf3cOCeWKRNNQdXHeDIWEAvxvhM6
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr551319135e9.1.1798888954109;
        Sat, 02 Jan 2027 03:22:34 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1350394675e9.2.2027.01.02.03.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:22:33 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Junjie Cao <junjie.cao@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abelvesa@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] Add Xiaomi Pad 6 display panel support
Date: Sat,  2 Jan 2027 11:22:18 +0000
Message-ID: <20270102112221.5509-1-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Enable the Xiaomi Pad 6 (sm8250-xiaomi-pipa) display panel.

Patch 1 adds the xiaomi,pipa-nt36532 panel binding. Patch 2 adds support
for the Xiaomi Pad 6 panel to the existing Novatek NT36532 driver,
including its 120 Hz, 90 Hz and 60 Hz display modes. Patch 3 enables the
Pipa display nodes and describes the panel supplies, pinctrl and DSI
links.

Pipa uses the existing SM8250 dual-DSI path, with DSI1 clocked from the
DSI0 PHY PLLs via assigned-clock-parents.

Based on earlier downstream Pipa display work by Luka Panio and Armandas
Kvietkus (rmux).

Illia Novikov (3):
  dt-bindings: display: panel: novatek,nt36532: Add Xiaomi Pad 6 panel
  drm/panel: novatek-nt36532: Add support for Xiaomi Pad 6 panel
  arm64: dts: qcom: sm8250-xiaomi-pipa: enable display

 .../display/panel/novatek,nt36532.yaml        |  16 +
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      | 122 +++++
 drivers/gpu/drm/panel/panel-novatek-nt36532.c | 468 +++++++++++++++++-
 3 files changed, 587 insertions(+), 19 deletions(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

