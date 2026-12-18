Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595205;
	b=tgSRk83XXwXJti5JqI9yUGTo8y3SJdhb4HuhXUdNNfJSoGn3Jh3uVi4wJLiOqybD6Q7C
	 W6YEef7g5qXnd6aEdQ7yLsyirElcJQ9hc83/g8n4WGqsslkUjReT+3dU1ZgbmwYA05QWU
	 +S6TM0CmcXYmrMKnJ7ME+7FP6g9Bo7Msgi8drrAly+r6gGWnFypi5hcyMIxoH8uomFTuq
	 LE4zmZ8s6NOkH8MyKPUx1SOfD3gnwkJqrJGnrmDBM/NzOLZXoeQDgo04tjj2H1RL6TTJB
	 NBjpJHDfEmi7sG7VxHg0X3HV/so9nZdCH1zAcZmtC8On0gLehRVtvMtXm7decAof5ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tWX16Owr0o3D+xB2XEyyUKHxJ90332fQtzPxUSxgCKg=;
	b=i9aBL3DNudn1N34hwquu2xBs1Bv+Dv5bh5FYdJJC5+YqeCyiDPrtusu7uqDZT/HUkezw
	 Eh6khuM2YzzVXdpt+B8DcdBUJvnLQvngMT4CJcI1Z1e9jAQ7vVGY+j/zEuDSbDLHk5yY8
	 zyoh9wlQc1cLmniwV9Ml2tkTYOr9h0iMsY0LbDRduWppxklAJqp9YQrr0jiWbR+u7bmjS
	 Y8Zi9Z+M9TthvAXQmia+xGU3DdDlOFmMYCbQ6MmorRrajclpPT9pJFBK8zHJXuDsOV+/k
	 3ynAdi1Yoodvc8IK76x43rN3d1bE+HIVyu5taNpm29RrnX6yMc7FuGMyfMSzHncPzZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=armoriq.io;
	spf=pass smtp.mailfrom=armoriq.io;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Q9PcCSDo;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADB8606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ADB8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=armoriq.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=armoriq.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Q9PcCSDo
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a456f1491so5287809eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595204; x=1798200004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tWX16Owr0o3D+xB2XEyyUKHxJ90332fQtzPxUSxgCKg=;
        b=Q9PcCSDojfnKd8UNsZD/9VK2sksA7u/Ap8VT39BWQawaQjE/nRcSBF6USKyMaitRQc
         f9ihlUmhc+KLG5ilLxZWt4eBixwWmvfmNNFyN2COU7objhB4+s3A7fAGhThQ7/caeeIG
         jLNn70X71zfW+fzxmaRpuISHyt8aNaaLb/Fz6DhBdeoO1EsxAvwRHV8qXO8iXsrStzg4
         LpOI1jNExaS17+vZqYc1cOZ2VZF4ShzGxVdh+3mrHhdcbbTgUq+nMy86wSO81ZRj8RKl
         1+tb4p/l0diDEiJFo5Ato7PR0qmahOl0kzi+YYXIVLy4yf2nNO04mpCjc7vtYwCyz8vR
         YmNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595204; x=1798200004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tWX16Owr0o3D+xB2XEyyUKHxJ90332fQtzPxUSxgCKg=;
        b=zyrNxrp4mkNpDVYRSWMMbVndD0TYUBJitkK71qOuVRQXcQqpfIbG03LJCjbAu1yXE4
         fQBe8pbiibR58GqMjZx39On66Qdsa2rUxy+HtvMNOgNdcpuzjanL2RXCT/xF5p13QnrG
         DlPWxMbn8jQuJaBTOU2Wde95hjYkw8o6UMPxHkThIfqrb0cj9v/gFWhsQnqqOPFhCZDT
         E22bsX4LCO1iMVUKV1v09YkRjS979YJOim7sthN7tLMamVSF5xhsx1/IfuGuWEiit5yM
         fsEjoHeXdaUF8voGEgOrC3o3d5lKOWYUXiLGKKEqD8LgMG5jjWXKZ6CxI7FIjjsSsNXJ
         uX7g==
X-Forwarded-Encrypted: i=1; AL+hErFOsnnOKTlebf5Q6AFbh+E3aGrOSRLSg9PiyExVPsbldA5pJG7MotgfXNjgVLqi5ALbi5b8v93uoK69EqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhX6gZNvfhwVHYQQpb4pIWWNPB9H8m3Cbj+kfJFkpaZq2kAZs5
	vz4uXshAnHLM1cHso1rMYnqpc/dqlyV83O09AAwdy9EK7ZxI0nRqLb12pH3LyxCGsO+A
