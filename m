Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624544;
	b=F17GHQZq0jFI99n42VzJqfsq0X4BtiXH0F9JixZPyRcsbWI1Pg7d3APb0EE5sb22s4m6
	 T34lQ8Prq4Ijmz7CZSjvucYkc9csGLXPEw5CQSFCEf2SkZ/RkpXyOVLg+GnPvbiHtfW8G
	 JAthiLz7H2GOmoc/R6Nbz8Q/u1RbhkE/xP1CTPa03g5Cbz/OCKj1lOl2Choee+qa/AaPK
	 z7bCEQGstCf85LHihjwhptNhShOaUrGRfISshh+KQaajj/3MZPvjlVZua3ZGmwR2si83S
	 7XmOvsyh8MfRbGHZFTSj+0RAGczZgif3Ns1rS2f2VWewuu+auwv0hISJgTG2Ci+9sWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AFCAHt1dFrN+LZfr8t6Ga0ZUMyrlUmXXsiOisz+t8A8=;
	b=d39c1xL9UO0wbETSTu9+/BwsEkNXr/UIXBCQN8O8+yv0fX+6Ai5h2Qn+xdb9jBdcgbp9
	 1WJ34MKcvyTQ0TDiL/2xTdxL+jTJMyuuy7G8EwYvF7XKLDLZPLArDxJSM3c+63ecc1bfk
	 mgK3EBRgd6IUJMdTvQsQr2zRtrcNd9I/DVlyryeinTOGUYUwxCXHRoqVIH2crw+5FBXCX
	 8acAL1VW+t2i9jk5mD6XpCqEdzIafm+w1rSetyLVHtDLbCOGZfivdnHE0sTMu07C0nENU
	 70TlO7oIbE4Dl7RNeDHak3HMmqhZVPmY3JCWE7601u/cmAIfupD9AZ6EZsh6vCQfX0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoJK5L2E;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABDC606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ABDC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoJK5L2E
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so1918954a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624543; x=1799229343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AFCAHt1dFrN+LZfr8t6Ga0ZUMyrlUmXXsiOisz+t8A8=;
        b=WoJK5L2EQkYTTlpAXSa3lHOO2WOHBlsrFFumS0pbzya9rPZvpYQ1AXMRwcy9AnlE7t
         a4DNqWCDqzAaHRlurYIin+yQclM/7ygujlvjsyMwojtrnS4ge/2dug79sv1LAb4g72qt
         7Sgu72Iyf5plMdt9WnwJQ5BdK2fEN3w6zkPitovPC+ZfwguqoZWhAKDdfs16uDTGwlPR
         hVcMzmcHHF6iTxSzB/gZlzRm613UKyDrQhwPdbPQvcNDSO3uIUkUFU4FJUXdQjucqFF2
         uI1IGori33Fn5ENEPZf478qBFFSr6yNCjLyCpN8rIl9ZBZ23mbs8M5rz3Na2t53HghPv
         JPiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624543; x=1799229343;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AFCAHt1dFrN+LZfr8t6Ga0ZUMyrlUmXXsiOisz+t8A8=;
        b=M3Eyo2Vx/+CHwZ9ejPuS99YZMfH7Amh9SiT4fx0nrhJaiPEP/sRD2ifclw1HhMrV/R
         TMyymjT53IiTZJjEhqP1fcvJwm3PClc8ScRgMNEZTC1KISX5HjpMYHJQqllOeCuWsqBp
         Nzndl+h66vh3NBcBwW/uGDZKr+m/ydzH1rejlYBGT/g+rJN4xl3Y7pGvpFBpblLd8x4d
         PyDwMfFD1R5PH2Kg+GYrmdmh5naIW8QvQCTc8uLAm0dTa0pxCeg/ZFcvgRdMmsOy35hu
         UDcO31Pq/e3Y/WwSBax8kndgbEDw0Tf+OUynMOLlAcwBEBeUNQaXeNSQTnPSpsxtacmq
         7f6g==
X-Forwarded-Encrypted: i=1; AL+hErEFGGfXz/DTcbdWPlYyMWI7u0AeCWSNsS9nGUzWDdFM8rAkqQ+H6EnqL04izl6VTd27ujGzTqrLAeqN/0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7MFlOx5CvINfZ5I+n10W8fJ9w+q+rrUscnrExgrGekuvIukJf
	Dv3PRPUNDtVobSJYbTz8Zdd4e8cJurb/NAyzL1atAVUpCKbHtYCUcZ03
