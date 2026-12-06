Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549818;
	b=GiKiCX32V9o9vMKopMag7zshbvN/gMxt/XzuInsndlFybCS81p8Iddl/ylyG1Pt9a/VY
	 LGJ+pJqt1+a8P7JblMuxGSp41PWYT2JueEpdPIyhQbz9MQ9mOKPfu0q4ZNfXiQPbr7Sgd
	 Dzg9n6kiDkvHivLfH/PZDw7P3zOgxZgERIru2ttpDRhyOufda3OZp8+4nzU51rIC/eQ7v
	 C85il1DHBM3ruv0gzJMDz3+0cqX/DAxuvcwcQQAWutpU8LKDqCUicO2g152Dn1+7vWXG1
	 5kOBr90vi0KX5b/+JxxQKoKC4FaXO0bd1ZVGAzEIpVvROPpmIcoSzh3clyjyzSG6aZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x6ifwI3EC5o84FUnLVxM8ex/EU2mH9Z+dJhNLkWXtuE=;
	b=YhzB1egSOIZ53Meojg0iM7sN/A9DF82gGF2/wWKiNyuGu1uChYfdYaZEVWmiX4XiT/dn
	 xdaiW0PgYNFYr4yFE6B3FA9jDsNfkY8kgnA/VNNxubAGOUd06P4gFwzZ5YlqqkQgQAuP9
	 Ofr9tT5LoC6YoQSJLW0b0OXAbBPTsfR0ELaiHQsei3KBXE4pxTG4JShBMLVM+Dwz8Dgns
	 RibYkLODpm+TPhGXlrQ7yBmQQzbhlHi3Ap8exQRoc7PULYnUvuRD7BuhecNxSKeQUw7z5
	 6HGUH4m66HfzXWkd7IK44IHqvJskoOK0krfh4QVxAF4wFtshe2bA8FUp6kRT0BVLZ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvGZmXgr;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BEF606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 09:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4BEF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvGZmXgr
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so23857065e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549816; x=1797154616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6ifwI3EC5o84FUnLVxM8ex/EU2mH9Z+dJhNLkWXtuE=;
        b=WvGZmXgrgZeUw7aTlqDBUY/VX/mSMvpGrgn/H2OPyR46me4fJqoBxfgT3lF9g88pVQ
         vMMc9fqQsRTOOVj7A2bcBtJqoictVghcOyVT4nJPN5keyUujYbHsc6SkmEafny3fMfni
         TAjnOyb3rzrT4Pj16nH2giK2Of2P/RGTrAk+hr1+EX0Vol85RMiN4zTVlJH3zPkejC+P
         kJKXVwGZPHdlT305wFGjxphkM5Kle7O2Q0MwdPfoGJOrMX8XziFJ+Cmc7ZlT/BFMkj2m
         DRLsQ8LNafhbb+ny2W/JEqiHf/vJOdSsQJMI7syaHQLy9CPKIztLQPAq7Jf8TLHdasjb
         9XhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549816; x=1797154616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x6ifwI3EC5o84FUnLVxM8ex/EU2mH9Z+dJhNLkWXtuE=;
        b=s98guQwjrxTUDYe08x45+siENUH5ZQGMhoxoU4DuomTeO3Oq8LnAZDIZNRReBJaALv
         mnjrOyeETo3n1SjUVEtdMY8jytvaaikY6d2fpKNUGlE5xlOHIsFCrI/1shlR1p3hoqD8
         FueUAKSLDziJLkUCePT0ri2yhqx8Pfboe5c/5TJRSS6lng4l2t9kfbY9/LCFxxHLIgWO
         IduNR9EDFCHM5X25yRquJMCC3Vj5LR+5peKoLOV68K87uWoTpxiOJbQj/XG2KsZbvHTz
         vEv1V+VInLFcEaictOMfzld5P+SeOpqywRBGN6romPIiUDRW0uGpMaAilQoxLYtXqNNe
         0KZw==
