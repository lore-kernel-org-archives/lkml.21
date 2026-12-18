Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617785;
	b=iObLyvlXWzxjAF/IHlzaf/zND2F9JnNFBFdd0+SU8FYXWHDh/Cb6LPhil67gZw5aSTYO
	 OXg0hl55ZVglL0ULxYKBkj2rOE2j542mISqI850ZH13oiYAaRRvNcB2utRIRNznmCm96A
	 Nd3swYdvb2lWAt9u28QaTuANTZr1LD2JExGTeEwCluccHRNRddtgNuBzieCUX6Uxb9oxW
	 YxqKO2kL6wtD9aCBFndRRbHIPA+uf+1qFlTW+C4LPsWSsZPH5+fG7WgucSikzNB3JjPm3
	 9sKX62DAfBfl2hJSwwkNof88RNiLOVzyndf9kfixfILQKRlk/QL0SKrY2VMfncq7YXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xiXTvBhDEptictCQADkFBYAq9NqnDIKZFKLuJ+s/6Cc=;
	b=EiGj+ZenjgOJd4VBGeFfNFiFHvS6j3aPvbC63w18HoPrGLI61Z6h+2uAkKE8Esu+sEVM
	 O+pW1xZgcEMO1/QjrtHLcDWqNpgWR9QWhjMhxpDNTlZQlrBKxIzEUFtEq5EwTJ6sUvWZq
	 8dOHXdtpCnhd9xLv0Kme7rrOaludROGutGhfBZ0nRUf0MCFj50xe2ZM2g691tv4HwL+aU
	 AKSjyw7PyOh0fgtsBZv1s8hJVN0i2JUEbd+pr+/rutpOXkjc+KubB1TtmFGxoS/rZV9dg
	 YHUmmDXq8yZ9N4OuXqgEYLfhMxnkQA2wlLNaSP9pBj6jvkXaaRaQi0r18rCCDj6T6FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zY2mBFL4;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FEAC606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FEAC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zY2mBFL4
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so22769695e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617784; x=1798222584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xiXTvBhDEptictCQADkFBYAq9NqnDIKZFKLuJ+s/6Cc=;
        b=zY2mBFL4eOjoZrKtHh0/+PpZaGPtE2b4xwdtev3Mrppb55DbGjopd6zoLKm7Qosp01
         A5S5YLP+pZvq7CljA6ySCeS9AOiXFWMmNOtiA6136tv7RDU5Hyb40wugSIwgyZXXh9NI
         z7DPPoQjZskXk618CssyYMc0bJRKfP6ncN/Ep54L9X2F44RKq2z6vVLjBvw5eZ/X1gVR
         ItKpoJif2Z3h3N8iRnUKD2QRej1uINTl/ejpmZCH/uxgNTCoNYYglTQ2c3G8c6Ouu3+G
         8h/JAtpYh8uFsUx/zyYOwj7SNC7+Vmu9Y8ETACUjoXk2AVrclF6EYie6brmfbVgL+GY1
         a8Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617784; x=1798222584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xiXTvBhDEptictCQADkFBYAq9NqnDIKZFKLuJ+s/6Cc=;
        b=V3v9OM4hzZidKv5ygH1F28Si/iLIRO/xgrxz1Uvr/kHE8gYAKQ2Hma33QDD+/32awo
         5w54QzsRFLikXIogvnkSUjlM4z2D72yr8BuAzampRMhi/htt0cBe6Sn2ZyEbVc1JEGbp
         HNzVBk3l629BgaYkgYtjdgZP8B5oJB7s0PSgdUfpne3h1rv1ISbSZSh2iM0T17G+lSxo
         x375/ZMPkAjU1TSPN2cG1halw/tYeV5szaYyp1I6Z9NU+fgqm/Ksuem9JQF9CR2gDmgI
         NOjigYXAc147zz7GYUVtTBXY848RG3FQlvHSXgBNtf5cPSusi/JcOywl/aWwrIM7iu3l
         Td9Q==
