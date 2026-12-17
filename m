Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501585;
	b=PhK+2CXZSAAq6cHL+VrOww6W76oEDMbyekiADX73NcnbE19g138WtI3ommVknyaRJo9T
	 WVDwdgrUfCtHPX/oRTextaEht91R/Y3j7BJqSs7cnjXUsQVD8XKYAoJx44lAsewYKW2sV
	 dOq49lO5qarlQuAwgX6ZU9LMfkljQYe8Rtd75I5KgXWa9WBRZYgGp2w5J0Lcn0rnPT3ar
	 2SBNaTOeoRfmvQpz45+9Cam7YT/i5Hh4+vN0ZLQf3qSf3VSRyueW0eq8udWTshoshoGIn
	 OsHVMjUZOjC7fGY5qSrXbtobIAUDT61KmcVoMOt8x/jSra5B2ToKj36gNp+KY19sZ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=6ZPzJ3UrL+h8a4yrKU3Zm5KQWk5zZ0tzfrF6tsp1PtE=;
	b=UF5A62XybO/D7hMfEJZIbKqJjb2V7QHN3fCXizqCy0aYyhny7qr6UHXuacdGrkHxFPCy
	 dyS7AKVFQgIYCvpgJ5SkfPmVOYE/j7e+ONmt1P+5IERIXJvnHeFHuI23n0Qbv72pGlZM2
	 7vkv6L2NAXL48D9JNKD/h0ZvzzG3BZCViBPXlmsZZjZUJ+f4P+9inyl1y89DWJCtCBqLZ
	 cqISRLsclognUNtpilmyaN8bfC/vG0eFKGdp0dAZ72hKdNEKGz4uT6n8fgNp3lzRFEUUH
	 sW32JHOWS2eHT6Uf/mIukZywEOBCCyf0+rJfkWmcEaedCsRY4hwjl4g2YS87kLfEFnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHL7qJ5S;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD787606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD787606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHL7qJ5S
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so287613f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501583; x=1798106383; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ZPzJ3UrL+h8a4yrKU3Zm5KQWk5zZ0tzfrF6tsp1PtE=;
        b=WHL7qJ5SLlnRTcHz4sGl84lMGJZPbqc+KoSj4fHZdS+V180frdhI/HVeE79q9LrhoT
         mIT93cR+YlyKcgSVZIeTSsfOFWmBorLP4hLKTgSdACY/i6HV5vZwqXuN+3ki2vE0jtLz
         +nx3hkYUiU+Qjjk4fIvmKuDKKnHemAyCI7kWxcl1MF0PlWpBE1bPvpVYSSz0iuXUF21y
         PmaalN+bGGmj9jjQsrw5Aw8eB+tS3I7NiO/PUJY/LVmcoh/6G/CKLVEzEHgENePFSOQi
         RMWuS1ZuP7E2J49qxRwryiMB2zOlXzdHotIpi3cLwck327Ek44/oxvo9cZGrA9Vm+/9Y
         jTYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501583; x=1798106383;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6ZPzJ3UrL+h8a4yrKU3Zm5KQWk5zZ0tzfrF6tsp1PtE=;
        b=SU+GQNE0CKRUp2LNxm2+aUhs8RaeH4dkiqFBmb+Q3t4fX/oib/KGeQTaN665W/LW2/
         KsqV9T5xd0taMinPO1+4OdGEFNoYJO7iUiBK6ZsGSid/QyQ6b5eUYfEvKuKvZUxN2zFb
         u308VKf0aONo5UphG1zELBUX9jGwl1LTMwy8Y2j1LvYW6l4+gnEX20nKSS4aDNOn7lFV
         fcuRoXypI1S4Fm/pDOQVnFiIYcEv1RM6Kf/qH3Z+N58Hu7t4d7+Lky0fEz6pQTl4YM/J
         1U/T5dI489nvsIJ7whNkDSaRvS9fqJVM9gEywXkNBEeRGi8FV3JLkmoxSIflH5ctiIRT
         onzg==
X-Forwarded-Encrypted: i=1; AL+hErEnjpnx5HA8AFGZCyeH5TIYOHq+eCPcJ1hnSqKJoXS+YG99mUpFXHRYQX9+rkbZMgCFKC+Wrt6YLxQOxpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ5iMxZkFpVaGVJUbdvxg49GKnaYx0/W0aNV1L1zb+qFvvO4qc
	p9fu3Ye1+wRchz0Th8hua2p1lFgEtFIX8cMVdStoL1dReOwYZ5wOVpYb
