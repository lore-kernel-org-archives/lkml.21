Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678454;
	b=YjroE4JahfmN+Odu7aH+mQBdHoF/QzHSRfRw52dN0TZk4QCoYn6yc8gSVkk++CD3JVm/
	 R3rbdNcVnuRrfVOZfmsmXAZ0Lpo7sQEXeii0AHfuF+kGgKSsPu/VyyTZoDNvZLBGM5luc
	 BCzRpMSo/Es8B0vCUgt+iy3XwGUAnJaB/mErWZ5CgtZEfD0fPde9f0Pe+FO/zyoXc6xNK
	 zBZe0/bEZUHMivrz5pCNlnuO0eceZu3GU+9bSbjVE6QcuiWuzZgcUNoa94W+T2tQOLlQ5
	 kP+7JAFauTlWF+rJblu8XvH9uXpMglw3f8Bo/gpeoz7eoU+v6j9y3Z9Ldb2ThcR0XAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AyN84GnZ998ICz3I84TxqPIwwhfx0RkdVlQrBOBxvTE=;
	b=MBMRrrmvpCuYueHnFZCPODQdUjTEuaCvu47uRwwlYQRxwIhnjOReLF9dskSKzc+EJPy9
	 uqPKf2f4h0C0HrxmD8WB3ht0SqbsKsnTuTuAkMRCPxs2JQLkjQgAJs38NTDindj6/yKG9
	 NFJsAayow7mJEIYwDHoL4OjlkK5XLo2K3hiiz3iAWbYBN+zixm8amfLTS48OBqM7W8euA
	 9uG00SyRD036oBmaN3AS3SOMtuUG8/+JcnENjjYDLMR13EO/4GGDy5zKO3GlyqSBs/AQv
	 Hw/PcXmjRZpeTbVcQyqt1nrkoLNQ4SZVj0MgUb58mMX/sAKIulTAqMVRTbcXIn0J+gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OkD0Y4B5;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6F6606A695
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F6F6606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OkD0Y4B5
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-592fe9ed19bso2064136b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678453; x=1799283253; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AyN84GnZ998ICz3I84TxqPIwwhfx0RkdVlQrBOBxvTE=;
        b=OkD0Y4B5ktFwPlQmTfVls35ngiDsXwKGIH0PiDrq7WLDYlQFlcLJ88x+fnUmCSaaRI
         FEaWLs9cl215H5chNXRTa9iYsImBElbBLaYLHHwmvD3aMEzJSn6z86sOXbKI4yP9oJQP
         SwqgzJ+euap3kXQPe/L+CntTUtvYlcpYiKGWZOfxgAk1H9QYCAS+bTZt6I3Q6UHq/Hng
         naAh6cLGy6n9U0PWjNfsw3ktxA8jalgCINou773NTm96XBjJGBRkR874f/rqymManceo
         exwHNb8TcUUwyyav7xAwJHXBPFk1C6blmTr7PlUTiREjhle3xhBhe1vd1cbihCY7Lvf0
         G++A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678453; x=1799283253;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AyN84GnZ998ICz3I84TxqPIwwhfx0RkdVlQrBOBxvTE=;
        b=jpWCoc6QG+z1TzFyz2CPPebnvGm0NFEtExW/9f8YelRzE0y2JQ8lbbnMW9VU2FIC0h
         erd/HKznV/DHAQc+/h94E/ulD8hOJg4R59dcVabxSl5UmRtO1kChch4Ns5j5yRKo4OPh
         qme5K95NW0MUJ/KYeqS4O77J0ei9aHqBJmy+xetefBKB4D4Q8G4NR+lba076s6xlpGu0
         yVErVlH8Vt6AqC0d0WQPKwGLz8bhXwvpswP+DmcWY+G11kGPY78qceo54G3cdSr2QIOC
         OsiCpBrDjKoqHnZs4wFXFGXMf6qb1qxEGLrMx74uptFzzK9CC376c01N7CHu9dy1D/QQ
         x4Yw==
