Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957786;
	b=H0oUBBT5nzBvmOiJ9l05QlgCOEvSXbv9iocEk8fGYN9w05+47JHjlVEOfdt/R1IFLKzz
	 DsivMpx2pMliXV6w/FoSgrjgtfV3bT19PWeQWtKXvO4OVB9FupJAZar/p+2aZMNr6NKFc
	 ipXtQy+T9um4yDugtiCQNa/cZCpxMLvXgIwq6qxcGEVAJWtKtqxwxxFjVRQUKp9juqxXi
	 XCbVvPYpoGdMj/jjmP9MIZisZ0OgsCQGdCOA2yrZr2EakkCD3D8VPYzKnZ6OQKuw7QVq6
	 nRpBiFMehrEX3uPBXkpFmCZoGcVA03qAPpZ6CLZnuXJs/9lvU1lqBIh1py+8gf+gb5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ntp/BzU/8YAWCQ6gwJxwxp6cjjqis6OwnQGdbIuAlD8=;
	b=gAHGBsimbZRiI/EkQkzmK27yDBffT/cyFjOmCYYrOUkdpvCEUfAh6dLlHCjl3yMohUGI
	 kEVphKDjGJiRiaOyDDOkBe7NRAnIWghwO48+cArz2JcD+mKLzbEfeDdKBU2RF4v3JKMCT
	 AcyEQhTCyeHDLMu20siG3xPzv9R0NfS+49XLXGaLu4TA4LbQBDguvXCsi5L9jjGwLPgcJ
	 Y4VT58OL39NxC/7S5eGc+fEI0ACssrQgrjBNV+NzlfI+B6qf7/p8K9ZZs0cIgNU4RXxk2
	 9ZuM9V2W2UOokk2LXt24JwNv/L7Mef0XtOWkoigBYjq3tNbe3o3wOx9F28C+lb9YBng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=B4wee+Hb;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEEC606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEEC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=B4wee+Hb
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385c497bf94so64643eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796957785; x=1797562585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ntp/BzU/8YAWCQ6gwJxwxp6cjjqis6OwnQGdbIuAlD8=;
        b=B4wee+HbEY52qrTmLVglncZqP6XEttsjRf+M7BO1pyZ0xNvfDYnshB++QwQfilcByw
         SlHf57UJAWeX3cpE/HZ72l004/bcBYMaiTW0D2a9K2TfsHoYbjJIGya8Gi2kEUDSQNZY
         c3fFPkpHdYHWJR9c/XUpvatkuT3o/i9w40N6w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957785; x=1797562585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ntp/BzU/8YAWCQ6gwJxwxp6cjjqis6OwnQGdbIuAlD8=;
        b=oiSdED+HrbzWy30cW7yQC/hFWi46tPwFwBm44/4WedvNt3hd0inggb8q1u6Qm9iouU
         7ybU6ddMLO5vDcpDTrMcUyA/aE3wsByHBgHbkt55E6+bAagv8od5qntWG63vlhrwwk2S
         qgyLSUpUiXmo+Uf7dq0oagzDjdY3USQeVGJr5qOCkFCnkgShiyzfyP2AdwDRoB/gZh3R
         fpjD2WM+dTN8DaWpvj7NZIjE3ucJsjBWB5MJquiAJ4Y1DvGhYD3DF1zmakd8ZsRamDKR
         ZJoZ7dnZ+0D93RrZ0qk4IQBIL8qQnovD6qxNIquy8hWl7Q/Eb8O57SYeD0C27vSqRIDu
         eggw==
X-Forwarded-Encrypted: i=1; AL+hErESiHxoTaBHYCREGru5Oqn+PNcNhk3eHkIlJ9eThIrcC9+D7Ga+YgORM2Sbeeh/4QG/bnVSZIifynG/Tgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8H/RD9IDjbvhTz26Yz5ZJvblefdv9syGztgfdfO4E2jxZyClS
	3i/eCNxWJd4mYhijPj+SC7eSERqDvQKV4la+p5LtB8kDEY0GObWYHJFWbqPjDS7Iyw==