X-Gm-Gg: AZFdTZe1HKkILVo4dCO37Ct5oSmKy8XTF4QvR0BIQw1xq/fR2qfmeC8LyE5jN9SS8cI
	6zTLYuguums4ZpsOOzt23DXSIdb1Nu2xvaS+/5yPQt3au2H9mPQbmeO2lt5EsBUMx2WSIDNmDBE
	yzNF9TKtWf5xYhpNYWi1DpSahaGAfqSc04rXoHU1Uag4PutfII5ICSPl9MNEcrWqfU/FOvUDvQg
	E63Jz1I5GAZ2n9puAed50Fz2T/OFpIqrazky0o2fLDFJDZAJzKWAAxG+GNJPOCrZKt59zWcykUH
	oP+wjxoAPsE//IegoewAvwByG4pUzXL9FT+X0SjfC1td1c+a2aDe4mc5JSQ5+CWoY9xB3fAO6pt
	qaWr+1YmyJYVRpckApvvSigPA6jB7ql6NHQ7mZeZb+S3+qxQtse09ZB8LFrspGXeFmvUjSYy1kV
	GSnT8CvhilS80SNpdl2rEqLL2P+lrD7563QXSImDV+XcH2ZztkojaFipntb3t1Bz00eci32JxSd
	2EU9Gv8Ze+vYaDZef29e2F+o9tt2LDjhl3ZW2TcHf/OwQNxHHlSubRsCXxcDo8i6DF3/Z37HMMi
	5Fmj5ODGM5erbpVLEzIWXaXK5MOAgsLr8J3Y1hwjaG/omEAmjtS3Gi/1elxLgzJctWf0sfzZluo
	=
X-Received: by 2002:a05:6000:2282:b0:4ea:f3d1:4ec8 with SMTP id ffacd0b85a97d-4ec1a883b5cmr2035259f8f.8.1797501582934;
        Thu, 17 Dec 2026 01:59:42 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm6042165f8f.16.2026.12.17.01.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:59:42 -0800 (PST)
Date: Thu, 17 Dec 2026 10:59:41 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Bryam Vargas <hexlabsecurity@proton.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jann Horn <jannh@google.com>, Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>,
	Justin Suess <utilityemal77@gmail.com>, Kees Cook <kees@kernel.org>,
	Konstantin Meskhidze <konstantin.meskhidze@huawei.com>,
	Leon Romanovsky <leon@kernel.org>,
	Matthieu Buffet <matthieu@buffet.re>,
	Mikhail Ivanov <ivanov.mikhail1@huawei-partners.com>,
	Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>,
	Paul Moore <paul@paul-moore.com>,
	Shuah Khan <skhan@linuxfoundation.org>, Tingmao Wang <m@maowtm.org>,
	Ubisectech Sirius <bugreport@ubisectech.com>,
	Willy Tarreau <w@1wt.eu>, landlock@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: Re: [PATCH v4 2/2] landlock: Document the access-control threat model
Message-ID: <20261217.10804448157d@gnoack.org>
References: <20261216104457.377718-1-mic@digikod.net>
 <20261216104457.377718-3-mic@digikod.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216104457.377718-3-mic@digikod.net>

