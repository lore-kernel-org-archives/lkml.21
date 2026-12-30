Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608180;
	b=aD/XqjPzZA4+kt7+93I0R6s1SokxcLEH+533UG+/67NvEouaJp4iYrEjAotlseRBUBLy
	 lChLGsK7FG4p+5rMqexd+/B8fl15zQz7V10/MFhYVNSB0YEcZeLHb/yzWRwoq0zhyK8CZ
	 4TCupw2nKRttm89RUku/lZ0XvbFJzEdC4NPp82b+k3+ac39WPFPZ1tG6MUDHC1+wWbcyA
	 MsLNPyaik0a1Hi4GeiwlNjGDl4RYaCsOQfXBqOFYu6/GUZVZrAsshIQzlkoRFcZJg5ohz
	 j6fBlYrUAuHnyL4X8UTr/yqgnSk7jwUwJXnrvC/22OLdWDVO1sH/J8aCXT8gUcz9FgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n2IH9mge8Ey+MKBvsqtoN5QPzeABRmiA12xq0RnHxA8=;
	b=T5xdmFAjXj+Jo9gOCUu4FCTuUoo2RC8hxMqzKo4aR6AE06KWB5lwX9yYao4chSsQ3Jli
	 8Fj/5dR3oObwamvQRjtqIsko8WAGgyFTio6Zv095mAyxowhPJC+tZiUtPhsj51VgGGvsb
	 IjaV5lnZg/fv/+xGgBepdVJfb79QoXdW2lLppQDfkQoEi52V1GBVz+t5QXVxYGbJz3q3P
	 PcW5wUeaYWoWPcKU3j/ixBtmCspP6KKLezAyLJas0vZsG4ejXLG7Ffdl6vNu0IqR5ovHD
	 9TViZkJb5s8I1jMqcM8Rai5gw0TMbcTMoHdHnUJhcbjZLlFDsQTXLfUDkrBysFVXWXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wK2O9lMg;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74827606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74827606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wK2O9lMg
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866d2f23036so3141988a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608179; x=1799212979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n2IH9mge8Ey+MKBvsqtoN5QPzeABRmiA12xq0RnHxA8=;
        b=wK2O9lMgnNSKfCua0jcVpnIFg3gReXJRAfZzAiaJcGND3852u8c2qtcplLW3m5qJF3
         9hk63QXjzL6X76bNRzGvOoR8aV+YD7mhUwj9vcxc9OLTR+Oofk4nciNRWyPhetcOVzW2
         qVDBoQxTvFGq5kiBCXN0jkMuvzjCE0UsxFtPSaeQIJ9imDpjcSac11iDYIe2MB03GGcU
         8chXNt5AQA9lDAZTsolCezN9bEm1U8knZOAyVQVefKnBcItqisnYo5hV2OwBtgBhB7/J
         bwJZiveMssmmc220zXbD3YINrPLCB3vRgPAo5BpDlhaz1AWyrdWDPJbTJrFxaLlO+YaJ
         37zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608179; x=1799212979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n2IH9mge8Ey+MKBvsqtoN5QPzeABRmiA12xq0RnHxA8=;
        b=lz1/AN8f1CKuUnrCE4SJhL0cnk44ZgWjQLHyROJL56p+VjXv8SAJoYGJNgR0jDykpu
         FnM+0sbA7pq4G5wqWQcL5S6O9IQ8JoGAfBXgsckz94U4an4Byjglo0L2SoMOjb9eltMP
         iTnX90FeX3pUhNFnTXfXmqdTikcIp5lnLQeUFWbFvn4SDE612k59yX1O7AgwSL0tg/Sl
         XIGdFr6om1MlLDWbLVleC+pPJnrjIz2ak1cZqqpOc36lARFXtXdOoSZt2RCgfxtHWJSS
         UrGkuScPN//0zvpzjaSTgAnBMY3RQx6dox6eHYfun+7//xc9/kLdGfCjqXRVLcaLQqmq
         3Svw==
