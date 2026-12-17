Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504958;
	b=SuiYfYgpNiIYTH6F4xy+S9sQmt1nczol+SBdHx7D0RQlX9hEJJa9GHUGQypaAiL7VXXP
	 7C7NBRp5MDIDlHnKd5XLm/3Z7ui04qKzuZE2IIyQvUQLFuRgh3YbIZ/cBzFheWp/gUPOg
	 3Mh4vTFFfmqenQpBlMkWAtFj1K41mwgJkNPC1zytV0iSgBkni6HhaLlRU5rh57C738dr7
	 HKbBtzej4aE9aR2cOeXwIlHG+9UwJRAhszjv8MR+L8CfRCwGIUjy6pkjw+YaLKqt6tla0
	 pjNWRd3IvYcUSyZx6RHYkcdQ3z2G9uEeq+gfF8wtbhFpQOVNX51doYJ6kSserQHZYFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=GopvQivV7aXkwiCw3A4lOUJsH0ptSWt4rM7+IoyYEjQ=;
	b=VbBf8sHRrkYV2XLLS21MdyLWniXcW3qTl5d93YBSgBfXaPoBFIambUhKcbQVjyVFHRyr
	 OXXuGxkZIwAwcjA14/L+uUFr/Zp9AbZoEZCoUhFr03JXzmWVAddGe4HBL9sHppp6W3qVi
	 G15pPdIXZZlHNNq9Uu/WFYybDD0zR3C5LR5yi3FTW7sPFZopCsatMY5GfvI8DkaGbNGwv
	 0lb75N61R3oswmvEep3bV25RuObAB1X7IRJXCjNJjY0wpPoSuZsQHHJNDgsPbIJO/vi6E
	 wgUdk5vKtvEXHgOi5IFc2CSS2aNQ0P2V3X+wq8VB+Rlr8r5lJbH/1TN+dr00s7EAGGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlIlTm9M;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80B3606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A80B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlIlTm9M
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso576854a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797504956; x=1798109756; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GopvQivV7aXkwiCw3A4lOUJsH0ptSWt4rM7+IoyYEjQ=;
        b=FlIlTm9MRXi6MYzZB0+v+EJprhMDrFpyQZoQmGgl7saUpzakZRYGlYlsUUre3LUvUy
         PFKO7It6kDkjlA+Tz3arGQIVTZpI9lUW4JM13PS5xAKYtI7DXEb53FiUkLlz7V720eOP
         XTLPDWlaMcZohaWtFwQFSR8S3x06WZu2v8qUpT+0978HDG1yHBo3AqCUB+l7ZeU60JaA
         BgDlkfksl4nPkL9nDCVb0V0x6X2QqqX8HfYJIszh90yE4JbljswF43n/FuPxT/iuE+u4
         FZjgmJZJ8TpcZNOaYp8BbrkmAxxHnknyhjqd41619pL2ZqfHatjVnKtfWxkmAelsj8QE
         Vxtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504956; x=1798109756;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GopvQivV7aXkwiCw3A4lOUJsH0ptSWt4rM7+IoyYEjQ=;
        b=vDO6++dmTgJWFKURD9BAeyaZj8U/s/D7KF+aMQFt4sUdptpCfv9Y+c7n7A9AX4O6iO
         ipJQamarU51NQBy5NiwPcM+ro2j0X6ARrQyMlBy4B8YMRYO9SfXyTaPPzqK8tvAoplW/
         /101wIWWOTC6ZQ8PV9W+PIt4SA5El8K6uoCIRP6Dw01TYVrcBz7xL8X4ddvQ9q5Qmtt2
         c7KFcKMCs1rRcvlOUGhJHjLxjmTK5Ub7PBSnJwX81NxmCNr7PAsO+cxCePxN6e1nLFzt
         nOx8aaoAabr/LQvpBDtUCfvspvBo8y9Gek7U9heu3Jwb31e0LKugdmzgjQOvgrAuYBTY
         dFUA==
X-Forwarded-Encrypted: i=1; AL+hErEWgzv+b+iU4Z16wj94yvfkaYxOJI1438OaF2c+9ffVcESi9TnTm6lHxNGmbic1zjS1ntlNOnSA8JtLZWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGajUL1jQ/BzS1z1mQb08rFjeOXAnheb/dvJVdlNN97rTI7CEbw
	Pq7LJ5FrNShCALBlvtN9pUMP6130FhCucsiputviLrMHL9hOQTTsPzMy6SuLTZWyDIg=
