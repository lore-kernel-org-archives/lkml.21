Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850239;
	b=LQKeXPQBieO+UIHZwjZmWYEq2U4z9tYergQDc9eLa34+BZYYJVdKtvvGyG2IY804bnIw
	 wS4BnNLQs17emTazhxVqPfpLdwt2+MlXILkqL+8xrJ/9LfAvYsWzcXyNk7x4dOH5kJEBG
	 iJ8vayHI3Dm8abtoPkHtcWhYUPtuzaoAEPFIyubSQ+uR7b1LlMOvH6MDffkvRY9/Cssj6
	 7aXS8K+nDp5F+/DxyWZud0Z8Q+HEkfDXz1k+SwX5oBAzROKK1R7Uoo0syvR0G+0TpcJnl
	 NcCDGXY/RvjJ2lKBuMfsd2jABlv0sh6FRLXtCIgYBFx5hv9LMX34MUySDWu6ICIavlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PQD7c52NaCrqQ+NhvYt83qkVkZD//aEYPcb1CZgTl40=;
	b=HoRS2YW3AjqIf9WC3iZe1qto/cXpFU9cvsSrlfBpPZ73g3AHOIfCyJlQ2QKSDowqP5Pf
	 IBGjPjrlTsYfIuORgkuavd2RN+aXBQdtztFOZ1mvE5bK004EsRvlhIY9ZXZEymq5mMWzr
	 H+lW/o8DJEp0cLqA8aJG0ZVFnvnPWcepwjq/It+Qe7mxLparzSVhas5yq3gm6Mun94oyF
	 bVDALj1UbYnLwP2D9yrph9gHP+S5/qZvCoPuVlsIWVFgq+xDnL+eC20hLp0ezVNqTL8NH
	 PfCLK4Sif7YS80ErJmj85zINnIRTgHNg/BkvZDvul4xzA3OgPow3e95r6h6qnoqg8gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=FUJclJZr;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABEB606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ABEB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=FUJclJZr
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so4830790a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797850237; x=1798455037; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PQD7c52NaCrqQ+NhvYt83qkVkZD//aEYPcb1CZgTl40=;
        b=FUJclJZrR07Djq9VDYVvLE9Byq9b9/r3GDxFf2jLQVEBZdML3/nPU4/oTSmGl/fOGw
         mD/QqNmVw4Yrb1DZuJXFMziY/2KU1dRwzvi9IaCDOQ6UYfXPabnyzbsVHCo/vIXZ/Qsz
         lBIFCs7lWuxFJU1CXakvtQYD5kH8xrp0QViv2vi353yF6lUmPzgDOiZHaFoNFvnHaGRy
         3+BnBw/Aib9cH27WPYl5NoEMXw/Ayr0Y6HBH5jx8AM6rjP9WSx5Jkujghh4u6BXxUZE8
         U6shJcztQArcdje/djkmq4oQoF/BgsDM9OB9xLA+w/6lp1Cw4v/rI7xRuzffJufee6aL
         M7ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850237; x=1798455037;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PQD7c52NaCrqQ+NhvYt83qkVkZD//aEYPcb1CZgTl40=;
        b=zcS46PwFam4oVlXwgk9z4TcjoEAijzZ2j6xW0uRHqYlXrSpmBJICXgc0/UG/cXK8J5
         O/oHMpwxzat7OR/CXqASnb2aQXa8aU8U/Pu/hpSFXWXZ7dNVVFjCGTWoqU0Q9sffCZ76
         qFbfj0rrwkqX2fPPM8NltYUpNiL/vtucp7ZmyJmbDpWXnNubSEGf50bZJexHiCLxHztT
         7ZCJ3uxgYTsCO6OS9Ri2GA2WBsivRCjXAnaETB5ySkR2yT/Hj0Wr7DgUn1z43BWpAMNF
         FazzUd2CtUttGCU0XWLMgm+vpV1REOFdMzfpUDdQDB3VAsb6+oyfGPgHaf0SuGPowP4+
         xtow==
X-Forwarded-Encrypted: i=1; AL+hErFjkZU2IPegGIwvrLpM6m823/xy5hz+IBlgqcpwjrptC5lYtFRhgbQsLg+yBsMxcRldkfqkjg58l7CkhsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWsr/+5OG8C1XMHUIL2t/vtYdxuulBkMu6wDuF+0DhFqyGCkoh
	LfSuGySdo8Vp44FKtQqPGu2Hi0Lwx2TnH0z+NNAxdYDeGam7/bcw/QW59BYpMiiVTyg=
