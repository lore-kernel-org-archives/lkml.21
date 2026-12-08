Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747579;
	b=qXpoxhWQY1PXu5tm9REhb7+ADsD6F3ctSy5JMs1OPJ7w2xNgW7I3+6JMyEOObyE4wtV8
	 /qvjygOfq8/SSlnnrNdGx+frpa8dofaqaKJHXiF5gM4YMF61CzcGHSu3u/UTOf/6p9j8g
	 7BjzLt+a7vkxMWH5EE93QH0cP6S7pREBzmcc6Qqq6jrLUWMivIZ8IEToxwuhr6QPrBWSV
	 DC9ZaOSuoTReBXVA93ub246Kt75RIc43XJa1qASHZ4tnvLCkinsTbER9pc7/yfJV6LkpN
	 cViNoTR3BcfAXX3a9P9aY91M1Sk3yLmYpZRI2U3rwXuBtM8SWVPztj+2D0RZTMSgWIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lJrX3NM6TLqSyXq+uCrKrSTeN0ojFaO3xJLz/AkIWRY=;
	b=iSQMCTbRltB/18gwa6ZCLWcOomDZfWOTcSFdj7FwrEoRcpmM/1tk6oPiuDY/Gwkg/rGp
	 eIPAL8INUwSPgEvNc9bOyhYhOt0a7Zj3e/n5ODIFLpQXz6KU90zSi7iDV4lW+HqRkyaiO
	 kTGZqqc2yhJp46H1AURJHhauwsgT2dwgQTiskr61KTn73LkqTr50grVaEQUbI8OEy2K+O
	 k76kbxW4khmhAsNjER15mKs1WmGiAYu9xXpX2nj6wlr3akrIBoF3K2kB4Anhr3ra0GmT9
	 gQss2yF10EsSno3JGUcTmp7m91+EZlTJAwoqgKkd7l7tA+9NnL6/mDLqLr1QE6cIHHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyFXZ3FJ;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F89606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyFXZ3FJ
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5141a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747578; x=1797352378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lJrX3NM6TLqSyXq+uCrKrSTeN0ojFaO3xJLz/AkIWRY=;
        b=RyFXZ3FJBI1DqFUxWTDponr/AKFgcBw5CJuwrUt/lmQkGOeG+WfRUbox1zEFv8YqBC
         ITW9ueu3HZuEabACehzahy9XBNE7k6VX/RGf79ub1aT+sUEgtMXHIkQzxvHFjIrGkRm9
         y5Zg6k+i8f8CUkkkNfKeuel45fWpREqLXT8AOsiitt9r9OKWs7k83KoemX/SNX6HYjBh
         zF1QbG2PxhhIIvYa6rINz0uQVBNQrf3kTCo0F0yyfYZML8sQzw8o84zrSrgiQw5rjmZ5
         Hc9ZdSPnWOvWaFeTY0SnGHiZiDu4mNSmUeU99EauXhorHDFBDz1bMzgqFoLJ/wy1Xh2V
         SiRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747578; x=1797352378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lJrX3NM6TLqSyXq+uCrKrSTeN0ojFaO3xJLz/AkIWRY=;
        b=nqmNLoWa/6Mk0i5Nk6CBk+H6k7eeuQU1LbHG2TTz3PSViqa2w/WndZV46Rsy0AaIvs
         nHP7VZSepBb7A2CneawS7Tipa+9cUEc1LCc9+o9gXMVRdYFKGgSra1TWD2Uw16mk6zyZ
         fAiWPA0udVhaN817D3OqHhBYToZCEcucqdWymR2g2t4jbLQQy/HFpusOMGCp7xKepld6
         Gt87ZYOWX/wO9GR7BaetbbR8vzX0nDtp/seHKCYX3ac2KW3iiiak+ibHhQb3D4WYJ2uU
         AioKCWVOn+4EGVp3N4JQiwM04EeS/l6X2mz+8jKYxTkI0LpWeJ5hhl7KPNxgEAZMJ4/q
         8eVA==
X-Forwarded-Encrypted: i=1; AL+hErH5hLREpWKqBxFRfhMLXbZUb3ly8PkeMDiyO7PslmpNHFtnsXvPBcx2UiNnmidu1bBHQbSTHwu74fz5lC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uESimAODHhytnRKL8o988vuN41i8+zgvxD8y3uJMJl7FnTylBU2
	HGRPug6+tvDTJmgwkhj+5/mA1Ji8eFzegsnocEXZBaWra9x7cjdsrx/+
