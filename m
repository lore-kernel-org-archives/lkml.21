Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678446;
	b=eQIVnUNvP09JC1djunxD0TSqkbGRDeCnWl3d48Ex7FRJ/IY29ZYgBsX4xF/LKpM0qvHD
	 CmzgZ2yCHWgIMWNoHkaKcWFtbRMrvIXbWYN6YPkM26QTOeNOp1/XE1nUM9aJ6K/Z2XadT
	 QkNhznOiN2NAXYImMFeEw9CIqWBkE3aFh43JlL7+xRVVDPEShcaEAwfFYH8A4RUSkK6/5
	 MB+YOZdez80k2snjJQROX07GQmJdyu6hFAzCaCdchfDPz+OcAHPCPbuK6FmYs0fGmalub
	 jKBuK/H5z3P69KhGKsb/rYYjfBR+oinbjU67Zb9K3A1jqqNvbNPpGAq3DvPhfF6Z8dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
	b=AdL9cT0R3CDxNz0Vv3If986DeorujVFfzQoeQH/ZyOOlhRVwcX9mk6TYnYQ2clK7Jj1M
	 yecR1VgPrxnTHLkK5zlexe5C1Ph45ZBVHDmAQUEhkDiSlYPRtZgzUDedRjZtMI4sFu5ro
	 Vc7eL8kxdzLAS+IOmXhrxm7Wb4NflOwJvFgm87w3zCEAgmq6xZv743utVnOPpZBe80f9Y
	 qPIYc8jS7IqcRl+l/f6+aehCu3EOL1PDIfD9fwDHOhzZrW+se5pL3K7VbP0UIchsgefSt
	 aZgxLT17MwjZYF+nDigCDXXOIWpqBR4/SD3Bjp0FsnDs19hT7E5TnjglI04I9sxF/IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1lBQLn2;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27C9606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27C9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1lBQLn2
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-58640fc199eso2895343b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678445; x=1799283245; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
        b=l1lBQLn2euwhg3O5TKepF76ny9crR7gEvPeQ8CnWthQFMdvLkE4ZtbpTztkDLo8T8f
         S+QQDrgPEXUFXbTOvkSAMRXOxtZ5YGi0nF18T5j7dsb/v6Z0aPTXoYf83oNxT1YLPuOI
         8E2Zn53l+O77o33nMlB6jyx+ayXKj1sPD1MP2BtXbEM96E3zMbUZCN95fXDqh8W1Iq7e
         lAcsIxHvIdpXMYhmGhYC1wT0KivksKOIhZz3YAeEw4rX2eSvxSC2gxPVTsup6W4g6Ln7
         0XIgHLUY5MK3LJW/yA6MPV2aZIO9TczB+fUoeslgxk93Ns9/sOYqOBxRpJ8JCPc0emja
         OSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678445; x=1799283245;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
        b=AZjm58Gf2Aha55+xB0gxiPkWa8SvmQMzuTh9GUXG6lBhBCUXW1tpG1Nb9UUuoYeoer
         cg1n/n6VIUnENrWOfIZ5IgiXUINCShYH1bEYYrwXeoHEZHEIypJLK6lfQHPOPkgLo92u
         0E0Q05Br0Fq/2NEybyFgThMOOhXhxHsa0FiY7gAU5BW8p7ANE1oYwXYda2+19s+x7Ckq
         W3qZUooEVqHtOOSJ3/9wE+XMZKXHKHa0Ka3yIvDfy1kQRzT88plBxH2alJmLsxYSflER
         IGB5eiOhC7AioefIwCX+mHKjDm0sqljwbmjh8SDzh+DqVM48+Byz9tdsqmQtjT3ZfGWm
         Gh5g==
X-Forwarded-Encrypted: i=1; AL+hErGqAIoYy2r7y5DGn8HrUeOSZjNDD1fbvLBEf4OnZrPjOGH9hg9L9JyHy4V1L2A3lqwvbPET5TvELK9SJ78=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpoQp4QezEjqvhvSt4BZrx5HXMPSpQK/ZvgQ5A4126Nn0osuiz
	5gnYC9AQhqUm8lLgsZ+QfY93zXKrLJQpke2QrcZdpNrZYlQSiP1oCPbs
X-Gm-Gg: AZFdTZd2S+RlNxDVRv4IN8+/zxhc65XYShIgv45EYbFS2axHQxXiruSDwFhUYVjcRIE
	aUGB6UHYM2+MFCZQqy8Ah2rXgzMA8TFdPIFRoxn0CB9zvGyEH2Wpm+eP7i8uEXt5+t9AuBbKd1t
	0zUZVrEz1buQHvOh/KLgvJSdTgjla6fdG6815/uF1TMrzHjEq/3BORkQjgfOBmN1gP7fUSHqqfI
	jfYr+JQFriMwe/jyuYINQu/mook2LcZl62ENxQIy+D7jJMb4qaBqMVivt8k/fpTqlDhmF+2Jn5S
	WrvpQl6WYSvNEebGkkjjatdKwh0Vmmj69Ota8OIYMXH8tZzzdvsU7l27BheKdM7hfrYufWFyohl
	sQlZPf7W8ciULBEyXuu9AuTw0xIJFEUvhwOQbcP+HO2pYkiTg5APZfKSYucbdVwQ2Tih/8DhUSJ
	7ru00hG1/UD3tSPYLCBFG6a1fT2xCb4eyirvwczMu1QLY3VWi3tJb1KZvjdY/ABwCvSaYpVV12p
	fgF1U4QsfFlRVq2QHuiGL8ej63p8AnG5a5KIu4SzkCwRPtOSUjgHrRIyZdUXz42o1Cqn0QSqwFY
	sEtgcyjDG8JDeSL5s7NiBhbjw6BCsr7E4Un6M+sso1FIre/IeQrgu3S9e0o1KVT1AalI264xLp8
	jSFfN9T4o6fXg8UwX0UCpK9jB9AIbSxPZZcuQIZH1bujdYIn6ntJTaihQjVJpTVupjHgQi6Bqjv
	oGfi9qIY/x+ZK9+ihMXE4Kkc/4E+0LrZV611m0lDszRW0TvRyYZKGxGC+euKBFjWKQZz+zQwRwl
	dM=
X-Received: by 2002:a05:6808:300c:b0:567:f627:67eb with SMTP id 5614622812f47-598ef759b61mr1424111b6e.25.1798678445022;
        Wed, 30 Dec 2026 16:54:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:28 -0700
Subject: [PATCH v7 01/25] clk: tegra: do not stop clock change completion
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-1-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

