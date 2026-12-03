Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322390;
	b=ndX5+TZ64TB95261Nmq2fj/z/t3RWOisDXonDhOOT82TqfgTp0KHZowxrO+wp8M1zFug
	 2fj7OjP1HDo4DSwxY92Go6NGQQcwqo/QUHFvPX0xtJJdheapWqjlBgy9rLSEpl5JNj2cM
	 pTp8btZbrup0QxBqlc9zVnk31mMhqWWq7kOwQ42eng0rz6SSldxCG0If9zu1SIkvQhOhg
	 sLj0/8icns8w/B1BkoWfTntnQRaxtpfkbEovb3JEak62QTjH0IucKMTOTPJxOG+BN+rwv
	 hTeul/6vF0/8MswocvqzpEw3RdZOeX9hHtJXRJzhR7RYOwpw+sIX7n/bQxwD4dMAa+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pISav37pf+nfX/cDMWGXf4O4dJFUlutXFZOuH9yqwqU=;
	b=AhnV8iziIKvPobRYHdLkSHQCkc4MVkmyPPwVYwkTGwmcZOVoufVM0ZOE4oG3gG7LSU04
	 VPwliN3FTqoRTxMYWxOfxtBQdi3xV+y65p342CgfQNfjQ6VQiPIu15D+A2z945K9HB1eh
	 TdguhhgnkNBk+UMbWgdVGuDcIe4uCohNfRla7jmj1hwNkFNIIIDv327NNPZwyAE0/jZzF
	 MCRn9ijxALGHMNQGN5qkwZIkrUCXb2TYOlT+QVv15CEYPQD8PPtSP0HZRlZTDn2f4VMLK
	 6lM9ydJM6RtxNuZBQbg/aP+9+wB6vT2JVirzVSXb5f1S/fH52UMtXRu1Bal854FnBig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+lvzKge;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91185606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91185606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+lvzKge
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so69977c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322390; x=1796927190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pISav37pf+nfX/cDMWGXf4O4dJFUlutXFZOuH9yqwqU=;
        b=e+lvzKgeVSJHVzhsvfkiLP0iDTXzuhtvDmbC8QyNwSpnoak+EUt5CmWw2slfa/SrSE
         erha1372QUdlGiVjFphadx2EoMAHvTT91s2xEmirtJiKB3DhM6MdnnqxHNks3McogJc3
         QgMyYGNq/ckGBuYHxvi42xMMQo/gqD7yKozvg3NEUfGNMBfb5Y3PBsAedKqtsJnbpAap
         nCkOY9y6EuChcNyo7gGJA+A7dmHGF3i0qocR8U5AN8BeAGT9ess1wPcQejsoIP1tt0jA
         E/PyCBITjaWLOpf4L7TiZhOZS9e8ZcxlbNBEaOY2MpGExWI8KawQQPOMX1JSvjkq/6I+
         +9SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322390; x=1796927190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pISav37pf+nfX/cDMWGXf4O4dJFUlutXFZOuH9yqwqU=;
        b=FVrM1Cs5OrnNMaELjuxoN/X6z7lF73CkZ+PprOa6M0Y790cETcsH2GXDP/y0ra4vfN
         M70+sMCGL7fPl6d4D0rNwkAb77AJIsdztRLuUWDFip5gepcO8KrDo04Lq4561l4r6E9v
         vyaqKUaxfvavZVxHgU/4nATwo3Jon63zn66nxe8bBPhSoY4ap4nvgYRqLOAwByiyRDRV
         ZTXNMCU1Xl5f7wI4EpSoIKJeMABx0xkAxZVCP3yI+yG5Rwq36XoofV7YMBiYdqVi/g2T
         VNEqNs3UenG4D58JIDq14RVXk/ASb6q23d4HhP4zFdhWWxeHbTxpmf0SoTNuymQwNBiS
         KDig==
X-Forwarded-Encrypted: i=1; AL+hErGm6i1dz3vDGHXnYBVA2HxEsUvA7o1XWkKDg7sXrFK+U9GxYwdMLvheg6+zRPiXWomF5IknAScZJ6L4NoM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9w+vWiSMga0lc96XealVtjr2YJHkOW3SYIt8C7IBicgbjoDYa2
	Sl7jnRfIjvyJEmjpbWqodZZ/Bko5G/nzymI04QHEAfYuD31vMU4wYmEo