X-Gm-Gg: AZFdTZc4r59Qf9719tzm5/siouJBUtACgEeR3U+shMg4BQblk/Jvm12JjVvhBrUqlwS
	NqiBloBGLYa6RMCCwzKB9JXYa9u7msuUxTNL0/Jud0JSxSLgPcMPofkLVuVZoQpiEYnD4xbwZrW
	6Y7ZZkSklNylEe6oi1KIxPrjYQgMFFpyZQnOKw+C0sIOTBkx4a6kU2GJaA0cqwTUNEef93DMkpA
	dKcNYZb8TWPZCj/Kl9a2t9q9z6h9IJMZs7+ZOA6rW0/KNt4tdwrlQOl1YJQxTzAJ17BCzErIlL4
	CRvl9BIcIs0XfVnxfZgf46MFZ8YkLd1Rvl75HI2V/ElHgx9RK0fOk/DnAaTjUTXUs4L9aKhjlXd
	4gsKUcP5dRYtG7oYFxfy8jUcyq4PZrZMLvUUi7e4lrlQn1KiS6QavcFnELXFtaEccCfq5aQcfUB
	pdYZ8e/kvXjC0/3mlBk+L44j4aM99t9hjStIVI9Osspa6fowyXI0biYM9/YIKJQwO5V4/tu/c/T
	3vFJkRtGKIRGaXWxz5EzE2AYDGyQ3d/AcPnqX1k0pJOHjoXGV69+RlX1DS79ShoMdsOJQERluNM
	tHAQBJ7vOzXV6BnYRCq7xdCG/cnNJXQqLNqCWUVLtiXIBf+kq+b9s7wGGqQZsen7zGXDqw==
X-Received: by 2002:a17:90b:2d8d:b0:3ad:4a8b:c6fd with SMTP id 98e67ed59e1d1-3b86f39c677mr90161a91.28.1796747578240;
        Tue, 08 Dec 2026 08:32:58 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f7e1ea3sm2036779a91.3.2026.12.08.08.32.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:32:57 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 1/2] net: sfp: disable state-machine work before releasing GPIOs
Date: Wed,  9 Dec 2026 00:32:28 +0800
Message-ID: <20261208163229.47942-2-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208163229.47942-1-enderaoelyther@gmail.com>
References: <20261208163229.47942-1-enderaoelyther@gmail.com>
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

On driver unbind, sfp_remove() sends SFP_E_REMOVE, but a socket with
need_poll set keeps polling. Devres releases the GPIO descriptors before
it runs sfp_cleanup(). A poll in that interval can read a GPIO the
driver has already released.

At shutdown, sfp_shutdown() frees the IRQs and cancels poll before
timeout. It leaves the module state machine active and does not drain
hwmon_probe. A running timeout can queue poll again or start hwmon work
that runs after shutdown.

If probe fails after module insertion has advanced beyond T_SERIAL, a
running timeout can also requeue poll or hwmon_probe after sfp_cleanup()
has cancelled them. Either can then run after sfp_cleanup() frees
struct sfp. Only an allocation failure can fail probe that late.

Register a devres action after acquiring the GPIOs and before requesting
the IRQs. This stops work after IRQ teardown while the GPIOs still
belong to the driver. Disable and drain timeout, then poll, before
stopping hwmon work. Use the same helper at shutdown.

Found by an AI code review agent; not seen on real hardware. Tested
only in QEMU with a mock SFP and two test-only hooks: one holds the
timeout work while it runs, the other fails sfp_register_socket().
Probe unwind no longer triggered KASAN and polling stopped at shutdown.
No kselftests were run.

Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
v2:
  - retarget to net-next, drop the Fixes: and Cc: stable tags (Andrew Lunn)
  - describe the trigger conditions and the test hooks
v1: https://lore.kernel.org/netdev/20261208040011.12500-2-enderaoelyther@gmail.com/

 drivers/net/phy/sfp.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index 915156743701..d8685de8e236 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -3281,14 +3281,20 @@ static struct sfp *sfp_alloc(struct device *dev)
 	return sfp;
 }
 
-static void sfp_cleanup(void *data)
+static void sfp_stop_work(void *data)
 {
 	struct sfp *sfp = data;
 
+	/* Timeout and polling can queue each other. */
+	disable_delayed_work_sync(&sfp->timeout);
+	disable_delayed_work_sync(&sfp->poll);
 	sfp_hwmon_exit(sfp);
+}
+
+static void sfp_cleanup(void *data)
+{
+	struct sfp *sfp = data;
 
-	cancel_delayed_work_sync(&sfp->poll);
-	cancel_delayed_work_sync(&sfp->timeout);
 	if (sfp->i2c_mii) {
 		mdiobus_unregister(sfp->i2c_mii);
 		mdiobus_free(sfp->i2c_mii);
@@ -3359,6 +3365,11 @@ static int sfp_probe(struct platform_device *pdev)
 				return PTR_ERR(sfp->gpio[i]);
 		}
 
+	/* Stop work after IRQ teardown, before releasing the GPIOs. */
+	err = devm_add_action_or_reset(sfp->dev, sfp_stop_work, sfp);
+	if (err < 0)
+		return err;
+
 	sfp->state_hw_mask = SFP_F_PRESENT;
 	sfp->state_hw_drive = SFP_F_TX_DISABLE;
 
@@ -3502,8 +3513,7 @@ static void sfp_shutdown(struct platform_device *pdev)
 		devm_free_irq(sfp->dev, sfp->gpio_irq[i], sfp);
 	}
 
-	cancel_delayed_work_sync(&sfp->poll);
-	cancel_delayed_work_sync(&sfp->timeout);
+	sfp_stop_work(sfp);
 }
 
 static struct platform_driver sfp_driver = {
-- 
2.56.1