X-Gm-Gg: AZFdTZc3xgWkCZDRErKSPU/nw65jTylwQ7qF7BhZYr08rp7FBC+mPw3WSCyfOWt+Eu6
	q6eJP6wZq+XtW/Da7NNgx2G/hz7Xwr/Nc0rc1b590sbpAB5A65w3ggOjsdsDJZN4tOfhGr9HrsA
	Qnzl+ohMPmq8ASpi/8Zl3osAZhuik0R2gJo8r+avYy/z4Sc1BSn9OS0Ag9pmJ2RVGmhUDwspLbW
	VILMqUOQOKLn3x7h4yiGDwV7LgM+Dtx7Q1iQCEXxxOXyhCNyZ3MukB2E3uTZm8mw6tCcEE0Ncjs
	TBiwg8/jzJhuafABMtFYDB6ADDjXZY9HE2lvJYzDidaaCymHTpp9w9ZiJVvYz1SlanTTMoF/yNM
	2At8HJx2FgVHFG0z5RKq1n3k0IvIQo/6vli6VbLj1dAdRvrluG1ux4TGAUf2/m2zqW9eK3733tc
	CL2lVEVX7tS1dNFQgp8xI18ZoKSFC5FuugqCZvD6qa4Lw/DebGu2IOtWT13ubvLwzWO2nlYhSm7
	GI/M3ijQb9A1xZRD1+4j5qPtrxktHCQWhWqOIAvbWzsJ0+iWl+RX3EeURZ9TeKE3IrbNW85oiuK
	fBEER3r+AbwGXRUehVxwrGeq46VIVQtFZf2QLPBvLBj04L7QArWS9JEdbjX6LQFCeDqrKDu6rc3
	I9SZGYD7SHJUcNnJYWhVgVcuxWUuCH5MJkQOujfRzGeoECrE=
X-Received: by 2002:a05:6a20:7f93:b0:42d:bae9:af with SMTP id adf61e73a8af0-430dd91b63cmr22670876637.60.1798624543488;
        Wed, 30 Dec 2026 01:55:43 -0800 (PST)
Received: from fyhsueh.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm23676408a12.8.2026.12.30.01.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:55:43 -0800 (PST)
From: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	ychuang3@nuvoton.com,
	schung@nuvoton.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	u.kleine-koenig@baylibre.com
Subject: [PATCH v3 0/2] Input: Add Nuvoton MA35D1 keypad controller support
Date: Wed, 30 Dec 2026 17:55:35 +0800
Message-ID: <20261230095537.99535-1-fyhsueh4linux@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi Dmitry,

This series adds Device Tree bindings and an input driver for
the Nuvoton MA35D1 hardware matrix keypad controller.

The controller supports up to eight rows and eight columns,
hardware key scanning, programmable debounce, and interrupts
for key press and release events.

The driver manages the peripheral clock during device open,
close, and system suspend and resume.

This revision addresses the review comments from Dmitry Torokhov
and adds support for the optional reset control described in the
Device Tree binding.

Thanks to Dmitry Torokhov for the review and Conor Dooley for
the DT binding acknowledgement.

Changes in v3:
  - Fix the stray space before the tabs in the Makefile.
  - Document why the running flag is needed when clock
    enable fails during resume.
  - Remove the redundant running check from the enable path.
  - Drop ma35d1_keypad_release_keys() and rely on the input
    core for key release handling.
  - Use for_each_set_bit() to iterate over pending key events.
  - Use devm_kzalloc_obj() to allocate the private data.
  - Acquire and deassert the optional reset control using
    devm_reset_control_get_optional_exclusive_deasserted().
  - Clarify the scan timing and debounce intervals.
  - Collect Conor Dooley's Acked-by for the DT binding.

Changes in v2:
  - Add optional resets and reference input.yaml.
  - Fix interrupt, clock, and keymap formatting.
  - Use guard(mutex) in suspend and resume callbacks.
  - Rename error variables from ret to error and explicitly
    return 0 on successful resume.
  - Remove the unnecessary linux/mod_devicetable.h include.

Link to v2:
https://lore.kernel.org/all/20261113084852.32727-1-fyhsueh4linux@gmail.com/

Link to v1:
https://lore.kernel.org/all/20261110111419.89535-1-fyhsueh4linux@gmail.com/

Thanks,
Feng-Yi

Feng-Yi Hsueh (2):
  dt-bindings: input: Add Nuvoton MA35D1 keypad controller
  Input: keyboard: Add Nuvoton MA35D1 keypad driver

 .../bindings/input/nuvoton,ma35d1-keypad.yaml |  75 ++++
 drivers/input/keyboard/Kconfig                |  11 +
 drivers/input/keyboard/Makefile               |   1 +
 drivers/input/keyboard/ma35d1_keypad.c        | 391 ++++++++++++++++++
 4 files changed, 478 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
 create mode 100644 drivers/input/keyboard/ma35d1_keypad.c


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.43.0