On Wed, Dec 16, 2026 at 11:44:55AM +0100, Mickaël Salaün wrote:
> Landlock restricts a task's ambient rights, as described in the original
> submission [1].  An enforcement report needs to distinguish a missing
> check from use of authority already granted or an operation that the
> policy never restricted.  The general kernel threat model does not
> describe that boundary for a Landlock domain.
> 
> TCP and MPTCP illustrate why this distinction matters.  The TCP rights
> apply to TCP sockets, not MPTCP sockets, even when an MPTCP socket
> communicates with a plain TCP peer.  Extending the TCP rights to MPTCP
> could turn operations allowed under existing policies into denials.
> Separate rights let Landlock extend coverage incrementally without
> changing what those policies restrict.
> 
> Document how to identify the applicable restriction and subject.  A
> missing check on one operation differs in impact from losing an
> inherited domain, and other mechanisms may still deny the operation.
> Link to the userspace guide for file descriptor rights and credential
> selection.  Retitle the document to reflect its focus on Landlock's
> security design.
> 
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: Günther Noack <gnoack@google.com>
> Cc: Jonathan Corbet <corbet@lwn.net>
> Cc: Leon Romanovsky <leon@kernel.org>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Shuah Khan <skhan@linuxfoundation.org>
> Cc: Willy Tarreau <w@1wt.eu>
> Link: https://lore.kernel.org/r/20210422154123.13086-1-mic@digikod.net [1]
> Closes: https://github.com/landlock-lsm/linux/issues/64
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> 
> Changes since v3:
> https://patch.msgid.link/20261207202349.2805999-3-mic@digikod.net
> - Explain the layer checks in terms of an attempted operation, and
>   distinguish rights on an open file from credentials for a new open.
> - Name TCP Fast Open, clarify the report categories, and point feature
>   requesters to the mailing-list archive as well as the issue tracker.
> 
> Changes since v1:
> https://patch.msgid.link/20260707210336.2060040-1-mic@digikod.net
> - Classify the documented operation rather than its effect alone, and
>   cover loss of restrictions without an explicit domain transition
>   (pointed out by Noack).  Distinguish intentional TSYNC policy
>   replacement from such loss.
> - Classify a missed check as under-enforcement even if another mechanism
>   denies the operation.
> - Describe per-category permissions alongside access rights and scopes.
> - Make the TCP example hinge on the socket protocol, and explain why
>   separate MPTCP rights would preserve existing TCP policies.
> - Distinguish an open file from a new open relative to a directory FD
>   (suggested by Noack).  Refer to the userspace guide for file
>   descriptor rights and io_uring delegation.
> - Clarify that userspace chooses best-effort fallback; the kernel
>   rejects unknown handled rights.
> - Keep impact brief and drop the sandbox-construction guidance and
>   duplicated limitations and logging details.
> ---
>  Documentation/security/landlock.rst      | 104 ++++++++++++++++++++++-
>  Documentation/userspace-api/landlock.rst |   4 +
>  2 files changed, 104 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/security/landlock.rst b/Documentation/security/landlock.rst
> index 98c2e7139e8d..8226bd0e77b6 100644
> --- a/Documentation/security/landlock.rst
> +++ b/Documentation/security/landlock.rst
> @@ -3,12 +3,12 @@
>  .. Copyright © 2019-2020 ANSSI
>  .. Copyright © 2026 Cloudflare, Inc.
>  
> -==================================
> -Landlock LSM: kernel documentation
> -==================================
> +=========================
> +Landlock: Security design
> +=========================
>  
>  :Author: Mickaël Salaün
> -:Date: November 2026
> +:Date: December 2026
>  
>  Landlock's goal is to create scoped access-control (i.e. sandboxing).  To
>  harden a whole system, this feature should be available to any process,
> @@ -29,6 +29,102 @@ constraints can be added.
>  User space documentation can be found here:
>  Documentation/userspace-api/landlock.rst.
>  
> +Threat model
> +============
> +
> +This section concerns policy enforcement.  Vulnerabilities in Landlock's
> +implementation, like those in other kernel code, are also subject to
> +Documentation/process/threat-model.rst.
> +
> +What Landlock protects
> +----------------------
> +
> +A Landlock domain is the policy enforced on a thread.  It is attached to the
> +thread's credentials, inherited by its children and preserved across
> +:manpage:`execve(2)`.  Each enforced ruleset adds a layer.  A Landlock domain
> +allows an operation only if every layer allows it.  A thread cannot regain
> +access by enforcing another ruleset on itself.
> +
> +* A layer declares which access rights and permissions it handles.  Rules
> +  grant exceptions to these restrictions, for example to open files beneath a
> +  directory or to exercise a particular Linux capability.  Where a rule grant
> +  is required, at least one applicable rule in the layer must grant each
> +  handled right or permission the operation needs.  Some controls also allow
> +  access without a rule, for example through a domain-scope exception.
> +* A layer can scope an outgoing interaction.  For example, it can restrict
> +  signals sent to other processes to recipients in the domain it creates or in
> +  descendant domains.
> +* Some restrictions are implicit.  For example, a sandboxed tracer thread can
> +  only establish a tracing relationship with a target thread in the same or
> +  a descendant domain, regardless of the rights its rulesets handle.
> +
> +Threads of one process share an address space and are not security boundaries.
> +A successful sys_landlock_restrict_self() call with
> +``LANDLOCK_RESTRICT_SELF_TSYNC`` replaces the sibling threads' policies with
> +the caller's resulting Landlock policy rather than adding a layer to theirs.
> +
> +Authority already held
> +----------------------
> +
> +Adding a layer does not revoke rights already attached to an open file.
> +Those rights stay with the open file when its descriptor is inherited or
> +passed to another process, even one in a less restricted domain (see
> +:ref:`landlock-fd-rights`).
> +
> +Opening another file relative to a directory descriptor is a new access.
> +The descriptor identifies where to start lookup, not which files the task may
> +open.
> +
> +Landlock can restrict a caller's connections to a service's socket, but work
> +performed under the service's own credentials is subject to the service's
> +policy, not the caller's.
> +
> +Asynchronous work can use credentials, including a Landlock domain, different
> +from those of the submitting thread.  For example, an io_uring file open can
> +use a registered personality's saved credentials (see
> +:ref:`landlock-io-uring-credentials`).
> +
> +Classifying a report
> +--------------------
> +
> +Identify the documented operation and the Landlock restrictions that should
> +have applied to it, including which credentials should have governed it.
> +Consult :ref:`userspace-api/landlock:Kernel interface` for the scope of each
> +control.  A Landlock restriction applies to the operation it covers regardless
> +of which system call performs it.  For example, the TCP connect right covers
> +connecting a TCP socket through :manpage:`connect(2)` or as part of TCP Fast
> +Open.  It does not cover connecting an MPTCP socket.
> +
> +Classify the report by what Landlock was expected to enforce:
> +
> +* **Under-enforcement:** Landlock fails to enforce an applicable restriction,
> +  even if another mechanism ultimately denies the operation.  Unexpected loss
> +  of an inherited restriction is also a security bug, even without an explicit
> +  domain transition.  The sibling synchronization described above is
> +  intentional.  Holding a capability does not exempt a task from an applicable
> +  Landlock restriction.
> +* **Over-enforcement:** Landlock denies more than its contract requires.  This
> +  is a compatibility bug, not a bypass.  An intentional implicit denial is
> +  not over-enforcement.
> +* **No Landlock enforcement bug:** The active policy may permit the operation
> +  or leave it unrestricted.  An operation outside Landlock's documented
> +  coverage for the running ABI and kernel configuration is a coverage
> +  limitation.  Best-effort sandboxing is a userspace choice: the kernel
> +  rejects unknown handled rights (see
> +  :ref:`userspace-api/landlock:Compatibility`).
> +
> +For an enforcement bug, distinguish a missed check for one right from loss of
> +an entire domain; other access controls, including DAC and other LSMs, still
> +apply.  Follow Documentation/process/security-bugs.rst for security reports
> +and Documentation/admin-guide/reporting-issues.rst for ordinary bugs.
> +
> +Before filing a feature request for an operation Landlock cannot currently
> +restrict, check :ref:`userspace-api/landlock:Current limitations` and look for
> +duplicates in the
> +`Landlock issue tracker <https://github.com/landlock-lsm/linux/issues>`_ and
> +the `Linux Security Module mailing-list archive
> +<https://lore.kernel.org/linux-security-module/>`_.
> +
>  Guiding principles for safe access controls
>  ===========================================
>  
> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> index 9afac00fdabe..6931bb64c43c 100644
> --- a/Documentation/userspace-api/landlock.rst
> +++ b/Documentation/userspace-api/landlock.rst
> @@ -677,6 +677,8 @@ for writing, sidestepping the ``LANDLOCK_ACCESS_FS_TRUNCATE`` right.
>  
>  The truncate right is associated with the opened file (see below).
>  
> +.. _landlock-fd-rights:
> +
>  Rights associated with file descriptors
>  ---------------------------------------
>  
> @@ -696,6 +698,8 @@ both before and after the enforcement.  It is also possible to pass such file
>  descriptors between processes, keeping their Landlock properties, even when some
>  of the involved processes do not have an enforced Landlock ruleset.
>  
> +.. _landlock-io-uring-credentials:
> +
>  Sharing io_uring rings
>  ----------------------
>  
> -- 
> 2.56.1
> 

Reviewed-by: Günther Noack <gnoack3000@gmail.com>

Thank you, this is very good now! :) A late patch for this release,
but only documentation, and it will be useful to have it documented
clearly!

–Günther

P.S.: Note taken about sys_foo() becoming a cross-reference in the
.rst documentation, I had not realized.  Better to reference our own
syscall docs within kernel documentation.
