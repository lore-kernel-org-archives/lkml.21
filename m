Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577665;
	b=kK2llPHtAfr8USgirkm8NSgsFdxV8Wxl7vfaLzpBhHkVG26TwRUUpMWJkWaBUcKAWFWm
	 ZLHssytJE0VeLZhO1BiDbOok8ZWMgtYLI4xmw4OtSBqEXPGI1m4D7px6UeuN8XmSG1X27
	 eVb+6l4uW54cytaArKCiZMPYa8WeBxqOKcOf+gR0ZHy24tk8SMPqbR0gdCMbv57W9nOyP
	 Os8qN6triCrAJjDkkeIDJa4wT4pbfQXgho64mX24KVvTiGNoQaFgiCZ9WtddzEhI4syry
	 zLT7G2fh2vjfFHgIQftm3t4PIUu0aGEWpqcR2jFmu78vRRX8UisJtl3R732XdovUM/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Q5dBctb7QcRLxv1pkuKXsZ7yz/ddpijW2ntncSZfwd4=;
	b=DePIsWu9NEetS8R6izULSQrppNg5RZxisjlKIhl8Mb9Clr8S0r4AcnaUktJVgUZA2Aaq
	 ym9t/xvPwtfv6qdyauBIWnW/RbARUuGQqulf0j/nxQ81EDuS2DCuAGTvLNWSNd9KhC+Tm
	 266ORUsr1vJUeyYy09rRpW847N954PB9/wC8fR2z1/RuZksnUQmHGo/msh7s96mvANxPX
	 HhRn42WAWx6EnCm5iLXj3oUIKEpuQ1Nxo8JpenUvkHW4b3fs+l7uqgEdgq+//MCVvF5GV
	 31LSEVii0BI5HjgvHPEYfsTYdZantshl/J5zKx99Ccy2INHqTdyo8tRLjj2smx3paZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IOUaKjfs;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C2E606A333
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C2E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IOUaKjfs
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c734afb8deso2961446b6e.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577664; x=1797182464; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q5dBctb7QcRLxv1pkuKXsZ7yz/ddpijW2ntncSZfwd4=;
        b=IOUaKjfsS7sRgw79INiFoyhcrWgO769c7IKaynvo8nKiE6BE1udeTuBdOmAUk5fGAj
         oxtWH7gG5fkzDikdK4NTm4MmfN0Xyu7S4cIhYU5KDhhN8vmPQ1l9TfQh03XBH96oe7ZB
         xpXURXch/eMP9Qzg6vsgpeiMVeY7GxtKvnm2x7DeKjDSgiCVUEGP1EgLP75Pq9kDsyYX
         jDJY6N9PjFFIUkFgdACQs97dOkpwlWfXMubQapca85YbYIky1VRw7mkLIr4b4zg/x52n
         HWvIZmScdOmC/nYijG9EMc3YFSQANRukg3MOGF7JoKoEfJnRlFyyXhWel1tTw8HN5H9x
         UCXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577664; x=1797182464;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5dBctb7QcRLxv1pkuKXsZ7yz/ddpijW2ntncSZfwd4=;
        b=m5U39tM/G9hZoMTxiFTdGNWdttdMYrKhM7SehGVW6LhNg1bFsbbzkuiFeKBYq7vBbd
         RAWF7X7vGwcBfoKm6h4/Nb1t7SVcWqm8aC3ESewzIAR1VolDSaP4ko2Pz0shFeqPhNMS
         Qx9rYO5eU79+vlpNMNfZVh0axM3B5GtBJQUmJCCg7ShgDI936EIGPPnBYRu2B19/bc31
         vMsR9tAgwXDPEsjzxkqx3uA6t5kaPGq1unl57VFjJqe+i82+InujsIO6VD75HwJuKFOq
         JGSHT9rdwFT0CWvxfvfrUnXC6/BxzpS+tkMRXW4SdnoiT/91aQx/gmB3KS0nOYgBVgaE
         emuQ==
X-Forwarded-Encrypted: i=1; AL+hErEe3+dLxfMZozubHjD9AnTcMrWEUZgMSutUUM6TdriMWkz1tywBozLpxtHJk/Lbebw9Fqo/Gbx5Kd893/8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5tUOoVkMbVTKvdnuJKqqh6z4TqzquP5SOW5Y08S7hTes4xI/s
	QFyMHYgFtDuUvhIVVzT/wP/p4fhY9gdEh77S6Mh/uU/EBriRD8nQ55aTK6fYJUX3e1cGKlEPyDv
	K896Fj6AV1w==
X-Received: from iobp27-n1.prod.google.com ([2002:a05:6602:869b:10b0:9c7:6571:3e03])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:e85:b0:4f4:3790:65fd
 with SMTP id 5614622812f47-57f20740b9bmr6933129b6e.29.1796577664077; Sun, 06
 Dec 2026 09:21:04 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:52 -0800
In-Reply-To: <20261206172052.3906812-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172052.3906812-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172052.3906812-4-irogers@google.com>
Subject: [PATCH 3/3] pinctrl: bcm4908: Set .owner = THIS_MODULE in bcm4908_pinctrl_desc
From: Ian Rogers <irogers@google.com>
To: "=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?=" <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Sven Peter <sven@kernel.org>, 
	Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep the
pin controller module pinned while consumers hold pinmux reservations.

Because bcm4908_pinctrl_desc omits .owner (and bcm4908_pinctrl_probe()
copies it verbatim before calling devm_pinctrl_register()),
pctldev->owner remains NULL and try_module_get(NULL) silently succeeds
without taking a module reference. When built as a module
(CONFIG_PINCTRL_BCM4908=m), the driver can be unloaded while consumers
are actively using its pins.

Set .owner = THIS_MODULE in bcm4908_pinctrl_desc.

Fixes: f7e322d99f11 ("pinctrl: bcm: add driver for BCM4908 pinmux")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing struct
  pinctrl_desc::owner initializers across the tree in preparation for
  follow-up __must_init annotations after v7.5-rc1 lands.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/pinctrl/bcm/pinctrl-bcm4908.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/bcm/pinctrl-bcm4908.c b/drivers/pinctrl/bcm/pinctrl-bcm4908.c
index 3ccfc45f7a8d..5e822ac0621e 100644
--- a/drivers/pinctrl/bcm/pinctrl-bcm4908.c
+++ b/drivers/pinctrl/bcm/pinctrl-bcm4908.c
@@ -457,6 +457,7 @@ static const struct pinmux_ops bcm4908_pinctrl_pmxops = {
 
 static const struct pinctrl_desc bcm4908_pinctrl_desc = {
 	.name = "bcm4908-pinctrl",
+	.owner = THIS_MODULE,
 	.pctlops = &bcm4908_pinctrl_ops,
 	.pmxops = &bcm4908_pinctrl_pmxops,
 };
-- 
2.56.1.915.g69d5ec7298-goog

