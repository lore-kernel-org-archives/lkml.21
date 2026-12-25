Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194524;
	b=z+BWQI7dT3qLR1ryK4p/3j5ti4D1VlsFS6dK6Bm6uCvSXrsz8oN8Mk8fN967JA2FDGkg
	 Tv2wWsfoB4siEEUMINKKEq0F++bwHCKIMgEh2ELwNe1V1qa80+5DPmANEVIzIqg2ePY/y
	 P61siSfrOURqdDnhOv1zGLPlHJl06QbKpJTR6cgSVg/xm7iQ2ilITRJk20DyBoFN4W8kR
	 p2ipN02bq64N9ssK2DOyT4pjT6Eueasa22cNQQFKTyKuZHZo1Ugydu4HxD/I/mLC/1Hfc
	 z2eNEpHfuAABGNEpQfUYYrcdgcVDYxMWwWR5HBqAhm40pB9rVSpJUXyQTmDRlmQkyuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194524;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=s7mw9pEdI11dT9KfGtqsLw/KrwpsiZy/EJK1PpPzbQU=;
	b=NFJxOPztOWAqN6NH65brrYQpk/ZceCkdrpfPB1brCStPFMb4xbzA2dE4mBJOk3lK+mP6
	 rzA5xuwqc3jGPY4gSpqpcK7UdO8/XCRmzjS5kQGFyRuVE49fQ7+g2oHHffu6XIb9SEwMB
	 q8JNxcT4w/0GhqGaJ3bU23yy2w5yIeY70nZ/9seJnbdVKPbmADxCIn31on/5wGXBlz5dq
	 O3Ddft+F9+pumXf7UGDu/RZ9f4ozXzVdaSRUNJmz/yPR9R8SDgWpQMtECuTh2xsRmzSpA
	 kR143BdDMwVnC5YZykXcKwnXLhgtvsFJtyQDPTEhrysWXnQM5sBzeUpn9sQHGv3PvoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LGdC7wWw;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F6D606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LGdC7wWw
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso76302a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:28:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194523; x=1798799323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s7mw9pEdI11dT9KfGtqsLw/KrwpsiZy/EJK1PpPzbQU=;
        b=C+F3hUsu1zDWDJco/KWPoX69qHYz+66NKDX7R+rJGgqeVYiklj3uqy7zg5HMMlYuw4
         9Id9IV2feb+dmj1Dt2LUr6NljfNtSiNEQk4GNg9SRmtYgKwMT40HTIhwP0R4FB5XrAbq
         37UJRTLODJ0GQEUJuSVO01ao3GaHYUZpiS7QTnf98bX0kWjHqJTEajz4USw8i/0XqZRM
         TvX1uZxQPs3QVVXerjIqYttEhoGN+mCUR/vFPFsb8lK/2VWPiWCXywORZ9JVW4Ow8mnt
         QpdnJSsKTrTBuhUBqW5qxAlsDRH8Q049pSTW4BAt2+klec9dLe7Dx4bWPKqRsoqdN2Me
         imEg==
X-Forwarded-Encrypted: i=1; AL+hErFtZgZ1Z7rZR3RKK3XfAIlHY2BHy/D0TRrvipMzrlspiuUmC5uRfA+at5XGGmo0HNjRymt7m6Gh6QabIkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHytp4W09FHIueqWNEyxG22ivYU2ekUM2OiFE638xvciexPUBWt
	o7Semy8jBpSzbZ0TZDKyLeUXd1CobJKcykJ+OQdY57vmc0hQxKZU7NDJURnz4wIQxAnMKaRnYZK
	zt648cjPa4G/mAhfw5VC0kLgM4QR7tZYhYX3Hy185xysiWFNEu3gvhDxosaTIy5r3v2+IpN6oUu
	ltCCFhnb0foQIphfLHNJldhV52Jp6PVFvGBWsZaC1S/q9vIRvrBjUkygxvgfcDJWf6xYvOP0phI
	+gHDFSoFjTscc2LFg==
X-Gm-Gg: AZFdTZfsHyg7EZjjJTPzGbANuE7pwYWDK/scjs2E6EFP/+rIwSCCVefKKtcrvaSVdJh
	w0Xa1ofoKzd8Ag8jsk1v2ESGffOmBEMTQknb7SYBXIl6XslOXAkxQlxbOgcZ+Vhg2FJiOf9Gx9A
	rLtbXJVQVfRRWkT9EaTKx5whbo9iogwKdzZ++wUzaMYUi4dfnSusUzTbex8lhM2/y716em6NSc8
	+Xetotb+Vkh6eqm/I4aPquAisITWWx/Qq8lffWDWJsy/7Z146wAddsP0VxM7rX7skWqxMIvqX0o
	Ma0J8nUuBdJn2+0ubcT+EJitwVuDhWil3aiYMA8NMzqMXDUG31Ul0YYR2NoV7PWQRiLpKYaxtqi
	1u+h4HZy9qHbnmypN7rh3q0g93YB4M2OjGXwuiPQe+n/mq48WjbOer17g6ieZMzar3R1vS/V0h9
	rHZE95uy8qfAPx1RGZWpJxFNG/87PVee1OSeMVWqas8RTFdac=
X-Received: by 2002:a17:90a:da8f:b0:3bb:7744:67d2 with SMTP id 98e67ed59e1d1-3bbbb7e0de7mr9927580a91.54.1798194522627;
        Fri, 25 Dec 2026 02:28:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 41be03b00d2f7-ce41cded125sm171194a12.3.2026.12.25.02.28.42
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 25 Dec 2026 02:28:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso4683256eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798194521; x=1798799321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s7mw9pEdI11dT9KfGtqsLw/KrwpsiZy/EJK1PpPzbQU=;
        b=LGdC7wWwTP13iD7kAWaKehvpxdeAH7kkx0j9l0Fi5+cQN/e0FvDXuBxd3OVQOr8Y2E
         58gJgpwpXP48a8pytFveDIbnzmYP5aXuwiTKvHOIRr6IuIZDx7JBdpG++FA0vxUhwQiX
         cDxyVVGZ7LN7T0YkIK6f44Kzw8qMmtFtjC4GA=
X-Forwarded-Encrypted: i=1; AL+hErFl4PJXzCF8vrnseTrlvI24tw7eUoShU5nladUqlQQbGkUWZBUHMzKmDb1ROMTfXtfVvkTXjD6n5AjNNJs=@vger.kernel.org
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr16693212eec.30.1798194520819;
        Fri, 25 Dec 2026 02:28:40 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr16693178eec.30.1798194520193;
        Fri, 25 Dec 2026 02:28:40 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm26233793eec.1.2026.12.25.02.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:28:39 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net 0/2] bnge fixes
Date: Fri, 25 Dec 2026 15:58:28 +0530
Message-ID: <20261225102830.1689017-1-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Hi,
   This series fixes a few RoCE auxiliary device bugs.

Thanks,
Vikas

Dharmender Garg (1):
  bnge: detach RoCE auxiliary state before releasing it

Vikas Gupta (1):
  bnge: Set the RoCE netdev before adding the auxiliary device

 .../net/ethernet/broadcom/bnge/bnge_auxr.c    | 23 ++++++++++++++-----
 1 file changed, 17 insertions(+), 6 deletions(-)

-- 
2.52.0

