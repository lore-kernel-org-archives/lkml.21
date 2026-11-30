Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012366;
	b=DgAoPxsePQaZCk3TesWEwR7Js5cfNyG9XO05HH6B1ue+1FdMJWJC9gJOIzd4mHV4PX+b
	 xLL9Nht82AZZHCU3eOlELLsPh43Cm9NYl7/l5Wz67j1I4qEStHKROls18d1tS0ji2zVnd
	 CDj7jHInBn58tv6loiCm100/SsFCy+WvDoH1Zn76jC/vmKWgys/D0z/7jDFYM84NxbXG7
	 U/Sp4SEeOAOSk7sesfrkKzMjXd1iLeKsfSFt1YZb92KbuQ14wgxUEEoIVpqCYiFsly8Pa
	 0oQ4X0cJHl9/v4Kn9LVk/1kBmxTkYmcvcbzqN1YXh2+hgAYtSx/Ti8jR9qytxpyGANw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=p6+ieLLj5jw6EFiExKNyb2dtzLj92VNMsOmpzfUZ/9s=;
	b=I3IfKqVGdENLoHhXSq0c6hqury2Y9RKp2cDfgaKSEIUZJZ1+7yIPSNlB1Xp9QNxQZrvX
	 +9b7AbaOZGXa/i+WwKgstPJ5SIwgli0oWt7eNamtFM5ufh+pySynbvXtVCw/j44YKppnZ
	 d340ETePx1tCuY43m5aUuphtVWzLzN9L34SzIoq7d0exPNhl/UKdn4CQSDLnm59054DSu
	 rxAE3EONkdid+z7lsbNIsCmHgD8urhDvZYj4t2v6w+GBwkUol0wUSM5vVbt3PzQzWVADB
	 rUdd7P4u58qLFLUV9YcfSoSZIBhSlOCT6US5zrPva4hAV4kc1bRxDcVn5mYxw98v13A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uj6PBf4h;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78701606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78701606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uj6PBf4h
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67db8985419so12175845d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796012365; x=1796617165; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p6+ieLLj5jw6EFiExKNyb2dtzLj92VNMsOmpzfUZ/9s=;
        b=uj6PBf4hfExaNpta0P78IthT+PpQ539VjhVFyjZxfZn3RAXRfseG9ApaiKsj3byDFr
         OPBaeWt5f0ZRnBCHLRcZiISnq/sBvdtcZXrRAnblVzYDNhKDkhGB0RI5oc9aNdjQKxz6
         b8s0VfRl8GXKsxFsS/HhuMJj/8KCdpDDoX8k4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012365; x=1796617165;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p6+ieLLj5jw6EFiExKNyb2dtzLj92VNMsOmpzfUZ/9s=;
        b=usuco77k7Xzapr30uozvYHEbz1M45XleTp4YhdCR3TxaMG6hb6BgpLAamIcyUAoC3G
         M3Q5wjavrwRsRG9YqbxfuBVvSsbBUHEZ0Fz46A21xaZDXMx3e6/g2mSGY42Yw/tdYugF
         k+zwm8dWPC7cZobd7zd5pySPNGSvcuIPASo3vtbvrUp14fFU+4WnpKkKHk3AdZA8VT5W
         o80I2ttCfbLeU2cd5jWkjjtytWHykFk7MyT0bqHOieIZozKs7U86Qq91GY1KANuD2ZMH
         yKRLOLNCyJYAoeWvBcSDgYRZGMRGtcsFPlJPafHA0fKBjL0/latXwMNWPYK1jhP7oNUJ
         5BgA==
X-Forwarded-Encrypted: i=1; AL+hErGMkfr8RUhQPC9dz4ABouYEiNTa/71BAqnP2Uu75Q0Cj7Rf2wro8iv83wV60G+FE3RvBTj1rA7OreRUrqw=@vger.kernel.org
X-Gm-Message-State: APuU4Z87evTEcIj2ME5EcDnupeUIwk/+plm31+ocyi90ApBIddLXLpqD
	Ma7sKK30u4JHIVFDXfF1Wrqq2QJQJXMujfR3O4g82pEregGTvtPedFkYvz6Nioc2yzc=
