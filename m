Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506118;
	b=mWiY2CHtIkwWVcKg1gypJctdbeg0qFtW5TnmvPpNcyr9bEURRYpsxFffVDF6CnfyUr7N
	 E5nGpCDbf9AfhK3VyBg2vxmZgdtorDDKEyQpomII0uP5MlnUrNP+QJ+S4QELduMgK5OS0
	 9txVTmhvr7IQq0o/EXwj4bxYMKS6LTM04rZGL42VXoEa1+yX7oRA7mXJfwAlk7k/ibvRl
	 +zHm/jgjgeReOUQ5F+OY94I38tFWKFGhXmk5cPOTeYqi/XT8R8F/qQlQUOr9PbLjrXgTd
	 swmrqmzIAAXQYv3UdJ+avfKpOoOFhzYMYorcQ+/au/GUoMs0rMiPgGd6fVYAvvZNnZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=p0aVlRTrtkJhpnt4uFc46A7LjY9S7pd3dv2PbUc0j8k=;
	b=l+liOaPuiFUj6YNAheJfFi2AMLLkaotVtmmeYjR1s+/ReE4lfjgn5eleQ5uZs7ArOhg1
	 6ERpU85Cf4eiCIqMG6vPATliZOihg50HgT9Ra/yz3Na3weS357m/GIq84QO1HZ8byxCk2
	 cKFW+WcI/ZYAzbNAnA6eQPWcVnKjoWJ4w2R7aO+kvycGSFFFw1rBpl0ac7i3+lbTTaEqC
	 vgjblLydUIFxhCohM3Q9ybv/MJ08GV96cri4Qo0waJmgq2CIZqDhCxzyYL8/9ZD77hgSd
	 l9HgnUYAfJa3H9dUr6j3uEsIFqe3iSHdZ3ExthFxD5fQvJ1zVaayklONpeestAe4VYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyBfTQkC;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C488E60A261A
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C488E60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyBfTQkC
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71dfc4c7511so4955049eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506116; x=1799110916; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0aVlRTrtkJhpnt4uFc46A7LjY9S7pd3dv2PbUc0j8k=;
        b=CyBfTQkC09YsqlizhfJH0p9ImCVg+WJTdQUiMYv8fQ4MkX53qzzw5fWA6GNv/g0jnI
         qZzJC0IdCgGhaBQtqZ5XPpunDVU5NdkOlvWL1CERyD2IHfdqYGZ5f7XbJBewt4EaekDV
         yMWuE+dW1azp8iZOgiNBpB1uWjc3tmq6wvwRtoe2aAU0duPkFzY2IJIBhTMDbfa65WHg
         GpUw0olSN8y4OSgV/eBGXbDC18Imt6ovvf+VF9gwWIaEZbQ0+0SLS25AjqbnL1srGDhK
         Pv44SdRyl5coIJOpXlZHH+p7bFYAOBmOWcwfLpIu/eaBBMIWRGIeIkU0AQvLAvFF2WPE
         dbGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506116; x=1799110916;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0aVlRTrtkJhpnt4uFc46A7LjY9S7pd3dv2PbUc0j8k=;
        b=ST6Hdb0VEqIYQHkW2uS+0BdpqxLzFSIeGXD7Lk3EptWSTW5sIXmeMoaR3SN3u4IlCf
         mesv7QfvksscECCuaD0Ed7YR70K8/NKzjNfE+ivzxMDQxjlgfG92vJNu2LQIkygRerUh
         ZX7IbZBtR78M5I8lko85Z6aWY0Cgqi6WBGf3vN8opSLKgz4Ky/dfZR6WNrY4qvRf3rSM
         YHUKNJiXMWe/RIPFNTIFukelSgccySoSka3T+RLgArgRtLn2KFe7QuLx0/BcRdxA6txp
         Uj3k0Sdsh1CbWXgauAmBl8zJ6QSSvyq4N/3Vvtq81Mtk2Sw69Pg/MYXXKV4OXAwzb2AW
         r6aA==
X-Forwarded-Encrypted: i=1; AL+hErFyHtv796UT0Wl7kK6LpfZN6QfvHTfLSru2qTyu/SZhPulU7S+2h+3PlPqU+mRFDkbJdaT7f3SyO0Sm+io=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPUPHTLolTx4Xve66qQld3RJfEPfj86QSL54vNBIbIJaW07mxs
	4y72hqVh3JNuafik92+x7kE/AZPaggJewiW0KO+b/sCrSxv+79YvMK6C
