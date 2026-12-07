Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681974;
	b=jpYrUr2LYm14fSAtFDdldCPsVebJ99bhVTtdkgV/NoQyHDqPDU5KD1YuUpX628sRXryu
	 EEJjaX76msoCmzCdNPm9QlVlsLi7keoKOEnI+FCw/XaZeVUFhseK1C1WTSRiQS6rEaqSP
	 DIiWdbhCx3yTx5/ZaKlEffSyEJ3o0V/u+uyI+wyXErzms1+6rmwuUVwQRKEngialD+kjz
	 zo2BBl1QZN2Lnpyxe6W6nQqUpGxcue4+MLvIhRYsm/n4rN3ufJX6/O9+STK4FGsJJAXww
	 shaROTJQRLiVayUAW8BLPsIPHpJqjzajupQOP+5fLr1bpuFJa83G7i+yr9iVhRVxRNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6pq9M0+zirEj7VpQf9dEg9ejFkZJZpBBcDsS3vRyUeY=;
	b=U0I1NZthItdWVwdkkM3yNpH1x8wav5AfIFxZmUtOThNQfRznCA1XFBoZuOem4WWp/Pju
	 7GfRf+IqBxa414JdNpkmTBy5m/FakDG/caVvCkGTQSPh5YhZ9+ibK2klZWDG9hc/n448X
	 4x2/6A42ISGlhCUBu/xHFbcXfx2s4xhdhM7w1CgNOPYzzMCSxNSmMXPU7vcMzDKs1Sesl
	 GP8/2Y+uk0QEycVTQKrzh+8PI/23f6EuC1azF7blSG4qvKwiWwyYIjhWpDUOjmPYXs75o
	 jGYypizpSgMM+dmcUOD7ghhPlIW6BiNJQAG7qtk5KMLgRdK/J0fUaXS7GtojnBHal+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ccsnOvFN;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE51606A685
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE51606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ccsnOvFN
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so479840c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796681973; x=1797286773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6pq9M0+zirEj7VpQf9dEg9ejFkZJZpBBcDsS3vRyUeY=;
        b=ccsnOvFNNlP1EIMK2mF9P5PyOYhMw/azhOVgzH2xCAtckC9ff9xbq2TYgk7wE6Mlr3
         iDnJEUESTqOKs0R9CVrvHYM5FEOLjq9ZZG/VjKCl1zgD8ESa7uK1XhqZTf/AhWLzZjfP
         fREz75WpIkQ0aVY9qKKibo0kT6/08Pdv7YRgQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681973; x=1797286773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6pq9M0+zirEj7VpQf9dEg9ejFkZJZpBBcDsS3vRyUeY=;
        b=qW6yvjtG0E0smmgRfDHvTmiF+kBWlAnmesJiWlg02HaE8SKEjkly3bLRXgKkijof6F
         3I19TODYA6NI7p6luInz0KFM4lg4ANNgwRIoaBCWek4LdGSdEGt4EAd0SeYL5N+5O5Gm
         fsusIAgxq/PJuhh/ok+D3a8Ot5aApoYPunTLFjuxhYvXBDsJJAQwNO+FELrzUjsIHLdd
         9ArBrcIB127QKZ1lT09U4Ls0nlfa3Ntom0XhAEGOWLEn05+WWi5zoV003et4h0LGJetS
         7g1Uzp7GudXfsMsIfceJbVaMgoDoEXQpyMDdLT5WjWLH/tSPQyy2qyzBcqfVcoxryiVI
         ecrg==
X-Forwarded-Encrypted: i=1; AL+hErF9ELlXADm1pNXPfgvnKAzXpdsjp5j39kfNcZ4HtvC5rwN9ljtjZh5jZhjLvZUkzC+x55IFuPV1rTWDVtQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z836vFIguE9H4WzaWlMJ4cSw/yFrqWWNnKc2EhZAAnFq8vArhkN
	gs3w+HssY5Tj33JKnFtBi+fpkggcViDVkoU7dH5Ff4ROYwV+mqnagr2riCEkJac6+A==
X-Gm-Gg: AZFdTZdHQmcN/ZsnzxTse/OD7TRqawoiXE8QdnYJDzOzRQ7y/gVlecdnv5pF16r5tae
	weiNlWJyI8iqWcYWoztotPwma5gq8b60vJINHENnG3Lm6TsAUopAk8qZ2ln9lTeoUJD6Y4UDoYE
	ET1BpOo4KNildxwfHAdc3yUww9lytUzSEEj37/G07XbWg/QtOtxKVH+LWkm/h5Hk3yzDla1qmXN
	CWyRoS7LYsJCYslaxUUhOjs48WOR56CeeLDRL9NeD/SjSpsO7++DcAVOKCw6mcbPPgObLH9lxsJ
	f0AjUDKYL41n3CuZ4hMw8eoPTgiUieYyfyym1aAxB0o/QsL9bvO+SlKU6n5Py/vaYt9bIv1By+k
	rRgAHNEJTllTfkqcVcZ0zkvxYTFoUPQioCkXNs3d39ACanOtIQ0JdiJ+x2t5UpCW3bSfDOFp6jP
	wk++WSrLP2n5YLcbL08AR9Y6L+TscVKtpTtaEXlnOXJYefSvRhLj9Ijg2OeRCdH+E7ny9g+Ibcs
	2KGRXlL90d7rbt+yx/4iP4gvm9PdxsdP/XcLLRJvUtXFvh05GF8LY6naIC3cLHTU9GqVzoK516A
	JM6GeKyNJWzYaoTPVcv2TluhbV+EBl3n6Wxgt/MF+YfuOQ36oWaKOGvsrUA6uCz0Q2ESmekmGnC
	7txp2192Y8mxVSg==
X-Received: by 2002:a05:7022:1113:b0:1b3:af3a:e784 with SMTP id a92af1059eb24-1b5d711236dmr11703903c88.32.1796681972991;
        Mon, 07 Dec 2026 14:19:32 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:f608:afbc:4202:95da])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm49736897eec.3.2026.12.07.14.19.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:19:31 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Lucas Wei <lucaswei@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Joonwon Kang <joonwonkang@google.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Subhash Jadavani <sjadavani@google.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Brian Norris <briannorris@chromium.org>,
	Douglas Anderson <dianders@chromium.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/4] mailbox: Find a matching mailbox by fwnode rather than device
Date: Mon,  7 Dec 2026 14:17:57 -0800
Message-ID: <20261207141749.v3.2.I23f9ba38d31789f37c02843132172236b96caa6c@changeid>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207221902.1761867-1-dianders@chromium.org>
References: <20261207221902.1761867-1-dianders@chromium.org>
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
  }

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

