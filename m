Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184905;
	b=zieXVtLwq7jXEPGLvPMYZryEgwwV5YF7PO/RxFp64cmTiPbuv27IJ81Rc8kabaconvSg
	 bBvglIiifJBd+YcjWbxq9LBD0pFMTn6ywrQAJqCBwfTsY5ZTN2rBvMiR+EhP7XK1O5H4i
	 wtljBwbM7GlTHWXuFnmlZhsXLGRzPwZzg3JZbMKEYbKEaaaR9XHV1acHaZgO1fVGbUhJF
	 E59YLhTLZJQpu94SVCpEib4xwS04eKXpb1j6bLv/2Zy01CBDohJOXurVKRKhAg9r/2XTH
	 bBIHcUN3FNoH85o/u6f6XLAMqB7x+NVbvkhE873F3kvUNvY5PPByesNHMsY5l9SrfaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blnOMPuuKQcAazNsC5Ot1NCzL9N0ydKiWGH6yLemJwo=;
	b=OtmvaIm11WzlbUmpzklX3ZrjmU21C800k/IPRbfNQ0eaT3PftX4k2WLGMEe66GTmTaUA
	 A0WT4+ZtmP9Qhi8EQUNeuk0+C7NVu7l2krcOYQOsxfXWDCh6RCihft8bTg1Sk+KWRAP5g
	 BONViomU3dEQO12FAEprdCwsVDBU3YJd/fynxfEb4n54DYYWVHwcDtUvgKcOmDEnxWVcl
	 3Egz7GBoSegU9Gc7IP4dUzFIv+5lVPvcgddXk/KTu3jBGa/8wPSVjDXW+QFwQoAFTzBtd
	 opYJBpEPLzcmQUipga6BoEnS3QQ3JHo5vPVVwIfwiCkz7LbSQhP2oZWqVLisaVw+GYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfu1siSD;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63F2606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B63F2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfu1siSD
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab58f2d41so7747503eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184904; x=1798789704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blnOMPuuKQcAazNsC5Ot1NCzL9N0ydKiWGH6yLemJwo=;
        b=hfu1siSDSz5oNyAVU6v41Ynp6sx0dkRH0plBKZwGgI6e67ShWpaK7Os/pcYEDKs5NM
         590EOv7gzyR50iQsKYQd1tdt/slbkRbIGfFd0YA6onkr9Ch9DGUM9DkaTTwr+HzylKGr
         FCmimvnded7YbwmPQV2FM89b++CAvkWZVFl2n3TeQWcS1iVf1ieMcGuWGvYYK9WTHOXk
         Hejff/Ce5WNibcMTWGNC0/+3BzxIrsrCoiVIPztgANW7mYesyJfh7mkZLNAO5Zs4QXuj
         MImN9gJ/vSwrwgyKSIza0VzyU2zC8havrJV5d3mV9NnpQCe6F8rBRD6X8xAyixg9beb0
         aaHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184904; x=1798789704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blnOMPuuKQcAazNsC5Ot1NCzL9N0ydKiWGH6yLemJwo=;
        b=Ep//cs9nPbPmznThJDsXUxR7z/Ltdho2S60oGm77eQJFvyLFOTaCsZb0R8xugv+LD5
         tO1UtmD+N+0rczH1Ts6F+irKyN8Svjnts+EOs5D986HYyLsC+qpQZ9GwRm8iWY+Ax69A
         g4wh1i3Cyzd4lc9NyDJT7yOup9XyUIR5ynoL1h4uronb9J5Wvd6Nilskb0YUoXkxRqbb
         kzLITQjXfpuKNgdw99DUJDdv014iUDnDZRBKVRnPVkVg7dXEEFSxVDjB76JgJf9fBjqp
         ppec16Kq17AUJMmZgbAInu0ykLZuUJQ5BNLftisG8Zt/WMiylv87y4gC8+pAe4WqEtnd
         HC9A==
