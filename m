Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795931495;
	b=S+XTYLeDigXVMDDsxnJdCuhQigyFePObwVGL3B0B89+rld3Uemsot8mgcMf3/HSebVZT
	 FgWZUZk4kRDDBxwUbImg8GSmpyOVQ+O7sXMdsE8r3BdBRWahdfpfCB7jbEHYDEAdl8GLQ
	 3UvmwCtrqEYdMPJoexcKcioBP9x/vjmoIvEhYaFM1SQ7RvFnBc4gaZeKr7whHpOsRm8js
	 ZMLXKjsjbTFxAQ6Q0zfJbmmY8B8uV2ULllpN7QWX/eEbFz6tlFr1HTvWICkKGMlfoW2SL
	 sJ9O5xDvu1+ZJcRRQfx/m56QnzdjmrEZQ9u7lkWJeQhGykEdjRfq7yPWnHV44FLpJMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795931495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=+EHkK2WWoQQriF/eZgnM6dyOEXMNGMKDLFUkpV3Guhg=;
	b=F3IeQvsVv0Av8nw+HON5W2U8s9xp/WTgr81PbIH84UeXJ+IZU9rSUHh5/xK+7/dIuhn+
	 PVbp+vDrH46iGBKQ64lJ3WeWhbpjy56SpwkNqTJX8sLq/Yrs1fE8wGLurESY8RfNM9q08
	 aQ40A+3Umbt9+yl6SwEisNVHmu4mOeX+Wk9Nggt+9nRsGgJumpre3nr4aozvWSlApgIxr
	 Nf/tHHwbIF+XIktF9elBIMriCgtmIf8JqRYLUtIzfY62+fU0B0a/qQbo/sY6jJcwfR/4j
	 FABZmVpqmytVEsu5JLiLmnW+wso98gGk0FNwGeO5aeoInisyVTb3pe4YuxGtwzC/3VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Y+JZ3cre;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF96606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF96606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Y+JZ3cre
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4ea3c5afaso62849237b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795931494; x=1796536294; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+EHkK2WWoQQriF/eZgnM6dyOEXMNGMKDLFUkpV3Guhg=;
        b=Y+JZ3creVpd6St42LdWw6PYY1ApFHVDl/XyEyM+Yu9Xdurx1kXXg4/OC2OjHHRxMQq
         lCkpVenJn00k2ePrHFmXcRXsGGS5kvop6kBnvm0+YIHMXVAEs95EuI57mRHyVQolVy3s
         kyBX5YlWU7ugScCBhuU5RF+STW2/re9xwDp80=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795931494; x=1796536294;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+EHkK2WWoQQriF/eZgnM6dyOEXMNGMKDLFUkpV3Guhg=;
        b=wmd2Te1jKiImPNQN+qLxKWrqOKiL72LiIhQJukFf2ZYhqlPl4tw2HtXkBDB26yz2dO
         K3sGQMt61m8MwXyDQTrR/CF7xQZdWCOKt104zbpdZZ9zhyIn2afCTXEk/6g/V1RQ/7I5
         7QFWm3ioJEJvA87AqPm4VkIlHmO2IaDGM+d7UiDTfgUaepK1Mg1iZa7ELRPbon+oZSd3
         UFt9lF0oqC2vLwVxksFnIUK1ezMYWJksqElobyYCReDEV3GGBQQZaIEn1MjgN2i+ZdDB
         52T2rzJtLLKDtoyVrSiJ6fwp39EZRo3tYT8rjQJOCWXCKfw4/c+cnGL1+ks7sI85XBLe
         200w==
X-Forwarded-Encrypted: i=1; AL+hErGpXerLoxvqbDXG1EbJAOnYB97ynhvn3kSBVz6Oe7ImPeqs4iytVHSYrvQ95VLYQ8mUbFpQUaSZw03LY1c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xXOOO7tUhzsC00nBdVenLTM8P1S1hQEKeOiVzlgKdqpU60GDQ
	5AdAB1z6X4iyeTNF/Fl2cQeWcd8VR9d3/EbpS/v83pqQaGJCmVdcKPnEtja7StC4wzo=
