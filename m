Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797225184;
	b=rExsnpUKYDghbE2Sy9zg1WEhjZy+qPHEzsI3Rq/qT+At5wAYY7UtAC4Ptggm6ficJacN
	 1MpYn1Bv+xDbUu10IvQBxss1uCyC1EXvv69WzHxTVB64NdyPfn7O5tyfHsX9HP7IAdCxM
	 0PqJPl2PKjk7OIOkDIRUVxcRGeMdmWUzcDKBs4QQpZ73uLrbQ8EimtyXVrilFayd3OwiM
	 pe0UwA32jjKaDm3dn5e+1P3N5hKVIVmAfVFFsqsCaPsUNUxyl+GbGojV4EvACahKZZfBZ
	 3BxSbZuobOKDqpUqMwUAIbuc3qHsW3pZeMVSY9T8hkGKv5F1Icq9v0iMHxy/yQudUqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=l4mnRIJ1KeqR9zHJ2/FJ/bwqZypvs+kSROm7p+PaBJc=;
	b=4TOFOhgq+sodnYt3KevqwnruVidDlDCSNRPxtTQdNxEcsIw9lq3txuoMWXr4dmJof3js
	 /hruCifq1fYhjexzzQ53gcLGCwdVJ/CoyMC79cHmM6PFQM/91sJAHQQmMph98RRrHiUUE
	 WyhtZxqQXvHtmWHX78Adi/A/KKmBN5UfIRPnoLqWef260wHZEfr3EBgiHYxBq2w8xyQ63
	 Fhm0lecgd95ek4OvnX8K/r1IMf14H/9jfRSyhQJMz445i6GUCwgqtSX9j4kTa99MpS9N6
	 PA3XVejX4lsnOn3dPcRTt8Do1KQJNBAVTMh9/jGL6KMXxndWjoeIVnci+tHt+9FsbJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qYKnU6al;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8159606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8159606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qYKnU6al
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55b2b09e44so437612966b.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:13:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797225181; cv=none;
        d=google.com; s=arc-20260327;
        b=igacdKHnlsQyHdByLah0xFxdUfRph3QWdNYX5ivVSm3FFLFj8Gb61NIQ7PEwng2GfJ
         VkwTq3ejLhnK0md3ja8D+sv1ojcRVTKox+NTUMCi6lR9rb6CMZOZAUpoJfmxOLUd7a33
         lTnd08wHSEbniyJizlM/X0IL2NMbBjRqT139LIaN4C0QBPv1IVTlM/19i/UrobFFCGKy
         So+VJncFZ6pR9qeZzIM1qwOHKixOT/fvLybNBIVmHT60gk4CYRihpfNTUtXrXOM96AM9
         WfpSDocqC/7vAaH3CLTcIJ0IMFiJFxkwSzB+DS88xeX/dZnmYn71KcCt41LNy0Fx9Tr+
         m9Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=l4mnRIJ1KeqR9zHJ2/FJ/bwqZypvs+kSROm7p+PaBJc=;
        fh=yyiec+jIFjE7NzmybcmcTPyov8xdhRbKIIGTOANd4Dg=;
        b=TUI+fcNPGkx+I+CmLlxoQCnI6jYjMTbg7/iKUW+UsjN8fzY4hvQgRefgWVA1NMxjdO
         Gi1QwQ3epE6qXINNjgum6/my61GNr+Bvw6V8M3uvevJmhoqDHl5FS6pZRA6yABPsqrhV
         q4XPd2jEDeqt2/zeNvST2kKbTNOexSNyPcJIqKQkfFWTbx4xVt1lEI0kfjisBzmXpwOQ
         ilwQXU8hB4EJT28In9NfnPeswPVV8sX/jB6eVos+NBWfZyMKoDQWUfta3zuzuzqnvm+k
         4PVEjixiJsdxQU1G7Z13gJRu5fRlUHxR0XgTNmCstDXDxsH0VZ86hH2LSAFX9akXZOL9
         lWBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797225181; x=1797829981; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l4mnRIJ1KeqR9zHJ2/FJ/bwqZypvs+kSROm7p+PaBJc=;
        b=qYKnU6alnArBjQRRds7gxYZhn6tVeO8I0AtsEDNJnYpAb0P4jh5IdZeap+RPUttutY
         gvBcdjf67totVMP5JzB0zWc6Oz8IXaODafWfiLllEyLmyS45F9cAXuWvVW62YSdf56wh
         4sg9+yFcJSkCyt13Q4SsV1BmG1Fk8Gh0BftaCZww1Ao6lB+tmF2tOtpT3hfyBVkMtgnp
         mhbHpICY3akjCZKGKRdd6c+zwvb+uhQ+7RHiu83EluaF/rp7S7TaIQPjeCiRsEqw24L3
         /joeHfxiH/7JPmhlndxcJIq/579mDR9xL/FlZ3uNLSySjGZFbItsOs4KJbag8YyEWZ3g
         cYlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225181; x=1797829981;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l4mnRIJ1KeqR9zHJ2/FJ/bwqZypvs+kSROm7p+PaBJc=;
        b=t9q1VGD5C6W6fls9jP8nF3zx7TQ6ipMkZgF+ERaGzPEsmLQt/8sVd9D6DPIvY7lNf5
         4cb3Gj7Um7F3DBbmEOWMhgAYQbAkH/Uypi615BsYhPwII7XWQVeTevuqHGYkAWVfx0eg
         i9TmvHF42RMu+pRn8ofuYhaJO4bRo0jeXBX7MzLmR5jnRjTS1pfd2SwKmDksY7kOd+3o
         ZilaSmg7TsIQXajjhUI59yERTFa/gmWhOZZuemBTfAbyW9j8gD5VsZN8Bh1i1Kdz6EFJ
         8GgK3hviV1bKtmfT5PbRzinc7VjMF4gkVDF4hz5bgYDJ88qEtxqK/XbP8//e0usmnvWq
         1qfg==
