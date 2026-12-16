Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382217;
	b=cKj8HayjIXWTRx5d2hhf+/W6W62k3v1iOJR1FxK5duxC0RKk2rFEjwi0o8HSIR27D+lV
	 gazERFwDLTL7D4tzRF49kSik6Dz3LpjSQbI/hKu015gy4Jcj3dclTSrInQ9pEHRa80ZGK
	 SpsSxEzIcWxVKz+tNvBw4dGwCny2qBhnSavZWNaQDmHNSxfWmJ+cqVuIt0iqt9lzOYQTC
	 3yMGuwZL4MrTBBmpxWwopvr11mpGy7sggcIBXfr4Y7lxVhFvO3qaXZzMdsEgpz3OJEP7k
	 snkrTb9e0/smarwqfsMpftc5JW/cDcQ4GIUjZoorD2AAcTtcDaAoCNLjfqYntHcItbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
	b=hDCkH3luS6eluo5FUQi7Q2IK/fK+A++2H7ijIZuLOYJ0xiJmpEBs5k25WTwb1JbdbHWx
	 9J8cQQ0pWgJqFEyxXko5beIM35t46jB166i/4Vc+bPYU6z3uqOXk7xdmHsND3MtfD37Lv
	 vI4DNQJfNodlp574gsGMsmN5yrpmbbiidMF0ojzbDbM9/M0w0stOkicw4IFneFRwX5u+2
	 RJZxvZH4cg+ZFGwhBg6PMGdozbyoJOTS7nTHB2SC+9MjbfGlKNAG6mU5pS4whmFyG8dyS
	 MEpB6FQvZ7i2KAO4E8gIGHGCIJ55kyAX5WCHH5Av6LH9txYnDmWMN2zWkDxIvbKq1tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLrFLrpE;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28F1606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B28F1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLrFLrpE
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71e0105c82aso544386eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382216; x=1797987016; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=LLrFLrpE8kkh3BPxzCJX5v7Vt76SlUKHNBpn0wgG5NeAoFPcqalwRLD/SyMp2VqJ/Y
         DMKs/qZMhsGHCSZ3FXwJsfonIi2IvOw8/vFXcNl3CLY06UcnDLBl8WGCDpaTWcsTUtjN
         /Pi/7R+fGVmtrYUWNpMU6xcRRF4K16SP+ZFcMLuutQ5wi6RUN+113FMrmx5iw5qlFUOl
         wFbaLCYz2s5FIvgY+e5YFRKT6Q17suNREUSI5eTWSqVlsex4urNiJw53luiK9vbf6kwE
         8/Y8wgVqfc9rTP8QX6U6dDZq22FJegTQ/HnJtQXNZ5YYK81epLPAVIjm3Kg2f/I3qXBb
         GZ+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382216; x=1797987016;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=hJKwT5Mzx0l3RXiQuRy/tqptgFN5JsSkMgcSNHI6r/tpng/vvM+3ARDhxl8wtWquBf
         00BOP9I1D9GL8IF45mTPxI/mrnSFOFf2fLhCx1nnbXMoo2SMyeaID2OncsrHojGlm5if
         6zqU5X9uQpPp8uTwD5zafe72dKnROAxM13beYoWRoqdYjEheiQmPDJC0vaenqBBO9pYv
         ew1JWX+MO9SGCdd0jcReIq8YCBoX7XxZOYSsb3I1kWSCL4uGkqH/ijGfFEdodjjdwaRn
         RziNiElnFNYrCQXpkOfb9SvvDo3DzYBySHDHtl9xkiYzMwR24lYuzRk8YoL7ytpsGsUq
         mjTA==
X-Forwarded-Encrypted: i=1; AL+hErHHwLFUag1+AIvMkVwgsvfq3WZuhXTh1K9iOX+FnbA9NyJsoZfZNSZ0M0d11QPYdWp1t8Di233LHU8VBww=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI3GQW7geC7tw9X/Xid6uZdXud6U85SXW9uI45ESpDufgnDsHr
	ycF7duSG4nExr1Ig5I7OQBn8U2AF3dM71k4GlB65HFSz1HbFzPyDwMMQ
