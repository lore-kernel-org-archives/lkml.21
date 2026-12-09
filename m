Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846795;
	b=CvjGz2sOIPita5o0oqMLcUyRCjqffpUx46mJsyq0M2eH2Te9ZOGoof1DS9pxFMhQKAYN
	 +Uc4fqaeFcb7D3ZKKZopfhyfMS347d5H56PDLo6m81HuFbD9lwvpCKTF7V3XdC52Xyc5L
	 j0jHiyM9v9Ml8e4/EjWp+pegja03s2HA9z96Hv1474n4y4XzrUsFugtKf86aUUhJpyUBF
	 mv5CNxAebMz1DDWSt5XjEBdM26Kjx4vkOViR4QAfT/eJlKO+X2IPD+0NKrFHKBu0ef2tp
	 2P9Rb7pMq8sfW2dMTK8l2yl88CXktMAHfylhHcB6VB9VUR86xEsmv9akYyaBsW5qZiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bqj0bgU+HgE5QXo0dohn8hSTT/2KOPxnBjXrayGtCvk=;
	b=gHKAm/xblcl7pdAsbdBaYFOCWkpEchvfZNKebAtBZSwIaEx9Tot6SFtgty0fgwiXcB2b
	 37vYgiNt6eImrtW4l6E97UzKQwu6BlME8B0XWeBxgUZa7u7QekYp7Z5JG+XnVnIqkO3qt
	 ATZdIrK3VXNaTG5dlnCLFCrvn+w52Bxm/Znxmkpe8GRwS5bYmdixG4bVqZpsKbpzgMkL3
	 aCFl6RiEySkfz61FtqENF0wxUVEEAWt6y6B3OkVXLK0h8Nc+mKb4GKK/khrxZLakCpL7U
	 M50XpRhGRVg3pwnJnmk0u1/j68RMbzJ80nbpJ+eRfQR2lLmT7ffQHPNSRFjlQOlr4jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXhFEW+q;
	arc=none smtp.remote-ip=74.125.228.74
