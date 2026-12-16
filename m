Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414354;
	b=afaFBAEMrSTpaPb14En9FYqByrC0rjn9dJOrMxlFezodqzg+vgCIA4AR8YUqJ1LDZmCt
	 TB/5jAAMPpq55T7sEun2sAiOk3gVY1thvQ9YAM0m9pTIVo3LbuZFT9BCQDV4k5xco44E4
	 fdNKk5qsQxo/2Et5aFFvcsV35KkjM8IBeiZC8mgCeLOEgwegUtJuAlF0UB9CsN3gpDxgR
	 MuVfCXjTWYS5djTVTrCDxiNj5P/z9BK9xyOEK68Th0V88/ZdMKhDqzcoKnpfAuV69cLiM
	 MGHj6+Da2aqFpMZyhaBm+I6LnFtzfXwrFV9CC4ysPFi7xPVsUh69NXdMP0Tt9I3cs2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eErtUzgmGBAM4cIRwoJZfOR4NgKUapemRiI/e5S4tWk=;
	b=Sr7sNdy5NMMXFO7UvNaL5wnN/8+g+4NCTk5u4asMjluOBKmxggH2Fr4SyIqItdiIsP87
	 vmp4TsVxZ5Yk0tZOu23/pQESQsD9BALGqEos1E/d98ebyQWum2uLmVXSPVxZtzUtweGj6
	 V7ySvzpunH10yxuz5tSb0/3TBLUk9c4B0BsB3oZKOljSAigld07OzOflB7Hh4NZvmeJax
	 K4cChFGs3xfhkXUmE7k9/QIgJvTFLLC1zouMy2Dnag2T4GcnYoS5nb17rNGPzLACt3k4V
	 OGxhfHl+NTM5PDGZYL7CBZug+IzX2o5vKGsbx57Xed9fIE120YEONk957kBjQG17rIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NzgenPgl;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADB7606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ADB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NzgenPgl
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1525052a1so694949a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414353; x=1798019153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eErtUzgmGBAM4cIRwoJZfOR4NgKUapemRiI/e5S4tWk=;
        b=NzgenPglDLkdXDryaHXIFWzrbRezhtdLIXWMIxSfIs7TLVS4B7G3vft6gjfzJ2TCoW
         2UDKkOSXspz2HxlUMXSuQ/VGeDJ/QralE+ioYK73HBBiNx9NqSOF0OGIKIi96gMFAHw7
         jYjyTcdatrnXGPipK2JUiIq4kUi6opmGl9/a4IjrN8M1BKVLV0ziNgwh7qeFhMwZ0O4F
         1YJRx4J4IKSxUEY5ajMzJ4drRVxR834KGPdeO8/+mGvX/SvUpxVJcsYdKjiNiPonxjLi
         OcUh+mO01VyAwxmSJFwqFt3raSox9aMHVu0cOqRXkl5Cm/UTZnnnXjvl876EnhdGSFie
         crfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414353; x=1798019153;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eErtUzgmGBAM4cIRwoJZfOR4NgKUapemRiI/e5S4tWk=;
        b=nTTuTHSqLZrwIKcRy2+IYRK7I5/jm1AC7KZLhttf3g3x9XVtUEQUdiflSVToaDoNoH
         Mwf0ZXIUgWIW1qnwXgCjQuB+rHT7gQZ7dDDum2aBK1sHS7hR2cPxMwweLFyTFRrcHhv8
         NMj8eJh27t7R792vLzKNsbIjN4wGzvZ+jM1oomgv/2i1lNz5T+VCzkQQ+8PSuMqCKsPQ
         kT+maYQ8/C+tK5uzklzmCFSjJ2rseimPQaFarYUjyReJAE+VlHSh1o3CIOBKRStfvZ3m
         J4Iptx4ToJ5r8VtOXG/IXPudKH2dUpWSM7QyNvRQS2SwGvCGlTvbohE39t24MuYJXJ45
         FUmg==
X-Forwarded-Encrypted: i=1; AL+hErHn+0+UrqulYkvVaTiMqq+G30QrVYu6+Q2MkPG2GuPCWGA8hNeWCCVQaibPCioYD1X3fCg4xGJ3QlzpBso=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDCh9mD3d4kC9UD/UIPNLCIG3wV4nVebedoRp0mGjuGk87aKLZ
	w/YCsoRg/Q7v5FAYe/qPTAgp/6m2jJYORB+IGyCWa4/Ef+240RCiFMAi
