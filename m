Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506097;
	b=Y1B39bHkgs0yuKVRVSI1dic20s4i12ylb1otFl1gcsdE0TO7J1PBcXG9YvoDFGLfDqqA
	 YkY63pZ0JyX1Kbu6hkIM1MZgiDnGK+2+C7RGRz3IzgTkCeoDBBofq7o/n9S4NQh+3ed8T
	 MJAaroe662YkXKWMMLBZ/zUv6i6Tek8QdwBSB5GvVv0Db1gTpqOKq44ThxJs6e6aq0X1h
	 Mzgbc0FAJu9cU3NiXYhdjDGUWKvjlKFAgildrboVscYaH1+HbGrLoKH6+2tmIPIXN4jGk
	 M8f6IHa7imSY9SgplS+PJUgjZgXM7niQOdqGhmLtMqsrvKlNYy9NYc1Jj4VXC23++OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
	b=y60FKUJxCSqAiEknDpqXOLLsNQZaz73e86eIVRCJICSfY8qX+zvnQRoiOtNBCpo9Ctm2
	 2sIMpMaQZOeRGnmFvyBeeIa21u4iJzFsJZrN+KEmZ8fn/lyyvQ9cA+B/IcuL0O6f/j8RW
	 t17O+KjnZOJkjsZrfaWMUVaa6FX9me1gZhpWktFvh5FG5A415Oj/+kLA91Ph+WmTXOsgX
	 bjtkY7EOG3J/LiLwcHr/peZHGXFlpg51Dd71QoswHh/Z+Fe4G2DrBkROm+FkNWI6k1mZa
	 17LsnjT5eyCGUArTVooDmxoNdNSwGD5ioxM0EaC5flUNQXmHr9gKboHe1X2fwGMYhfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5f3btPT;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2C1606A689
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D2C1606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5f3btPT
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-732d3364b75so3238431eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506096; x=1799110896; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
        b=J5f3btPT/gAOjnLw/EQiTgCPkAIqmMgO2LSkj2LMbM2WUt8zgrecOpREhbzHI2xQHx
         qf30Gf6Jd1cpvv2gwjQliV3rIOD4pzUS5rogqQeVfSRlmWHYm6FXtOGJzBCzlAmhJogS
         6w1nChRoL1sEfRUCBicvgXmKg+/XMA3l+YUqmD8/rYwAq9KALEhzW23pJ6THlGuHaQD5
         CC+s2gblZ2ieW9mKt1sxekLgE9B6hLVp9mqi4ygBS8zYkTIskp40HSPUkIk+tMQnhBhx
         gebHBdZPg3DbFUfeN8NZK5AYz2TRFrAmEN0ZIoeG4sYx8LXZzDq6ZKConUldD5KoCbtF
         B1FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506096; x=1799110896;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
        b=I84YXpEA+O1AcFaQfzx3WWN7tSPYDVvI5EwOTaCJ9RnzV3EbkOhIBK/mADkS85E58S
         A8rSuNlyXJ+APBg01+aonkqBAP9S17KbhLw9GBYm9kMjXNLsW6Y2dk6JamuMVLdpt47/
         89YxQh8gRn8iQqvlhF9OgckPFP8iRS+L7Mc+DSBO+Jw213JfTeeK5oFyr+YTTk196vjD
         18Ief0vTjV+m97XmGjTdV4rjAZBRpS3AFAiSX4diw3l/Q4vMZdwoq3DZXThmFNJkVZcg
         8YqtJrbKKPFI3LOmUPKffecqAxdquK1H/7unxNzHcoH26MfyVnwgDXg6/AN7JqfZgy6F
         1o/Q==
X-Forwarded-Encrypted: i=1; AL+hErHNqGKB7NqgXXoafcDrb6CVsecpIiqmRoRZZU82q4ZTk3z1ZZYdRxPeJNDrEYj87YHsPOehLeXPM5m8xIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnKbaIJVT9kGYcJ6l5BSlnGzy3lVv/1WshFiTbGCNteGcGUnxB
	2DQ0B9xbQEB4kDwm/l4sR2bxLlAW2Dln5mGq6TpjtZY1gOIQ0nMwQVS2+IrRfg==
X-Gm-Gg: AZFdTZcfoXxlgMTvijX00Y9YrzPj3YEPK05152aMp0Dc+lrmrm/rU2ysinzD6XkSVCF
	7bsifH8VmG7G4qG5pDhr86wZ0rxiosIWt9lWi2aA7yDtjcs4zdPcw4xw8sV6Tt7wVxPBN625vKW
	YfVhzfnbLckLuhLpJoPTyymbmvTZQCCtjmqek2pCZFZYScbWf1AWFgImQgfk93qQBWcoa+ycUwT
	pLW5voBOVgPQT6w8kXSdoXoV2NM+AVcn8mJn/hsVLdNPkbFyh7pzoqI3X/qIUER64qM+2UGOE+7
	/lXi6m4DSi6lFxHzEdO0UwM/OBQ9mXU19J0oUHR9V4O/7kHY90b7uG3qENTsiiINGzjjdBFtrJo
	GL8YGNpIh+GrEClxZ6K6R1JnK7xMulG9PfP9xvDU/phICfCtigK/6maeGttWQw6M+roVeVR9ngw
	Tb4EGRUbx6B/PR+KY3QBkkEnXRDmUZ6DQxdeTmOjWS2nybF/cstarSS8UQC5Q65hidkMfXYKuhv
	hm6Zyc9F6whEEt5Gv/PLlz/092p2b6wyGJ5CK4vSjkVTfarv9rsGKCgxCTU2w56y4tDBc9+gB2o
	KjJe8Vr9/cIal9WHTRkVSQ3U0Yt2vAQvaazHw1z0SmiDa4nJdbkU71sojK/NH6vVcl79+8bnwep
	6zocE8Z3Fx63ltOdCMwwQJOxhgpjFvehNb7U70fJJcfBd6QiOYDpzbhXUuYAjnNDfZKTXnLY4dG
	scSRpIK5fMDD+aA1+elSkAeykcYCEqfqxGPP9WuwfluO8YeatgzI7YPPloh1EkHzyNnEK6hnG2o
	t03
X-Received: by 2002:a05:6820:8949:20b0:71c:5dc6:e36b with SMTP id 006d021491bc7-73ac45c64admr11417380eaf.26.1798506096556;
        Mon, 28 Dec 2026 17:01:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:08 -0700
Subject: [PATCH v6 01/25] clk: tegra: do not stop clock change completion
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-1-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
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

