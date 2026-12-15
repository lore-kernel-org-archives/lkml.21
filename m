Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374446;
	b=NVatLk3qRBPnDWoX289Om9BuI6Gc0vBEaIrWptUrW8e5XDCRmiAAVIUxOX6Sf//9tFfy
	 822QPRrr2dcmZCO3xU0dlBtp5tI+XEvmkYrlt6DXkk2WHah6XFTVPSQ4sgl7iKoya9yFj
	 0BuBawwRWb+Na0E7WSbCZJ8D/9Gida9KShXKZLYZjBRvWjQNGqTE+4/3ZYkLCTUx1I+Fd
	 kFy1Ataw7Nmo5k1txjYPsOjEyBKNtxVDe3pXsgPPoPU+LzY/tJ4ogzFniWAgRv4TJatM/
	 6JzWdI/J0l0GrZy+y29157hkLbHKBlmc9UQWaxr4l/1A1RK8djK85Nv1SMjSwvvv5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jmTfviNBZ2PJ3obzZOeVksjOI3WbXia9+0fnOaCpyNc=;
	b=1JbEmjwYqoBV+cG0ETQfTKMA6XLP9vkpqvXnEPQ7Ycb84P+Ttfb6S0Ybo0MWf1tx4Yo0
	 NJCcukL7o0iTcqputh3V9I4sFQz6z2VCq4hKbPHSvhn84Ff/XmCJzURAtslLOSVj7yfuV
	 LsimDRSm8LPb6rS1WKjJwaqlWCkecDaUx8m4a+KrpS8ZfJcoYthWha9Y6jTCG+cXEdvqj
	 Ba6qRaeg+/u2KM7XSc09CvOOTD2aic/eevSu3Mhh9BaVJa+0t8gQ0zXdz1xVSAWf4WgU3
	 JJx96W2p7lx16+zgZ7wr5Nwu1O90P/KRCbyGQ/H5oOK/yb5vtbcjPCkXs4UIWgOIYEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WQ+NNLWF;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B06606A699
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B06606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WQ+NNLWF
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1522604eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374445; x=1797979245; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jmTfviNBZ2PJ3obzZOeVksjOI3WbXia9+0fnOaCpyNc=;
        b=WQ+NNLWFNsDYQ28Hsi5Qp6hQqwoTqYvSkVJSNfs8Iz5JY4/cs/bz1yXqt7SXbgPVuu
         WEQP/GqkZzS7yrRof3PtKcTU+lrNI+3y/GnAi2IAnhBKWCpUcgBeDb4bhzy5EdKwuMQa
         GCLylLnUlHV+sNq9c14T95665uP6trhci4pnEKUYNIJD1TWRjU7UDnRYAHuTFQeR8u6J
         SsvUdXCFQ9Ju3Z/l7C3DJ7Y/4xzDvECm7anAlA3UGaypqfDtssExWMRzBoPAxbOPCkNG
         rDXDRD7/OEtzjTxzGB2LNP4RWAHn4Ehevobqkj40th4knHMiPIoB47DVT/2ZBjq9KkLh
         PzGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374445; x=1797979245;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jmTfviNBZ2PJ3obzZOeVksjOI3WbXia9+0fnOaCpyNc=;
        b=KcsqqScgX1YSl5Hw+2E7vbWoFW0AE9SSIOOu6+P8fmK/Jgo9F0dpM9RaoNpd9HD9nk
         EsNOZvlpMHJgP/cMXYCsLadh3zQETYYCJ75KjmIpYgAs1Bw3Vroo3CLop+3ZyUOfDZMk
         5dZ6Y8wPW1Rho6PCMuEPfTkmT0FokFN4QmQCmGEWLS/kb1q/BLKDW0jCIBecNMkqduIe
         fXwop1uyvudJMGlH5itEj5qCGTFpUNfyEKZx9Y0W+hSX78XA1Pe/gIx3GeMzYiR+C9wH
         6nhXSb6I4uBsvWmdU2QFLuTYPiop0Dae4mHa/7a0XGEaPxz3we3k0ZvMi3dd7lE1OJjx
         5lJQ==
X-Forwarded-Encrypted: i=1; AL+hErFFQIbjen6NwWopv7R9wH7FIU9ekZ7Zc/s9eE6IUgFCkgc5HEkvIkO9JTK3ktxZX5k4/S8FzI7/NhmtsoQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTPwI1+CTIrbFBUPWWz0GoDb6Rv9llLqsncZWQTGY/po8nA3BE
	P++Dd4myIYKfWISFQB72EL5VaufOrXJAvhh2fRo8CEYv3WboZpd+qaW2ego5P+ZY8F/3O3nHOz5
	rAxq8k8sAWg==
X-Received: from dlbrx10.prod.google.com ([2002:a05:7022:170a:b0:1b6:23cb:ef51])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:271c:b0:147:a685:9125
 with SMTP id a92af1059eb24-1b852638c20mr864771c88.2.1797374444997; Tue, 15
 Dec 2026 14:40:44 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:37 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224040.2178750-1-irogers@google.com>
Subject: [PATCH 0/2] media: dvb: Set .owner = THIS_MODULE in dvb_ca_en50221 templates
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Jasmin Jessich <jasmin@anw.at>, Ralph Metzler <rjkm@metzlerbros.de>, 
	Oliver Endriss <o.endriss@gmx.de>, Daniel Scheller <d.scheller@gmx.net>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

dvb_ca_en50221_io_open() calls try_module_get(ca->pub->owner) to pin
the CA driver module while /dev/dvb/adapterX/caY is open. All other
dvb_ca_en50221_init() drivers set .owner = THIS_MODULE, while cxd2099
and ddbridge omit it from their dvb_ca_en50221 templates.

Set .owner = THIS_MODULE in ddbridge (fixing missing module pinning when
the CA character device is open) and in cxd2099 (for consistency with
other dvb_ca_en50221 drivers and in preparation for __must_init).

Compiled as modules with Clang (LLVM=1 W=1).

Ian Rogers (2):
  media: cxd2099: Set .owner = THIS_MODULE in dvb_ca_en50221
  media: ddbridge: Set .owner = THIS_MODULE in dvb_ca_en50221

 drivers/media/dvb-frontends/cxd2099.c    | 1 +
 drivers/media/pci/ddbridge/ddbridge-ci.c | 2 ++
 2 files changed, 3 insertions(+)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