X-Forwarded-Encrypted: i=1; AL+hErGMCFJ5eQLrAfpphmi6/ggTJ/DEVW+5LUIwl9pEanZb3a0OeP+s+GD4Qi2AldVvp36zzzbIFQG6f5zp8AE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx18yNw7zIpKpsLet4m/6ZjlZShD9RnbPX7u1uS/iikjoDZMNH
	jvIQCHjw0I3mz3PzrwzYXq0cy2BlOVrIok37MLhqTwdz7RySEuMlcasU
X-Gm-Gg: AZFdTZcnkiF8Umh5Ye+f9gS/FLuiJtCWPcNXuaeD1FqGgGbUHZrKB7kuOG8/WB+O6yN
	WoRqwU4q/z3iA/8ycAnZAUJkrtbcpQEIrWa6df29rAqgS18Fih1RKAYptL2WLnYpeSJf7BrtNFG
	rIg5DBBWjL+2Vuk1Vzc5FcSbly8yZ9bJb/Ro5yPn/5Z+TJnrnsek1A/YFk0TkoFvWJEcCeZU79d
	CB7lbPUqFWQCgEoiOYeHb3wyYsCN/OaHSEHAt3vtKScnmj0UUJdgcHAdNEek2WbsKOMi286V5Bx
	L/r9Nzu0cDO4UKKNJPiQmUVrTcmY2KON+VibaXkZotrMi/k17wr1H8bhHY5f3n8MTTzo5UG7a56
	sivVxOeRM85GN20zdolM4HjqIIIqHdZsRhZKDlEivOcb+VUl91SObbNHVu5BqNcZb+uf0mptqg6
	BKbb1e4JHr6reFsA2NRtHu54KbnrfgGVS15jo+bzHHnX+6ovgM79DlcXwEutxFPo0QpmkbeVhTZ
	tXvHKdlKMHsahXuIq12JSK9Dm6KwornNp0q98mLhroz3Jl1gOxorzXpSF3RHKzhCqzqu394tZGd
	ErPxmAxRqDWyrAxz1INAA8Mp6Ggr80rLdpWopExB/VmBr5gh/cVMwtYnzieHweItRCbp+rHFJ9w
	XsP3GQ0C1p7b7unCGuRabv/jlu+74n9FhWpNhu7U4XnPuwYnM+wSIpFEETBIrgmP3EKpwmINTqB
	cCRP9E1tTSpVVmwC4GEvrGI2RAvvezIl5K0CMNnb/gxc75hZOqa4MjF+GwEJO87qj7aKBhZsfSO
	NPrnEi4DJ0f7mIqB3hP/JmiTA==
X-Received: by 2002:a05:6808:4f06:b0:572:c276:47c1 with SMTP id 5614622812f47-589a3eab236mr24909497b6e.62.1798678453575;
        Wed, 30 Dec 2026 16:54:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:36 -0700
Subject: [PATCH v7 09/25] HSI: omap-ssi: Resume only ports quiesced for a
 clock change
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-9-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>
X-Mailer: b4 0.17-dev

When a functional clock change is vetoed, SSI programs the transmit
divisor for the proposed rate even though the clock kept its old rate.
If a preceding notifier stopped PRE, SSI also enables wake IRQs it
never disabled and takes ports out of their idle pin state.

Update the cached rate and port divisors on POST only. Track which
clock change put each port into its idle state, so only its completion
restores the pins and wake IRQ. A standalone POST still updates the
divisors to reflect the actual rate.

Fixes: 4bcf7414528a ("HSI: omap-ssi: add clk change support")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Sebastian Reichel <sre@kernel.org>
Cc: Pavel Machek <pavel@ucw.cz>
---
 drivers/hsi/controllers/omap_ssi.h      |  3 +++
 drivers/hsi/controllers/omap_ssi_core.c | 32 ++++++++++++++++++--------------
 2 files changed, 21 insertions(+), 14 deletions(-)

