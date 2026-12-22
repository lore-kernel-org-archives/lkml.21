Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966910;
	b=Jrl4Ab130f2hqclXhpJGOAEuu0TvlQwsnZI2qeviTu6yskWHh9EGG9N6pFyP/34JjPK3
	 GXst5M7dwvcFSe+svgqXthINrttPjOsv/LOr0k+8I82f+vdtAVl+LawSo3CVPx3xSiN76
	 jBft11Mbv1MWzKjXHzfB+wigtQHd28Ed2x2DVjTkXG36d2MfMfivePvK2gQkL3njwGZ4l
	 f4X2b57yC3O44hNW/YMfvVxg0NM6EiSQ3U5Rc5iGN6NCt0sUscbOTX7kFu/SPuJs6IRQa
	 uJ3VAe2DaWg0iKoLVaPxBvM3e8or7lwRDH4nq76ra+jGbqEuqOa/+UZ1vm8nvnB7QZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VBRq7y0ftCcev65QwpFZLzEsjxQD2oLx4Go+37u93W8=;
	b=llBbjouZAxOXl5rQfKoDhnSSZINp52nIkKdek6tU/puuzzQL5+8CSdC4NBKVZoyy6erZ
	 FUQZDrGJWlgivyVXV6SH4uwRqCmNTiCc+CTdKy92svyIyZoC3Ct5pvjKPYMioyz97Ypy0
	 wg1zJIj7HAGOlSSERfE06WemCc2IiOoy5lD9gs2jZgdlCZMVZEaxNHlHqWG7VJUULdjfP
	 y/Vf1PnB5DkOdyF/jDZkz52ibxjlNFIVfcKB7jj2bTuwGIlBIsmdtcGhZYjoZivFu+krE
	 b7IyV4tepFA+7W8bjFQ4zZSwGZA25zdxNnVpcI7YG7G/Gs6LkW1Tf+Sgb5Uw95X2Mcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCitgVaF;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238AD606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 238AD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCitgVaF
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8f515db4bso10153497b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966909; x=1798571709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VBRq7y0ftCcev65QwpFZLzEsjxQD2oLx4Go+37u93W8=;
        b=JCitgVaFcgIe22USJjv8tDFkIi3iNfUpJOFZfxUkDB5SYbZUdkYwb0XGXf1EtofSS7
         WdxbxY3Z8TlwnXqjCHM8RWo9wy6NC2Q+ghblVgQjqg3dcYF5pHn28ZVX5910yxBpvSvC
         +HfEeRVTOSZQ3QKT4CEc2ImfBHNTNHAT0rlI2gs1puSABH3vKs8MhW1mK45niIAldFfA
         YvtlWExi6qyA2GfWDo6wbs3YqjoM5uX83z+Ktu6jwJ1Nnbc8V+rGNiNgmK5q8spr5JVA
         nSR1sANgS5k/5r4aWcA2/wS2uylWeVhw1BUV/gemEOkR27g2fssdGfSiq49YPOoYDgTX
         hpOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966909; x=1798571709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBRq7y0ftCcev65QwpFZLzEsjxQD2oLx4Go+37u93W8=;
        b=Jt7Mj7BP3yMm9rwrKpgxDngQ+fus3KIF3UMRuyIjzJVwJQmcn2JFdIEggpt0+/1l7h
         wgkWMCVliMFBG96BcaxVjSYFFrnu6ZwuaNrUdrjQiH7Z3+bAkhzdF2GXrpYdD8Kzr1nU
         k81CrjszJf+NItPpzCBrPrIYzy2JR0e621++9Ha6MFiWozKIGl6SJNMJPZlDkeU7j+Lj
         AQdhQ1JfE9KHXdGm05UsA7IbLXLSBCQ4ufr5BNYsuGKsAQPGZf5HgMQH1FvplB7VIhcf
         gf9lA63Z7Oh7KLynhUpOD57xKEIpamcZo5CJX+vTpglOHrtWSUVO/ioCpbKqzGjduJ4a
         RwRA==
X-Forwarded-Encrypted: i=1; AL+hErEclJ6MGb1LhJVgXyw5KZTDbBW/R1h12P89N877SAYUIp2/IQg9pA8NUrxYonkacgRT/bHsf1CsdBGwNCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtZXC2GANzp88iAXObrm/eNed98z/r6ClaQXbhY8ZX2rmAiWR6
	iqIDR4q0am4X7oXvYI8mqllzoM/Q6pfsSrh3DBNf2puPuRhwsLdh4PWc
