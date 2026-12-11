Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957789;
	b=ELIRfsmdkOApH9r782N5XnZ2u9XqZG3AUjpzOoFBli1qxJcUvAHYOlclJEDx7qz3MWsx
	 l9mWJzSr9r5ku8D+MxnWG7dOfQd+PAmdosrh3riaBS2M6ys21i4eqfQwLt2LIfFBq4BuJ
	 P+V+vkf8OoclY3xl62wccvAtgPlDtn0+C/54hQDz3N9OTKG65BZ0Enx6WyrduWXWAXZ31
	 /6TOqAWAyV0t3KgZ5NQ9wc4zPQF8TTo7jxVqabB4lSKqQW9a0fIBYBJNE2ba8nIlzn/ra
	 VSuUdo8lCabQd7dkZYpLewBqeeYuDBcBAEjT4dqiGVTt4nwv2HDhi8AamQltwKVByPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vtCnDnM2uF4uPR166HzbYFCpUh0CtdTJlmDQsGo1OBI=;
	b=UxazxCLwbvUFLgJWLGOdxBUXhyeHwb87kLeMgZIChJTuNjjmt9Nf3NEX9saYd5Lhzkba
	 Yx2lf3s2DPvOPP/2DVG0fWIkKdVsY0D8DVH6b+OUq+00o66JGb22zhRXYGz192+SCsXI4
	 YXRcNmlKnLi+AOP/4chg5uH23XvmmyL7PCdeFgf5FNI1PrVv6HBuwEvTsjopmsxjbva32
	 dIF2eIO8aEk2KWfboGnDCLSX1eCi8Jc5TeP8iCLtkWqhweiSoCubesY0YAAfa+ko6jPbh
	 XClN55HQI+76hqHOz8GFIzWNGeIantIaUBBCixdy5nfT1zRfhUv3UkebwXd9uvELfKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FaW4+gk3;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9842606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9842606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FaW4+gk3
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so522295c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796957788; x=1797562588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vtCnDnM2uF4uPR166HzbYFCpUh0CtdTJlmDQsGo1OBI=;
        b=FaW4+gk3TsgkHJ+y2UlBnxndKUm6jyp35IXFmHhFBT5tTvNgSWGPtvLZuH70Om/O2y
         0zuGEKOa7zm3YPvY6RSik3kitRcRlrRSTw/Wlc6FLf2xZXjfoZMdVHeleWiIxQOOOzF1
         4Vjr2T9KtH+OQDaYMW75Ed6It/SryzNKXJfCU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957788; x=1797562588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vtCnDnM2uF4uPR166HzbYFCpUh0CtdTJlmDQsGo1OBI=;
        b=RoVXoAh4m2Noj1eLMex3WIiPWZwzgFkyvIpePyoFUmCRfBsef4uulJR2pP7o0s/558
         Vc+EIG8eTo3WP6Bl9cUxFJA2dQWsds0kuvYOQXWzphhPuuKdQj8aFEgyRbDaVnm0A43q
         LFLTV1Zan8F4LjLF4J3Efo4rihGswTB/sJZRmUkK3B3/e609G1XMJ6LG8nDieV0bnKo7
         A3LnvZmfYvxOOO89EKGJ17SunwascHn7Y8D+LJx346oRCZae+E0bCKtNquj1CR5ZVe9c
         y3xMIpeNdSjleucbCE4KUXlifXD/7EfMlhxekX8qyyUXgx4B7OIDuqpkMPoVVYXsdj2j
         L2Sg==
X-Forwarded-Encrypted: i=1; AL+hErHrRPQA5McKbjQO0CEHxOLSW5U6LVUnu9kypoaeTdgCmWuIKVJORxHc5jcaGW4WRJvbv6Q+qNB2WwVAZmo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JII/Ua7/HIpRwoYWxhAWJfKt+7U0SdTKqVlyFoD5MpL3N+5dK
	xy77Mk2RaJZOVzfhf/NuPCzj0RRV02NS2iP4ntehKvvrTlmdCL4lKwFrMk3Byil3J9rd8lFTHEb
	ZNIPFQA==
X-Gm-Gg: AZFdTZdIE935UaNjdPeNesQmuSluaKHxomY18bXgiCdQQDJrND9jCzPHA4VRDWZxYdc
	lj2ro+392yxntzi0X0UV5jIiR5Xf6GGJgZeZMyvA/FEA6jGtHBokRdd32jcafmKb/YMap3NS8Qu
	sMewEZoVsuWo3AFa9QNk+hlCQFqiAmmtrQtVLEuRBrdRg1Elkvn7kcYsGS+kpiT9o9XKbFSYt0S
	Z5K4FWOUUliwkoq7b4/Cu4m/oRQIxg449gpp7/yahVhGlif30P6MipnAPaAM27rNXmW406YQa+L
	6sUQXp59Tca31PCxC2H3WQcHbk5BPahkjDrqVXoQpla4G043Ur0OAWiNx13ppJwGXDo6lzR0kEb
	RrQSClUiy7vJmCrsblOL+9y8o6awDVk0sO4bmcOynkq/8IQvO/lTCEth35IPP3JHa3D4ggoFEpI
	/EuqqvRFdEkkav92j8E1pDpobCi2PXFJKTZ9fICmM0X3CwUIGiKAb/mZTrfF4JBxsiHuZ59woow
	j9Sf0EtFXW2Hl0PQlGZAy+ZG3SS1uSXNsseqyIYQOJmgNsLPRnpNtQUeqMw+kch2iXeYrTuIMvd
	2ZA7n4EQq6TIvBSjBFj4ToU3qK0qxMsclsMgdKBHNbdtnrd6VHZkNCXwy5d9ApDfEvpmggDmDNh
	zzhVtigmPIY7S+Zm78QoDsiquW/n4fA/a4dQ=