X-Forwarded-Encrypted: i=1; AL+hErEvQeqalLxsqvKCRUoc0cWRMwLyEZICL1mMdzo8kA6OOTLdNWA1XwpXPUtKY/7PACqUoSl/r/UjvQUh9BM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqF7lbn/t61OVOPstimdAvWZt5h67bJpDV+WBIX0DikaD0BWoA
	26mwgqiy2zroOpt60x7UeFPTxxhjx29Was+sXmw0zOYDq5wcDH+cX0g6w3c4OGFVnabGx7AQ/mw
	ShbSh/a5HKxfiJ0kCbePrR/KzwYwZr6LJTqhyvi8c9Q==
X-Gm-Gg: AZFdTZfNI+N1dcePQ/3F/lLJZLwMceXQs/Ptuh72ySifGrnO69Lt+e2v8FxWkFqclWu
	T5z8Nng0wCuzotr5dRsh6d3xzlE3qonfcDqUPUkfSbtohszlfFHkv50TrcZFc0nO7K8FTIWnpfN
	9iU9hQ5OdrFvSuX/ruhfen0bftWcq+rOdelaVqo7/mTIIZgtudn5cOJpM8gvNmvkaTFhr7OUUE7
	d3aoDVpwNw0IshebmXiV3wUQdlDHwLc+SNDiWW9TXPX9Rc3PnFa5K+fjU10d8x1ttNkiA0dCUzz
	Y3B54CV0GkPBlVOSEdo/GMOjbAaFifk9E+ShNyIvOt9XFvX6IRl8t2HuZKaCyMKTIP7reJ6GgJc
	yA3NGzr0rvjl3YfKLQfPFCC0mJaSwQbXWgeog9daZ/CslQZ+/RIutpIetObZdw9kKz0DqVq7KIg
	XOtAMJpBsj5s1WbIO51oZH2WhzFiQ=
X-Received: by 2002:a17:907:3d4b:b0:c52:55ed:709f with SMTP id
 a640c23a62f3a-c55f3841e98mr352456866b.5.1797225181257; Sun, 13 Dec 2026
 21:13:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk>
