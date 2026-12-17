Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526806;
	b=k6nKiN/pFFkSX7pOvp8O9zCA6gE4aOQSLIu/MkB+CD57LR3Lqb6EVCnORz93wCcH6+ce
	 iIR+J7quwGKQYVNxI5bdW9/QnpQdJ0rRVxicpIlw/YE5o4DvWy+ebSeuc99sjYXcmhFHF
	 UXkrMP519xLsRgdxBaUyGplEXl7i39wD4BX7XfD4GnuBwfQN9K0WkgwBOXEz72SE/NO9d
	 Rta5a23ImRwH1V6PGvEtoLJcp9LJSnydxMt4MrQVvhoBeQ121o3wAhgVDmr8GQnEOFOSA
	 M3DlRe9iIA2ICivUD39DnQsDLA8V6/Bi6wR+jEVEPgKbVqCA6p+HMtf5CW/7JQ2+fcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
	b=2Rpm5OTGRV+ZtIkz3LJddRSIFNK9ikDcdeWhHkuqCCf5Up0AC3P2D8Cb7vSBzpgEifw3
	 Z/oWltdNBgm10y1iDnZyO9QNrRuU0TBajOChjTdazbP44rQTiSTc8rgqQDC+8ZuSK0rDq
	 EqtoE1o1UjjJA242+N7xLEr1OsIgaOO0V1cCM3L668RAYJudaLnNbDqVbBlSAJzJs/vES
	 aOImaGwMwaAWldbCbgnyqPLI8FNeoU1BN4Z/AptP2l0GKfjTFE0kBDwNbVPlOktViI0fd
	 mG252HFN9enbrb5+dtz064UdGDjNfDikmB9/mqUrGyXCyO+SZ7Mjoigx7rd/UYlGm2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Qlg5vn7K;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B25606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B25606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Qlg5vn7K
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so7430615e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526804; x=1798131604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
        b=Qlg5vn7KMan6MEVZ8GaUY/N5ZuS7D3cuY2UYjjvDqtkXsQkPAE7/TFtqtev/cyInJE
         zn+8ky50aKTzvAA+PSdnfrSjpJq3wm9sRSk3IVvYa6R9SICcax0Z7LaZseqDwHfnrQb2
         Y7dWp6V9i/9alAqBgtHCIkICkjv+1cyJToTEbK9H322KKVrD+M9PiWLnNc9oz3a1Hkv3
         b9ZdrBcyBu4vV1pnX5PbhJu534W9gfM7U3jnDuzctXbO7D0MXMUeHNIDwWZlwoub7Mus
         bCSU/27wXJ9ysINNH5YNLnDdQDRtbEmRtsSzVRGmoDqRuZRrnnupCSqvVqHDinY/puCS
         qCMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526804; x=1798131604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
        b=NJPfrzYdDXrW8mufi0DAOX08bty7K2tMMO9ojobiufXyDUhIGSmTPffQx1/pa+dq82
         6IQxjUfB0PWhLLVj+wFYKB2sEGe3upJi9dwsH+o41NOC7goe7NZE/LABhuJbHsNSKdGC
         KBUMamxANE5i8GSztZNKZc7+ezeg2Vq8hToG7xqDX7vC/VBesWg6yb+huY/lXuCXftgh
         HiX6OdnyECI2+ZpYLDX1qwjGJoDfNZEn4lxpSuI0UtB7WL2LcVKA7EUHY4FCdCStSggN
         zVm6PLqiVExf2IJ1qZpncdZRrzZCrinz+32WcCxeSOI3VeDT+RgiVF1Y/R2g2074wsfo
         8yig==
X-Forwarded-Encrypted: i=1; AL+hErH2/mGBZBFvDJ82Ct01pHiQ88dTIJ8expIzw/Zds6yjIVMV/aFlHRA/TPiOgN0JZCDYwYHjVFnKyABbO/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEveMsUHjScyIqZ+s1WyKe8mTpVEgwij5sOBfcysw760SAol7cw
	M6wEABFiiET8mHN4A5ZgBHsVa9+Vph+GomPzoNX6QDWoAJZ4QYGTgPzoL/YxzMRKP3M=
X-Gm-Gg: AZFdTZevJ/Mg/5xxBqS//6FSPTZ+nsvFIEWdsrlX41c5ufB10+X4bU/K+Y131V//OVe
	OWC3xGRXIK6J8zqfTgI+Rk0JxlY8Jd0t/bv1lPk0mtkHcwIr4JyRqNEM9N6YcaiE4+vE0SPMc3F
	4nSFffH/eqVrzoRrRFExnOID6l2N/qs7Cwm90Oc+/9pTjB++rWH9r7iNO95ae23BlIk/MYBOz7g
	LtwlCjz9vDWoGMgEsFRBUU0zzd2b1lS4QEJktZnYv4ieK9P96s7pcgTKfQ5wfK4daKUZBItIt+P
	xqSUsXj5vhiMz9YrOx/ueaP/jRAKAbcG69PhyK7UtF1phq+IYC8t83KaNUpKni94GGG3pGFsQe8
	8qwaKvFm6tAm5rHQgjoN5KwEgCfR8WIXri52Jl4EGUk6WFzQqUSyeNJFWkQRa4NLYMUWPVmnzzz
	CRqJGSHaHIQcKxjUL5Js7CeH3iK/tzJ1kQdsJRTXCHle8+JUFUZWkjkMx+Am43UuTpn034oY1VP
	nxn/mmTPgd0z4zhqsWGGJLj58lZaLRkYPeZ0WoF0ieAG6cij51uWvFiW7dLZoNW68ge+ogg0wkj
	EuQAT9f6GGSy95G5j/h/qaq0v58tCJZsrzTUysiIuvv9121epsqVrAlfgmDbOv8K7OsiREOC1RE
	5TtjjY2ilxWAkejsk7LNLju44zuhzhix4QSiP0Oypq9QCSp5D3u4=
X-Received: by 2002:a05:600c:e544:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd9e0cc965mr37905265e9.23.1797526803766;
        Thu, 17 Dec 2026 09:00:03 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:03 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v4 01/43] ceph: assert mdsc->mutex in __verify_registered_session()
Date: Thu, 17 Dec 2026 17:59:13 +0100
Message-ID: <20261217165956.2732454-2-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

Its callers must hold mdsc->mutex, and this series adds several.  Let
lockdep check that.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..1e704151c675 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1091,6 +1091,8 @@ static bool __have_session(struct ceph_mds_client *mdsc, int mds)
 static int __verify_registered_session(struct ceph_mds_client *mdsc,
 				       struct ceph_mds_session *s)
 {
+	lockdep_assert_held(&mdsc->mutex);
+
 	if (s->s_mds >= mdsc->max_sessions ||
 	    mdsc->sessions[s->s_mds] != s)
 		return -ENOENT;
-- 
2.53.0

