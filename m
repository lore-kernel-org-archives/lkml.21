Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569725;
	b=WpbGNx+lVPBNX8K+MwQ3NQdWXMOJGGm4JrumkPaFAeR66T8XfD6WYBQ1A2DCAzyxwBo5
	 Z4k5D1TE7G5Uzs5xbt3c+k03lgBUQ1v99183uMCoK0q6xClljaP3OaF89xsycRhO/i0CB
	 vpCmY5JNaOoxhOGUT2554TEtNAulh0DAfYKtGomPcuttl1vyUbEW2ntSC+qtOUxNcg7Z0
	 unuKiStC4WBI8iw2qkxaGE7O6JSQOTWYp9F1ag2eDT/HNhB+dYsSquu+JPTpbBC4DpFbI
	 3OCRWqtYZDS9rqJoTkqjmJfypD0rjpkPIVlw+D2cumqr6vp09fmYJiKH1WqKHCRfoBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/wE8jlz0qDl77cq4wvAjgXBry1vX87SdEnFmrtI5kOk=;
	b=hiHtzOr8IT3rYEEuJGFlImuLiEqrMNhPl4wgTWtE+5dL2GbV4dixT775I8gIB/EwPcqY
	 mmrVKFORkPwzaxKJcolABtIdma57LWEh9CRlY91Q1U6xU79JsQSAOsuh4pLIk9rrUPG0W
	 mHq0xLy6X6rqJ2T8ABJeZwOxVGr2vzP4tFi4jTYHuC2XTx9uEbRffsWczwolnnAkk+ENu
	 hhfmjRkYKm3TNGA7IQYlJ0YBSMElpjqfOvjy1jLdTHjurMAi+LSO93sQSxQmXNQ9PrYQ3
	 Ah/SYIJ9zR+80PJpM5rwbRRxvJyaphezHp4pU6xw/7BMscjj3cBM/VFFcWw9YpljYLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVGupjZP;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432D0606A32F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432D0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVGupjZP
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2861156c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569724; x=1797174524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/wE8jlz0qDl77cq4wvAjgXBry1vX87SdEnFmrtI5kOk=;
        b=CVGupjZP6PkkifXSi2MrEkYVM/eCVvJrcCoExuET3S1K0qQn6TEDWzX+qn+lPlaupW
         MhwAht8Ux0FCd0ure8KPkkvnryrMklRfmubFi7fBessCl+ypoqPQuK78N3s0r972w4nL
         MMuAnlKhkA8PP2jq+LHDrNrjz1rWYNMxkQudcJWBnMy7NmB6H9YtrFSVNd6S+xezCa/q
         Y+nftR+hN9IzAok/RzGfybIUWgg+uq8Szq/rdefhKuiuAzrL2tlpbzuDzy1tpAVgkpNX
         fd4b1o9cmyLElHsgotDVnV3lIeIyUrs2WryJtm1Y9dmcHs9tQGSFIqw5txxWi07DD8f9
         KMBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569724; x=1797174524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/wE8jlz0qDl77cq4wvAjgXBry1vX87SdEnFmrtI5kOk=;
        b=PCSVvSrmaL7wsTl/aylrN6UeXSPtK90Z04eClrPfXZeZG6qTUHiGTRH1Hgyr3X1E58
         UhQEQb+xOGJ4wgZcbjAvooZGxpcRGDaJJCrNRzleYod6BRJs4CNgQuyX8wp3NG2B5jvA
         j/lb6hp1Ckjjtognm6cNy/LKQLEZnAnq6m+XwqcVhgI2vd8kzAYFUWE61blt4OVOVFOx
         zve47meUNEr+XBHteiDla8jxcWL+quzJp6Paq5A7tsEuHKeY1ko6kSgLsAEYwYMctUcW
         0QAQI/orPlVis9cXdAl5Gn6RyJ3mA6NbOOl+8Gvp8v/77xb2unsDGVDl6RAlfQKrGDum
         J4rQ==
X-Forwarded-Encrypted: i=1; AL+hErH8zLWQckrfHwMxufbVICUzUIKhE3GdhzGBKTG5RW4lhvT0wGXAi251I+UK2erfoD4cLgcP5fFDmHHYq+U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9G6auXkwHzh0zOZfx4xVD6kw8j8qLbTf7zoXAyYwGrnaQKbda/
	ZLEAOjvyPdlr69GKtfwu/esEKmX4BjCV3aHDDa0bc3vA8c21Q8xTD/d+CMwxkg==
