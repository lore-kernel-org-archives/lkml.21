Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383562;
	b=BpJQw0NVpW6avETPEN/P3DG13VdPRclFlYpa+wWSerig5rd72+H3/kwRc7vpJHtqbcbR
	 0XboCAjSyRhXaJtc91KhX45zssWknqXqnnElN79ivq2fKYUk59OItM7OZAhibu9LdqdBL
	 9eTJ6vuO+yODVOY9wG3DQSPYsOmJnWoNPmx9XeCLGbtTgdFjt+hJ3RL7e6eYCKB6A808l
	 3zXUyEQLICkNB9uVoxqiTwtItVp853+q2mqOUGrJUAjighdCxg4zLnyZaJwFGDfNZtxaF
	 oFTSekt36Sslhh080aitJTZyVafGy3xf0s0uXm1792lDJLaAVced/JGt5mFqcqBecKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
	b=eK+mp1SiJGgRCBo2kZ/6W95LJ54ThT3Y00jeLhMb6Egk7O1ONWDtGlLeHixvVaELczO/
	 j39SP4wGKS42/2nHi/4olaMQo7eX5DofqVDdysdxpwYQz7HlYzNDtOmXJdCLqsxm/6cyB
	 uFSnfZeb8oFl6eqka50mBjm5QlvoLI8MwYUEzE8j7bGz7RFFmCCXJU2xGrexKQmS0tV3/
	 EhVi/7Fm4Xc/mK6cHN5rAsfx67HrRFsoUPaJ5QhWNZUrKPE7ZyenWkjPH2Vdi3FLTjj6N
	 ASx0fF6J6UajIQ0S4HKXrdBd/9PN8/5reYSS3tEZCVgyCK8desBxYpvG2AWxOkcfJYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhsahe1z;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9795D606A681
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9795D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhsahe1z
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-490d838b425so835185fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383560; x=1797988360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
        b=rhsahe1zvIxx8o+EPbwkLHlw4Iu2h5a1GgAAGIIJhxA0EFMZDBBq0+llgaXHM3Uk7K
         EpCUOjsCxTecf1f5bDV9qBlA1CTcsiUgFT8dCfsgZ33ZkzyUhRXctpzgkyML2oKyVgw8
         5bhGQ9MLiNBXP2Li1xu8uZmh7kUrZUc6Msmku2Q/zxVAKqjfJRO/Vhlf9owVWAwTTUon
         JVc5TEXLikxAW1M47MNTk41oQLaWqeoIOJrXRZMC7bfX5LE51U/7jAReTSnctPk9R/OZ
         JZ3eOr7otjMPnxwvhZmN3EromqB1cEIT/FBa+ut1UUYQqC+8MJV/rOwmr3I89EkB88yR
         856Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383560; x=1797988360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
        b=yHrCk43pZoyszRWwjqd/AbbQ7iK7vb3Z6VePGOsnQ4tGm6tO95NDfNhTRBMYu/pjNt
         xa+YY+iadMNtc0sHuMctFl9FAphnWi9nmPkp547Td1SCpnc48TNurZlYDvOQjm8AWVFa
         eANI/H2w+b6LzJwx8s9+lqdQ0wQkrpo5ZwRHi624oq+lDmxlwlWw6hbGRhFsn6no4/Pr
         7DKLPTaKn0uGtXASQm3OgNCh9S6SrmoufGZszq3G3b+MbCFTkCOdWRxITLUytR/01mEk
         NfW9YLL4NOS4LDYzEWQbd78nitCFbA3vZ4o47uBCyXDxqyhJakjtR2fqkXZHj7/YXVwL
         Nw6g==
X-Forwarded-Encrypted: i=1; AL+hErGM9Ijcf6bFyUmHODwgFitgJ9FRRZHGV2r5WeCq3MtFDoo6RuXUpfvPpmrHhyfYgRTSvnnK8a9Hf+Mqt+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5kqdiQMEchmvivVxelelqt6n6wzxg9tdRiqSjN8KthDzfR0Oq
	k33xPPoEGXTuvgHQI487pTZz2DWllxBNMs5w9mRLDTIuZGczIpniQ7X7