X-Gm-Gg: AZFdTZd9oWlUtr4hoLeBiZaZWas+z1tai8vic39/azSaJadCidwMRjxpXIq5eygvcLU
	BYs4UeFpMLqNxgqPsct8A0jdM0bQA7KgA2RT6wDniEhlPYUg9Y6isHhddl2yWrQ0PqPNWpbOuuU
	5dcBCJ0rdp4OdQFq3XE+UB/+QjJMb59FLUPMTukyhoz+sgEdsuGoAgmjiA9b5HpOXAN/xGKHP6n
	lECKXKvaiyxmqBBP0Ac/yDw/33U6pv/bAOqcsmbdzfkwIQ/7zEssQBNIhXiDRIDlsGMZ4/Zh6/K
	MUWr3Ncctx5ByKnEgBQFljxfkD+cJZDj0U6W+1kWgsmLVVu9JR9qy8VMlWrdnZuZkhFac3HzAke
	SjLRB03XnYzHGeWRqj3+sfIay6/D+Em/mWBufluzw6rlU+Km7aHR2gb/XVCE46v4lFDHhoXFzPJ
	DjHRi1wFK5A1WAmRSvVScbVYNeQ0xiKNLF0w0jOqr+CNlfylJW/T99QdylBGRBtpIcZRYESnAYc
	CsJN57wexx04Nt59S/D+g+9XSjxiJGt0iRN3GCW2tEMrr6icPz1gHKg1Aaig1kR+KSvAkR0994U
	+Zq8vtb3z+eaCSCKJYy5C2ZrTQggpd15KFVibz44lXz6EFCEjYeglKmqhf4o0APrIAo=
X-Received: by 2002:a05:701b:4281:20b0:14d:c7ae:85dd with SMTP id a92af1059eb24-1b55686523bmr43885460c88.7.1796322389645;
        Thu, 03 Dec 2026 10:26:29 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm101211691c88.3.2026.12.03.10.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:26:29 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	NeilBrown <neil@brown.name>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: reject inconsistent reshape state during assembly
Date: Fri,  4 Dec 2026 03:26:25 +0900
Message-ID: <179631974158.3729010.8619704387637000613@gmail.com>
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

slot_store() permits a slot below raid_disks + delta_disks while a
reshape prepares additional slots. The v0.90 and v1.x validators can
copy a nonzero delta_disks from a superblock whose reshape_position is
MaxSector. The stale delta lets slot_store() pass an out-of-range slot
to a personality whose table was allocated for raid_disks only.

KASAN reports:

  BUG: KASAN: slab-out-of-bounds in raid10_add_disk (drivers/md/raid10.c:2106)
  Call Trace:
   raid10_add_disk (drivers/md/raid10.c:2106)
   slot_store (drivers/md/md.c:3370)
   rdev_attr_store (drivers/md/md.c:3788)

Reject the array in analyze_sbs() when no reshape is in progress but
any reshape geometry differs. This catches both metadata formats in
their common assembly path, before a personality allocates its runtime
geometry.

Fixes: ba1b41b6b4e3 ("md: range check slot number when manually adding a spare.")
Closes: https://lore.kernel.org/linux-raid/179489219553.3099317.5403557298223708081@gmail.com/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>

---
The bug was found with an LLM-guided test generator. The original report is at https://lore.kernel.org/linux-raid/179489219553.3099317.5403557298223708081@gmail.com/. A reproducer is available on request.
---
 drivers/md/md.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index c71c3b043496..1cf2cfdd8643 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -3943,6 +3943,14 @@ static int analyze_sbs(struct mddev *mddev)
 
 	super_types[mddev->major_version].
 		validate_super(mddev, NULL/*freshest*/, freshest);
+	if (mddev->reshape_position == MaxSector &&
+	    (mddev->level != mddev->new_level ||
+	     mddev->layout != mddev->new_layout ||
+	     mddev->chunk_sectors != mddev->new_chunk_sectors ||
+	     mddev->delta_disks != 0)) {
+		pr_warn("md: %s: inconsistent reshape state\n", mdname(mddev));
+		return -EINVAL;
+	}
 
 	rdev_for_each_safe(rdev, tmp, mddev) {
 		if (mddev->max_disks &&