X-Received: by 2002:a05:701a:c9e0:20b0:1b5:a8b5:34f with SMTP id a92af1059eb24-1b614dcc041mr1283242c88.15.1796957787900;
        Thu, 10 Dec 2026 18:56:27 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:1f3f:75a3:fcf5:4186])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm907768c88.13.2026.12.10.18.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:56:26 -0800 (PST)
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
Subject: [PATCH v4 2/4] mailbox: Find a matching mailbox by fwnode rather than device
Date: Thu, 10 Dec 2026 18:56:11 -0800
Message-ID: <20261210185604.v4.2.I23f9ba38d31789f37c02843132172236b96caa6c@changeid>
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

Sometimes, instead of registering one mailbox with a number of
channels, it makes for a cleaner design to register more than one
mailbox. To make it concrete, you might want a device to look like
this when represented in device tree:

  mailbox@abc {
    compatible = "my,mailbox";
    reg = <abc ...>;

    north_mailbox: mailbox-north {
      #mbox-cells = <0>;
    };
    south_mailbox: mailbox-south {
      #mbox-cells = <0>;
    };
  };

  mailbox-client@xyz {
    compatible = "my,mailbox-client";
    reg = <xyz ...>;
    mboxes = <&north_mailbox>;
  };

You might want a design like the above for a few reasons, including
(but not limited to):
* There may not be an obvious numbering of mailboxes. In the above
  example, it's not clear which of the "north" or "south" mailbox
  should be ID 0 vs ID 1. While an arbitrary mapping could be created,
  it's cleaner not to introduce an arbitrary mapping.
* A single device could have mailboxes with very different properties
  from each other. A mailbox with "channels" implies that all the
  channels are fairly homogeneous. A design with sub-nodes and no
  "channels" allows each sub-node to be independent.

At the moment a device tree design like the above doesn't work
because, when searching the mailbox list in mbox_request_channel() we
check against the main `fwnode` of a device.

Extend the mailbox interface to allow a `mbox_controller` to specify a
`fwnode` to use. If this `fwnode` is NULL then keep using the `fwnode`
from the `mbox_controller`'s `struct device` so that existing code
will keep working with no changes.

Signed-off-by: Douglas Anderson <dianders@chromium.org>
---

(no changes since v1)

 drivers/mailbox/mailbox.c          | 8 +++++++-
 include/linux/mailbox_controller.h | 4 ++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/mailbox/mailbox.c b/drivers/mailbox/mailbox.c
index ee8f5d9d43b4..81e48d989d89 100644
--- a/drivers/mailbox/mailbox.c
+++ b/drivers/mailbox/mailbox.c
@@ -463,7 +463,7 @@ struct mbox_chan *mbox_request_channel(struct mbox_client *cl, int index)
 	scoped_guard(mutex, &con_mutex) {
 		chan = ERR_PTR(-EPROBE_DEFER);
 		list_for_each_entry(mbox, &mbox_cons, node) {
-			if (device_match_fwnode(mbox->dev, fwspec.fwnode)) {
+			if (mbox->fwnode == fwspec.fwnode) {
 				if (mbox->fw_xlate) {
 					chan = mbox->fw_xlate(mbox, &fwspec);
 					if (!IS_ERR(chan))
@@ -584,6 +584,10 @@ int mbox_controller_register(struct mbox_controller *mbox)
 	if (!mbox->fw_xlate && !mbox->of_xlate)
 		mbox->fw_xlate = fw_mbox_index_xlate;
 
+	if (!mbox->fwnode)
+		mbox->fwnode = dev_fwnode(mbox->dev);
+	mbox->fwnode = fwnode_handle_get(mbox->fwnode);
+
 	scoped_guard(mutex, &con_mutex)
 		list_add_tail(&mbox->node, &mbox_cons);
 
@@ -611,6 +615,8 @@ void mbox_controller_unregister(struct mbox_controller *mbox)
 		if (mbox->txdone_poll)
 			hrtimer_cancel(&mbox->poll_hrt);
 	}
+
+	fwnode_handle_put(mbox->fwnode);
 }
 EXPORT_SYMBOL_GPL(mbox_controller_unregister);
 
diff --git a/include/linux/mailbox_controller.h b/include/linux/mailbox_controller.h
index 26a238a6f941..591ccce3de3a 100644
--- a/include/linux/mailbox_controller.h
+++ b/include/linux/mailbox_controller.h
@@ -63,6 +63,9 @@ struct mbox_chan_ops {
 /**
  * struct mbox_controller - Controller of a class of communication channels
  * @dev:		Device backing this controller. Required.
+ * @fwnode:		Firmware node related to this controller. If NULL
+ *			the firmware node of `dev` will be used. Register
+ *			will grab a refcount and unregister will drop it.
  * @ops:		Operators that work on each communication chan. Required.
  * @chans:		Array of channels. Required.
  * @num_chans:		Number of channels in the 'chans' array. Required.
@@ -83,6 +86,7 @@ struct mbox_chan_ops {
  */
 struct mbox_controller {
 	struct device *dev;
+	struct fwnode_handle *fwnode;
 	const struct mbox_chan_ops *ops;
 	struct mbox_chan *chans;
 	int num_chans;
-- 
2.56.1.987.g2ec0ab4260-goog

