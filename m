Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720129;
	b=ayCGAI4uQRFaYaFgMzHnJ5C8a9tcUqVGPCwvR3u0OcPcNvBc/6AzMfnfnvGzDNSw6rNf
	 jgA6CwTy6GYVHiduuKuSciNGIf14gH6wT/7axiNpUWbEnwDah8kuLwEQqNrS9zHvcKwed
	 p09KERzer938CErcSSRS4wcosrZtCkmyxbfxKsMrukm/T4toKMg68twoVsrjwt0uiObB4
	 0lTBKXbiuBKvZ3RiyC9UP6BTOoyEo//T7dUiDURceu6tVWFNNlGKeL2PFu2yZzDzHRXq9
	 5D22sYbIiUDovRX+7JKNqR9Gb6tMW56UmeKiapGaEQ/O7742YdbY8yp7G/rAjgv67Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
	b=HSH8gcBn+7hsSZnIlS8jagVzJcVoMSO38cKom21IqecqlxEF2FuULsjFGXf0k+VK9Evy
	 MUqQTFtHCrUGqt1+ypGwl/H1qvIxw9aDkfztlTlPgMNrs1xnH9BrRCmVD0HOh1IgNns4W
	 BoWohLQKh5UyGnzIYexJzkay21MR867ohYAkILCJ70FnO2s4AUND3YxQ1om1pTgu/kY+8
	 gO9YVNUw9OTWUIHvx8tILSM/okd87o7JdAiOp2nmb9YYH2s4MMFEEFc5fGOlFBH9FkE9H
	 DCwCPEOCyIfYwQ5fYPMKiAN/KqbtBISQEfxr31vH0ozjRiFpWSKlcb+ZCPvSfR7u3dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KwZvxDUu;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C50D606A6BC
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C50D606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KwZvxDUu
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-7321702c4f9so44140eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720128; x=1798324928; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
        b=KwZvxDUur8CN0ucd49re5e8kV+y3yJNqAUyC+0Q+di2k1L6g3sggaoeOv7DRhFzcen
         mktRqoWG35Xub4khLvy4ckkb40AgHx3TwUKGGcr6e7uklCCeOk66hPQGDGJyC/Ebok5P
         JXBDFVQH0oOEqhXI7p9oDt4ga7ioO7zEsyJUY+gG2ss815AJk9Fr5O/BvH7ExfZ19cxW
         M6LCe2A3nNR9DM3Tm6/8K3QsSrftAcfuq2JdDi1OFyGMdqhe5SsmQkd0cG4jJVZl8PMt
         STbcvEy5KPlNrdIOf23DcwAGO54y75gDmnHblPrCXjLBjnBFW4vTjLLPsQ8088EUrEzL
         lXng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720128; x=1798324928;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
        b=gevT6ObYpvEap64vK+qmHQcn2wUlC2Za6Hs31K8i+4JsQ+yGWEnrEO/c/XIUksV1zf
         yMJ8bKlT65zpPS3KWuV2RZ9MREuDNiSKHJoHueBUqpkplkcs8CtenDt3mzkEZgmT7Cye
         qsPmWQlwkmKeiIQP4q7WPXXg+3UJ6IZJd4oLbbiiCCnBSPuCC8YYy5vI1MGrp9HgAs9D
         9weVxfyZ+6HbFsM5vZG+99lwll1BQB3Vn+IbrruW0xdjfwwTPvxdQE2QRjIXJNaqHQtd
         NKUjfU0CcPWgel/TUAaxVTzyeIqVArEluIMnt0plvByXiCIBrTVItbvW6CjNc1mwnpjx
         F7Lg==
X-Forwarded-Encrypted: i=1; AL+hErHKLpp++UHeV1QFOawuVGDW2mKENP/zUc+Awrt6O7ObdYnC9cI1pJRrVErp9I+cBfYPGF+5SXOS9VCxN0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGTnB5ON0S4MUqIx7tx1dCxYwHjNPuqY40pE6DiFebQb9ZkhGb
	Bf07dabwFiItz/I224/8CQ6w8AiBuJQOmk9WciQLpHBJT55ux9lFyb4A
X-Gm-Gg: AZFdTZejFT0at7mW6Dm9DDXU1UQa/1UCtyYMFkGv6loUS0QM7O+Z1AoAY4OpI0buIcd
	60r/7hkuj1VD68MgLVulWpvHxxO5Z6cOGYBDPSQdxfK2ZoXzQxdOaoBR8B70XCYPti1kCHEMpkp
	V3zrD+Lize3b1S7eFia+UWs8n5NWL8xu7FeWwYQ40J3kvHm7KCnts1+7Hd8N13Hhsx6K/miqCqz
	gXYcsXOQzT9aAK9vr5uWnezr8qbU4wL0rXm4vvPlqfVCEo2ickWHg2wsliPbffQHi5TgtFTUNcu
	oV2oehgf6saORo8H85ppIsvR9K5mUjX3ZZdUYNii7P+W1L2I4T4J10E28frsbZ42axRpOkWuzFr
	c+SNz6zNLnBtahQUZn2TNCT/0Uk+Ni2oYxXDBUmejPdXJCe7MrSpJNVpdCTivcqjoimOlTnf6kT
	h680D3ehjmP9sNv6Y/eVUMz1g7fzqgKR0ryt7ZflKd401CBCPxS/Cf2IQBi7JYShUZ4bAdyAXVo
	KRo0OdRFF5GQ8RuJnFuFvMzQ+bzQ8hzdQ1oWBcbtGy9RLNnwU/gbAfdTOiS+dUOH+KOV/fSXDui
	wx+rqtKdFA13Q1Bs0oalMGC29u4wQRwZ55D7BHBqLy7sPh6++s46DgUyQgvxd9u4Ui0AX8f1HHy
	Y726KxAiRdSlFCxBRqnXM1aWjfP92N0Eu/dnRsncSK3M2aJLqHbwVHkK285WX0wi9743oKLF+sr
	c+5IV0ZJfUC0mG0VSAMr9ixcjU4VX+phM+shpMl50e6D4FXw8e6tAZlAV6bRgtlgFTtjKWBphoX
	9I=
X-Received: by 2002:a05:6820:80e:b0:71d:a6cf:9dc9 with SMTP id 006d021491bc7-72d0022028cmr2899344eaf.4.1797720128012;
        Sat, 19 Dec 2026 14:42:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:49 -0700
Subject: [PATCH v5 18/25] clk: Deliver completion notifications even after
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-18-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