X-Forwarded-Encrypted: i=1; AL+hErGS9dtoIkC8HM68/KpqH+0WNiJMRyKDMpd12wCSyMh0BijY3iVqkpHfr3WFwHpguEmK5iZ73fm27HU3Ngc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9l0fb+7sWk+W3NSfKr/v0DuGzeUDbY9Q2ZI86KfdwgPDPKxpPz
	haAvO7wPJJn/f4Sm3VZRjxfaBobntjpHVJDJDBQFCIAJyTAQ/Y7jI5K+
X-Gm-Gg: AZFdTZe38DgBWdGtUrpFba2HgkZUnldbxlQNAGo+N4UB8hQnereRjOEPjO+5jLGOlfE
	WAiHMmtjczYuQI0uHD9K2xqOKXTMtHPNKTSfDPLOAdX3Nmti02NM76ZWnqJ5v9RxvZ2MGcnAA8I
	aAJf1Hh7mqqw7NII9K1kzSCXAZY6HywTIJrVKJfJp8jEfum6qroBJMefSdJbnhYQCVkSWr+d2uv
	9lLo6xhnL3Wo6FtgmNVDe9QvqC5sCvW32jcOiVnWqUxy4eZCI/evr92/LnVzPlOMRM2qXdNMzVT
	7icouW9KkHzatLESY9JKh8ILFSF/aGGILuHinZFWlFiXim376ukt1rQMQwhs8IFQxu4fgKSkCzO
	GlBzHXO14Cwes+bqv8iIv0CBUthWLeHvFq+IMEbV24dlecE1SOzjxHiJ750CRWSiH7IHT5yVrh+
	mfoKZ4WFmXARcaei18u00kThjwyg8zX1QpQV95DBPpYBioR8X8GQ7HFXcV5isvdktuXkma+2cEL
	9tthqs+CKwSIut22ZnE9B6KtjN/LB2eeesV50SFnrxOBcHGs8gGDony9NtR9lGW21g99bOsUN5V
	2CPy80EfUGV8gVMDpNEjFQcfNlnSZVmMTq22lXBKythsR4gkzINCY2nGE+r2K4HDo6116GZb0gj
	xSJacx5IPZ9c8RvJ5nm8oHY8gWoKpgm1n3MawRk0zzUaRrI/KNv7wvhCBnaQ7BGQezRDXdwMOr7
	K+6d8ZvTjghQ6F
X-Received: by 2002:a05:600c:4595:b0:4bb:c483:ec99 with SMTP id 5b1f17b1804b1-4bbeb6ec489mr134696035e9.4.1796549815898;
        Sun, 06 Dec 2026 01:36:55 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm203859125e9.8.2026.12.06.01.36.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:36:55 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>,
	Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/3] NTB: ntb_transport: Lost link-up after a late link cleanup
Date: Sun,  6 Dec 2026 12:36:45 +0300
Message-Id: <20261206093645.95221-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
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

Sashiko's reviews of this series are right, the one on 3/3 in
particular: skipping the scratchpad clear before the first link-up keeps
values left by an earlier user of the device, e.g. ntb_perf, and a peer
with MSI enabled can then take them as an MSI offset. Please don't test
3/3 as it is.

For a v2 I would:

- 1/3: take the link state check and the link_down_pending update in
  the event callback under a spinlock that link_work also takes, so
  link_work cannot start a setup between the two;
- 2/3: clear our VERSION before retrying, so the retry does not read
  the sizes while the peer is still writing them (a size of 4 GiB or
  more cut by our own clear can still read wrong);
- 3/3: replace it: clear the scratchpads in probe before
  ntb_set_ctx(), and at probe schedule link_work only if the link is
  up, instead of queueing a cleanup for the link-down seen at probe.
  That cleanup came with e26a5843f7f5 ("NTB: Split ntb_hw_intel and
  ntb_transport drivers"), so the Fixes: tag should name that commit.

The case after a real bounce that the review of 2/3 describes stays
open; closing it seems to need the handshake change I asked about in
the cover letter. I will wait for your view on that before sending v2.
