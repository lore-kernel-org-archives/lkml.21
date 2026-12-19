Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720109;
	b=etLFjTgR8A2vxteNcLwylhK28CscLHsm0qKBkRGqPbeFo5LJ5jY90FQdlF8GbZEW78jN
	 XSMkXGBusYx5AN43IPSX9L1I12IMakx8S9zUWijJkr0CAOkEjt+jvxNqqrnDRaq3zQ9r3
	 +Vkz0tx3s3XA2u3uk0S/QCllBd5XxHXP14OL6FdsjWDlqV7cHt++1+oA6zlW0mHhY9fKA
	 eb+0BX+5TVsUgXDCmRB4Vh3nOq4U+FKkroYLn/6WadRJyx6Q4DuATFmOO1xo5+jqvsk1N
	 uJ/EBTjL2qQkavN75Yw4CQY6pcSHJ+1CxoUa+T4+rVVdubEivvXFxRj5jxc7TPmhtNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
	b=uTfNUu1l2fYUJeJeif2eUY+zwXSYt3/zyk0qdcKNMHz8RhQ6Qp7pL0d2YUqwOys1HMk3
	 0S0J/BFNmi//GJFXsDUF9WVq8/fD2E6RbD1nwOCTHX6p2gm5nOMiBmZhZJqzCMc1UP1KV
	 GbSPTAHm8ILlkK0S1se8iKTQhARxUMw5yZcNvEb8WpTmRqMa6iJbkCfGnUvb+xYt/aYqc
	 s2HTQYWjnPzK8KalmGn/CCHoeF2MlBzXBexG92N4uZMFC066vJrknms6Z0+dfs696QJgK
	 Q/ZYeWS8Fwj7S/mEL21Gxh9guPjWK6gBG4Zg5eCORIO5jXDEXlQfb/NhBtsJXNsjv8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pln0kN8Q;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3477606A337
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3477606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pln0kN8Q
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so1896029eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720108; x=1798324908; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=pln0kN8Qq87uSRXamyvOcW9RxUnSezAExxUkUCdq9WTo3XsPgN4HMPxZHsnHzJ9Dof
         8midLZALaszl23f7rfdyIIbDitmsivc0QV+UBgZKI5RhZf/HubEOhGJv5NyiElsIYfSf
         9PCXzgPNg8D6MMiJ9ubc+OHzFds54Rg/MwWhMiNNhlgF+a+j81E6EqzysqDp2w0vC1il
         Vr//AG3buDNojehc41fKMJl/2p3+uusexMNepF81OttHYnQBzBXql0okPdXQwcnq85/R
         PzYjJBSMX7rrfryQJuTmt/GV12zdzwlGJ1X2k5T2+5iXvguE8E7dbAke7bjebU0kXubq
         /YcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720108; x=1798324908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=yb7AIRLthKfkGCidm6VJd//XJkLIy6UlmvoHFNVHDhV+8g0rJCOJrwZr1rdGcrYy0N
         XKr9a2MotFzcHS/OjyjFHqUgnczWTYluA3/VG8AS8aATxDxCsVyu5oXGepkKY4VWT3cG
         fFBy+fLIa3ugmG3G9fuxN+0NnIx+FRYt2nssdnsXcLwjDDm6tD3JXf/gTmUJHNj3OsdR
         CR9G9ibe1nUbz3WBcLZoVLhaNFyN2aol2njJ4216E0fXzQqZyRgo5NGVJ6qjRFMwcMIy
         IpDqJZsPyMcARqpjxBQZamfUhXHEjDPF/BMaqf6t+5rD5tc2/8GbWxS4ZJwknXW65ur4
         l5lA==
X-Forwarded-Encrypted: i=1; AL+hErHUXjr00AHAvJo8vq/EqTWTAsP+bvGz97Rh0qLRknajx+faJrPiK4u7mNBJn/ORDdnUhXdWW/dYfxGucTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIbE1a7DQf409dy2e6lX3AUBTKqwkEXUSZVHDWyNRocA+e5U8+
	yiz4Sb5Qjw2JauBdQ9WGyOqXhA7h6bn+mTAvzk97+MPKRAXFg2VyWVb0
X-Gm-Gg: AZFdTZc1OD+rX7GBG4xTqTUvHkseo5S3wDlku3X3xL2sg+BvPtxovIlCBS15XoMST9s
	aaWCO1lDMzNL28ScN0fBbw9JyCwBZVp+YKJQ3dW5bF+LI9M+FSUP4ETdlao5gbiN8UkMK91GyOB
	BvBKfuBkhtCWhOR0Ia63xjU0I4XtLIhgQ4pRH2lVoUEn/mf7kgO1OCDcVc9PSB++RKVRFZlnQ47
	BASu/c4X623nrNjqEN3yLGWUbPAlDZpMBu7Cdnew3SLCsr43qTb0LCVWKHyUeM2qZsGcTdIqFqX
	5zc6O5o/mirXIBPsVOcgAjLmc+EIOk3HSTUCMslyzAXTAkScbvw8qkG7t7zyhYESMfIQuY8mZLu
	AnNVC8IyXCe94Fm/RFOUpifB765DeBRN2hDMwVGlGPIiCWIFVAWRFllxOK9D7fdH4x1VST2BuJa
	j3GEn0XnS566RPGOxkmhc3EhgmbBslu75Dok1R9PnImjWrjmm+39eZV0fMIldLRUUNrnY0IelOa
	VAsNkJKdzp9pSLiGJYgoDglQUn6BbjDfO8oV1frPhVuqt8pTzfH/F5pfnw9qBDrnrkQCLUl9Cz4
	SNLr4M80bREv2Y1lPyGK+bJWHgWHX4BpJQn9/aCk+9RHRVKd43/95BaQCdrWKeniAORIvwTg68j
	JwXU+g1I0TM9Xt2PT2/t9N0L34yE6rSgZki5Q7zC2YllLR7+X8KcxwxlnOXE3cuvlzYUyhB35AD
	Rn9NwjNfJotNDMgOuMkkQzSV0n6CwWQM/YRJpI+ePrd/nd08Qhex4FwmZ09XzHQT5S3ydfsoSwG
	ggJ
X-Received: by 2002:a05:6820:c2c2:10b0:71e:299:a604 with SMTP id 006d021491bc7-72ec8b4369emr1324057eaf.62.1797720107947;
        Sat, 19 Dec 2026 14:41:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:32 -0700
Subject: [PATCH v5 01/25] clk: tegra: do not stop clock change completion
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-1-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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

