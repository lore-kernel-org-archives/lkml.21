Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681972;
	b=GStIGPAkZAT5yqt4X5rNkDiGq8RVD4l/XFhAk5sm5JkYsxsfPghDC/MD5qjhDOA8+2rV
	 H/VHgws/yRxuBbzxXgn15jkjyPP8ur6QBrSs0XFbnTfxrEesb2szZj1G+EGiWIpB5DWVx
	 UfaRC0KgcnL62IO0nosxzTqBM05zUkYavjcWiCHbQpdxba1QzNLzV1HUPNYukOLKRHAn/
	 RczRVZg+VqwuvJxAuVNitADWbM+PSNw84mLgCNHdpjzQ8rd7SQS53ft1Aog9vRfXuVAR4
	 LKo6IyRze3qHMBZddFsZGpgx5KuP/0w/P71O+HWHbJuFXk4WIBOQj9Io+U9slvrTAkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ez5h245Yep324xwCkXSn6s1UyYkPdSEwz7NgI0zXoqc=;
	b=bF5wlPwKYCmtIqCT+4LPDxZ6Y8WocR5+KAdjuwl5eoSerELd5PP4WqYBvu3KK1VbP6iZ
	 JGt0OdS3BryCbRBNDm1LRE50tmbYk1GH9P0vrGuxJ/pKu1//coBJDex/qhsiSE8F8vjou
	 hPf6S+1GXFYecbHzV6hGuiG+sicWDuJyk3qTpkdEcIJ6bGri1ofvxXgmEoBR3TeoDGyqO
	 /va9mRsyepeqIRE00vfL7kZV1sMhxtsHsFn01QFjDY2VsdO+nUxXc9ciDYlzAAiPyjmLn
	 vFXe4Vu0ZqaNSd36qynsL1pl160jFsjPieS/qltkMmKsU+eOryOTSX/ZG0IUq6CIb2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FGu+d2+f;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4362606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4362606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FGu+d2+f
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-389abda70cbso413300eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796681971; x=1797286771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ez5h245Yep324xwCkXSn6s1UyYkPdSEwz7NgI0zXoqc=;
        b=FGu+d2+f+Z2i2KQnmN/ZN6/VXI0kfUuYVUJ5hGGVlo5Sf/g8Sc6C+DURqvCzBGZkRw
         xwD2Db0A29glzgkt6n+SN4bqBCdM3UeBx1LW6GpxyW+Ec55nrzQa5v0NyjW6O5uM5SBs
         vQvzCByujXuUJITfWiDmkY3p1ZbaTxJFOxKQY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681971; x=1797286771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ez5h245Yep324xwCkXSn6s1UyYkPdSEwz7NgI0zXoqc=;
        b=pEBT5hmlhL+TF4rcXE7l2CAxCnF5Fh8omQz8adLoEgWMUxAA4VfwFqHjUf/pmdsHaR
         wfTrOheT1JhASJwmtUURP3JYx8fXHocRi2oFNig//jlYgdFvnkNNhWezRuXt9lM5+pJe
         p4QBVcKdh9+oZhAmMkDqi6SnmtogdfTsJGzny7LtNWn3kP/sVFig83sLLB8YmU0e0iZV
         2pkjN1eqdkJ1ID8FW60+MmL9WE+R0WcVpFE6y/GNEdqXqciIscf5dzUH/VrOMY7/wGB5
         lxUiBiFTQ96orJNZjLBWVvuaC4L183yeq46rI/mQG5BxtXhJb2wIvievZR/4IXdcMVmS
         foHw==
X-Forwarded-Encrypted: i=1; AL+hErFZ66rtnCtRAe3zakZgRtwJMgd+Xi3tUkarK574qNXwot5sVnHMHZ3CTwc/pG4SOgt7l870vcFcJjwQ8ZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6SVPF9Xgh3mhTBe8krL6i6xKG2bCEXZjrnZ0udZVt248TLLsa
	t2QfVjGtKi/H5rBzzIdUDO0PHdlNTBs48HfddohO6jy4mmcQmFbCr2PMMd0wfAaGug==
X-Gm-Gg: AZFdTZc/anrvdMs68j9zeAt5jzmhx2VGMnpUa0QBptUC5uRtRyi7hxf62Dju9ErqtSG
	hneiX4gRvvzomSs8qgmgVYsjICZrHeaSeuAe3dVLQLJXdkHzJTpnuvCAiCRyRp2t96pZsTCu/f7
	AKwg6A1KhScbTLq2iBXwAuFVWjVGVpZ9JQsXEc8FeHP06/XNSEpA7AHX/zeP2U9NsyYvvvh11TF
	WBFLzp1dRR66QDXfGYtfu1Xoc9L+s1D+cZwmz4U2exzX2lnAtZjiCnYHFgoXNdpfWuSjcujpN+s
	nRWODgig0asSLZi8ay0iIUW7JH2cgNfBewTYwHY7Wm2u2ECG6ZUqRrOmz5qckOcLfGmDag6iTKY
	gN3ipJq8lVCIADMDQvMthakjce3LY2Kc+JO6CfyBx/y2fcjF2Ui79Z4TGcYVW0m4YklfuoSY1zj
	nHC7fe03rVenhkwAuP6xe1T0aoKm6FsBfiGDb/y40JMKb3Pp0y59okTO924k6ujq1ltp/CwXv2l
	mitbE1Nbzm88FVn7IQSYuR06AZDltDWZiq2//wepdxNUKGXZPuaow5s96K9LR2QG8DCgCYZKPDx
	9pjblT+Pw3GHzYfZrYJ5x646wiMVuCsE2kM0Y38LOYGmJmqu14S33jBwkJBpr1OAqQd2p6yL6pI
	l+YwYLn9pvaDAw/WezoE9/FzfnPIrXojZmlg=
X-Received: by 2002:a05:693c:831a:b0:383:b90a:3535 with SMTP id 5a478bee46e88-387521b3227mr12350699eec.24.1796681970881;
        Mon, 07 Dec 2026 14:19:30 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:f608:afbc:4202:95da])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm49736897eec.3.2026.12.07.14.19.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:19:28 -0800 (PST)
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
Subject: [PATCH v3 1/4] mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
Date: Mon,  7 Dec 2026 14:17:56 -0800
Message-ID: <20261207141749.v3.1.If447263dcf15e73068905eb9c21a9e630f749615@changeid>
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