X-Gm-Gg: AZFdTZdTEYYyaY36xTdqWbQ8ngKZk/PIlOGCHqcGsGgz6NiwF7I12EptJ5dTaG08uOV
	tQeFDY9XduYrYv6RZtR5PydjAyIFWqeUAeaS64i98/vvTg6olsmck9TEUk4suon18582+2GYxEA
	ELPnAtwH+vkW5nUwGjps1DAAJ3bEJLDHcXDLYiuERnogD7v8HtjFE1JGLFc9Ec6GcpsK23jdNCS
	jQFsAC8vYIvp7vrndovX6ZC+CaMpaw5+Y2xLn++vrdmw/b9fl0K1A/rE9v8UhF4VZzZOgfkE95z
	RTFuxt017WeLmUaOG4cEI7SL0PvwlOOEk9DWpImT/EgUmxkUg4akpHqvmPzIVULIRgZUEKJkYgX
	LASiSjGwHDkBOtxoaFetg5QSc2SV8p3aYFkhFt3l3NKeOSFp/QKMrw9Vgdq+hPFQ79rORn/gSRZ
	Wk6uDfodKX1hXRwc4cbiYFQZNovpNiHBu7gqfmElGahNkcWra/1Ds3oG80wfLwJyCT+CeDBoWnD
	BPixMwxpb8OElDrAGxPWAume5kYodNKq00kKHcUJKQoRL7K5BVJfy+6Y3OOGqlOmd+g7UWsWKLn
	/EFq6tPAoydekQayPMuC6HFivd5sPfDwxnlKramzDT+9AJMB1RRH3us1Pg+4hoViP+8Sb+lJUv0
	GM1ICUQ==
X-Received: by 2002:a05:690c:c159:b0:8b5:240a:1b12 with SMTP id 00721157ae682-8b919322d98mr7237017b3.22.1797966909042;
        Tue, 22 Dec 2026 11:15:09 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm50252537b3.2.2026.12.22.11.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:15:08 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Longfang Liu <liulongfang@huawei.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>
Subject: [PATCH v2 0/2] hisi_acc_vfio_pci: Two fixes in the resume write path
Date: Tue, 22 Dec 2026 19:15:05 +0000
Message-ID: <20261222191507.298582-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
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

hisi_acc_vf_resume_write() in the HiSilicon accelerator VFIO driver has
two separate problems.

Patch 1 makes the compatibility check gate the restore. Today a rejected
write stays in the stream and is loaded when the device leaves RESUMING,
and after one successful check every later resuming session of the same
open device skips the check.

Patch 2 takes migf->lock before the write position is checked, as was
done for the QAT driver. Today two writes to the same migration file at
the same time can both pass the bounds check, and the second then
writes past the end of vf_data. samples/vfio-mdev/mtty.c has the same
order of check and lock and is not changed here.

The two patches do not depend on each other and apply in either order.
Both are based on vfio next f920bde87fe6.

Changes in v2:

  - Patch 1: clear match_done in hisi_acc_vf_disable_fd(), as Longfang
    Liu asked in his review of v1.
  - Patch 2: no change.

Testing performed:

  - kernels built from vfio next without the series and with both
    patches, in x86_64 QEMU/KVM guests with KASAN and lockdep;
  - the driver file of each tree in a test module with a mock VF;
  - patch 1: a rejected stream is loaded without it, -EINVAL with it;
  - patch 2: two writers forced to overlap; a KASAN out-of-bounds write
    without it, -ENOMEM for the second write with it;
  - the v2 code gives the same results as v1 in these tests. They do
    not observe the line added in v2: the driver drops a disabled file
    right after it is disabled;
  - x86_64 and arm64 W=1 builds, strict checkpatch.

Not run on HiSilicon hardware, a real VF or arm64. The test code and
the logs are available on request.

These findings were researched and validated with substantial
assistance from LLM-based tools, including Codex Daybreak, DeepSeek 4.1
Heretic, Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the
series and take responsibility for it.

v1: https://lore.kernel.org/all/20261221030820.2624632-1-jameswidner2@gmail.com/

James Widner (2):
  hisi_acc_vfio_pci: Only restore migration data that passed the match
    check
  hisi_acc_vfio_pci: Fix f_pos race in hisi_acc_vf_resume_write()

 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 54 ++++++++++++-------
 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.h    |  3 +-
 2 files changed, 38 insertions(+), 19 deletions(-)


base-commit: f920bde87fe6c62b993e72e9a1eeb4cff7cf4268
-- 
2.43.0