X-Gm-Gg: AZFdTZeGs1lPI6xilEJcOp1XiZMLrE2wxe9/HZZOyr580LyFo/G/sjzLvD/kbmxXcQL
	YXrNfuC1+2drKXTt6ZbYKQuN2/coc7K7jiZ5ei7n4o2M30vWwEbvWED0SirTUM366JhhwN+l49K
	qpqQhMaOg5/kA0BiIL4JMmrdUs8Fxjus+hC8hqJMiEsb8YaGIKo7/G3IslmZuDlTHxe0JrDg70e
	T0HdEmSJPH7aITM+FP8jAsh7tejkCUMtj5FH8LqR3qFzgpbXkqZLnbEDggCwSacZLPmaEuvpOC7
	aDEd1YRsxRta6A3hz6Q0Or8Qc4KRdE4mkjHrelD9W5Ng3ziqZYgYFRFOhB7Im8pTahgJ5Tx0lg/
	sNZw/iM351r9F5frNOm1/jqZ5i1jh16/kCXyA7W0TpxQn4jUEg6qX3I/teAZl3fYj5cCvqNuTW6
	n5OTp/jRuim1iL+zFFoe6cYrp2ttzXEviI16xBinuVKyDvtU5pcRSmuwbfrmtTBobY1wBvCqG2B
	RIyttKjBbFm63L9CYmv/ri4/c1oQTSJYba/yYdlMlr9lGv2hLWcngjb2T3OhEs9Ydy7NZz9iy28
	y2/7AaRv+g//0YmD7s8niFiG+dW1uIVFB5o9Mxr0EWzcIxtYKa+wFQyCTo9NlOyYYzdMo714cMl
	XFQWU1qW+JCLq7D28j8K4NQbf9XK5qvAjhZvD3F+jewU3mId3iBtxmEwSSEWQDsBKsre1A8PGe/
	aIpTWjb6udP2zEj0iudc881Ky/u6hG12mAAMmKDTSjV+9qspcSvbqNcASJ
X-Received: by 2002:a05:7300:7fac:b0:38a:43eb:5cfd with SMTP id 5a478bee46e88-38a72598f19mr7432405eec.10.1797595203971;
        Fri, 18 Dec 2026 04:00:03 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.03.59.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:00:03 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 0/6] security: introduce Kernel Assurance Plane
Date: Fri, 18 Dec 2026 17:29:41 +0530
Message-ID: <20261218115947.11385-1-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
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

Kernel Assurance Plane (KAP) adds an objective-scoped authority context as a
kernel object. An Intent Lineage Group (igroup) is that object: an externally
managed authority whose lifetime is tied to an objective rather than to a
process, a thread group or a sandbox, that a trusted controller can update or
revoke in place while unmodified worker tasks keep running.

v1 [1] was the design document. v2 added the implementation and moved the
control plane under securityfs. v3 [2] reworked the design document to answer
the v2 review, and v4 [3] folded in the v3 review. This version fixes what the
automated review of v4 found. The design, the model and the commit messages
are unchanged from v4, and all three fixes are in 3/6.

Changes since v4:

* Do not let an exec deny be slipped by unlinking the target first. v4
  stripped the " (deleted)" suffix that d_path adds to an unlinked file, but
  only for file predicates. Exec and execmem targets kept the suffix, so
  executing an unlinked binary through its file descriptor missed an
  exact-path deny under a broader allow. Strip the suffix for exec and
  execmem too, still matching an exact path or a trailing-star glob rather
  than a directory prefix.
* Do not let a short IPv6 connect() skip the decision. v4 required addrlen
  to cover the whole struct sockaddr_in6, but the kernel accepts the 24-byte
  RFC 2133 form, so a connect() with an addrlen of 24 to 27 reached the
  protocol without a KAP decision. Require only the bytes the target render
  reads: up to sin_addr for IPv4 and up to sin6_addr for IPv6.
* Make kap_blob_sizes static. It is only used in kap_lsm.c (W=1 warning).

Findings in the v4 review that v4 had already fixed, or that did not
reproduce, were left alone. The ones deferred are listed under known gaps.

The mm CI bot reported a build failure on v4: an implicit declaration of
swap_entry_synchronous() in mm/shmem.c, a file this series does not touch.
This version stays on Linux 7.3-rc7, where each patch builds.