X-Gm-Gg: AZFdTZdArWT6+Mo76RFrrXGloUNu1zyQ63q1ZPkc0kUCF/5iOuC5rmSfWD4WqQtDAOf
	TRHxlbR6TwpLxAdoQAwUagl3P8MffM5+vct0FqoiqdG/HgFCS1rOEoiHhbGS7qlSII+BZP9D/BL
	CC/QMIEtTvSZ21dZ5VsGsIWE4J1v5nCkkrVnTgreiXNtUhXQaaolYY0ALQk2x6KTMVFaUo5+do0
	tJJm+gPrQSTuSldJrc801VjPUhEArMsoJPJpRzioo2VrNq3EMuMbZI7GhR0I8pdfwApC7Ap6Qc4
	qgNq6SlnsX9EmG7nkm+mboYA5WBwm9nskQZ/3h7fTioFP5DFLpOz+UmG8nrgEd2emgBpUyS7sPz
	JJQHwKyn7rwHApC4r16l8Iw+42pmCWrdpERyBt143MGjCfjgw6fUQbN7a4IC5hs28rFIXDEEfP8
	QQIt4ha+brnsAthgqV32z9ceINHP+54ZZoLm2FkI+uZhgHE5ftLnKEP/Wmq4buHf12OCjggX0Lg
	15CsLzZMieVBiRndfBrfgd3nJiTrFsSwGkYc/yL5RekByx3gh6UCvt0pQX3qy6CX9iWwwJHXjMY
	JyZjCF2I1r099eEz9EFKtePBVlbCwf0TRAt1eYh5XHodRsmXVPOHO7Vo7+F8HuV75A1lKhkNh2z
	55KufQzCE+ToqfzwOUeYOgUcl9aI1I+ZPDNXilulQoJXHRvR37UewTuqyatURfCtK79ntEQV2oL
	RM8nSDlGgYcpR/d2fZx6mczOJEPACxK06hD4JSJfOtX2MC7uPvTS+6Ns0YVr4dI+z7kTIXtF4Qc
	eH7M2kptlm0p2YaD6yTRM4=
X-Received: by 2002:a05:690c:3685:b0:8b0:ee4a:326c with SMTP id 00721157ae682-8b520533a1fmr105325437b3.111.1795931494318;
        Sat, 28 Nov 2026 21:51:34 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df335b3aesm13422269d50.12.2026.11.28.21.51.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:51:32 -0800 (PST)
Date: Sat, 28 Nov 2026 21:51:29 -0800
Message-ID: <cover.1795891579.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] mm/util: use FOLL_ANON in get_cmdline() like
	/proc/pid/cmdline
To: Andrew Morton <akpm@linux-foundation.org>,
    David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Chris Mason <mason@kernel.org>,
    Paul Moore <paul@paul-moore.com>,
    Kees Cook <kees@kernel.org>,
    Willy Tarreau <w@1wt.eu>,
    audit@vger.kernel.org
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

get_cmdline() reads a task's arguments for audit's proctitle record,
Yama's ptrace reports, loadpin and the msm and etnaviv GPU hang
messages. Unlike /proc/pid/cmdline, which has only read anonymous
memory since 7f7ccc2ccc2e ("proc: do not access cmdline nor environ
from file-backed areas"), it still reads whatever the task has mapped
at arg_start. That includes a file on a FUSE filesystem whose server
can take as long as it likes to answer, and some of those readers are
other tasks, or msm's hang recovery with gpu->lock held.

Patch 1 passes FOLL_ANON, so get_cmdline() reads the same memory as
/proc. This is the one for stable.

Patch 2 drops FOLL_FORCE, which get_cmdline() only has because it was
missed when 272ddc8b3735 ("proc: don't use FOLL_FORCE for reading
cmdline and environment") dropped it from /proc.

For device mappings, patch 1 relies on "mm: do not call vm_ops->access
with FOLL_ANON" from David's vm_ops->access series [1], but it doesn't
need it to apply or build.

[1] https://lore.kernel.org/r/20261122-access_shite-v2-1-808d8d2aa700@kernel.org

Chris Down (2):
  mm/util: don't let get_cmdline() stall on file-backed arguments
  mm/util: drop FOLL_FORCE from get_cmdline()

 mm/util.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)


base-commit: c6f53520f32302ea64cbcfd7cc25a31081e34548
-- 
2.56.1