X-Gm-Gg: AZFdTZeVPp/VUPvxjhvpg/nLkZynfoxu+M/TDMAojQBI637mMQquAUoKm31v6oSSvrJ
	ZzKI5ze34crT1np9oR8H8N7CdKUVK+fDNwS3zTmy8jREaHkHUdWPxi8UqiJj6Kr4zNbL4gk1u15
	WXzkMdE2BTxP5uA2DcGVB+FJDsUfR4fS7fVdFVzoDnEZVExQ/lAYFHl9rov0MqLGO2rbTzw/jsn
	3qyAx+qwT9aD3pKBq4cJBWSXuQWyW2tzGiNMAEi1ISBlLmhHDbxup3LIJAZ5iKKI9t8CzZdXCqG
	qyESyBVQJP+n3w6yELTRX1I8sdLnbMf8FpkYUva5ZMelGPmNRYHdeCnk8bZP+8Cade4UF0uzN8D
	75gMR8R1EM7YDxpQ0kq7+rO50sI2CkTNZXEDZeaKNR2o312n18Val8SyQT119pkJW7EPW5pKmmU
	C8QFhtcejXiphtWTr2VMJluMeAFDJUSaBCGbKa6EKiX29LEtgWiUQE586vulCpREtIIbqo50cxS
	P0Q/pdaLQG6wKaWVk1hfDj14i9dEUDfYTG0GoPCW9GYLi5cOMda3B+syZ6w0Br3FqKsXWB8leQi
	3IOkR1JwZt+X6AnpNqRyUbgzDUvhD7wR9+Zb/4pnzk3EzCTlg69FjZKmiR7ysC+S8tZ7Pp9j4Mn
	Sa+Tvr6WXmc+g50lJkYPRscG8KVzMVCnSsj8ATo9/OWWg82rIdJ/JzQ==
X-Received: by 2002:a05:6402:42c5:b0:6d0:6dbe:d960 with SMTP id 4fb4d7f45d1cf-6d06dbedbf7mr1845616a12.17.1797850236583;
        Mon, 21 Dec 2026 02:50:36 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm866941a12.25.2026.12.21.02.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:50:36 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 0/3] drm/display: hdmi: Keep TMDS rates without SCDC at or
 below 340MHz
Date: Mon, 21 Dec 2026 14:50:23 +0400
Message-Id: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORtYAgr6KsNDl6Y2Qqc0UwZj7
 75Oj9/h/1dwraYOt26Fql9ze00NdOpAcpgeihabgXu+EDNhjsXQJQqWsGANs2LiK6VwHoUpQQv
 fVZMtv+lw/9s/41NlPk6wbTtq70/7dgAAAA==
X-Change-ID: 20261221-hdmi-scdc-max-rate-f291fa5bc21f
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1911; i=alchark@flipper.net;
 h=from:subject:message-id; bh=wDTEyJ/TXQOSrFx7Rsi+h/XxhbQlBkaScVtbApKySv0=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrstQum1eiPufMd9EjWu3Hfmbae6m9cnnln+BZ+jSz6
 /tyYV/1joksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKZ6CjvD/xyXpnuiEQwOJfoeUr7NaklH3jyd9DFfsFU7o+ugr+XGVwz/i+eL8uh
 FeLLY7+9smpRzdGHOz8COxc9KrCKW8V9d5LOSAwA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Some sinks advertise a Max_TMDS_Character_Rate above 340MHz in their HDMI
Forum VSDB while leaving SCDC_Present clear. The HDMI state helper then
accepts rates above 340MHz for them, flags them as needing scrambling,
and only finds out at enable time that it may not set the sink up for it.
The source goes on to send an unscrambled signal that the sink can't
lock to, and the screen stays black.

One such sink is the Acer V277U, which claims 600MHz. Its preferred
2560x1440@75Hz mode fits in 296.8MHz at 8 bpc, but the helper picks
10 bpc at 371MHz instead. On an RK3576 with dw-hdmi-qp this gives:

  dwhdmiqp-rockchip 27da0000.hdmi: Failed to enable scrambling: -22

and a black screen.

Patch 1 stops rates above 340MHz from passing mode validation and the
atomic check when the sink doesn't advertise scrambling, the same way
nouveau already caps such sinks at 340MHz. Patches 2 and 3 add an EDID
modelled after the V277U and tests covering both paths. Both tests fail
without patch 1.

Sashiko flagged this gap on the patch that added scrambler_needed [1].

[1] https://lore.kernel.org/all/20260901193938.547E11F000E9@smtp.kernel.org/

---
Alexey Charkov (3):
      drm/display: hdmi-state-helper: Reject scrambled rates without sink SCDC
      drm/tests: edid: Add an EDID with 600MHz TMDS but no SCDC
      drm/tests: hdmi: Cover sinks advertising high TMDS rates without SCDC

 drivers/gpu/drm/display/drm_hdmi_state_helper.c    |   5 +
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 119 +++++++++++++++++++
 drivers/gpu/drm/tests/drm_kunit_edid.c             | 126 +++++++++++++++++++++
 drivers/gpu/drm/tests/drm_kunit_edid.h             |   1 +
 4 files changed, 251 insertions(+)
---
base-commit: 5fe591913550e288e3f19ef56d22f50481b397e8
change-id: 20261221-hdmi-scdc-max-rate-f291fa5bc21f

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