X-Gm-Gg: AZFdTZdcS5vrC3HHqNnUBkSAg9fqJk8lg3yOeWmfXRLre4Hw96wmrKRwmxvOCpFQHWz
	ckJXeH9rEcWCPXBlz2GLou/nG/X0pm5fzJU5FhEL+dHKcG54nQFJjGxusoC9XD/Dmcdhj2EJgfI
	n7IP+JW1Ngyl7csoeCV8xDnQoRI/Z04bbadhZOmK4weq8sMEygRFCppQZAWE0YGKQ9lqmQaqTsf
	+I/AgLFlXOLlOmXNHfHJ3BYx7Ep4a1wo+X8g/Wy6RnZWQRJD3yrxWOoYIbDzOXxY3WTzAusre90
	XaCIbfvKfbsCG2LjZQ96F5DGeGe8NkI5r1mtKvECRDk7WDt2OoXtfvLvFn2OL/Wj21vhoZW9/Gn
	PFYBAacXlKEDsLQYgcJjLolt1dGlSsW2I79CulpPHSUzRWGHN9yrhjkwflB3xuIIyhu13A5JIxI
	CzmnSZFuwJHrpE0M1+LScXGsZcO7TjZJYSMuuceaIfY8ohGp5B6xfY1NPHBA7yV8MxXogV8vxnq
	iughOGqpFiyQisAK1KVgphNrF/j7/i4JErPFqX6XRgXtYBPU3q2GkdsaQJfwTX/LUhx74/GKy0J
	erx/xomay5ifpw56tois01AQJ7L/1SV3Skzbxt3nbYfdyKqvdYnE8tTOnzDhnXldDtE2xLEi4yp
	lsKmt8tNpOa5pzvlcYSEmU8rNQEHI0f2VDIWhMD+TIEpj3eiUILHMriY6IDQ55aL8W+rJxk/Hqa
	Ldaw==
X-Received: by 2002:a05:701b:4589:b0:1b5:9075:232d with SMTP id a92af1059eb24-1b5d7114b45mr7521092c88.29.1796569724350;
        Sun, 06 Dec 2026 07:08:44 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm26598298c88.9.2026.12.06.07.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:08:43 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Gui-Dong Han <hanguidong02@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia-Ju Bai <baijiaju1990@gmail.com>
Subject: [PATCH v2 1/2] Input: cyapa - resume asynchronously on wake events
Date: Sun,  6 Dec 2026 23:08:35 +0800
Message-Id: <20261206150836.1589315-2-hanguidong02@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206150836.1589315-1-hanguidong02@gmail.com>
References: <20261206150836.1589315-1-hanguidong02@gmail.com>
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

During Gen5 runtime suspend and resume, cyapa_gen5_set_power_mode()
polls the PIP output queue via cyapa_empty_pip_output_data() and passes
events to cyapa_pip_event_process(). On a wake event,
pm_runtime_get_sync() waits for the device's own in-progress runtime PM
callback to finish:

  PM core sets RPM_SUSPENDING
    cyapa_runtime_suspend()
      cyapa_gen5_set_power_mode(..., CYAPA_PM_RUNTIME_SUSPEND)
        cyapa_gen5_change_power_state()
          cyapa_i2c_pip_cmd_irq_sync()
            cyapa_do_i2c_pip_cmd_polling()
              cyapa_empty_pip_output_data()
                cyapa_pip_event_process() [wake event]
                  pm_runtime_get_sync()
                    -> waits for RPM_SUSPENDING to end

The same self-wait applies to cyapa_runtime_resume() under RPM_RESUMING.

Switch to pm_runtime_get() and pm_runtime_put_autosuspend() so wake
events request a resume asynchronously without blocking the running PM
callback. Normal interrupts still run synchronous runtime PM in
cyapa_irq().

Fixes: 3cd47869431d ("Input: cyapa - fix for losing events during device power transitions")
Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
---
 drivers/input/mouse/cyapa_gen5.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/input/mouse/cyapa_gen5.c b/drivers/input/mouse/cyapa_gen5.c
index 59f6e97d5482..512db6cd4e85 100644
--- a/drivers/input/mouse/cyapa_gen5.c
+++ b/drivers/input/mouse/cyapa_gen5.c
@@ -2832,8 +2832,8 @@ static int cyapa_pip_event_process(struct cyapa *cyapa,
 		 * The time is used to execute device runtime resume
 		 * process.
 		 */
-		pm_runtime_get_sync(dev);
-		pm_runtime_put_sync_autosuspend(dev);
+		pm_runtime_get(dev);
+		pm_runtime_put_autosuspend(dev);
 		return 0;
 	} else if (report_id != PIP_TOUCH_REPORT_ID &&
 			report_id != PIP_BTN_REPORT_ID &&
-- 
2.34.1