X-Gm-Gg: AZFdTZcE7ZPtqe62kgzQxitYcR6fTAq4OSF87szxvhVsB1mCZp3ki8OUXZA4dZ1C74A
	YQNkUbWyiZFu62MGuXA0CReyNBS3UKAfD4obJMW4Ji2NHaaCRhx6Drq1q5vCZIoF9z9eRKmnqiK
	v5HSKjyYbn6EmWTq7VL5wlh6m6Hej/LkMfm0Hxjhudhzofd1odB3OH1HnO7j1BqITjytC9qYrlk
	zeoel06BXroN2ZAAeD+7fw4YtWU0x2zxx6KunAe3934YoIqsdMj0PjlHudEJX1rs9IKOxA8/L3Y
	zAgxmOjbEgVV1liPwZRYi0iTv2tNABECikoHdtDtAqLwxv+F1oj8ffuMgsSoLrDoxBy8Y/2MNQm
	MSptuY+U0bqk1fFpWhi98VKDDZe+14EXavCdYJ9hXpIrd2JpFZXF9rS+ibzTR4+0QJxptVL0tWF
	V5EFERzq+pxNJ5nkVt7ITr8YTFWOLhq6fS4zw3m/VehFFZ0id7I0qctn2bFZigDK303MWFIp7Tz
	TzMC5teUhhla8+wjasWmmTO6VCEqQFCixkQhOYNGLc1mKMjvWxmO1LrrvpyLPP7oz/l4y4re8CT
	CxF1ITqhonify/JKG5yV7PnByYJiQY3tyOIaD8NWhf5q/Nli3qsDqph0mgx6znB7vnNDUglJ3bp
	PgEkFrnRz9E3BXTSNWkQwazsHVB/HAV5Ju0+Cc5zpz5ZeI20nUb521tEVe/y2o8uBl7juVYwZO5
	Zn+3500PIK3/0tUKf0f3Z0bH3bQJT4YuPtOjnidptEcrU0nh2oh+Dsp5Tc4Tjj1q9R81bzDZiEj
	/k=
X-Received: by 2002:a05:6871:e7c5:b0:475:a1ec:961e with SMTP id 586e51a60fabf-50922f1cdaemr767635fac.32.1797383560501;
        Tue, 15 Dec 2026 17:12:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:19 -0700
Subject: [PATCH v4 08/20] clk: tegra: Restore the power domain only after a
 prepared increase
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-8-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If PRE was skipped or failed to raise the performance state, ABORT can
still change it. In particular a nested abort can lower the state
reserved for an outstanding rate increase.

Reserve the change in PRE and remember whether the power domain was
raised. Only restore it for the matching abort. Continue to handle
a provider-reported decrease unless an enclosing change owns the state.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/tegra/clk-device.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index cef0361aaedd..43bfad350306 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -21,6 +21,8 @@
 
 struct tegra_clk_device {
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
+	bool raised_pstate;
 	struct device *dev;
 	struct clk_hw *hw;
 	struct mutex lock;
@@ -70,15 +72,27 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	mutex_lock(&clk_dev->lock);
 	switch (msg) {
 	case PRE_RATE_CHANGE:
-		if (cnd->new_rate > cnd->old_rate)
+		if (!clk_notifier_prepare(&clk_dev->clk_guard, cnd)) {
+			err = -EBUSY;
+			break;
+		}
+		clk_dev->raised_pstate = cnd->new_rate > cnd->old_rate;
+		if (clk_dev->raised_pstate) {
 			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
+			if (err)
+				clk_notifier_complete(&clk_dev->clk_guard, cnd);
+		}
 		break;
 
 	case ABORT_RATE_CHANGE:
-		err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
+		if (clk_notifier_complete(&clk_dev->clk_guard, cnd) && clk_dev->raised_pstate)
+			err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
 		break;
 
 	case POST_RATE_CHANGE:
+		clk_notifier_complete(&clk_dev->clk_guard, cnd);
+		if (clk_notifier_is_prepared(&clk_dev->clk_guard, cnd))
+			break;
 		if (cnd->new_rate < cnd->old_rate)
 			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
 		break;

-- 
2.53.0