X-Gm-Gg: AZFdTZdzKeg9ejxu3twojmuEnxQnDGU5jZkAU70XBtMaQ1kT3ddPaxrxUryQAbnNW+k
	d1jbRYlHkYRoZkgjwMonY6Dpl5D9MszqAuHSr2Cvu5KaG44QWBIyQUF/OTtnDPiCFv4BvSBvcnh
	ESu6CzMWGnkxbZH79f6RWIP6RyGm81WsfCgwzarDibA7gycqBDfhTNPs2AIZe2Prkd6dtTHdRP3
	O2Dl/fm/PeUD3SkPwujNOD4vLauybVAqiwT3OgFBzoudMpHQORSK0WHMhum10Y5zRck/I2Fxcwy
	JUf+cTsY3l9fPr6737e05ms4J3lroWqY+/hhFfk23u6aY6+fyQOvY0yeJvJqowKSif3a7gRH6tx
	RhZxUBqCt0cZEDLDOShEfps2Ot7V7jfP1S31c5k3gkinRHxuXDEGvyx4PFZm2JWWwEbKvT7UnGA
	HYeYSSnTzF4/chv56KESnWAI1RtHogheqrOaPlc8ioQjimH+YGNuwRZ79mVFDLKfARXQ4OlSgHH
	c5UTMR7B63VAnXGfdsdr9xYzyPimssj3GnOQiPQbOhkQ9/xuiRHpnsdP1Wv+tA1VO+4Cyuc/qfu
	u0mt5CmbutzoaFCX6GYvNVf1vm4KFrh7dIWuQjLeAHeTrnNysKh1hJ7tfBaZCpuA/Vc9GjphhT1
	4QeP5bM8+dj1RsJxRHrwXPRSTa+9UK1IE3nDgJLHez/bcgLKCIpwLgXlCqtTMF7IjZQfF/39hfq
	uho06fdOAK47Q9XoQ2yID0CZOMTg8r14qAkLIkToR4F8qCKIH2SWx9LVRUpIi32wh4wriFRdW3Z
	ERF
X-Received: by 2002:a05:6820:624:b0:71c:562c:51a7 with SMTP id 006d021491bc7-73abcd628c0mr13041685eaf.5.1798506115767;
        Mon, 28 Dec 2026 17:01:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:25 -0700
Subject: [PATCH v6 18/25] clk: Deliver completion notifications even after
 a callback error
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-18-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>
X-Mailer: b4 0.17-dev

When one POST callback fails, later subscribers on that clock can
miss the notification and keep a lock held or a temporary divider
installed. For example, adf4377_freq_change() can return a stopping
result when reinitialization fails.

A callback can veto PRE, but the result of the change is already
decided by the time POST or ABORT runs. Deliver those events to all
callbacks on every handle, even if one returns a stopping result.

Completion remains synchronous under the clock prepare lock so that
all subscribers finish their cleanup before the change returns. This
can increase the lock hold time when a failing callback is followed
by slow hardware callbacks. For example, each ADF4377 reset poll has
a nominal 20 ms timeout, so several failing devices on one clock can
accumulate those waits. Skipping later completions would leave their
state out of sync with the clock; each callback must bound its own
waits.

Fixes: b2476490ef11 ("clk: introduce the common clock framework")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
---
 drivers/clk/clk.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 305119655933..69872f2f9bf3 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1951,9 +1951,10 @@ EXPORT_SYMBOL_GPL(clk_notifier_complete);
  * Triggers a notifier call chain on the clk rate-change notification
  * for 'clk'.  Passes a pointer to the struct clk and the previous
  * and current rates to the notifier callback.  Intended to be called by
- * internal clock code only.  Returns NOTIFY_DONE from the last driver
- * called if all went well, or NOTIFY_STOP or NOTIFY_BAD immediately if
- * a driver returns that.
+ * internal clock code only. Only PRE can be vetoed. On completion every
+ * callback must have the opportunity to release its preparation.
+ *
+ * Return: The last PRE result, or NOTIFY_DONE for completion events.
  */
 static int __clk_notify(struct clk_core *core, unsigned long msg,
 		unsigned long old_rate, unsigned long new_rate)
@@ -1969,6 +1970,11 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
 	list_for_each_entry(cn, &clk_notifier_list, node) {
 		if (cn->clk->core == core) {
 			cnd.clk = cn->clk;
+			if (msg != PRE_RATE_CHANGE) {
+				srcu_notifier_call_chain_all(&cn->notifier_head, msg, &cnd);
+				continue;
+			}
+
 			ret = srcu_notifier_call_chain(&cn->notifier_head, msg,
 					&cnd);
 			if (ret & NOTIFY_STOP_MASK)

-- 
2.53.0