X-Gm-Gg: AZFdTZdRWsO/qAlAAF2ar/SW2euxK8SKkelGkyEPvU/XrB8Dya3svb2yakhsAyez0eY
	lRSMjMDc2TuSGE8soNC7g48Fyhlyu7uk1xK0tnDk8kw8XUwTT+4oUEnD+jhIcCB8nkKwYvPBZcf
	mTyhmc+wrG5aBl5LWu4yybd+I/SLWG8/lEO5Go8cjBNt1ogF11TFzSFjEWXjahNxpIdODAP+GKb
	jVJXmq+G/3dIhECmMBL2toeOexk0JIYw04jAXWlhlnt3izWaLli+/stUSAHTWgbvDytKvE+QJJ7
	YQLjy0ZQ4cMmLzfFx2qnBbZKbey5U7vawY6nbDnqVV6h53CqGdXhlIL1TQPDel0dWb+JNILoB1V
	r0pdxrT1beydvA5mrBRdVcjHfG7wiHPf2fFUGXOfMNK0iRl/6cbfBDOolvuk4QytQejMr72znW0
	fosIVlbTlpmysbgWDQ3tmhdL4TsJLbZVq1oO5YhMKdx1JCDFzn7aC/BxW2rwXQxyO+GN66KS+wd
	fNI5CuTw4HcJAl4pFd373Md3h4KzKJ6Jgfrm9s2nxdt+bLGBbaNFtVZ0OfG26YyXYXV/Jg2wgvw
	0R+F3FsOd9fwYA7BUmCWfMvll2zEzUqX15Ue6FZu0Jp2C6uH6WI3q46D6+u4PB96jo8pyYE1zQ5
	CHiiAm4plyv/pTKNLvWFUDglysvkoK0MUNVO5Nh/lCkYSmwnDUMlRnGmUfwYuVH4pkh3KYO9EfP
	DvbT1BfAjPiTENBKAKWaQ8Z5Alb4PMzORQ05/atBr4hc621bH6QKWZ7ENVxu6cQ3hR0tZRXfFys
	zB6
X-Received: by 2002:a05:6820:708c:10b0:71a:e645:ddc3 with SMTP id 006d021491bc7-71ff2303670mr364109eaf.34.1797382215666;
        Tue, 15 Dec 2026 16:50:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc013686sm3045723fac.11.2026.12.15.16.50.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:50:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:50:07 -0700
Subject: [PATCH v7 6/6] nvmem: u-boot-env: propagate cell registration
 errors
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
Message-Id: <20261215-submit-nvmem-provider-lifetime-v1-v7-6-091482ce6831@gmail.com>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

When registration of an environment variable fails, the parser reports
success with an incomplete set of cells. It also leaves the OF node
reference for the rejected cell unclaimed.

Return the error and release that node. The layout core now removes
cells added earlier in a failed probe; the legacy provider already
unregisters its managed NVMEM device when its probe fails.

Fixes: 7c8979b42b1a ("nvmem: u-boot-env: use nvmem_add_one_cell() nvmem subsystem helper")
Cc: <stable+noautosel@kernel.org> # needs preceding layout-cell cleanup patches
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/layouts/u-boot-env.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/layouts/u-boot-env.c b/drivers/nvmem/layouts/u-boot-env.c
index f1fb206846ff..96be020f0fbf 100644
--- a/drivers/nvmem/layouts/u-boot-env.c
+++ b/drivers/nvmem/layouts/u-boot-env.c
@@ -55,6 +55,7 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 {
 	char *data = buf + data_offset;
 	char *var, *value, *eq;
+	int ret;
 
 	for (var = data;
 	     var < data + data_len && *var;
@@ -80,9 +81,13 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 		}
 
 		if (layout)
-			nvmem_layout_add_cell(layout, &info);
+			ret = nvmem_layout_add_cell(layout, &info);
 		else
-			nvmem_add_one_cell(nvmem, &info);
+			ret = nvmem_add_one_cell(nvmem, &info);
+		if (ret) {
+			of_node_put(info.np);
+			return ret;
+		}
 	}
 
 	return 0;

-- 
2.53.0

