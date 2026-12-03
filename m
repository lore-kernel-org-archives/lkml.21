Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=116.50.58.190
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796293958;
	b=vtDr+g4Q6PiRcwzgKlYII/aLd42VVl2p3wPlIX2jwr6Z7Lyn4Kew6/MA5Wo/lpgIWpkA
	 6KF2woUDjtGvKYOq8ZSdabgkzxA+/UXfCs8mSBtcFqKltklZ/e4gBe0OaGP5E5M3LEIJb
	 +aShYWQkVBUqBSLAI3ejE1UPqJ/HYPxyR1c1p/e8Ld7Vj/xemph5Y+6QxAXpNzh+80/el
	 RUx2pl9mHVDBVpNt9W4NJziubnwr4/9N62MOcbNvCd3GZVxGJYHRanYqw8PMrV26i+kCB
	 O6rkA3/HbHQGYT0vnNoTeUoNtzAET0SdDY2Xj2xb4xNogSxH1sJmc2/IXca6yl21mdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293958;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-MailControlDKIMCheck:X-Forcepoint-DLP-Email:
	 X-MailControl-OutInfo:X-Scanned-By:X-Mailcontrol-Refers-To:
	 DKIM-Signature;
	bh=m+zvIHLZMge1f7UN4R5O5PKQN3ve7ijjGl9cTE40e9o=;
	b=NgDqzUXX5QpdXrNIktVnPLaW0knAzUrRiYZRhBLnuFwmebPTNBuykovF9SQQEDuWio9y
	 Z51siYLLQvzUuSeBjgDokMJz35mVjBwjMDOc5XouOfFM+NcQb5843kZgrDPPKEGWhVv6D
	 zpcnUtsQ6nsjyPeXlHXUzKypMDiHFmTd2iRDD//OtV5RdPDwvOoDBw82yb0FUIsodN8Rb
	 f6UnNqff8uAZgrZs9TDi2L0pNtR5eN33MOY9DCtn8UZFno9cGSYH2Dy7IqEweIfSWYdEF
	 TIKbXPbnfkGyfDM+L9zsH6BsBjQ52RlAIi9RHHVBUY4/+RkQv4MHXIMkmmoVzXe8mDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linecorp.com;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=stJF6Fvw;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=QXuTfu68;
	arc=fail smtp.remote-ip=116.50.58.190