diff --git a/drivers/hsi/controllers/omap_ssi.h b/drivers/hsi/controllers/omap_ssi.h
index c72f74b5bb42..f851becdbf86 100644
--- a/drivers/hsi/controllers/omap_ssi.h
+++ b/drivers/hsi/controllers/omap_ssi.h
@@ -10,6 +10,7 @@
 #ifndef __LINUX_HSI_OMAP_SSI_H__
 #define __LINUX_HSI_OMAP_SSI_H__
 
+#include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
@@ -64,6 +65,7 @@ struct omap_ssm_ctx {
  * @errqueue_work: Delayed Work for failed messages
  * @irq: IRQ number
  * @wake_irq: IRQ number for incoming wake line (-1 if none)
+ * @fck_guard: functional clock change that quiesced this port
  * @wake_gpio: GPIO number for incoming wake line (-1 if none)
  * @flags: flags to keep track of states
  * @wk_refcount: Reference count for output wake line
@@ -89,6 +91,7 @@ struct omap_ssi_port {
 	struct delayed_work	errqueue_work;
 	unsigned int		irq;
 	int			wake_irq;
+	struct clk_notifier_guard fck_guard;
 	struct gpio_desc	*wake_gpio;
 	bool			wktest:1; /* FIXME: HACK to be removed */
 	unsigned long		flags;
diff --git a/drivers/hsi/controllers/omap_ssi_core.c b/drivers/hsi/controllers/omap_ssi_core.c
index d0269793d262..3ec1cef2e874 100644
--- a/drivers/hsi/controllers/omap_ssi_core.c
+++ b/drivers/hsi/controllers/omap_ssi_core.c
@@ -278,6 +278,9 @@ static int ssi_clk_event(struct notifier_block *nb, unsigned long event,
 			if (!omap_port)
 				continue;
 
+			if (!clk_notifier_prepare(&omap_port->fck_guard, clk_data))
+				return NOTIFY_BAD;
+
 			/* Workaround for SWBREAK + CAwake down race in CMT */
 			disable_irq(omap_port->wake_irq);
 
@@ -286,31 +289,32 @@ static int ssi_clk_event(struct notifier_block *nb, unsigned long event,
 			udelay(1); /* wait for racing frames */
 		}
 
-		break;
+		return NOTIFY_DONE;
 	case ABORT_RATE_CHANGE:
 		dev_dbg(&ssi->device, "abort rate change\n");
-		fallthrough;
+		break;
 	case POST_RATE_CHANGE:
 		dev_dbg(&ssi->device, "post rate change (%lu -> %lu)\n",
 			clk_data->old_rate, clk_data->new_rate);
 		omap_ssi->fck_rate = DIV_ROUND_CLOSEST(clk_data->new_rate, 1000); /* kHz */
+		break;
+	default:
+		return NOTIFY_DONE;
+	}
 
-		for (i = 0; i < ssi->num_ports; i++) {
-			omap_port = omap_ssi->port[i];
-
-			if (!omap_port)
-				continue;
+	for (i = 0; i < ssi->num_ports; i++) {
+		omap_port = omap_ssi->port[i];
+		if (!omap_port)
+			continue;
 
+		if (event == POST_RATE_CHANGE)
 			omap_ssi_port_update_fclk(ssi, omap_port);
 
-			/* resume ssi communication */
-			pinctrl_pm_select_default_state(omap_port->pdev);
-			enable_irq(omap_port->wake_irq);
-		}
+		if (!clk_notifier_complete(&omap_port->fck_guard, clk_data))
+			continue;
 
-		break;
-	default:
-		break;
+		pinctrl_pm_select_default_state(omap_port->pdev);
+		enable_irq(omap_port->wake_irq);
 	}
 
 	return NOTIFY_DONE;

-- 
2.53.0

