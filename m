Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423134;
	b=ABtogt/a9e4OddRyRx6aHyOzlawPMkRk8LNZcLWRyt/i0aok1KPFaO+DNWo3zuBrHMRX
	 WmB5q1wkCRXfuCukYMLbsRfwDZaR4w3R/PQEy8klOM4HVaMAhyCYKMziPnCOsRFyo1jEo
	 kmwhiUkOVmPqWNe5OThuA27W4qQUZP8skw3NElvlAZdTFm+CnRu9Io9YprkkumESPSqNK
	 VmruRdBCUae71RFxJOpVoIKsgg3awUZZeUIk6vqrBHJ7mYEwveFGRiLdlcJHxuHAtMJJW
	 QVUQlY4hX5+GdYdzImtX3ZJI3Ydqchszwo/lQuPdqhfeHICU2oqPrnUHuuGeBQgt4Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ecdB4gCyqlKecVFtQqwH7undzxnHVE/IIR/Sms0EXQU=;
	b=w7EWLEjMkoOQd/6VhpjFyTil0BEKWolToE67zdRUFS1PjtykpG3X53Ur38l1pWLe2INE
	 w7E4g2zXnfSrIfkOQZaixuB5QOggMdZDJiaMosV9mJv3kXwmsJSblisDHSxtRtixcVwvI
	 plI2NDbc60KlSFdZhWCyQeObd9+mIZmtPKmbpYL9qXuOadnWIHmIghowtPieGPpFeA+gr
	 hAEz02vD9izJZv3tE0RlMfRfwREYZdijHLhh7qE1NXlK5qeEBfPNXjHr18U9Q33jEhrDe
	 GsoczjQLXeWcC30GyvCtPiaO6DqzW2jfcxLx3Rjgg2I1qbN0j3j8cpO8bMmqawnmbog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWvZJbyG;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F4F606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWvZJbyG
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5603d476bc8so55593201cf.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798423133; x=1799027933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecdB4gCyqlKecVFtQqwH7undzxnHVE/IIR/Sms0EXQU=;
        b=TWvZJbyGFkalDRgKW12xXJPHp0XsMSjZmNSVwKeESJHirMDchRPqZkG8uexP10k3dn
         nQ9HwoKj29HwcxTll6EWxSG0JGwSKUkAY2yw9t2iD9sqx1Y2bB6BYQThboP/I6NVF+NR
         ZGtydrrD+jnV5oUANqjZ+KZYa+m/fpkd4vqOPNrO6F4e0uRdtxQLtP3Upnu515Vfirvz
         1SVDUQqpkNQWi7v/Ig5LlDNh0/i3ufD+UfH7CvwVKn6R2FEzNk+YEK6ov/pqjOU2fG1x
         6q1oa2m5ZSg3g3wq8Gq/arcNERvel5Cx7NkOe87TL800XPN3TuHIJZmYhc325SH3lztR
         Kdrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798423133; x=1799027933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecdB4gCyqlKecVFtQqwH7undzxnHVE/IIR/Sms0EXQU=;
        b=s9l7IW3U6b8jZOqB6lxMiywxB3EGtXjeHgRF3Lh6ZPE0CmXT5wrDwnSfk/L9X6CFAl
         yqTe+HhxPQNQqmsKsyOsh/mI8rgQ/I2h+CA0h0Z7phTL6cz9raAi32zJS4FZNn/84e3j
         qO6eeBPWwWse2gxQT805NLrynUsonWkqNgs7+vSdstA/DYmpSp/UG8nWM76GWlb4vpme
         9R2QwEazQgrDkCr+gcrXbMc6f8DROhRSbGAid6X0gF3pwsv4un/OlKuajZ8abZX+92p8
         eHxX28m6xcycw4Rg/KDfPOX3oX1+8HMOCal9GLTNEfPsh+GOWfydrgF0XJv/UOhE6urF
         gWXw==
X-Forwarded-Encrypted: i=1; AL+hErERxURn6Aysssac+rgNkTndoUr4+7NM5TIJgeWNknCLRFqmno1HnnvaO8jJpv8icYAmoJYJ9pZUNvwZ4jI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4Kwn5BJ296IhcEChK1GfurxnT28JWn+K84fr9la5oSuoTVh71
	JtkvJ7nGzBZBVfBTFqhDfuJDmgHjyiwcTH0QY5yS5jq9pzr6JCZB/qwM
