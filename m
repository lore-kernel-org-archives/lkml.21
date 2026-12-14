Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211014;
	b=tTHFkQ1W1VFCQqeBx19Onblp/MQZ+/mndF0T/4jV5um5Qmc4Dg70653wRA8X5rDv7dHh
	 GVs3FAZ16u2bZFV+RuZPw75Xn8NVntTJzj9RRCqDql/tcO3xCtSd53yoiZSCPptCIhQrj
	 RqFmf/npG52cJSnR3AGkRuKTuhbcMu1ZekXikjDawFzzdilZq9m6QAUoTtjmoYc4zFMoB
	 6vv/efRLEtjwn7gxakNUHrqvZNtF8tzumXFBPk+4FqybUqUYkQoQGQqCfj/ZQPgxcQIMc
	 j1yTuYmrzzXItB7SAO85vpus5Nc6Zy1p1tRtedq5T7/zjE0A+K4HC9HL/UmbjSWxWHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5ICRQx5JjG8JhlmFOZ/HdtLeH1dq2SP8aGOBM/bbrNA=;
	b=jORf67AKKk7JePTme4m604E90sq0JA7dDXClG2lyar2mAoXejVOZuQfL6hcMz6HGOLB5
	 SbYthvq9wYheihWEhv64SmtukGsEPRs7Pp5YdLE8b/+S7ulYn6+i2MVdue5DXF59SA2jn
	 LdxRPYue3beIMJejpclS2NS8v06n8wTuiP3mdIHTVfQRZCbGtDMh01zqTrr2kqQICEW6Q
	 WyrbV+xRIXYuKhU2H5YfEwb41ftNFPC4EL4vT6na2O0dUC2wrhT7CG86INDz8/4JH8+HF
	 HuARxCg4uPV2tBvW3l56cWPDmpDsIALIkEG6yvGWNozIMb2Rl8wnF97NfQsY4hhKhJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FgHcmK8F;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06490606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06490606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FgHcmK8F
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8615cc92488so3519396a34.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211013; x=1797815813; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ICRQx5JjG8JhlmFOZ/HdtLeH1dq2SP8aGOBM/bbrNA=;
        b=FgHcmK8FhuNgueLqwWRbki0jNs45n+9FmR+Y3taN0ndKtUQrchT2JcdfAygz6xDtAW
         bs/AjdTmuc/S16TSA/Hifv5GWlHqVP4nm+qqH0tIilAwDqivZnRg9EXSy8BitMoaV0pG
         YgM1jM1cbRoKaDkanuaZ9xAx3JUG0U9v4qUVy7EtmbtxSaBKp5bAtQo3zxBwcmqN5CC3
         jFzrI7eSaLxu9zYPl9CbizzeuaM3w/P/+MWido0Os/H7G5prIgQLWhNJrC+eJkdtggdI
         ijmqjANW+LtXEC5CS+y7Et+6a92ENTyq7P5mqPE0U3uVafqxNeZr45sxx6NQ9nZsUBzz
         aSww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211013; x=1797815813;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ICRQx5JjG8JhlmFOZ/HdtLeH1dq2SP8aGOBM/bbrNA=;
        b=gy0S0OnK15umkOPBQ7f1CTDf5dkOQcEMY6G0M6HriXg/HQ+udJpgl9FmHa4/ejSSan
         9TlpqBFXypXRIXar73tfpuF5oDAR/YQEVk27LvDNBjK6uo27340Y3eEi//AakemAW6gq
         jZGRn0c8kx7YLNXTxczoabi8Qy6WCovUicljYyfVDPAMbQp4SCxuZCsbryKm67ZSlktV
         58VkcHwGaT28sSVUG3U0SdgIgwUEu3MkqNhODzHzCASivccbuPd1zYkV5hNC4UqxFJBk
         reveFY/p/qq7T8VFb6mK/37tuYFNzSgCqNEYGH+HKh/aNBP3bXoS3g2ARHV6icOvKX9q
         LLaA==
X-Forwarded-Encrypted: i=1; AL+hErHN8JUPpYla0ZN7Mmf0tQfVjf8iF0+5O32Eabv72Wn6s/u5f/AqDjov1kx3fQbFbkwQMtCU9B9MiRmG6IU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZLHhzv+CVVS2zA1w07sjlulAS+ViuuNY24+yAjF4ChbTpvaEk
	FCPYKcA0a2Qhn6upm6mIzodFBIBPqxl8PjVyjR+XdfOKkg6gldDlJL/TmXUBQi0A4+j+M2R/WEi
	RKaBSyv88RWnP1w==
X-Received: from iobdk19.prod.google.com ([2002:a05:6602:1b13:b0:9c3:eac2:1bcf])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1522:b0:71b:80a8:27fd with SMTP id 006d021491bc7-71c5fbe157bmr6194025eaf.69.1797211012844;
 Sun, 13 Dec 2026 17:16:52 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:31 +0000
In-Reply-To: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214011648.1324877-2-skhawaja@google.com>
Subject: [PATCH v9 01/18] liveupdate: Export symbols needed by modules
From: Samiullah Khawaja <skhawaja@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>
Cc: Vipin Sharma <vipinsh@google.com>, Samiullah Khawaja <skhawaja@google.com>, 
	Pranjal Shrivastava <praan@google.com>, David Matlack <dmatlack@google.com>, 
	Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Content-Type: text/plain; charset="UTF-8"

From: Vipin Sharma <vipinsh@google.com>

Export liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() so live update file handlers can
be registered from modules. iommufd uses them in a subsequent commit,
and it can be built as a module.

Reviewed-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Signed-off-by: David Matlack <dmatlack@google.com>
Signed-off-by: Vipin Sharma <vipinsh@google.com>
[skhawaja: reworded the commit message for iommufd]
Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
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
2.56.1.987.g2ec0ab4260-goog

