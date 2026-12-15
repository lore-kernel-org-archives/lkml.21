Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370057;
	b=jV3V/15smGhGe3iVgFlbLi6NTcH3ApH4FIpvshwbYxJb7muxiKEFGrfxwK9Xh9iQjZX4
	 qO+L+FkQJ3yq+QPdt+5kl8RGlypy0hOnNsWp8m18AdzqZIqE9p5nl6vRBFEU7gGZfZuFK
	 y3+q6GXy/55KhKP5JurOiXaMxk1jxLBZJvcO9kx6car9DifhebqifFaO7vYwRryS5iP6f
	 FLkcus/b+MOnB/8o26qfbc4BezDFTjukpE6o092JcOFP89vY3kaCJIfGNXhR8PDE0jLQD
	 q4nXrQll96xztV6SFosDjQ8RCTc37vOF+tmAJqgFEFK2yqGJITfMJTpHa83cAg9WrFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370057;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=vK1Uu/g8UqPMcPoFijijjye5NveHWvT2L0NUZP0dAoE=;
	b=mFXRlkJL0J6j9nF4hUy7V8lavE4C4xbliiX7TNF73bssAkVzy84+fMjZP9e/aEKOFaVU
	 8RwIwy0to7VWkbQFpP9+C5OfyPfgjjanTrtg73X1fxo02cb0ooWDNKn0RFmRG8mcX1lcO
	 Z75wTvu7g0a2fT8zQ4ggQbWmr018YNoWhtjgeioqwYVEbvSUDSsOLc+eX0NDsBxfFLa1M
	 m3Kk7q9ZJZSQdrFuq3GPsJLjXhAOd3THM32ozjZxb+ZGBh7q/vukUQq6TPwcc3ZhUFGjp
	 tw2jej+qbEALXr2Qte+ovOvjgmx2u9I+6Om67ajMFM1YZyp6SsNRpH6CK/7W4cLZpxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ASvY+APQ;
	arc=none smtp.remote-ip=209.85.221.225
