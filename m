Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172001;
	b=07fut5nTbFKC9LyGAz7GShfjjhxJv6eBQKjX2udxH//1R6UMlZzLG/UJBJ/wRPa6CHTK
	 XvIUk2BKLst7DDRIUrZByZZuGr87ugKvZ/8RNFc5rQHAZ89s/C7RB2xS48lT+rNQ37caY
	 Zv6bdANFSdUAlPS1xxwXMp+JMe8dNg10vxRy0cpUrxRHQN3tYPp3iKU8HM01Bym+pt0Gt
	 fJqcHzYRYsUQZEul6ZdsiocKdBuwuMZLB3lXLZ4S1HntaNKSnm2A/2U4UvSyH5FhdvRTT
	 I086w8U9tO9vdhfEBrKiIP59/TZXsmwa8Lnd64fZUp/PFqOlOFf1quXIRIwEk9ZgMuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TLfC0epgAvZ1XAd3k6GES3o8rlhE+WZcaUCvPeCwQQY=;
	b=zZy8x3l7eu9BRgCy2flOQarToH2LTSKsqSy99fo5uJ6OI8/7X0a+B4g9I6BU/aeu9+Nc
	 X9cuS6wf28AidzeyBv3f3IHPU5LUkh57ev854eIOOEq0AajH2dgTuWyp9Cc38kmcioyfA
	 jOsSQ02B9ccjiypgGfAqCguNkq0Xum4JefD8HjbC4WdpaJl7TWf8De8qCmuSQIAfvsUq1
	 c2Vd1XsucwnM6el1s/mYlGOW1WPDaWRvgbusOOFR8y1ovoSuF9WtxchSLD4NyS2kb77NE
	 vD/dQzRTNu7QW28j/wyNdI2NNEIAw9WlxHJB5qzvktuhoGCc/wnkV57iUarGdZkFAtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S1nduNeX;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C54606A332
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3C54606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S1nduNeX
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86320da67fdso14106388a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172000; x=1796776800; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLfC0epgAvZ1XAd3k6GES3o8rlhE+WZcaUCvPeCwQQY=;
        b=S1nduNeXbqoxlvQyoSvioIhZwSbEZ3Ck/A1uf4k4SwSk24veQeozLKlKp1ri92SRnj
         f2qgD/MQlZAJ9ljzYDL8r2sfwr6tgxoCDnJNKf/aclOOuKnQGVyUeGT0agDN1sGrTO1X
         3/+Wssni9LwseRmodAba/4PJ2vVAnStWzZsAiDxq+wknA5pw8/mSTs9GzDsKUumNOtPt
         oqn89Zx3X6FPi86+/+p2q/eVym6H6c4tgoL1rr+YV1PdH7YUI99SSW7vIJocD6imZV3k
         /SYlT53COqzd1wrOLFINqTjEZ6M9wbSyszVsNGq6dwOhjP7NBH3+4fpKx7WEFtmCRVR3
         isWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172000; x=1796776800;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TLfC0epgAvZ1XAd3k6GES3o8rlhE+WZcaUCvPeCwQQY=;
        b=ZMjuJO2XqDzij07ApF0U23alU5wdkYAi6RZDfCzwSRXsXQrHLmQ0SU5eW4I5l1efMw
         Ejw47oERnoi1/zdgWjsJTBOLJIFSm4XhmUnwxLtAIs8avNId0Nt9nngJc/uvLXaF1TDJ
         h6nr9jXl2gHElZgInBXQRn7MPvzN+yzLRDrqQT0jKlZaBbMHWdX4mdv6kL6D1HXCjdbW
         ieNCojnp2iTjGJXjGG5kKpi7CpH3KY9XeI+aslei/C/Zxmq5dR4sGUo1lf442NfUScmX
         m6VDcPJn8zX8bYz/YArMdilMiM20O9v0QqBhldlKIYnH5woVx0lSlyJ/h0UGmA394Kgj
         tSzQ==
X-Forwarded-Encrypted: i=1; AL+hErGg+PkkLTWJcVAkKy3VylPz6HW199Xo13YKqXtEdxerKe7w7qcdvtHvCfiikP9LYkxBgaZeQepMkOOiagg=@vger.kernel.org
X-Gm-Message-State: APuU4Z893CE5Gz9qhJ95/zE2B5x9Hzkj7sQpNBQLpwqjSG4yG4ggNKwL
	7kcZRG7U/o2k6G0AZM17Rv3HRYagcbzOclfhLNvzoTuAVYv8UMVzX741Mo5kr7X8jh2r3gLpZ8s
	5mV2ECP/swa4GhA==
X-Received: from ioy27.prod.google.com ([2002:a05:6602:a11b:b0:9c8:85bd:e3c2])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1387:b0:4f4:b62c:a3d8 with SMTP id 5614622812f47-57a0a937f43mr44240197b6e.33.1796171999554;
 Tue, 01 Dec 2026 16:39:59 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:38 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-2-dmatlack@google.com>
Subject: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: David Matlack <dmatlack@google.com>
To: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Vipin Sharma <vipinsh@google.com>

Export liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() so that drivers built as modules
can register Live Update file handlers.

Reviewed-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Signed-off-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: David Matlack <dmatlack@google.com>
---
 kernel/liveupdate/luo_file.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..de6c7fe6f4fa 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -936,6 +936,7 @@ int liveupdate_register_file_handler(struct liveupdate_file_handler *fh)
 	up_write(&luo_register_rwlock);
 	return err;
 }
+EXPORT_SYMBOL_GPL(liveupdate_register_file_handler);
 
 /**
  * liveupdate_unregister_file_handler - Unregister a liveupdate file handler
@@ -953,6 +954,7 @@ void liveupdate_unregister_file_handler(struct liveupdate_file_handler *fh)
 	luo_flb_unregister_all(fh);
 	list_del(&ACCESS_PRIVATE(fh, list));
 }
+EXPORT_SYMBOL_GPL(liveupdate_unregister_file_handler);
 
 /**
  * liveupdate_get_token_outgoing - Get the token for a preserved file.
-- 
2.56.1.911.g883d8bcb20-goog