Received: from cluster-m.mailcontrol.com (cluster-m.mailcontrol.com [116.50.58.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0D4606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0D4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linecorp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=stJF6Fvw;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=QXuTfu68
Received: (from mailcontrol@localhost)
	by rly12m.srv.mailcontrol.com (MailControl) with ESMTP id 6B3AWRBg1815595
	for linux-kernel@vger.kernel.org; Thu, 3 Dec 2026 10:32:27 GMT
Received: from rly12m.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3AWJdS1815318
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Thu, 03 Dec 2026 10:32:27 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly12m.srv.mailcontrol.com (MailControl) id 6B3AWJ641815315
	for linux-kernel@vger.kernel.org; Thu, 3 Dec 2026 10:32:19 GMT
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by rly12m-eth0.srv.mailcontrol.com (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3AWHA91815176
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Thu, 03 Dec 2026 10:32:19 +0000 (UTC)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so18016335a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:32:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796293937; cv=none;
        d=google.com; s=arc-20260327;
        b=LrOFcgbAQpSDsxHePSZy3O7xyC0ychy5/DNMqDIooRDkNVnqxOh4zlSLYQ4l5JVZgi
         BqfpDpRURPOrG7oLBARwHDZHzFAvhw5vPIdLTM2394Ow7P9RHgsEBrcpkNnrtEoRF2dB
         hgGg5uRcpqIEwlLtL+7eaCK/LaKH2bk3cdXg3cSYvtJ0Oc5WNR9f9rWwlOlrJoX+foHD
         mE2m1dhwZy7o5oqwqa58sLKB6kDHY0n3n3+dM1ZvJMGFscje6r339/n280/V8myCPp+Q
         4iskDFNpNCDbQjuZwA7gU99WzcNIL872veKHS92y+qQtHokKsrKy/K2AAM6P9YVcNddx
         8MVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=m+zvIHLZMge1f7UN4R5O5PKQN3ve7ijjGl9cTE40e9o=;
        fh=+UAqBhvMlZBUSJn28MAOm4UeSZpoW5by/is3RV+z9UU=;
        b=TaQBRQwSGGPJyE1/5anQXnraiIHhsM6o8hy/7Ysg/ZVdte5wcIT0v5XQ2dNv8BDfvB
         Q0sbrVjgQOUNjFWKBeKayp1VEe+nVywbTzewn+FX66HLmtx1MB3ba9QguB1yRbMpqXbm
         mGQd6MWemsceuQABIMw8ZrDED8QdVttzC0o3IHNsnd5t9wD2/R5AQ5veVBqzMPMYoqMU
         SDs4hVvz2rw2wQrXzApHQPsD9pf9i8dvO+xDiHGLADZPaV8FZ5FTLaZ+nqufewUhK2uW
         CnJwYamHKCJ2Ivts9E3uLBHvFDAtXeOIqHUMihv0mABi5FC9NQrq2QGenuI4LevvFSNR
         M4LA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796293937; x=1796898737; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+zvIHLZMge1f7UN4R5O5PKQN3ve7ijjGl9cTE40e9o=;
        b=stJF6FvwTXVdDqEcUEtYixMUcO/2X0yAr4i2ROozmR3amANXJ5SY6IOYC2uoQG7W7p
         5bAct0FxfVAoCFRCB5E8zQnZwnGhx24x5b8PRpRL139mNb9IgxmbjgT2CRDjiSRlXvHO
         IXyINcDWQqgsk2V43TxTZxCkS+agSHRD2lyxo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293937; x=1796898737;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m+zvIHLZMge1f7UN4R5O5PKQN3ve7ijjGl9cTE40e9o=;
        b=J+hMhLwKMTeZyn9iO0j8YrjXjf3MoJ+VHp68AHBLrP6qV7cbw0WrdaBo1AZk3FrR4g
         Hq/RtHzkm6GSYccU9aNTWhl9K4Rqqip8kAQj3zu5PZ9TfiPcXuh57ZnqMhGgnK2qIwl+
         oBW8wotjdPfPwrrCpG7o/i4o62yPyjI2WjQRMQtu8BN9QPAHLHkNJ/OtsorzEpY0JSHc
         EOnst02s1JDK0J/DjPfshb/VSeKaM6yO0V8ZA/QZ/mWxkGJiINyVE8zNmdvfjnTu/rrz
         UxwIQvFEBzE1s4P229Xh7ImGkjyJmhWSSBmUSYqNfWw1gBNiBIUWda0PBy6C/cjMhnrN
         Ez+g==
X-Forwarded-Encrypted: i=1; AL+hErEiKVeNXEAw3KHqZ2ngBSQpOTd6L6QoBM0QWCqsofkXy7DD12soS6OObbFjj57RDsFITf7v4JHF6nR3hqo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vW/sdrBOA0g2EsHcOwM6auZzmJt6OiA/1oHHN4/v/jr+z1gY7
	NvYcq5et7Ckby29O3p8Ex1/8AwJGFIWbftCEVzRzKbGrRQgJ1AwxE8gXyzwgfO2bZJOFA9Vtczj
	Ch1D4+A5fPeFqR7ow0iktchv3FHgsaezWb5kI5ka8Pby41GpblQzlF+B5QFwSKhgmSkSt2Q+3pO
	DxeYjW9v+UBC3XISWklgWCZKoNjwbkK3BAZ4Qp06z2fN5Vi8BJ3/X5ITbjWLhov6Ib2P8=
X-Gm-Gg: AZFdTZcnTPGk4hecqU58iV+vof5wcOXTsSqE4YiNxY5Yzmh9g3LBc9GKRbaAyhQUDGq
	ArCEuelrS1prGObFhMCiE02C0V4Ce+BoVLfpRTodSh2NMuWgKYJIek83OGEj6+r9n99BbaQqK/B
	ma5AXTUMZgQkD0Z906r2Od63z6HwEcF1UX6K0PJcj208l0RWHYBvOnBmcdhVY=
X-Received: by 2002:a17:90b:4acc:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b41c9e4b1amr45627820a91.30.1796293936578;
        Thu, 03 Dec 2026 02:32:16 -0800 (PST)
X-Received: by 2002:a17:90b:4acc:b0:3ad:ce34:f63c with SMTP id
 98e67ed59e1d1-3b41c9e4b1amr45627800a91.30.1796293936039; Thu, 03 Dec 2026
 02:32:16 -0800 (PST)
Received: from 345703897596 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 02:32:15 -0800
From: Kenta Akagi <kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.51.2
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 02:32:14 -0800
X-Gm-Features: Aa3M54pf6EekDOMwegcGlvhwqyz_0CawV3f47bXlK3vcztv55jlLz4kt2_r9_28
Message-ID: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
Subject: [PATCH 1/2] nvmet-tcp: match the MAXH2CDATA comment to its byte value
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>
Content-Type: text/plain; charset="UTF-8"
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjI5Mzk0NzpGUEtleTEucHJpdjpkPsXZ3z5NxF60vLD+VCzCgTQGucKcDL5/LzIdD4yVJAcNvzeAwMaSt+xKY215HHzmMkB6I46G0gL3+Ym+Tfmyj34hGrGdEma7BeImnK9EeyL2vBlh8+Y0BxpNHxhLWgtzI2aGm3iq/+cVFm6RCiw2oc2RDCYxZSyzVA4FZ+ueE3oWVJkfm1izmX6Awnr/XrW0aAG1FVjyVAIF0S3YNOnIrIuog9YIKMWM5aE2GlY9+pgdwKpU+22P2aLo8+SSw8LFyhTnaWZ8aOrCSg1tu3V/yWGU5b43WZSF9EKDfnB9LFOvCw31zuhea6Z5NMZidCfcDyUdPk7RrTGoNE4vv+jb
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.216.71
X-Mailcontrol-Refers-To: 6B3AWJdS1815318
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:mime-version:date:message-id:subject:to:cc:content-type; s=fpkey82084-1; bh=m+zvIHLZMge1f7UN4R5O5PKQN3ve7ijjGl9cTE40e9o=; b=QXuTfu68dogowPcfDZMz5tAnfLoqXtZ5o0jkB7nVxw/l/L/3EKKJCeAiOTNbnqUMXBzpY2a8EtS2sVTRPX3r5naqNb62NNXJSHzne2yBx8LB8dUd2mQT+SsgIsYyHnzGVY3u/v/7/q3Htklyr7fxRVrTUTESVul9OS6e1svnvnqUP+PTgcmhO28QHNOs6EdK1m0Fj1Xq7FPm0RxHkZr2qvfv92f3q9h43gVz9qejQrSohuC2WSnAyvJIoXO3zsJEkati/C8nRPd141JNFOJ8gSjHYH2Q/Aq/2K+9y3pKFPUGxTBhbHWcGTOSCkP+fWKr+p1FE6vhum+w8hldTitQ+w==

NVMET_TCP_MAXH2CDATA is 0x400000, or 4 MiB. Update its comment to match
the existing value. The constant and its users are unchanged.

Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
---
 drivers/nvme/target/tcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 8a2e0e056131..c70804efb853 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -24,7 +24,7 @@
 #include "nvmet.h"

 #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
-#define NVMET_TCP_MAXH2CDATA		0x400000 /* 16M arbitrary limit */
+#define NVMET_TCP_MAXH2CDATA		0x400000 /* 4 MiB arbitrary limit */
 #define NVMET_TCP_BACKLOG 128

 static int param_store_val(const char *str, int *val, int min, int max)
-- 
2.51.2