The prototype runs as the guest kernel of Kata microVMs (Linux 6.18) and of
Docker Sandboxes (Linux 7.0). In a Kata guest under nested virtualization,
running the same binary unbound and then bound, enforcement adds 154 ns to a
read and 787 ns to an open, while the unhooked getpid control does not move. On
Docker Sandboxes, allow, deny and revoke were exercised on a real agent.

Known gaps, where feedback is welcome:

* Whether KAP should keep its own mediation or compose with Landlock and
  existing hooks is open and is question 1; the current series is the
  self-contained form.
* The authority wire form is a strict subset of JSON and is experimental.
* Decisions are serialized by one spinlock, and those that resolve a path
  allocate a PATH_MAX buffer before taking it. Both are prototype choices.
* igroups cannot be removed yet, and kap.procs keeps the pids written to it
  after those tasks exit. A task's binding lives in its task blob and is
  released with it.
* A thread created while its process is being bound can miss the binding.
  cgroups closes the same race with cgroup_threadgroup_rwsem; KAP does not yet.
* Control writes need CAP_SYS_ADMIN. CAP_MAC_ADMIN may be the better fit.
* unshare and setns call KAP directly because they have no LSM hook in this
  base (question 5 in the document).
* Deferred from the v4 review, each needing a design choice: memfd mappings
  are recognised by path name rather than by inode; file-backed PROT_EXEC
  mappings are checked at open but not again as execmem; ftruncate() is not
  mediated; PTRACE_TRACEME is checked against the tracee's own authority; and
  /proc/thread-self and /proc/self/task/<tid> are not normalised the way
  /proc/self is.
* There are no selftests in this series yet. Each patch was built in turn
  with KAP enabled, and the series was also built with KAP disabled, and with
  KAP enabled but networking and io_uring, or namespaces, disabled. It was
  boot tested in QEMU with lock debugging (PROVE_LOCKING and
  DEBUG_ATOMIC_SLEEP): the control plane, file, exec and IPv6 connect()
  decisions, epoch revocation of a running task and kap.default. The two new
  checks, exec of an unlinked binary through its descriptor and a 24-byte
  IPv6 connect() to a denied address, fail on v4 and pass on this version.
* The LSM ID is provisional and is for the LSM maintainers to confirm.

[1] https://lore.kernel.org/linux-security-module/20261021165748.19304-1-ketan@armoriq.io/
[2] https://lore.kernel.org/linux-security-module/20261110202246.274-1-harisudhan@armoriq.io/
[3] https://lore.kernel.org/linux-security-module/20261123114308.8103-1-harisudhan@armoriq.io/


HARIHARA SUDHAN. R (6):
  docs: security: Describe the Kernel Assurance Plane design
  security: kap: add the LSM ID and internal headers
  security: add the Kernel Assurance Plane LSM
  security: kap: add the securityfs control plane
  kernel: add KAP checks for unshare and setns
  MAINTAINERS: add an entry for the Kernel Assurance Plane

 Documentation/ABI/testing/securityfs-kap |  111 +++
 Documentation/security/index.rst         |    1 +
 Documentation/security/kap.rst           |  341 ++++++++
 MAINTAINERS                              |   10 +
 include/linux/kap.h                      |   16 +
 include/linux/lsm_count.h                |    9 +-
 include/uapi/linux/lsm.h                 |    1 +
 kernel/fork.c                            |    4 +
 kernel/nsproxy.c                         |    5 +
 security/Kconfig                         |    1 +
 security/Makefile                        |    1 +
 security/kap/Kconfig                     |   14 +
 security/kap/Makefile                    |    2 +
 security/kap/igroup.c                    | 1001 ++++++++++++++++++++++
 security/kap/kap.h                       |  160 ++++
 security/kap/kap_lsm.c                   |  908 ++++++++++++++++++++
 security/kap/kapfs.c                     |  530 ++++++++++++
 17 files changed, 3114 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/securityfs-kap
 create mode 100644 Documentation/security/kap.rst
 create mode 100644 include/linux/kap.h
 create mode 100644 security/kap/Kconfig
 create mode 100644 security/kap/Makefile
 create mode 100644 security/kap/igroup.c
 create mode 100644 security/kap/kap.h
 create mode 100644 security/kap/kap_lsm.c
 create mode 100644 security/kap/kapfs.c


base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
-- 
2.43.0

