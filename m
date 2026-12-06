Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565146;
	b=bYhj59JC6BWJuTR/16Rg2MesQBUWTclSaKGnmpwXAaDRg2gVBW4i7eukYwoKFX+EV1xq
	 Gky0vhcFv/l6n5XH2ugJHhER8hN/osfeRwgyv3gbEuMCefMLpjO3PEMX0K3JHtrStxW28
	 srZ6xSMa3wx4fcFhiYUhSpy6c5zT7uTnenr2seWD7Sm5INWaHCaylI6nuVUsUhZt6nBSd
	 uJ/slYJaPoCKYSq0YWGfYvOrIeGE9C44VNxV21S1OYVhy4oeqbxprUl7U9Q1Cmf+wG+8p
	 5OooxRzjirXZo+KGCASjeRxDxXcyaBF9PiePb8hgI62q408/Hu7fuC4oUg7sFOBSKiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DADB1XO/YMlrKYoEmUVsyKj1/Lf/NVZ7Wp5vDaZW9GE=;
	b=rYKj2TUt1XDrnSgn9+uFprh0gfKi9fe9tUGZY1dutSc6hiMdQrfNCKdVL5GqvsH6RXrJ
	 OvPiCP3bJt2epkLeq+zXeLaeXMNHt7QfN/fUZlK/eqyMAI9TYY58I6gqaa3bEn4gHO/gG
	 C3Mqmu1AjjBx95pISU1PHpCP/mZf817UQnOrloybmYqpmFNFxUZ7Jvwkvb6cvd9OKgl4H
	 vPbvgQLRU+gSWee6geM9HocTb6ixZdF/bJX50zcqa0vDF8ChzDCXkbIKG4JwN6/SHJ4IB
	 j0ur3vZ2/0bBXE5m4bbWPR+b/jr3vwZQeNmI8aOlLBh7+lEGAIHbBBOCuYca87db4aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJUp+RUm;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366D6606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 366D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJUp+RUm
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-49d05d51553so16267915e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565145; x=1797169945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DADB1XO/YMlrKYoEmUVsyKj1/Lf/NVZ7Wp5vDaZW9GE=;
        b=uJUp+RUm4HGGgvfE8INB+2fla+r9KG7RIKKMXiJCd7FJe3/JfEOSON4P12TlX/ciw3
         y2cMhhztpwlssymS+dIeHkGMKSF9WCEfldAOrBgr82AP0N22FmDr0sKjNmMQ0kvC+X+y
         f7DNLUTIy9UHfC2vbZ7d9WvwBOGPOpZsm4FIdZPr3reB4gechCdrP4MyPjsSiL4fEbb0
         BCtJqoA8pALy3k+4O1xfMQ0e2VD2CjtQVIhofmGnIhGEhzZ03w4T7mRhoVjG5+58Gn4d
         QPRL8+w6iw+s+YcVSsGf82blxVB2+ve/Q9q5NaMIF+ygNdcmh7TQW7J/lR53vw7roaml
         0hbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565145; x=1797169945;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DADB1XO/YMlrKYoEmUVsyKj1/Lf/NVZ7Wp5vDaZW9GE=;
        b=uWk9tiduD1GQXMhlea8IF7Wx9G+w7hbioiUYcF5aWhPELNuN/RGmATq4veKGAgeh5/
         UKPkflo4JilS9+HJjbLjiYHOd2xKo6t9E6IsYw3yzwJKwwWbBwEz/WNbPIwmIYeKZr8m
         VfQ9kY7r9+XjMh6v57bVSgG0gVyp2LdRxgk4l8KFGDCGrp9CVDEE70nDnI9SHbAn9cOm
         YFljhciQm7Ma+8jRAE1rcJPhuLewKwqsWzHLePdmwHVOjrSF7OklGb9JpX3wJlRbMSa8
         rXlatnBZ0TKLtZAj72Q6CyJajB6Ct+oDLDS0jC1T8rZx7JUSxag1/D6YasEoQkvCQuGP
         1AGA==
