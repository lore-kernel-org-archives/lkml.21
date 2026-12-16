Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383548;
	b=JBQ5vrAFFeS6ZTY3ISjItOUiAJ8AgMPb7E8yQxukY/KhTZS/PYol30sZ/GIDz7iEPUNn
	 tuXVy0GF6sISPw+oCCF5P3bPY8IihZUHUQlqEd6+U7oBLccnTX7Xll59lOFXFsatnao9k
	 5WfBj9ZSQSGuh6+dpYTISTQUtrGV0aicCzGsH4xq66opm1VyYg5KqH+3vJys3lE/Nl1DO
	 al4s69aUXS8O9STodgcJqU6iqEB36IKAi6ViquZB+s+cHCiiI2EuU4cz8EbBtb9zfeHfN
	 Qs+wfdQnmY4cpXMduswAXbJLTU1NidjlDP3ltUprG22Ag/mV9HJQPD8io0i1bv95HJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
	b=iBxQZQVcCcKs2GSYlDGfRGGQIr3W6Qr7ucDMMJnNaH1RkYhqKEwADsEXPpqFOlWrUndP
	 aVV2q2T6WHiQkdKn4sqhfFl2+d83b+0vOV7dxbEvzFh/7R0jsrFAwL7j526UmXNQQwz5L
	 eiEbBbKBg12j0Nopm2n6k88mEyNftz5LPFA1X2icNnNp850PZif0rSblR+1Wwz/e4Rk/X
	 OB8YLDdX/I9pyvXhqKUOtkTmfguzOeaXz1ltJEajXYlgCEvwdtJLBMIxc9gc31sIRrisq
	 QMQLf3Me1qbjLbcP3hWhHMP59pzbI2+FU8YTXeOIXqNTo2mIGlKm2hQPqVCNZF0RTcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpqoNdAy;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7ED606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E7ED606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpqoNdAy
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57f86354295so582077b6e.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383547; x=1797988347; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=cpqoNdAyH57GdZ93/1ZUQnzB8PoJcLHfhmMvUHAhJ+gaaWERhi31SQgviypL/Mv33S
         oiAb/yHcL1gxUiZ8QE1Q4go3A3rBeopNoQUR+4/81w0Y+qpKEcwn/uuu6ETc86pCURns
         cbgH1g/qtNQQv0bYPRJIQCOCVMUPXmpXXrC9MrVbNgilbOCf0fjJg+jlkweDLMNkQg8w
         GFijZg/1y2OAAGwGijwAzWOUIDxbXaTwt0wKzHQDiB4MNoT3JUuN5Ov8G/FPAgfTZHON
         o9IguwKcq5Juu65PU1ubM4dBfTEgTutnIPsvOcDYgB0CoTsBjgr2zrsj5GjG0xA31F9Y
         NIuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383547; x=1797988347;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=1qOg//WD1alP43jb2meApbMuAv3Jasq1gNyyDT/Hp8x9chzpxQ8GDsRUqFjnMtuxER
         2z2hjXbwmckk5g/yHn2qFhV3UN1wxDM5a4KBAL4qIMZCu7BluhCxB2rZcr80AtoojZ3k
         kAnaxnmhxdQzGegqjCh6+/qnM56q8UF3vA/WxgOv6KEX9voeF9v/4H6K/8Qe1cs7ZQtB
         h6MqxwKmsO+4O05X8xF2pNkFzCA2ZU9HVc2+a+Bj8TKk2+KrYUq8GH0B0xPrjRCVsDV5
         UAQ5jRqsvP5MXnpNf9vdDPD/744M0bggFIvtiVXlWwoyHsZaUl/jHapuAQCtTD4Q957u
         1KCA==
X-Forwarded-Encrypted: i=1; AL+hErFUTRhmRxQCxfMIqCu0mHXRDiU0187ZXtORS/tv87ss6UvqST5vrY35OBUwpzrBdzEQ1ieo7s/Egve2hBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXIur0p2e3YA9I1YXBT3dvexi2RFLLKNmMzYSHy91+T5JBdgiQ
	6+oT8vnaayESKlopOyKLpKbg50WvViWUL9LRxI9Juz7ZLIEIV1+8YNEZ
X-Gm-Gg: AZFdTZe95Dwhho9yLTgCPZHL9Q/h+R2scftklhFB24uKZZz+Hp8BztOLToY9OWAQ0fT
	MuTI4mQBCecTD/Uza/jVXQF+Dlo38SGLMTQZ52z11b7uO6JABBMCeTJwQLb6sE2BUNLP0RloXQW
	FtohSbNiQUKmArIoLwSPlwpJKC8WwJ4mpxDLcGzzNeKxHm8TQ3C04MgOhMBLI91tMEHI8pfwdW6
	PIkp6HKoEi2rRjwX1ZfeRzRgNHrcNUQZ/FzVxYv26px1Ox7l96JKMTfnKTQalzhk7WUzIeAiKeM
	Ch/xN73NqdienB8GwC4gM7E0vpaJKJGyX50/OMaazvYVzfvDZGg6LfcM3V5FA80YMmnD525QKwV
	X9bitsXWnCtAWbDjrdKuqB9nAhcOKQ4wQeh7sq5ey+UYQnHiMlb4wV1umiN25Cej3pKDG+UxX3a
	sjzNj7LSjkn44MnVYxr5/dPgSDL3Ct15L1m8jtVeZeavnSjJ/YSiaACUR+Or16d30omsWDTqSfP
	Uh6ECTJXqKR9meInTV8rEHqCtMvGIJSy/xBMfabZZ3ISQvabT5ioa6Wbw0Lnaq6nXXFwsdKVsM7
	ynAowIPU/1zxvjMMKM+aYpI5X5qnSk3TLnAHBZTh4imeMJkcGswQeRdAEIkTzLjC3/upPQuzJdx
	r31NVHytcQYzh0rGDy5IvALE8p1PfoElaMh7ObAq+HtsriXNuW0THCZlj5q6EDJ3qHHnpqHFI6N
	U1myiK44TF0L9ZDUM1GgSuoTaOMM1MrUQAeAp8PpJcB8nwJDi6mZzGt9SpGMV1dxWn3M8BepM1/
	Go=
X-Received: by 2002:a05:6808:3c4a:b0:571:a186:d6b9 with SMTP id 5614622812f47-581e55fbd43mr1510695b6e.13.1797383547231;
        Tue, 15 Dec 2026 17:12:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:12 -0700
Subject: [PATCH v4 01/20] clk: tegra: do not stop clock change completion
 notifications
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-1-fbef37de800e@gmail.com>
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

If setting the power domain performance state fails after a clock
change is committed or aborted, later notifiers on the same clock
can miss their completion event. In particular, a consumer that
prepared for a rate increase can be left waiting for its abort.

Only PRE_RATE_CHANGE can veto a change. Keep returning the OPP error
there. Report a failed POST or ABORT update on the clock device and
let the notifier chain continue.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/tegra/clk-device.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index 0183b1547f13..cef0361aaedd 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -88,7 +88,15 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	}
 	mutex_unlock(&clk_dev->lock);
 
-	return notifier_from_errno(err);
+	if (msg == PRE_RATE_CHANGE)
+		return notifier_from_errno(err);
+
+	if (err)
+		dev_err_ratelimited(clk_dev->dev,
+				    "failed to set performance state after clock change: %d\n",
+				    err);
+
+	return NOTIFY_OK;
 }
 
 static int tegra_clock_sync_pd_state(struct tegra_clk_device *clk_dev)

-- 
2.53.0