Received: from mail-vk1-f225.google.com (mail-vk1-f225.google.com [209.85.221.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AD6606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7AD6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ASvY+APQ
Received: by mail-vk1-f225.google.com with SMTP id 71dfb90a1353d-5f039516555so405562e0c.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:27:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370055; x=1797974855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vK1Uu/g8UqPMcPoFijijjye5NveHWvT2L0NUZP0dAoE=;
        b=oHmBnGdVVWTGjLzLPBic/sYN5b1LqYT6SYsiSO20/mLq35Pcfa3feMcZfMbBTqjkrg
         qrns/qT29FITs0dWEVKf+wmkXpz8jlkTRpImCNyBZpMBNt4aIjZfeCQg55QEAyQaEef/
         zA2IOtwQKx7lFztl9+cD21wn/6byNl9HDIWvMBenLvGY/eexaLiKzcjX7CoJ9UH6eKpt
         y+bb+L8ejF+xRgqebB9acIvtBV/rqMGEvLUjBEB6K0nfX2twg5SeMwU88yG6tQrYwC9r
         Q3446KjcrAIckDowg50oyrblouDxb4hg92RrBzmW+PTlv/fDt9TZWNMFD27bsEJPcC2K
         uoHQ==
X-Forwarded-Encrypted: i=1; AL+hErExLyajlg6Q4OhQOg7rOYFpRYLq2FcZdu2AZeXIo2wdxzq8vTc2lsy+JsJvgMMbzdyX7RsGlUJZJr+TU1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiyiBnFUHnV3eult+kL4hiqPWIsb5FOTqRH3bbp1dOJkQN4equ
	Z3Ekp1sPS5MJ9yY8ijpzOxP2xSTdh1kh8Ykf7DUIjVEyEbtFhLpxMDvDnM4+xYMAtlOOjjS18ye
	pLgAKfPJ2vSBW6PAbUl6WvatOrRunSYMIsE95Xx9bAgmMosdAFoZPEdWxCphAPtuuhaFjpAYBVY
	mmdK82QwK2h/68ujgR4FGfsevDf4nVkXV6MN9f8PZ0XlDN2Aarz6amDRhQup69eqgS4lueT0n/1
	rgDLtW9O0smAqbU
X-Gm-Gg: AZFdTZfrWbUpZo+e8EUwfaMpg3ENEmTmD9IEwVfiHoYNrQa7iQnweMdZbhCkRSDVOfB
	k2Ou46k3Rw8kM8SwpzFtIaGCr4GXwbQaqQLm2AWbTFnYdbZyvx+y03tnX0qr9KC4hCeX5ECvlAh
	Q6xKcDbv1tY1o4D8/e1z56QNFs+/adYYBLfYHuJN9chnLdHpZ4aowt+O46hYLJo/q2xr/3YopRk
	7VVANzu+hVni5WLkITXN95zWa21XGlKZZAQxI08FxECl1hBkl3wYFZmm8svwJJyMMKwGt1oZK6H
	hDP9RSVKaTfSzAlJ5fNDbyOgHMB6x4ZSoBBABf23jmuaAWp5aUK7PHs3esLr3IDMEwUIudi2Q0U
	q+rIUSIq8sBZrrXSIrKGNHQtvwEWw4D1WUH1fzRofEsPEO4e2I6vXVHj55bbYexZRXrLpBtnAsv
	NM4Af3hQfvTbfrxqBjFutIT0++Svbt6w==
X-Received: by 2002:a05:6122:8f88:b0:5f0:3994:6311 with SMTP id 71dfb90a1353d-5f1adcd50e5mr69948e0c.18.1797370055571;
        Tue, 15 Dec 2026 13:27:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 71dfb90a1353d-5f1a1b358f5sm48823e0c.15.2026.12.15.13.27.35
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:27:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so1268112eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797370054; x=1797974854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vK1Uu/g8UqPMcPoFijijjye5NveHWvT2L0NUZP0dAoE=;
        b=ASvY+APQZEGM12/TueiaEhm6YmvmkWImQy+aiBPR10MCNGfS2Ca3y8Iva/W41uRH5L
         exVzJfqtSop09k66PT6mK6HHohTNyr8s8Bi+lttdr0Rt2/zr5AOhJsqtEOrxZfJ3rXnE
         E1yOH0mmIGZSBpVPuZOJWX9cxFNBvNbbsbKbo=
X-Forwarded-Encrypted: i=1; AL+hErFr1z0CCRBfUVcvKYRN4k0HTd7GumM0ozTtATDdMnC5V+CPH51X8yho3z5Q3+0qie8+6Dz3uz/N9/5H3ek=@vger.kernel.org
X-Received: by 2002:a05:7022:b195:10b0:1b5:4b48:b9fb with SMTP id a92af1059eb24-1b8eaf72de1mr39788c88.5.1797370054321;
        Tue, 15 Dec 2026 13:27:34 -0800 (PST)
X-Received: by 2002:a05:7022:b195:10b0:1b5:4b48:b9fb with SMTP id a92af1059eb24-1b8eaf72de1mr39752c88.5.1797370053566;
        Tue, 15 Dec 2026 13:27:33 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm6121651c88.0.2026.12.15.13.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:27:33 -0800 (PST)
From: Kamal Dasu <kamal.dasu@broadcom.com>
To: linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Subject: [PATCH v7 3/5] mmc: cqhci: Add panic-context CQE off
Date: Tue, 15 Dec 2026 16:27:16 -0500
Message-Id: <20261215212718.4053829-4-kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215212718.4053829-1-kamal.dasu@broadcom.com>
References: <20261215212718.4053829-1-kamal.dasu@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A pstore backend that writes during a panic has to switch the command
queue engine off before it can send a request that is not a queued one,
but cqhci_off() cannot be used there. It calls the host driver's
->disable(), which takes a lock that a stopped CPU may hold, and it reads
the time to wait for the halt, which can spin forever if a stopped CPU
was updating the timekeeper. It also returns without doing anything
while the CQE is halted for recovery, which leaves it on.

Implement the optional ->cqe_panic_off() as cqhci_panic_off(). It takes
no lock and the wait for the halt is bounded by delays. A CQE that is
halted for recovery is not halted again. A host driver that has work of
its own to do can set the optional cqhci_host_ops->panic_disable(),
which must take no lock either.

Tasks may still be queued in the card when the CQE is halted. That is
recorded in mmc_host->panic_cqe_tasks, so that the caller can discard
them in the card before it leaves the command queue mode.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/host/cqhci-core.c | 44 +++++++++++++++++++++++++++++++++++
 drivers/mmc/host/cqhci.h      |  6 +++++
 2 files changed, 50 insertions(+)

diff --git a/drivers/mmc/host/cqhci-core.c b/drivers/mmc/host/cqhci-core.c
index a466cd88b043..3f21acb8e6ec 100644
--- a/drivers/mmc/host/cqhci-core.c
+++ b/drivers/mmc/host/cqhci-core.c
@@ -399,6 +399,49 @@ static void cqhci_off(struct mmc_host *mmc)
 	mmc->cqe_on = false;
 }
 
+#define CQHCI_PANIC_OFF_TRIES 1000
+
+/*
+ * Switch the CQE off in panic context, see cqhci_off(). It takes no lock and
+ * reads no time, as a stopped CPU may hold the lock or be updating the
+ * timekeeper. A host driver that has more to do than its host controller
+ * library does it in the optional ->panic_disable().
+ */
+static int cqhci_panic_off(struct mmc_host *mmc)
+{
+	struct cqhci_host *cq_host = mmc->cqe_private;
+	int i;
+
+	if (!cq_host->enabled || !mmc->cqe_on)
+		return 0;
+
+	/* Tasks that are still queued have to be discarded in the card */
+	mmc->panic_cqe_tasks = cq_host->qcnt > 0;
+
+	if (cq_host->ops->panic_disable)
+		cq_host->ops->panic_disable(mmc);
+
+	/* A CQE that is in recovery has been halted already */
+	if (!cq_host->recovery_halt) {
+		cqhci_writel(cq_host, CQHCI_HALT, CQHCI_CTL);
+
+		for (i = 0; i < CQHCI_PANIC_OFF_TRIES; i++) {
+			if (cqhci_read_ctl(cq_host) & CQHCI_HALT)
+				break;
+			udelay(1);
+		}
+		if (i == CQHCI_PANIC_OFF_TRIES)
+			return -EBUSY;
+	}
+
+	if (cq_host->ops->post_disable)
+		cq_host->ops->post_disable(mmc);
+
+	mmc->cqe_on = false;
+
+	return 0;
+}
+
 static void cqhci_disable(struct mmc_host *mmc)
 {
 	struct cqhci_host *cq_host = mmc->cqe_private;
@@ -1128,6 +1171,7 @@ static const struct mmc_cqe_ops cqhci_cqe_ops = {
 	.cqe_request = cqhci_request,
 	.cqe_post_req = cqhci_post_req,
 	.cqe_off = cqhci_off,
+	.cqe_panic_off = cqhci_panic_off,
 	.cqe_wait_for_idle = cqhci_wait_for_idle,
 	.cqe_timeout = cqhci_timeout,
 	.cqe_recovery_start = cqhci_recovery_start,
diff --git a/drivers/mmc/host/cqhci.h b/drivers/mmc/host/cqhci.h
index 8fbbc48c3f85..1070bf3075b0 100644
--- a/drivers/mmc/host/cqhci.h
+++ b/drivers/mmc/host/cqhci.h
@@ -290,6 +290,12 @@ struct cqhci_host_ops {
 				 u64 *data);
 	void (*pre_enable)(struct mmc_host *mmc);
 	void (*post_disable)(struct mmc_host *mmc);
+	/*
+	 * Optional, like ->disable() for work that is specific to the host
+	 * driver, in panic context: must take no lock, as a stopped CPU may
+	 * hold it.
+	 */
+	void (*panic_disable)(struct mmc_host *mmc);
 	void (*set_tran_desc)(struct cqhci_host *cq_host, u8 **desc,
 			      dma_addr_t addr, int len, bool end, bool dma64);
 #ifdef CONFIG_MMC_CRYPTO
-- 
2.34.1