X-Forwarded-Encrypted: i=1; AL+hErEjKeFegEOqafulS3gyYolW71tYkWjbeKJgjG7HX4HDm6N7AXLcQ05ebMM1tGRYfxqv0vB6xfhCrZdu1nE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZrX4VrHxsCZCcqqWZ3agxhFzH5KShMSKN0l8ybnu/fHf7acrg
	VbUK6FATGdd7z0cOCOwocBs4LAzW5e819nEDRx9JC3uiYFtswQpIMZ/jLZgQztritHw=
X-Gm-Gg: AZFdTZciH+3lgqhJxTE69VN90B/yWq0q3XA4jHI+7tFVWkersQPZFv0bBLqOpt45+S4
	zxev0CQzMx6q6zHXMaSEy7cwmHcWMqAFeSBDOTWMwQgRyplYR2CoRYZeKmULhpRsF0GKuAdqM9x
	LnVUTxIqnRAqwFLH4fg8XcCrgysLC/O/0dC1Uo7BEzde19KyeGRXyWsCAsqPNskhK1XWRenVisQ
	o869d91F10LZ/WbtUwjtN+qWlgP0xRVrmtVJFyXivSXJO+eH1OPMm7gDvnq+ZinRwCuQdBK8KJV
	qWPb8bOYp3LLONwFT3GqSjDoP0nftG/Tn/lR8MCgdGXh+1wIwDhUMZcPK2H5AwLRSwYc79F+9AW
	k22u2k98MluYFq21ctVlUhQL5nlVS/AdB6RQ99NCFbCIAVFLVIhsK4EFhCliJ5AoboJ7ggR3awY
	QIAwbHC0QkCnMJiKFAKLbRrSU6L1hduu3vOaGon5j4qVm8xwo5It7m7A4zTKdV0LrMYuIGXlPwZ
	HUTbmoBCq7GQ/6Twz+CV3PYk0n8ahvAnxhCP1Su/zkD7FFC82TLvHZSPkgw35yzriXLP9NKgbgo
	Y5HQ+NTlRbKcEunm0pqZSNU9YH2/zsCy1GeAmb8yugAX6se1TJ+TF6d8gC1LbOi8866+6T4Vnue
	GJUuslBjlreCqnyvnztfCgSneYxIM/aII
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bd9df4516emr100667865e9.2.1797617783587;
        Fri, 18 Dec 2026 10:16:23 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a0c3dsm11601465e9.3.2026.12.18.10.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:16:23 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-unionfs@vger.kernel.org
Subject: [GIT PULL] overlayfs fixes for 7.4-rc8
Date: Fri, 18 Dec 2026 19:16:22 +0100
Message-ID: <20261218181622.4088583-1-amir73il@gmail.com>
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

Hi Linus,

One more round of two small fixes from Chris Mason for 7.4.

Thanks,
Amir.

----------------------------------------------------------------
The following changes since commit 24f91aae050e10d3744a75bb3c93d357dd54f44e:

  writeback: pin bdi in inode_switch_wbs_work_fn() for root wb (2026-12-15 23:31:20 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/overlayfs/vfs.git ovl-fixes-7.4-rc8

for you to fetch changes up to 355f76d45b4bddf95e15aab6f2ea9a036450386c:

  ovl: check ownership before changing system.* xattrs (2026-12-18 11:38:00 +0100)

----------------------------------------------------------------
overlayfs fixes for 7.4-rc8

- Fix out-of-bounds reads when decoding a malformed stored file handle

- Fix a missing permission check before copy up when setting system.* xattrs

----------------------------------------------------------------
Chris Mason (2):
      ovl: reject file handles with len below the header size
      ovl: check ownership before changing system.* xattrs

 fs/overlayfs/namei.c  | 3 ++-
 fs/overlayfs/xattrs.c | 8 ++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)
