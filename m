Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675406;
	b=AVFimfmBL12YC0W1wsXJbLwc1Fz58GJkJ6h5ozJpkC9tLTLHTKRXgWobQAibT2lPkvLI
	 OZwJGIe0eikpyXQQJ5nuxd/pAOatvU1f/ETiRjuU+71PvjUcEtc0MySPrfvwO0DlcREqR
	 0InwK6iBEdyoqBIwOP4vC2KOFYHDQo1nTUCrkAoJ2kS9N31JnFKycxD/uz7yVVWR9cfh3
	 6ozmfPMzDMgK0jbDMI4Pw1L8zfgP8pM3HxpZdmAQaAESN4bLCPPIKLu/z15YJg/AxZdH6
	 Z0vDd4w32MS/qpvC7vP5p9QYTwzTH8sHPlkLxVUjGnxhiyX8bPHnZfR3F9+nZ3CdsYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EZijl/iipeMSmVjHwAga4jPkU1Aig6WDk/hDmUPEgmk=;
	b=YKu+fyjyLctTRKGQOfceWGvKJc1dUkjkn1alHwANNPj30Q8GWSE3brsO42tQkUMyQcwU
	 tKS+cmByApQLThl6vv15IMZA9P9LLTC2t+g0Tsmlq8kA38PLdreRHO+QBAHJSC+v4gSDV
	 ZAxwLmgXRIwSFeejXm1T0xWMKpXzqQdKgV9XcxsIQS8YIXTVmznxfkoQQsbUcBgR2yHS5
	 VsD1rQ58DZ8wt5OdUklvK6R/lZdBf3bOT5pSOGxyIh38wElRvEQrMoGfeg/nDIEkK8IkL
	 ZJ0QWXwtBiTG314tOV4dNiEkVGOmCWYdbKxi1aT1VB30cNoudRikw84gVmV1WbCHg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JxXdA2cU;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B5A606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B5A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JxXdA2cU
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso4756858eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796675404; x=1797280204; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZijl/iipeMSmVjHwAga4jPkU1Aig6WDk/hDmUPEgmk=;
        b=JxXdA2cUuCtxe4sigg0bcNOUf+Bz6jAn10bDTHTZSM6dNsTNqwYag3CZxTI8nB99d8
         s74MfASArISIw8KYtTEIiMfyIM1t3DdIfAv8dR7vPu3fu2TjUvLqZzU62b3EymFg2JpN
         APzsAttbaXbgQOsA4BRPzb1OeF0GFoL07FOffxelS4841JAWZceYq9YSvWVWTaqHpPoC
         RcnTfoTdkN87AVIpYoa/onvTqChhwaL/VrSPA1JqNDcDrDjxcY2zDcdgIKnh/nNHC+lI
         iOQKgv59jDe3/B2zi3jE0HRWVIqUAWoMxzoBQFY+vk4t+3U5ggIagwojE418F7Pr97WU
         cKsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675404; x=1797280204;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EZijl/iipeMSmVjHwAga4jPkU1Aig6WDk/hDmUPEgmk=;
        b=qBBdsbrGUo2RJXJxBWZhnHBLOrHnfhLgjr8Q2K3wUdWo0J66hIykdFY32A4vVxnxrE
         /eyEolmtSrvpvKdIppl9LIWFmHkxUnY9ypEy/C07MjIp5y5SzSrxU9VEwcR484D3u1I0
         6zr/gjH3jR8dGkTT19mqqFTe2xQNpKEeKSOkNU0cIgborRxdcpDkej2M/6O02lPg+QWN
         AqYmMG7tJ0lGBh61J6BB/XEbWwUlygmzYZvhpZOQcLoVUbJlLeG2E+JmZUx2d4xDELC9
         UsLYRYPEyOjvICB2PtvGEm9/3Mz6KHzwf5w1cmbQRUXi0DSLdy0ACMD9Fou2HYw/TnCP
         HvMw==
X-Forwarded-Encrypted: i=1; AL+hErFqDfnpd0n9CBLEls+GkUedeBn54Ck4LZbVPMBIT6C+DOqu3Dwq90/sHoQwnJsw5rTuJ7+n+Wa9m8LlER0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSKFR0mt0NzqjIlrMiSgMavah055AZK9kx9PmtPF7Wk2ycD6Is
	UQKk22n2StbUYUSHyEb/tgfr5sSfqsfXueZMcg5te6J3lu25TLxr0hQc1qNg6iLURAEjkgdSjZR
	6YGcWIvTcDQ==
X-Received: from dycph6.prod.google.com ([2002:a05:7300:dd46:b0:387:3032:9290])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:6202:b0:389:a95f:28ed
 with SMTP id 5a478bee46e88-389a95f2ab3mr1005908eec.11.1796675404086; Mon, 07
 Dec 2026 12:30:04 -0800 (PST)
Date: Mon,  7 Dec 2026 12:29:53 -0800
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
Message-ID: <20261207202953.1293535-3-irogers@google.com>
Subject: [PATCH v2 2/2] platform/x86: intel_scu_ipcutil: Set .owner =
 THIS_MODULE in scu_ipc_fops
From: Ian Rogers <irogers@google.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Hans de Goede <hansg@kernel.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

The character device registered via register_chrdev() relies on
fops->owner to pin the owning module while open. Because scu_ipc_fops
leaves .owner NULL, opening the device only pins the underlying SCU IPC
provider and does not prevent intel_scu_ipcutil.ko from being unloaded
while file descriptors remain open.

Set .owner = THIS_MODULE so chrdev_open() pins intel_scu_ipcutil.ko
while the device is open.

Fixes: 5369c02d951a ("intel_scu_ipc: Utility driver for intel scu ipc")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/platform/x86/intel_scu_ipcutil.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/intel_scu_ipcutil.c b/drivers/platform/x86/intel_scu_ipcutil.c
index 69b36ce41fa2..42092b4bf1f5 100644
--- a/drivers/platform/x86/intel_scu_ipcutil.c
+++ b/drivers/platform/x86/intel_scu_ipcutil.c
@@ -125,6 +125,7 @@ static int scu_ipc_release(struct inode *inode, struct file *file)
 }
 
 static const struct file_operations scu_ipc_fops = {
+	.owner = THIS_MODULE,
 	.unlocked_ioctl = scu_ipc_ioctl,
 	.open = scu_ipc_open,
 	.release = scu_ipc_release,
-- 
2.56.1.987.g2ec0ab4260-goog