Received: from mail-ed2-f10.google.com (mail-ed2-f10.google.com [74.125.228.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67564606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67564606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXhFEW+q
Received: by mail-ed2-f10.google.com with SMTP id 4fb4d7f45d1cf-6b85f086202so630333a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796846794; x=1797451594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bqj0bgU+HgE5QXo0dohn8hSTT/2KOPxnBjXrayGtCvk=;
        b=DXhFEW+q5atQ71Bj54ccBMi9/qEW8/1FPEH8gIFcu/WYo5MWzBLJMbB8p9RNhkR0Sn
         3vIajfVEDFMIi7vqgw4ZB2+MddbjZupGTR6TaqfwUEQnaVjCzzBKGYh1zQnumI9xTJfl
         tATRpbW8yVVYzJYw+iJgz+TZ6VmRlljjjS4Kpk8cYF42iLTf8KWiuzPip1izdD/6u7wj
         BtdI7uP904ns7YnC+yhbosymCJMtyARnEy8r09dt4tCnyaApmRary0h8DFMFEpF7bOWh
         tZbwVS1Nj+x7bZTh/7Sa53/f2sKfhaEP1N3iCWlolJ6a91biAKxHOn+fjh3W34x50eKn
         ERog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846794; x=1797451594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bqj0bgU+HgE5QXo0dohn8hSTT/2KOPxnBjXrayGtCvk=;
        b=McyO3bRTJ9uzbou5KU0U392FtyqmcwTJEwWgWnXa2DZMju3oHkhzJwz7LjpD8fDKnK
         5ipdXhqngSmBlKn/Vnt3iVd8p9YThDinBKGmzCmiGMqtY9NGIVZwtRjvJ6QQ2QeL0P+G
         SRexGQN0YVE6z9iV5/+Ql2TpSGub1afLJHGUBhTn0OgAl5wMdxN+pb8Z1tGvjF4kj9MY
         BgZTuuca8pkzLAB+jmHgDgNkZrJ4JamzZ1legeWucaHQaFoYCyxIBfvA0PHxIWeAuVYc
         u0doYAg2WkbdgQ/hXOWQGVmC8Uob9R80uytZ69RYse3Ypw9JifS5T7slugUEUuN/MP8E
         QCug==
X-Forwarded-Encrypted: i=1; AL+hErFkf0k6MiNp4ra9dSkDe50ZNj2B0vnc6XVZptT4XjCD0gRDO7C+MfX5Xkg8sLEQtkqoLac7M/DHGKf0dBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkGcv3HllU+n1uB0dGG81cCQHvEb0NGlMVlgCNZzYMNBsfuja0
	mHqBmZRgwQWTvfCvZIlBfpvXBGwYeeSNbYUkTlPpFKVdFtM1QA1I/AIf
X-Gm-Gg: AZFdTZdvhCFllY52whKXW7JtocAVzzP/TkqXPwKl43gXffHPHK6x6JHVtv1ls17RzNh
	lS25oIlmAzL3k/yfuBq9GZ4ksAYr9LkMGS9pNTK0lxsrThmufKWFD5oVHZ5DCUgOSzUoYcjgYs0
	8ZJx6yQbW7EtBZXRH8RXx3pQ4hyON1EqoIC4TZlrx+K+2qayfwAEjSo6s8UYBbkOpS17tFIxPnx
	UIFqI09U/WKG0pRLO8UoJaRKZe9geHHcvLv+X95VjfdErza5CttWUfWy9x5fCFeAa0h+Q0Ruc49
	wiyvsBVBle5VTpPx0dhMGPor+F3gOZITauqzCgjMLxMORYObOhIJygeAp3T9dFQVp2KvzI05qwr
	EH67xg6NZ9/p8VATEOVa813k0GBByP4K+TjELj9d7bRv0jxgAyE84YfDfPgrAJZ3o+8oMGpCOJc
	NDtFnwdZyFys8vRk4wZm32BswuVzxSgko+5Hw+s7bVuI2tp5iLcAypJaKbFLDMpCFZ5WviEWOxw
	nQDCN1nH8p9uyK3jvNNj5oiNd5Js2MNJUuj5NACmqaNOImooCwTGT0lYjIL0pHoWaiQUYjmOL0m
	3yGTQKIjfoBF2a3bFCz37MgrcC7kcvtaHk48J7MU7ejW7FWnQDdfM0UV1jo2oXAo0MridxHh5ZE
	NiNWDoBkD1pJ6xxcEZovUSZfNxATgJhc9iua888y35UvhWA==
X-Received: by 2002:a05:6402:4148:b0:6bc:a422:faaf with SMTP id 4fb4d7f45d1cf-6be65e55577mr2134877a12.16.1796846793574;
        Wed, 09 Dec 2026 12:06:33 -0800 (PST)
Received: from zhongyuan-p1.home (2a02-a46e-9226-0-9e29-88a5-c0df-31d6.fixed6.kpn.net. [2a02:a46e:9226:0:9e29:88a5:c0df:31d6])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660a10sm984915a12.26.2026.12.09.12.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:06:33 -0800 (PST)
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
To: Val Packett <val@packett.cool>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	dri-devel@lists.freedesktop.org,
	~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/panel: Add atomic versions of panel ops
Date: Wed,  9 Dec 2026 21:06:32 +0100
Message-ID: <20261209200632.359421-1-zhongyuan026@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fjrm77kea7efb3xpxsqajrki7uzlhvbtwfyjvgnhznt5pisjfj@tfkmlodkjpw6>
References: <fjrm77kea7efb3xpxsqajrki7uzlhvbtwfyjvgnhznt5pisjfj@tfkmlodkjpw6>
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

Hi Val,

I'm working on mainline support for the Xiaomi 13 Ultra (SM8550). Its panel
is a 1440x3200 command mode AMOLED with DSC and a Novatek controller (the
same f0 55 aa 52 08 page select as your NT37701), and it has the same kind
of per-rate DCS sequences. So I have the same need for the mode in the panel
ops: my local driver is a bridge only so that it can see the mode for
60/90/120 Hz.

Are you planning a v2 along the lines Dmitry suggested (connector state
instead of the CRTC, migrating the callers like 5ade071ba13e)? I'd be glad
to test it on this panel, or to help with it if you are short on time.

One more thing that may be worth keeping in mind for the design. The panel
is LTPO, and msm already registers the self-refresh helper on every DPU CRTC
(for eDP PSR). With my bridge driver marking the connector self-refresh
aware and switching the controller to its idle refresh mode on the disable
that enters self refresh (and back on the enable that leaves it), plus the
DSI manager keeping the link up across it, the phone drops to idle refresh
about a second after the screen goes still and comes back at 120 Hz on the
next frame. On a still screen that is about 90 mA less (-25%) than staying
at 120 Hz, with no visible artefacts. For drm_panel this would need the
atomic ops to be told about self-refresh transitions for panels that ask
for it, while panel_bridge skips the panel ops in self refresh today. It
would be nice if the new ops left room for that.

Thanks,
Zhongyuan