X-Gm-Gg: AZFdTZe/NpxvVGC8nzGvkCnc16h/Fp/Ppftzj9axeAc1KGt3yFsI9ezv5Au2ivRVzXA
	WymPrEmxXvq1VpgS4hu+wnzIaqwuwBs+h4xnMfj9jKWWE/1Uyf6S+lQR84PyJZu1Pw7RZIZz8sS
	qCxZP4F9u8MLJM91e/cgQUEetmcTeqHSiSGctnCeWZ24cRhh3R6xYikvjnG4N9PZdlBjTYr6wR4
	SrsofKWlME+sfMAOEDRRMoTX6FCAEMAOoGE/14aFLlbX7cSwGpBDtoiqJ+EVHsHWpNs3prqS0aJ
	zOUWq8fVgRi17xbl04VP4c/0x4egt2bGrKuX3dwkhSEBfgyJLk3GeYkdUmjMZuOrq+tR098lH8N
	CJGLYBRuoUn5x2VYLkgLxPIPwDE9T1TMs8hPmpUHkjGGZipb1RcXkwc7nLP1DfbGEezS0GBiq78
	ukKuShfxrQEybkNxj4/vlt4BrYEucwiZ0mpE8cm6KotnaBGA/fnuJLpFTYx9EJQ5B8NP9BA7VQJ
	5rvE1Noo7/xnfJgBMTuk0CE2+U8EWnEOkk657JoDJn2vqQQhfnxNoC+U64nnVij9QyHa4D0cT5m
	LS4IPcBJpS82dZeh86gpdl8G9DwbOy53V4By+OkGrTXOVrE6Hn6qyt7lxW+Pp7Mzvr4pruUPWA=
	=
X-Received: by 2002:a17:90b:2d84:b0:3b0:e2a9:3466 with SMTP id 98e67ed59e1d1-3b945ee534amr1727573a91.16.1797414352865;
        Wed, 16 Dec 2026 01:45:52 -0800 (PST)
Received: from 192.168.0.7 ([2001:e68:5474:d9a1:91d2:8a13:82d4:5f7])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ed91esm8914751a91.7.2026.12.16.01.45.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 01:45:52 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	Steven Price <steven.price@arm.com>,
	Rob Herring <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>
Subject: Re: [RFC PATCH 0/2] drm/panfrost: add SUBMIT2 ioctl with timeline syncobj support
Date: Wed, 16 Dec 2026 17:44:54 +0800
Message-ID: <20261216094454.88565-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216095948.2df4d8e0@fedora-25.home>
References: <20261216052702.79263-1-dracen1111@gmail.com> <20261216095948.2df4d8e0@fedora-25.home>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Boris, Adrián,

Thanks for the quick response and the detailed context on the panfrost 2.0
roadmap.

That makes complete sense -- introducing an intermediate SUBMIT2 ioctl
that would later be superseded by a panfrost 2.0 / VM_BIND submit ioctl
is not worth the permanent UAPI maintenance burden. I will drop this
standalone RFC and close the companion Mesa Draft MR (!47491).

I'm definitely interested in following the panfrost 2.0 work and taking a
look at the panfrost-vmbind-heaps branch. I'm still fairly new to kernel
development, so realistically I think I can be most useful at first by
testing it on real Mali-G52 / Bifrost v7 hardware (I already have kernel
and panvk builds plus a test setup for it), and picking up smaller pieces
from there if that turns out to be helpful. It looks like the
gitlab.collabora.com link currently prompts for a login, though -- Adrián,
if there happens to be a public mirror (e.g. on gitlab.freedesktop.org),
or if it's convenient to share it publicly at some point, I'd love to
check it out.

One side note from Sashiko's review of this RFC [1]: since this RFC
modeled its sync_op handling closely after drm/panthor, Sashiko's
findings on unbounded sync_op_count prompted me to double-check the
original pattern in drm-misc-next, and the same unbounded user-array
allocations and loops appear to be present upstream (which may also be
worth keeping in mind for panfrost 2.0 and the shared panthor/panfrost
helpers):

- drm/panthor: panthor_get_uobj_array() allocates with unbounded in->count
  and bare GFP_KERNEL (no __GFP_NOWARN / __GFP_ACCOUNT or upper bound,
  which can hit the INT_MAX WARN_ON_ONCE in __kvmalloc_node_noprof() or
  allocate unaccounted memory), and an unbounded sync_op count also leads
  to O(N^2) linear walks in panthor_submit_ctx_search_sync_signal() and
  unyielding drm_syncobj_add_point() loops in
  panthor_submit_ctx_push_fences().
- drm/panfrost: panfrost_copy_in_sync() assigns __u32 in_sync_count to a
  signed int and passes it to unbounded kvmalloc_objs(), and
  panfrost_ioctl_sync_bo() similarly passes unbounded op_count to
  kvmalloc_objs().

For the panfrost ones, I'd be happy to send small standalone fixes,
since I can test those on Bifrost. For panthor I don't have CSF hardware
to test on, so I'd leave that to you unless you'd like me to try. Or, if
you'd rather address these array/sync_op bounds as part of the panfrost
2.0 and shared-helper work, that's fine as well -- just let me know which
you prefer.

Best regards,
Dracen

[1] https://lore.kernel.org/all/sashiko-outbox-272187@kernel.org/