X-Forwarded-Encrypted: i=1; AL+hErERp6RCj8O5kXlM121ph8RjH39fytHuxOKjl/UZCM+Hy4Z6fDRYKge2VYvkqblHIVbmgC/OZKF3U0NZoG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2qCG6i9NrLJHx3ceQhaZcPUIGkKMrzcT+kHjUq1BFU439GeIS
	N4rXriy8YLpsP3eBL7QCCW2rK76NFm9VqHJiNf6lAywuwQpc9MWRoKyH
X-Gm-Gg: AZFdTZeSU0lMdTFIj8GvvoR5lGAchZ0DkEiVfr3GUQ1ZZQQ61KJQHNXLfphOHqrfDpX
	GPq8dImPr9+SQKIJKrimwnOJYLnD8xPOnruhmxLWDE06jonw6jZMQterFraryvKO0ydFElta3Ap
	P6Qh/ITZplifyLgxNPZkm4ramFaRjxcjVS+XjvdlA4D/GSypPus13O1g5Hm4jvFqeHdl+ABv3C+
	xqLccmbEdRe/NhEGgUYix19kVyHbzGVfEvBbTxkQuarpaXr/oxaXm9Isl77gdAR1SB/Q98KrQAt
	bUYGHVYzwOAbxLbE8ekVlCzZCcLRBBArUDF2RGy2gjvQ64VXq288MB44cGTtzRWGy3dcGA1MAJg
	OWSoy+Z7Joc1ZBfZCdtDwoS3hyQF7U6AVWZCX7yKx1YrE+8JPLQ+cjX72nkV2Szubf9g0aMFLaw
	p+TXuzoUM9gqVdZe7Q61XuS875w8SYcLCWqLHbeSzf6G7RODhOaOmyDe1OUBiJKJVo74F6K3JZt
	rySf0yE5jDGci2ETvH0H5VJ4afSh11pbKJ1yQ+h5xYikj5QEptwlbgtEE/BIu7BL7r3peVBBuhw
	fT3Kf8vIgEG1DpWJ6RZOreaMqeSKLqD77yVxi038OswkUqA8nTB8z4mGPG7LodRBueZhKT5uJln
	3m+4G1nLhYCBF8HZ3wPkFqqKRdNXa1jwUvxylyaBdc1eo4pK3VeCXSDRomUS+qngqEQOfCBG/w5
	obQgajxOTNXQnp
X-Received: by 2002:a05:6830:6414:b0:866:78a9:d719 with SMTP id 46e09a7af769-8668404d7f2mr15762582a34.13.1798608179104;
        Tue, 29 Dec 2026 21:22:59 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:22:58 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
	Sean Young <sean@mess.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/4] media: Disable runtime PM when probing fails
Date: Wed, 30 Dec 2026 05:22:43 +0000
Message-ID: <20261230052254.667640-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Four media drivers enable runtime PM and return from probe() without
disabling it when a later step fails. The next probe then prints
"Unbalanced pm_runtime_enable!".

The patches do not depend on each other.

An LLM helped write and run the reproduction tests.

All patches were tested on next-20261221 with KASAN, on the QEMU arm
"virt" machine with test-only device tree nodes, fake registers and
test-only kprobes that make the later step fail. Before, runtime PM is
still enabled after the failed probe and the next bind prints
"Unbalanced pm_runtime_enable!". With the patches it is disabled and the
next bind is clean. Nothing was tested on real hardware.

Yuho Choi (4):
  media: i2c: ov64a40: Disable runtime PM on probe errors
  media: stm32: csi: disable runtime PM when registration fails
  media: am437x-vpfe: Disable runtime PM on probe errors
  media: gpio-ir-recv: Disable runtime PM when the IRQ request fails

 drivers/media/i2c/ov64a40.c                    |  5 ++++-
 drivers/media/platform/st/stm32/stm32-csi.c    |  4 +++-
 drivers/media/platform/ti/am437x/am437x-vpfe.c |  8 +++++---
 drivers/media/rc/gpio-ir-recv.c                | 10 +++++++---
 4 files changed, 19 insertions(+), 8 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

