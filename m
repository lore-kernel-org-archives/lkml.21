Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675403;
	b=XhDN8S9QZxbvR/ANjirCueRKhTgNxZH/aSIptlqiDMM3WKfjKdPmTqiQ37+lANLnrCAJ
	 2FkLWubho0JtyNLtxGvSYfhYGcopQhzodDVh0gK0e7jS775F1ucItBeqyCmc8HtRZLN4b
	 whqHYDBdcYRUl6tRjTDHx9JBscxBHObRZWdsa87coGrSKRTof4O3vt1vlp9ZOmZxpLftV
	 sYOJL0xL8rVQw+Sd0bH38N1j3CTK28N83CYUjivL6qmtIw/rApMKWLtEDcRsIuxV4ZL26
	 G+FIdaJTpRQIuQ/HcTKdJ91g8pZSjd7lE9WwLkPWFEkOwYjxcgZTComFEJztmO1a/0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5B4ebPO7yriSahYUSJxHzH7tX9ibQiGaN39Vz6x3MWI=;
	b=yl9XpngDPZwu8vIFaXqm94I8tsuQqyVCFjXHC791FKb9VjTW/AYBrsbOU9wEigBSw9wr
	 XQEzTt2+SmNfR7gUPYZO/NE0o4jfd9Nui56hp7/uLgYK6Yd54FrGlFSsW7NCEFrQJQM+z
	 GtCHPX18Vk+6LXv+tvsgm4ptYfiwjlwIhpLmbO+/LeVtkrF2QEJNqU0/zckH2BFlXOKsn
	 GTpuKkHdC2x1ro9hhj4aoYu42C7WOtnPoTfuiFfdbIv8u3tWmwyu1C9aVbhzjtORVL3jv
	 nIc+e/n3shCR7CDm2PHn6fDFvC14mqH6EDeM7JsGbQH1LRbK4ZTBPjK650U0jrpDR/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UvLKZKas;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74120606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74120606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UvLKZKas
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so171297eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796675402; x=1797280202; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5B4ebPO7yriSahYUSJxHzH7tX9ibQiGaN39Vz6x3MWI=;
        b=UvLKZKasw86uxQcfX0ektUvWqxFOl0KteAQqX7PRzLwnMa+XpQzlvYKhrznwa722D4
         Fj++m4UyqMGdAB8N1jk0bibrN3EhiR0itUkKqs0KG1mK9H0U8vm7xHW6PhKJCCrgQiZU
         c5ZuzbBPK0GoG3FC1Si+Y+vNZToQJS8caYBUNgm9wUDPCZIF238CrTJ/EBuNiyKzyr0e
         qH51aY9sbiy4Epk6NtjKwuutUR01LcaH9oF8o6miZPlag3df2GLNH6jxeX0ayqpTngkk
         CDrZAQR3GCHZ+v5HhWCxbcWarUtYJe1h/go4NnEHnpNz39N0Bo9bTNlyQL48DLl453bj
         dKlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675402; x=1797280202;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5B4ebPO7yriSahYUSJxHzH7tX9ibQiGaN39Vz6x3MWI=;
        b=r0m/wzOySdpx+z/t57jOIRR/SedFKoPe7X5k+u5zunqmvO1FSo1L1blFec4NyTb8qR
         8ZgBhcJnndzhmVqm9p4kyrKY1McQzr8OPRoha4cWJ7+AtxYx3K0/sCmNBoOCC0Acb4U/
         /LkYNSHF191zDlrWu9EuLaGkng1svBw+X/2+qcx1bIdQZTIbHwSGaVEGQRkCRFJBBUiK
         qZPosWJ6Sh0uL18748AX6BHdrBJh1aZQd3yi9M4u4eIYZDhLTURHgPhCnuBxuTtzZukc
         iwpw0UegHf4ctG9LomE4cYsPTzSpJDprCMohNlEdveQL8Q7Q+vTbpFawZ2WpBZsPaLo9
         /Fyg==
X-Forwarded-Encrypted: i=1; AL+hErFcgcZcaQ9HEx7bcwb/AEluLPK+SUL3hu7tH0uUekLphifsQg5Z4axWc4Jp5XL6xK2Na+l9y6EWd6B6jPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pubLUBuj0sMk4k9emZI/mwGW4uf36hFuESYYBylcL0shdDtrS
	wJQi6FQBFGqAXaZmDwcGpxnEhAMH0GsX223eHKEr12ORD1YG8s+YGVvwdh5G2Hj3icmd5VyjVM3
	mNpErjV0WzQ==
X-Received: from dlbur8-n1.prod.google.com ([2002:a05:7022:ea48:10b0:1b2:3bdb:f218])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b159:10b0:138:30b1:4c00
 with SMTP id a92af1059eb24-1b5d705e185mr11147607c88.3.1796675402217; Mon, 07
 Dec 2026 12:30:02 -0800 (PST)
Date: Mon,  7 Dec 2026 12:29:52 -0800
In-Reply-To: <20261207202953.1293535-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207202953.1293535-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207202953.1293535-2-irogers@google.com>
Subject: [PATCH v2 1/2] platform/x86: ISST: Set .owner = THIS_MODULE in isst_if_char_driver_ops
From: Ian Rogers <irogers@google.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Hans de Goede <hansg@kernel.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

/dev/isst_interface is registered via misc_register(), which pins the
owning module on open through fops->owner. Because
isst_if_char_driver_ops leaves .owner NULL, isst_if_common.ko can be
unloaded while /dev/isst_interface is still open whenever no sub-driver
callbacks are registered (e.g. for ISST_IF_MSR_COMMAND), causing later
ioctl() or release() calls to execute freed module text.

Set .owner = THIS_MODULE so the miscdevice core keeps the module pinned
while the device is open.

Fixes: 35f2c14d2a07 ("platform/x86: ISST: Add common API to register and handle ioctls")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/platform/x86/intel/speed_select_if/isst_if_common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
index 4c04f0bc9b47..0ce5cc868ac5 100644
--- a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
+++ b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
@@ -682,6 +682,7 @@ static int isst_if_relase(struct inode *inode, struct file *f)
 }
 
 static const struct file_operations isst_if_char_driver_ops = {
+	.owner = THIS_MODULE,
 	.open = isst_if_open,
 	.unlocked_ioctl = isst_if_def_ioctl,
 	.release = isst_if_relase,
-- 
2.56.1.987.g2ec0ab4260-goog