X-Gm-Gg: AZFdTZcmEacoF8uuTtVv1V0hZQ6m+eEoaPVuy8E2K30fzqedvNh51Z+dU4dBFjhecSo
	WYkMfuuQHksz242ak2GgPcGXFIC17m/Fn59Xr1ObpQTnRAPSajVZfackH+2YVVVXKsnGBf2HDW6
	hGRaIhIHDdmUSSxQGF0WO3K7lmCrcd+Za1N7b9+Dvbi58a9hyhHNtZBegN6oOfvKBkva9WYT9WA
	WoApy8pDs1A0+hGCMc5pt3r73wtVKMMpiU5s/2M9lpHkl0aizoxTs3BTxebZYgBRY3OY4OWa5Lx
	EG84Q6b6WM8jJ/2V0rZSXuAlZEzdhD3NAtsn4/QubS/1NoUF1YO6QNMPorsR5cxTfMLa6MNg3JI
	R/tyIZYi24lTUFh0jpwd3AZdPMzrC6TyBgtI7u+JdJ3uxyivKbqQSZswJuCOHOh89Minxa2yAco
	wQG0qZusXUDhOmHQc4L9soSZvhJhvdl8DE6KXODLsL4jPrpYp8jgUsGBo/mnFU6tYUMi1Nbsm28
	fisUpSwnL+AzZ/67FeQDyFd174R+7EsEN/qfuyfI4olTGHFUNsKBA5jkN0e1Nls8LfDfXn7lZZS
	2NU6RbWk4al7NskI64Q9E0DCSCEbHf8M7y4ilW/7nL4eLrbAraCWd05GvpSU80ZO3zpXqBDaSqY
	cWcJ3R5wMixx3CwAuJUkH4/OIkqxm7x2SLLpuLF5o0jklufzb6cw=
X-Received: by 2002:a05:622a:4c85:b0:560:8fd8:9375 with SMTP id d75a77b69052e-5608fd8a026mr295044911cf.41.1798423133271;
        Sun, 27 Dec 2026 17:58:53 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63cc22sm215812641cf.9.2026.12.27.17.58.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 17:58:52 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: sashiko-bot@kernel.org,
	Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	selinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: Re: [RFC PATCH 0/4] of: Create the sysfs files of properties on demand
Date: Sun, 27 Dec 2026 20:58:50 -0500
Message-ID: <20261228015850.64081-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145429.71634-1-zhangfeionline@gmail.com>
References: <20261227145429.71634-1-zhangfeionline@gmail.com>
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

Sashiko has commented on all four patches [1]. Most of it is right.
One answer for all of them, since some points come up for several
patches. What I changed will be in v2.

1. readdir calls populate() again for every getdents() and for every
   later listing (patches 1, 2, 3)

True. KERNFS_LAZY_DIR now means that the directory may lack files.
sysfs clears it when populate() has created all of them, and
kernfs_invalidate_lazy_dir() sets it again. A directory that has
been listed once is then listed, and looked up in, without the
callbacks and without the mutex. The biggest node of the tree of a
phone, __symbols__ with 1540 properties, on a kernel without debug
options:

              listing it again   lookup of a name that is not there
  mainline         116 us                  1.4 us
  this RFC         695 us                  4.7 us
  with that        126 us                  1.4 us

The first listing, which creates the files, takes 538 us, 198 us
without the series.

2. A concurrent readdir can see KERNFS_LAZY_DIR before kobj->sd
   (patches 1, 2, 4)

I could not trigger it, but nothing orders the two stores for a
reader that tests the flag without a lock. sysfs_create_dir_ns() now
sets the flag with the mutex held that the callbacks take.
sysfs_remove_dir() clears kobj->sd with WRITE_ONCE(), for the
READ_ONCE() in sysfs_create_lazy_priv_bin_file().

3. Lookup and readdir change the times of the directory, and
   kernfs_invalidate_lazy_dir() does not (patch 1)

True for a directory that has iattrs. The times now follow the files
of the owner and not their kernfs_nodes: kernfs_invalidate_lazy_dir()
updates them, and creating a file in a lazy directory does not. With
that mtime changes exactly when it does on mainline, for lookups,
listings and for properties that are added, updated and removed.

4. KCSAN and kn->flags (patch 1)

kernfs_lockdep() and kernfs_ns_enabled() read the flags without a
lock today, and __kernfs_remove() sets KERNFS_REMOVING with
WRITE_ONCE() on a node that is in use, so I think that this is not
new. I can mark the two readers if that is wanted.

5. A lookup miss takes a global mutex and walks the properties, and
   the mutex is held while kernfs_remove() waits (patches 2, 3)

With 1., only for a directory that may lack files: one that was not
listed since its last change, or that has a property hidden by a child
node. And a miss leaves a negative dentry. The wait in kernfs_remove()
is for readers of that one file, and kernfs holds the active reference
only around ->read(), which is a memcpy() here; it copies to user
space afterwards.

6. An update that only changes the case of the name on SPARC skips
   the warning about a hidden property (patch 3)

Right, it has to go through __of_add_property_sysfs().

7. The locking contract of the callbacks (patch 2)

Right: "needs no lock of its own" was wrong. The kernel-doc now says
that the callbacks must not take a lock that is held around
sysfs_update_priv_bin_file(), and that what they pass as priv must
stay valid until that has returned.

Tested again as described in the cover letter: the OF unittest, 55
million changes in 5 minutes against readers with KASAN, lockdep and
kmemleak, failslab, lookups racing with the addition of a property
(0 of 3000 miss), W=1 builds for arm64, powerpc and sparc64, sparse.
No reports.

[1] https://sashiko.dev/#/patchset/20261227145429.71634-1-zhangfeionline@gmail.com

Thanks,
Pengfei