In-Reply-To: <20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 06:12:49 +0100
X-Gm-Features: Aa3M54obGLgv9Ff8Xj2xeKe82zO6HFpBzD2K3qJvhDHA3mhLdN6MWBWhvP7mQCo
Message-ID: <CAOJNxRKUXXnb0a1r7QWscP82G8r7pEnQr9QofqE-gOcnUf6MPA@mail.gmail.com>
Subject: Re: [PATCH v3] ceph: bound the split lists in a snap message before
 skipping them
To: james@jamessawyer.co.uk
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Michael Bommarito <michael.bommarito@gmail.com>, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi James,

On Thu, Dec 10, 2026 at 12:02:12PM +0000, James Sawyer wrote:
> A count with the top bit set is negative, so the size_t multiply moves
> p backwards, up to 16 GiB below the message. ceph_decode_need() cannot
> catch that: ceph_has_room() checks "end >= *p && n <= end - *p", which
> holds for any p below end. ceph_update_snap_trace() then reads realm
> info through the wild pointer.
>
> Opposite-signed counts can also cancel out, leaving p back inside the
> message. The sizeof(*ri) check then passes, and the split loop reads
> split_inos[0..num_split_inos-1] past the end of the front buffer.

I could reproduce all of these on the unpatched kernel:

  UPDATE, num_split_inos = 0xfffffff0:
    BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace+0xdf0/0x12a0 [ceph]
  SPLIT, num_split_inos = 16, num_split_realms = 0xfffffff0:
    BUG: KASAN: slab-out-of-bounds in ceph_handle_snap.cold+0xbda/0x110f [ceph]
  UPDATE, num_split_inos = 0x80000000:
    BUG: unable to handle page fault for address: ffff887d016b4844
    RIP: 0010:ceph_update_snap_trace+0x24a/0x12a0 [ceph]
  SPLIT, num_split_inos = 0x80000000:
    BUG: unable to handle page fault for address: ffff887d044b9444
    ceph_handle_snap.cold+0xd09/0x110f [ceph]

and an UPDATE with num_split_inos = 0xffffffff, num_split_realms = 1
was accepted silently (p ends up where it started).

With v3 there is no KASAN report, oops or WARNING in any of them.
Every UPDATE case (0xfffffff0, 0x80000000, 1000, 0xffffffff/1,
num_split_realms = 0x10000000) gets

  ceph: [...]: error -5
  ceph: [...]: ceph_update_snap_trace (3)...:0 was blocklisted, do
remount to continue after corrupted snaptrace is fixed
  ceph: [...]: corrupt snap message from mds0

as an UPDATE with num_split_inos = 1000 already gets without the patch,
and every SPLIT case (16/0xfffffff0, 0xffffffff, 1000, 0x80000000) is
rejected with only "corrupt snap message from mds0", the same as a SPLIT
with num_split_inos = 1000 without the patch.  Normal snapshots (nested
realm, SPLIT with split_inos and split_realms while files are open,
UPDATE, DESTROY) still work, with the right data in the snapshots.

> The non-split message, and one with num_split_inos = 1000 in an
> 88-byte message, now get the same handling as a corrupt trace without
> this patch: "error -5", "was blocklisted, do remount to continue"
> and the WARN in ceph_update_snap_trace().

Nit: on the ceph-client testing branch there is no WARN any more;
commit ac2fad61bbbf ("ceph: fix denial of service issue in
ceph_update_snap_trace()") removed it.  Neither the unpatched nor the
patched kernel prints a WARNING there for these messages.  Maybe drop
that part, or say it is the WARN on v7.0.

Also, Max Kellermann posted "[PATCH 1/2] ceph: validate the split lists
in ceph_handle_snap()" for the same bug a few hours later:

  https://lore.kernel.org/ceph-devel/20261210134637.2780469-1-max.kellermann@ionos.com/

The two do not apply on top of each other.  They also differ for a
non-split message: with Max's patch an UPDATE with bad counts is only
rejected ("corrupt snap message from mds0"), while v3 keeps the fencing
and session close that Alex asked for on v2.  So one of them has to be
picked.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
