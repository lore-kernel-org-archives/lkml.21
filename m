Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214649;
	b=j+S+FdWeR0Lovl6i2AtGOKExfU+0ko4r/0g5iPGrQzmT1/O+Z18hrLObYjtbAynXlDhR
	 yIYxs5gBboKG+dbLJ6Ru5zTPiJYeBXtVC2T2b6ZscVJ4RY9unussHN7LTEcCVw8Yrm/mA
	 PDehN3nlmCeI72HvisMzxsKeG75Lx80rE9m51/s42KDTXHwqW5BnKqnsvcRJtqdPbS/8C
	 /tIKi6Ox5+wjN/CTGXooXJVzdICCSKeHKKggKiaT81f1p/En7sfnNws24pVtG6R/K44+r
	 I6UW4MttSqf7Lzh3LFpaGAM+7GnmLEknrQ+arz0SH6Ynzf+KKjmpEhDEJTlhLC/sAyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
	b=FWIcOkW+6x2rbUO2g1hfjI4MpFE/XVQen/Q269GpYFGD5aRVeOj9ZraL8PdRBX2Oa6mO
	 faVWOo9/n9zRQt6zzdjQcFnk6WlF0yhQkVAhi2u8gqi138geTwGGayhZBKLOJ8+mBHy4g
	 ylY1V/a3dasT17dtVO/4Bv21IA747PLAfeLCvZ0aD+QCvO+14R9MgRdl2QT1lbaI3MP83
	 vOOKKfKlhCPUA/20Ch6uqTXxsBZSYKtcdXYO3ijp+0vyMTZLPF3wAHnyyof1kFjTQW4AE
	 edAtro9PDqY+wc39o7Gn+JQ9ekujc7och9D9T7HzvTasXOJmEg6wGzzg1Pd0A3pS8+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgzYoLsK;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A76606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A76606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgzYoLsK
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-4ed6d69bdfaso1657551b6e.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214648; x=1797819448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=wgzYoLsKMU5svQKz+he87yB/uZ5vTVaP3Fngv4wGRUM10g2cUIpPs9yS0j3XeljrzF
         hmq+PxJGkRLrHLP9m+Fs6bAs3wgd/EI1JldNtcORZaZWP3VUf28lGv7Z061CLhzuN0Jy
         AmoS5U650nmADpiZjyGmbjon91QWVbDZfxtNdmgqar1GmPsxYqnxvS3oI/fnm0iq9ioJ
         WaR5xXf+B1p8m2LCXKV/mMYj8AkvJ3e4wBHgON03LlXx9wqm0JduUW4EQYUVQ6znAALD
         urWCRoSV+WFuCDnqSvxeklmz8PnwpSNYbwci5okoA7nowgrul7C2fOZpecIdH1mx0RVW
         Ou8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214648; x=1797819448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=H75U0CdbAo1hsz8y4iOkOtDX3ciJsh15UsTmgbxECFZcHY3GZiDdSOp2tFsvvoZd5C
         7SmCy6WeUxYNSrlmiV9UoPgkgknLjbxNiqEgIcPdRupPDWZSbw1DPi6BTVURUKh+LmL4
         jU41sHAhPhtCZhthpf0rHKh+xyhImRm0Xffe/ChCZBtYcIP+ds5zAqO5Gpj2EisrVXjf
         ULBZ5lu0tWJpD6Qkf8DIl3bQphT8g191jeR8rvIixlgliATa79c0hhuQRlX299SjYtr+
         K9YLaj9G31uMltPYiuwk1PyVGTZBWl+S2WjNBqCm/mcOM+mtXTq7LQpLeG7dv+XSKguj
         7IFw==
X-Forwarded-Encrypted: i=1; AL+hErE+rJj8eKC0I6lYIpQmgszFg/Dd6D0J/ZUrNXvT/QaJQ21nDu5K8NsSZyUHtljXR3ljNrtWHzc1x1UhiKE=@vger.kernel.org
X-Gm-Message-State: APuU4Z87kvUj65gDzi0VldCD+wh+bvb7g23aUz5lFNV6cyutG/wMRkDi
	Rl3uHIdRhSEaEMw5Y0HIwXM0jPJ4VvWJe1xFhDwx3FYzBY+0jc7j+TZ1
X-Gm-Gg: AZFdTZeOShuYz/TM25mxJypVuwlvYNX7HDOqE4fbP9aQrKCooz4Jlh6q1UtRMso9riZ
	sNND1TvfGWuIexeb1s+k/v5xbCrAo/ZfoA0Vp2+4BQkKFe4oYM592GX8dujLvEAvd8PCi2sWWz4
	o4jE/EFM3cPF2GokyNvf7rpuqsK4aW5H+O4/us2wzthZogeK3/H1eMrFbB34kLuPCCmwdVqNXdV
	Hg0uIsk9ZczoLyl+zXRELQ4znwddlzjOfa7kbyE+bDG2iZaHv8nZOdLeY/yrffv7sJSXb8OwhDz
	OFJCRq+6W6WALvHFeFCC8OBVTUypeen1VF2uFkKnSIXd7Hlcra+D4SWXzKkvdbTsvbieAoSYFsS
	VSDK0nkBLmg2OD4ogGp8QbkgSBJkMOHGvPCEQver1AEZRE0jIyJlTSEwFkPdeR5730RfOWtt91R
	7yLwjepCPi5hNTKcwH4sw1zrcZfB4bfnpKG2YFAzRizemjFlwed64lnnechx5Bd9TOVd0OoEWYO
	g35DBmyaaUny7FuTwlkqYo+dQtUbdWR6CXUcthTv+i/zA8AJ6D/FhypS1ysR4hjz+bEokD+9aV7
	jsmB9FL3ruca3uYiBHJCy7I8rFqSaiwdGL84B4y6c0zrB5IZeeWkMA7ro4PaqJ9xYvfCj6rAiWC
	gdMv1uQFjWBkB71W+z9ZOSo27kfNypGglggg9JWo41gvFILbr8nWobu26mR8zUJDJ3WWgWYC4T+
	U6Z0FBqWKd4xITEuQFXAYecBBL73R2BDMGZE1zaNssb35gvBGTzLEBbmvGd+cB1TQt1xeTBv2js
	ofaJwpBUZebZZd9elZwPmzl
X-Received: by 2002:a05:6808:6904:b0:567:e716:dd53 with SMTP id 5614622812f47-57fedc8257cmr6296789b6e.46.1797214647826;
        Sun, 13 Dec 2026 18:17:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:00 -0700
Subject: [PATCH v3 01/19] clk: tegra: do not stop clock change completion
 notifications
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-1-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If setting the power domain performance state fails after a clock
change is committed or aborted, later notifiers on the same clock
can miss their completion event. In particular, a consumer that
prepared for a rate increase can be left waiting for its abort.

Only PRE_RATE_CHANGE can veto a change. Keep returning the OPP error
there. Report a failed POST or ABORT update on the clock device and
let the notifier chain continue.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/tegra/clk-device.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index 0183b1547f13..cef0361aaedd 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -88,7 +88,15 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	}
 	mutex_unlock(&clk_dev->lock);
 
-	return notifier_from_errno(err);
+	if (msg == PRE_RATE_CHANGE)
+		return notifier_from_errno(err);
+
+	if (err)
+		dev_err_ratelimited(clk_dev->dev,
+				    "failed to set performance state after clock change: %d\n",
+				    err);
+
+	return NOTIFY_OK;
 }
 
 static int tegra_clock_sync_pd_state(struct tegra_clk_device *clk_dev)

-- 
2.53.0