X-Gm-Gg: AZFdTZfgGmQulA8Vfl0VDTNufEOFov89MRXcIy+Ni8Jh8UXKDUYtjA1BHgdmxW8GsiN
	6967BJLHH2MGRfbuR0AN/D3ZSi1pwC5bZ/8QYQtwgcXxUycdqWsNfx/ikZ/QPCOOd6jqJOMIxt7
	seOz/QZg4QOHzHnIE7MLD5gJbZoB4Qv3VdDtLg+SbkNApy/wdvjowcertVVbEkhtw7JVB0OOop4
	qSgpa7VUgRLuhPxTx8AaErLLzosVaAUwPPakmzO+/1NRlA4T87Tb/4H+ziwfEIjOqAGqBSmXMUZ
	INJSGDYpzpeOtD8JebkvMdx1w5WBHjiWo3nnPNkhhDd9QX/zpuKAc+LDZ6/Y7Cn/FptjeLUVZ4H
	B0iE5pvDM+UiubIDBKBxNsClHlLlwn+lY2qwJMRu7FiYNxjO+DlJzpK0JjjSsMVIQntFF4vmQkS
	B7OhdSRqy9OqVYgMWeylHS8gXPa0hR4FTN3jbv/9Ha8xKCcSBZNxCCZjm2x7otpwb9i3QvyQYTf
	HzX3mwzNZo6I0J7qllxPx3lJMYId4YpHufA3P02CHeUNoDoRS3pG6XP5b3bYoE83veu+Jdqf54B
	1uTnIRyQjKokfJX4CrWVXcqZXXGqzj2htCVVPWhQpDRNEIws7lkgqoAXoQKMhDztz+by0unX+hb
	NQFfGG8Yeh91F+uiQPTKqbRSeM5QZSGMw9UU=
X-Received: by 2002:a05:7300:6d21:b0:384:b001:4350 with SMTP id 5a478bee46e88-389e364a581mr1174711eec.24.1796957785469;
        Thu, 10 Dec 2026 18:56:25 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:1f3f:75a3:fcf5:4186])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm907768c88.13.2026.12.10.18.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:56:24 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Joonwon Kang <joonwonkang@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Subhash Jadavani <sjadavani@google.com>,
	Lucas Wei <lucaswei@google.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Brian Norris <briannorris@chromium.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Douglas Anderson <dianders@chromium.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/4] mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
Date: Thu, 10 Dec 2026 18:56:10 -0800
Message-ID: <20261210185604.v4.1.If447263dcf15e73068905eb9c21a9e630f749615@changeid>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211025619.3129204-1-dianders@chromium.org>
References: <20261211025619.3129204-1-dianders@chromium.org>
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

A mailbox controller that exposes exactly one channel does not need a
channel index in its specifier.  Allow such controllers to use
"#mbox-cells = <0>" instead of requiring a custom xlate callback just to
ignore the unused index.

The default index xlate now maps an empty specifier to channel 0 when
num_chans is 1.  Multi-channel controllers still reject an empty
specifier with -EINVAL, so this does not reintroduce the out-of-bounds
access that commit fcd7f96c7836 ("mailbox: Prevent out-of-bounds access
in fw_mbox_index_xlate()") fixed.

This also affects firmware nodes that parse a plain reference without
arguments, such as ACPI references, but only for single-channel
controllers.

Signed-off-by: Douglas Anderson <dianders@chromium.org>
---

(no changes since v3)

Changes in v3:
- Update #mbox-cells = <0> patch desc (Jassi)
- Add comment to fw_mbox_index_xlate (Jassi)

 drivers/mailbox/mailbox.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/mailbox/mailbox.c b/drivers/mailbox/mailbox.c
index efacd24a085d..ee8f5d9d43b4 100644
--- a/drivers/mailbox/mailbox.c
+++ b/drivers/mailbox/mailbox.c
@@ -524,7 +524,17 @@ EXPORT_SYMBOL_GPL(mbox_free_channel);
 static struct mbox_chan *fw_mbox_index_xlate(struct mbox_controller *mbox,
 					     const struct fwnode_reference_args *sp)
 {
-	if (sp->nargs < 1 || sp->args[0] >= mbox->num_chans)
+	/*
+	 * A provider with #mbox-cells = <0> does not pass a channel index.
+	 * That is only unambiguous when the controller has a single channel.
+	 */
+	if (!sp->nargs) {
+		if (mbox->num_chans == 1)
+			return &mbox->chans[0];
+		return ERR_PTR(-EINVAL);
+	}
+
+	if (sp->args[0] >= mbox->num_chans)
 		return ERR_PTR(-EINVAL);
 
 	return &mbox->chans[sp->args[0]];
-- 
2.56.1.987.g2ec0ab4260-goog