X-Forwarded-Encrypted: i=1; AL+hErG9cBCY77nhHneg02v8oFTkUhpRWide73Wy4Z+PEIc7e8rXrLh7FTgLP6Icv1RDOlvRngdpdE4QZQh4ShU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0oOXWhFbqhiA+BF6lgc+TB654LpCGvSTJM7Aa/qtM4Irx8ZFq
	CnxpXbe4CWb8lnlRkehlH/BpC22e0YFJEzZj7m2yn97qE1AiQJuinouS
X-Gm-Gg: AZFdTZcH9Zh3tO+9OQxuQMYEVFuDseQ+vCENikMqngfIq74cAq3cPEq+Cf4LUf3+THl
	9m9uptpAT6dGoZl8vc7XfSjtno4zwvxCd4WLuOeQhEcZbxv0xa/PWuA0EbFJyLEaxY/Drgc6e0m
	fuCf4oaAbo5vVv706G9Tio+WIfWJ2OEqN1Zk2XyEPtwolYGRmg5Qw04wsAPyiOzeFDGDDiwj1s7
	jRMKDXF7lXd1xSCqmiUm1ccYySdVdyhwGRnMU0OPZgIM+cEVzOGJYOKcc84yjxzfMQVivXXlCwo
	2fTQpD6u+dz2nIDSngfpkOoN7idhzro1KHFJUNbWzqzHq2tXPPpFfekGfcMij6QCmDRmgF8R9hK
	VM3f0GH50cHnizuK74mgzbOsA9KywQby345E/fJyqkiXCc36MVmBsO3+3GPAi1szXmKLfLjglqi
	2HP7YmALtM0NzWnqR2lPVuSjsVOWfroJNnnGwnutTw8FN8RDDqLC673NcPOXkzHYQv2kzaRucsK
	P0wXH9v0/rC+0u2h/o8zo3Ln3DRQlhp6ynnAKkOuaJzr6z+FkIGlhutGGiL6tQV31YT+qhSw8FG
	RoMQxL2FfdHICUBDwd2a8457adFjS3m0XY2zenJe6tqyJg==
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr15435016eec.29.1798184903846;
        Thu, 24 Dec 2026 23:48:23 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:23 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@xs4all.nl>
Cc: Alain Volmat <alain.volmat@foss.st.com>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 7/7] media: cadence: csi2rx: power off on remove
Date: Fri, 25 Dec 2026 14:47:49 +0700
Message-Id: <20261225074749.299670-8-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225074749.299670-1-congnt264@gmail.com>
References: <20261225074749.299670-1-congnt264@gmail.com>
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

csi2rx_remove() disables runtime PM without powering the receiver off
if it is still runtime active. pm_runtime_disable() does not invoke the
runtime suspend callback, so the clocks enabled and the resets
deasserted in csi2rx_runtime_resume() can stay that way after the driver
is removed.

If the device is not already runtime suspended, call
csi2rx_runtime_suspend() and mark the runtime PM state as suspended.

Fixes: c85d3d5362a8 ("media: cadence: csi2rx: Support runtime PM")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/cadence/cdns-csi2rx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/cadence/cdns-csi2rx.c b/drivers/media/platform/cadence/cdns-csi2rx.c
index 733ee3da8333..e575ecd4bf8f 100644
--- a/drivers/media/platform/cadence/cdns-csi2rx.c
+++ b/drivers/media/platform/cadence/cdns-csi2rx.c
@@ -1092,6 +1092,12 @@ static void csi2rx_remove(struct platform_device *pdev)
 	v4l2_subdev_cleanup(&csi2rx->subdev);
 	media_entity_cleanup(&csi2rx->subdev.entity);
 	pm_runtime_disable(csi2rx->dev);
+
+	if (!pm_runtime_status_suspended(csi2rx->dev)) {
+		csi2rx_runtime_suspend(csi2rx->dev);
+		pm_runtime_set_suspended(csi2rx->dev);
+	}
+
 	kfree(csi2rx);
 }
 
-- 
2.25.1

