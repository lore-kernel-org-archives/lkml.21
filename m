Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055867;
	b=vJWKk3hVXoleK0A1nNI6lNMxkYNzudZ2nzMyJa579RoHq/kD9tGzIP4R7nX3uswUhAQd
	 0pSwubMiFqVgMLK8ofZLq8K+ApouCA/d0rh3+3bNyE8yUbTRAiE7XtKiMbsGZnbOc7Li+
	 gBJVafSEEYnqvZ8ZsRWuZIAzlN6spzrmrmCEDDOPx2b7JhijrPnu4VN85GbtVhmFCC4pL
	 MPb/Mf/jmIF6XSxMvL4e/m8JPlvWf5hNOpuHAZ1pycwSj//T5i05JZ8SFJjxm5RNeOJzh
	 EjYCHxpauw4REMz1ndfnAlbFP5Kz1/+7N+PWis/eNUeguqO+U8grOYgDQKB1V+O8npA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=J4QBZgIJqWS321yB8ihZ5+gjxd3uTPNCflDbirUhWSc=;
	b=jmwUUm9gAf6xoPMWieSIXz+T5S9htFIry94NlG4v45Z/70xO5SLyCNIjL+qF3GYreNyz
	 xqDs+A3g4dltFLi1bkHfOOaRItSCnlFu+zUQTv5M/2O97s6OGswZP6fpAFQtH8vazh3+8
	 ZlgVrEcyF9vjFip4da4v6rM52hFkEliWC66+AVUlScfHL5ioS8ORjSQ6lHnG5dJcV/Vpd
	 /LiInf+g4R+FSqt1HdHTHfmbrdXGYsKsBvmP6JuAdYt42HKHe6/84EgTKOn8Jw7NdSJye
	 vkP2Gx6It1Zfk53CW7tqs2HOVAerWluFaZZBJp44fNBgyzgt4jgJ7Ahn5M8C3gGgiKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=li8WKuAX;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD9B606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=li8WKuAX
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57f046962e9so1362900b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798055865; x=1798660665; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J4QBZgIJqWS321yB8ihZ5+gjxd3uTPNCflDbirUhWSc=;
        b=li8WKuAXLeJkV8vvTRToLrQlIlnS2YRlMEwhet+e3rj7DYcOr/jsCOAW2JzFD4xrfk
         UEbm0NszSM6B2lgGcI8QKV1AENJZOX73DZH3okOQrigjK6uNICxiSot/dqp8bgAnwUwN
         KMFsXO1AD9FnY8+IHPGPQKPfI2yN43gfy0vqzPoc/iNWdn1pfcywSCKGvhlTrMtPPj52
         LTQs3FRFMzPaFQB7Cs9W7FgeKg0V3OcWZ+bzA3aPJ5kYzwRDU7fwFw83xrwTzA1I/3m4
         O+NB0KDKAgeUI4ogp3kh0elnoy/hXpvCfCJs4d9xGrtUBWLKwBXxixOg6A/j3t4zjARO
         buvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798055865; x=1798660665;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4QBZgIJqWS321yB8ihZ5+gjxd3uTPNCflDbirUhWSc=;
        b=Y6VhVgXvmPTGuuw2vkQBbmMFNI4lRqY90yXjVYB+2AmF9DUgGwFoZYtGncwWR8C8v6
         EQusFeGKKAsrdxvfrV2+GHrVvGAn12AKEO/gJ5R8NF+EJK37Cl7I380ZQTVkh0Ex5KxB
         YrQPGCB7Bm7jUp/tv7d8n1aS7FcAIzj1ksPDe209wHSzAjC+RU3FyCV2DqZqmDr642Jg
         d16s4of8lq6FCiCD2T6eBT9w/LmqN7Ous3QR7xWcg7UNE3PCUzigqkxHrhhCzQuh9+Hn
         KlOT9NwCneUVeDPOGwiLiES62jJ2oR8e1zE4XdE2lKSF4SM460Yqg9kiILC0UqLBzqn0
         Ck/g==
X-Forwarded-Encrypted: i=1; AL+hErEZAonuoVJPxQYuUrHKVYpzznPtiOJSRYZ1sn4h8slppdeEEcRPOqC8oUplG8eFtsywAv5xq0k5wVH63PA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBO9v3C5BI+hTVRavDQOuuMJOaNZQ/MXW0ovGU7MLK+ybOf5rD
	2+2qu0yWxmWJ3+scsLpFsi5L0JWOoVUSZu/dVdv9r+ZLog3joVgZHvtiqOmOE8OTE79DESQFoAT
	lCpYyXEVIp+2M/k6PWZmWs1hFl67yV//CfQ==
X-Received: from ilkl20.prod.google.com ([2002:a05:6e02:e54:b0:555:90be:1272])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:178f:b0:574:34da:2992 with SMTP id 5614622812f47-5899debaf51mr5557942b6e.27.1798055865454;
 Wed, 23 Dec 2026 11:57:45 -0800 (PST)