X-Gm-Gg: AZFdTZcvJixfz+L2br6wPuYD6Kch78L1ryUpvCGX1TmdC8fe0EDMTUl2gbKe4B7DTII
	YPSSQZN9Jg6GiD+UOfz34ktib18sbFwgz9WNtghKzgvpFcD0eep4areBrCyiJMWDqR/kpXPzmw4
	1JIzvf14YUKJZQEZ+A8G6TEpq5GsI5fskUrPamKNiiwEzMFJTaVY35zY4GeajWBehyz5X1aASI1
	uGLGydeHh6sPWdYA0NhqI5EZ3moV8NkV6BKFQ7TdjXWnEtHG1cE86mc9Lchujw1XXESuYdGqMzS
	1/7JulNYn2APz0Y5f97hZUH9J5+noJieE8+kC8x4e3r+xGzHyQNc1CtkRl/n5BdcYsFeYOzJO1J
	nHLlZwi0is7CggHn5F5xvSnI93Fq8HJI4J5AFOP5apzW/srd/e4OidvOTxoDHpgTX7/6fj4YEbO
	z8IVSVOFOXhTCvPRyqDvs9hwxhBlG7w4IY3iSARScxWULMc939KFHmanawcT+/rceE1xQxOT506
	Cf8rAGU3FfAsoJY47GbGR5aczNNfuDsIBsVTWIxUnb/nfOYfXO/fCgPFsv+xSKfnTmnpS1jTqWv
	eSrVtPKINV9189wjcwsiDartGaNUn9Ap3H/V1hj9/mrdBu89sqamwGgiy7jo6IdLftciWZ/PRtf
	ba2mCYgvbo0fHMPTnlwwdSF+PL5wMSfFngidK1XxGa9fzg92J4XUq32XdJXMXwoK0B5w7nnee0R
	yq796gW9nUDP7vXYrJX0TpLo+WbWo1Re7hZER+yhgszNwMnk6DpjAEObXxANh+YmnG1hnGos8IX
	x5fFDWgW+zW9yIswtvAHa0=
X-Received: by 2002:a05:690e:5d1:b0:67d:bdcc:4236 with SMTP id 956f58d0204a3-67df449a6a6mr9559140d50.75.1796012365490;
        Sun, 29 Nov 2026 20:19:25 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm14604613d50.10.2026.11.29.20.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:24 -0800 (PST)
Date: Sun, 29 Nov 2026 20:19:22 -0800
Message-ID: <cover.1796006500.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] mm, kho: count KHO bootmem in CmaTotal and in
	zoneinfo's cma
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

KHO bootmem is handed to the buddy allocator in MIGRATE_CMA pageblocks,
so its free pages show up in CmaFree, but two of the CMA counters leave
it out. CmaTotal in /proc/meminfo never includes it, and the cma line in
/proc/zoneinfo includes it after a cold boot but goes to 0 after a KHO
kexec.

Patch 1 counts bootmem in zone->cma_pages after a KHO kexec, as
kho_init() already does on a cold boot. Patch 2 then adds bootmem to
totalcma_pages after both kinds of boot.

After a KHO kexec, part of bootmem is still held by early boot, like the
kernel image and initrd that kexec loaded there and some of the memmap.
Those pages are counted too, because they're still in MIGRATE_CMA
pageblocks and some of them come back as free CMA pages later on, such
as the init sections and memmap pages freed by hugetlb vmemmap
optimisation. Leaving them out would let CmaFree overtake CmaTotal
again.

The bootmem added to both counters comes from kho_init(), which runs long
after mem_init_print_info(), so the "Memory:" boot line doesn't change.

This came up in the thread about making bootmem visible to monitoring
[0].

v2:

- Rebase onto the liveupdate tree's next, where kexec_handover.c is now
  kho_core.c
- Say that kho_init() bypasses bootmem initialisation on a KHO boot
  (Mike)
- Add a comment on why pageblocks in CMA areas are skipped (Mike)
- Add before and after tables from a KHO kexec to both patches (Mike)

v1: https://lore.kernel.org/r/cover.1795928397.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/2vxz4id3wgu7.fsf@kernel.org

Chris Down (2):
  kho: count bootmem in zoneinfo's cma after a KHO kexec
  kho: count bootmem in CmaTotal

 kernel/liveupdate/kho_core.c | 39 ++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)


base-commit: 0f80f5e2823eed06bd38315ca5077701e739017a
-- 
2.56.1