X-Gm-Gg: AZFdTZefAJo8KfZ3yN/01CuBW9+F8SDY1G4HFmo8I7NQ36sO8XbiZptwTj8+tWaGw5R
	P6S1pV7xDuUM3rCjo46E/Sh5aQYLn6LY/nSZHG9+t/MyNrSzffGYzXclcmX3WEseNkTtLngxFgp
	mss1rblvJGQq1VyE3thwsDic45GZBMTyJEYojJ4rXefU2akXI6rPCFHP0i9IUBje3bNF4dS9BZQ
	hVvtw5+4Y937r4Xyp/Eejdnmmqd++Iph3dEHv/XXKaOEZHApxOTH8ZIm/79oiJDk3/XyTTCT7hJ
	6CxhW1w1XwH9cY2GTsR6o1HiQI1QGooMSeXpLAO+0JOlMBxaC6NkxxMi1Ks7+kU/dKWD051AHpD
	4bdCdvBX83xbDVbRr4EX7LUCZ+cn/zgQ86vwjRyTkOTfHAOFMuRYY7Yxy2Yw0nB1pzs489UBViv
	G5tS4KqubPDsv1Di4xpB/LTz3S0bS1uCVUMYUImhAE7QORkzd8rHb97L9/mjlYygB24DgjsakP0
	UIeBv+7+5mGkK+jNJyrB+Q6HOyaPnFlFNg9Rr9pC1mXbYjsXsL5gLINL71pJf9cfzzTQ9ekFBSg
	pq7xN4lTsC9OsvkoNnQvnmCZ/PTcVbcSZ1rFcErvrPebRMLzWAUih2YWzsBt3oiweYBPloWYk1x
	JmBdQSzFs6BydXmMj718//6owL5D6SzEQ29Wolic=
X-Received: by 2002:a05:6402:5d3:b0:6c7:56ba:4bae with SMTP id 4fb4d7f45d1cf-6cb354834d8mr850029a12.29.1797504956020;
        Thu, 17 Dec 2026 02:55:56 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm559422a12.11.2026.12.17.02.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:55:55 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v3 0/2] mfd: sec: regmap cache fixes for s2mpg1x
Date: Thu, 17 Dec 2026 10:55:46 +0000
Message-Id: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIALK/I2sC/3WMQQ7CIBBFr9LM2jF0VIiuvIfpAmFoJ9HSgCGah
 ruL3bt8/+e9FTIn4QyXboXERbLEucFh14Gb7Dwyim8MpEj31GvM7NC65YlB3pzRmPNds/LuxB6
 atCTejubchsaT5FdMn61f6Lf+TRVChTqQ8vroORh7fchsU9zHNMJQa/0C2JCMba0AAAA=
X-Change-ID: 20261216-sec-acpm-fixes-779b6e0dc5ed
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Fix two regmap cache issues in the Samsung S2MPG10/S2MPG11 ACPM MFD
driver found while developing the S2MPG10/S2MPG11 power meter driver:

  * Mark METER_CTRL2 as volatile so regmap does not cache the
    self-clearing ASYNC_RD and ONESHOT_RD bits.
  * Switch all seven s2mpg1x regmaps from REGCACHE_FLAT to
    REGCACHE_FLAT_S (and drop .num_reg_defaults_raw) so failed ACPM
    writes invalidate the cached entry instead of poisoning it, and
    unreadable register gaps return -ENOENT instead of warning and
    returning 0 in debugfs.

Both patches carry Fixes: tags and Cc: stable@vger.kernel.org.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- Collect Reviewed-by (Peter Griffin) on both patches.
- mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps: qualify Cc: stable
  with `# v6.19+`, since REGCACHE_FLAT_S was introduced in v6.19 while
  S2MPG10 support dates back to v6.16 (Sashiko).
- Link to v2: https://lore.kernel.org/r/20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org

Changes in v2:
- Split out from v1 of the S2MPG10/S2MPG11 power meter series into a
  standalone MFD fix series.
- Add patch switching all seven s2mpg1x regmaps to REGCACHE_FLAT_S and
  dropping .num_reg_defaults_raw.
- Link to v1: https://lore.kernel.org/r/20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org

---
André Draszik (2):
      mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
      mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps

 drivers/mfd/sec-acpm.c | 39 +++++++++++++++++++++------------------
 1 file changed, 21 insertions(+), 18 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-sec-acpm-fixes-779b6e0dc5ed

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