Date: Wed, 23 Dec 2026 19:57:44 +0000
In-Reply-To: <b59395c4-855c-8527-91b1-547d1e790334@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217221320.2220719-1-rathodpriyank@google.com> <b59395c4-855c-8527-91b1-547d1e790334@linux.intel.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223195744.2722427-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: Keep first-pass assignments when only optional
 resources fail
From: Priyank Rathod <rathodpriyank@google.com>
To: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 11:54:54PM +0200, ilpo.jarvinen@linux.intel.com wrote:
> What "unrelated" even means here? The point of this algorithm is to
> return failures so that we can make room for those BARs by releasing
> upstreaming windows.

Hi Ilpo,

Fair point -- I was trying to keep the commit message brief and trimmed
out too much context.

By "unrelated" I meant a disabled 32-bit Expansion ROM failing to fit in
the downstream port's 32-bit window, which then causes already-assigned
64-bit prefetchable VF BARs to be released.  Because the ROM carries
IORESOURCE_MEM | IORESOURCE_PREFETCH, pci_fail_res_type_mask() sets
IORESOURCE_PREFETCH and pci_need_to_release() matches the 64-bit
prefetchable VF BARs too.

In the case I hit, the VF BARs already fit in pass 1 and only failed
inside the same round when repacked.  There was also no outer retry
round afterward: pci_rescan_bus() calls
pci_assign_unassigned_bus_resources() ->
pci_assign_unassigned_slot_resources(), which runs a single pass with
fail_head == NULL.  Similarly, pci_assign_unassigned_root_bus_resources()
only supplies add_list on the final try (tried_times + 1 == pci_try_num).

> Hmm, for some reason I though add_list/realloc_head was alignment ordered
> [...]
> but it isn't?

Right, it isn't.  pci_dev_res_add_to_list() inserts with list_add()
(LIFO order), and realloc_head is never sorted afterward (the
list_move_tail() in __assign_resources_sorted() only reorders head).
When pass 1 falls through, the VF BARs that succeeded in descending
alignment order from head are released, skipped in the optional=false
pass, and then retried in LIFO order by reassign_resources_sorted().

> I've another series which should fix fully optional window failure
> detection:
>
> https://lore.kernel.org/linux-pci/20261209221011.2413-1-ilpo.jarvinen@linux.intel.com/
>
> Does that help?
> [...]
> My series linked above avoids touching the resources in step 1 so you can
> probably keep using list_empty() as before.

I read through your 6-patch series (by inspection; I haven't booted it
yet):

- It completely removes the need for my save_head restore-to-0 loop.
  Patch 4/6 applies add_size only inside pci_assign_reassign_one() and
  restores the required size right away on failure, which is much
  cleaner.  It also passes realloc_head into pass 1 even if building
  save_head fails, so the realloc_applied flag wouldn't be needed on top
  of it.
- It doesn't avoid the list_empty(realloc_head) fallthrough or LIFO
  repacking, though.  Even without modifying resources in step 1,
  pbus_size_mem_optional() still puts SR-IOV VF BARs and disabled ROMs
  onto realloc_head via list_add(), and realloc_head can also still hold
  entries for subordinate buses not visited yet during top-down
  assignment.  Patch 4/6 leaves those entries on realloc_head when pass 1
  fails for the ROM, and patch 5/6 re-sorts head rather than
  realloc_head, so list_empty(realloc_head) is still false and execution
  still falls through to release and reassign_resources_sorted().

> This will break the multi round feedback so the upstream windows won't
> get enlarged to accomodate the optional resources?

It shouldn't, because multi-round feedback goes through fail_head rather
than realloc_head.  Both __pci_bus_assign_resources() and
__pci_bridge_assign_resources() already expect add_list to be empty at
the end of a pass (calling WARN_ON_ONCE() and freeing any leftovers),
and reassign_resources_sorted() deletes and frees each head entry from
realloc_head anyway.

Both the early-exit path and that else-if branch leave unassigned
optional resources on head, so the out: path still adds them to
fail_head before resetting them.  In multi-round callers such as
pci_bridge_size_and_assign_resources(), pci_prepare_next_assign_round()
then uses fail_head to release upstream windows and the next round
rebuilds add_list from scratch via __pci_bus_size_bridges().  That
else-if only avoids retrying an already-failed optional resource from an
unaffected address space in reassign_resources_sorted() during the same
round.

> Also, I somehow feel you're putting more than one logical change into one
> here.

Agreed -- v1 bundled three separate changes: restoring save_head before
checking failures, keeping pass-1 assignments when only optional
resources fail, and limiting pci_fail_res_type_mask() to required
failures when an unrelated required resource (such as I/O) also fails.

I'm happy to rebase onto your Dec 9 series, drop the save_head restore
part, split the remaining changes cleanly, and clarify the commit
message in v2.  Would you prefer a v2 updating the early-exit path once
your series lands, or would you rather keep this aligned with your
pending realloc_head sorting or __assign_resources_sorted() cleanup?

Thanks,
Priyank