X-Forwarded-Encrypted: i=1; AL+hErFVx+wDy2fZEeZvv6/q5wSVBYpmcuW6obycO4ClRfT8+tZ6HU64JPmV7zCI+c14Vp/1DYN9fv5Y0HsOtEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9arlUm5a682yJQcIDXxoVzTI9HHBP0xiHfn/JGO/mxPSiD8hKn
	Wr2A3kKErEIyo7YHUeIbqdNfhgUGuEehtxukAOiWRo2a5NeDE9izUraQ
X-Gm-Gg: AZFdTZfoziBeaachdV9l/GUUYYvhiTULFckuE++szlv9DzGGUTPnUBqAOkHdu5uitL1
	h3u63V5IPq+Txrylyp0iPyE1Ei6WDO2yPcJoEJ+MJeaa6turKfZBNP5TrAFf4N+A6fDEcV0O/1L
	a1np91xHJ3lrQP5KCsRTgFf6ury2IdLklC29LhAp82r6weOiMe/rTXT696eIpKmPmi8VU00mIMa
	Gvzqdau4BNE0BdM1BN/YtQfxJNbc8tLP8zhQGH1vmsAvGmiI6+hHSCZN7zf/lzKKFkfIJGP8wWP
	VxC87ScK1hCMzQY1kwo1mS73IgNamLjVyc1h5zh6f1PeC1kQTIU3LlDwv0bYi2XWffhfQc9GLY+
	AyDLQd3kJ21GzkO55wfEQdGUKiXDopldKLevx3dHN3LNMZrQFfpLqATZP/5oBp6TkX6OSAMgoGy
	9pJw5Yykc9A8YvSiBvXi5Gs4d8JYnEup4BvLUknadMyJwXknlT0b4a0MSUNjxM9chgP3EZnz6UB
	c8Ujjd5DPAqB5zLDVvqWEChRpgMpGBrfaC+cE0PwhKNwOhklkelO8dCNukITTOA8QLuxjULSrhN
	Q2ITKo/TC3oDD5UMDzehrEMpPAYn
X-Received: by 2002:a05:600c:a55:b0:4bb:e5d9:d42 with SMTP id 5b1f17b1804b1-4bbeb91f3e1mr156598975e9.35.1796565144459;
        Sun, 06 Dec 2026 05:52:24 -0800 (PST)
Received: from fedora ([2a0e:424:154a:0:edd7:fad2:eec4:4c5b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm17132693f8f.20.2026.12.06.05.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:52:23 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: Yury Norov <yury.norov@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	"Michael S . Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH 0/2] bitmap: add bitmap_all_set()/bitmap_all_clear() and use in virtio-mem
Date: Sun,  6 Dec 2026 14:52:18 +0100
Message-ID: <20261206135220.153130-1-alessiomaroni0@gmail.com>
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

This series introduces bitmap_all_set() and bitmap_all_clear() to check
whether all bits in an arbitrary [start, start + nbits) range are set
or clear, and uses them to clean up open-coded find_next_*_bit() checks
in virtio-mem.

Patch 1 adds the two helpers in include/linux/bitmap.h (with compile-time
fast paths for zero, single-bit, and small single-word ranges) along
with selftest coverage in lib/test_bitmap.c.

Patch 2 replaces the manual find_next_zero_bit() / find_next_bit()
expressions in drivers/virtio/virtio_mem.c, resolving the existing TODO
comments.

Tested with lib/test_bitmap selftests (all 454551 tests passed) and
memory hotplug/unplug cycles on QEMU x86_64 with virtio-mem-pci, as
well as W=1 builds and checkpatch.pl --strict.

Alessio Maroni (2):
  bitmap: add bitmap_all_set() and bitmap_all_clear()
  virtio-mem: use bitmap_all_set() and bitmap_all_clear()

 drivers/virtio/virtio_mem.c | 11 ++-------
 include/linux/bitmap.h      | 47 +++++++++++++++++++++++++++++++++++++
 lib/test_bitmap.c           | 38 ++++++++++++++++++++++++++++++
 3 files changed, 87 insertions(+), 9 deletions(-)

-- 
2.56.1

