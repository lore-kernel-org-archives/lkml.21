Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571856;
	b=kQfWmqaGLHpjuoacdfPN2KQUdBfcYXDYdDSN69BK5F5Q+CMRskyV3OP0dbIJQHp7d8lG
	 fAEm/Mo44Arrt5ZpO5rgWS6E/UefshIUXegQNEXfCKm5ykr7K/nR7WfBgCuBfcK5S3iSN
	 v2gkL+c2zIdy27k81IOIliYgyRIHfR1brk+fvpn6KxPRxZOhzqWnGkEXFkz41XEj0fKOL
	 i/PjNGyegBnM6kGE66j+NOq6G7xsdrTxP98eHpXYUu/p/dcJmdFRaYg21garOODndQckz
	 ub75SMhpZbDlnpreCOkR+DSYG1YFNK2AHQkjSJYPgSH5HAQDGgzyPiyVljzAP0Ad2MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject;
	bh=QFX+YcXj6zdGrIEtyZkYSbnceU4+YiUnY9X8Bdr8bk4=;
	b=pI/mrqg08imcWoTn4Aasft1imL3JePl387R9KhN0ScLCHjrfViTEMwryMz2uSdsyAJTq
	 deO7lwVtmT/lIHyA/3q+5fJPr5nxYLCkad/vvQvnRK14t1J/0olRGVBA8pGK1p33RO/2S
	 iNIbqA+kvQfC5W/NaMKKeE273dh7M5J5/M8uejcxzNT45IxHy88xyY7AbdxqiSFwEpT9B
	 Wgt3qz9L3awKuOLAuR+HN1mQz37XvVtyd90hl2wqYB9+8DBEMg2Y3VeF2eDnHrKHe4hlc
	 TkqkqjnOo1wEtCEnz8PKgf8BdytREopLkUoLfh3fM7eCEAUeeYX45QtGIcN6++Cd93g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IJoO5o00;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74136606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74136606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IJoO5o00
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56026665960so20162191cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797571854; x=1798176654; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFX+YcXj6zdGrIEtyZkYSbnceU4+YiUnY9X8Bdr8bk4=;
        b=IJoO5o00IBxqdN7dNyKGPinMFmDFZ6OkPo3HjA2Satu/Sb9AwH6SdGoXUEENFpMxdm
         4GtseuUzlMkMkWWjdKgyOBi9xLfRVM/4Sh+QwjTjwu81FGjO4DZzAfRGrG+YFztwRX7U
         knSlLM1uz0rXz9xCOgxeAStTnoXBgohaIr1h4JMmvKkTEKIy8CqQ6uYHImx+4roA5KDm
         0x3mKzMeUjnkktghQe8ZR9wyi6D7CS9za/SI5Kma6nSu88v2Vtlgm0jClPd7gC1+WeXa
         wbDg5WrSt0qqoN3Zb9Ixjhe6xJToOoNmMptS/POVXo9mFIfoz4lqBN6qeBBe0AK2X3Qu
         Bd4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571854; x=1798176654;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QFX+YcXj6zdGrIEtyZkYSbnceU4+YiUnY9X8Bdr8bk4=;
        b=Td5+Wl6tMiQIW1V8rxVeNb5GvGRnu8M8qgpaNLkf13jHZqj7SWmZl35psWbre4vNzY
         jW++GZDDxNrxuLdpKhgfdBOtadpPRPuqp3gUBG+y1f0xEkLHQdGsyeoNwwieMW5PZ+Cp
         GjJ/kKBmwgnsw+BKEWJb1YqRB1o0U9PuU8OudTEGZq705KHr6jjZWUQy9h+zpuPqEJ3O
         RTXV4XO2XT6i/7UqVzU7wfTbRv1JaYhOQpOiFDfdmjfB+Q+6yUF4AX/bypKzvl456hqK
         wXy+Ncb4W8EOK3+fLvx77Tpf/LA6GtL/HCwTi13+Nr0g0pZHqoNhXv+RBzNGXbY2t/5j
         mZ5g==
X-Forwarded-Encrypted: i=1; AL+hErFwIX3kP1BebIl2dzxHVnMoB9PnQMHUW/OWzqAbv2Qhkaszgng7HTikZSfhM1uflwQwzdCk/t8OO2Jwp7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDCLsIx3LcrEEDYw6LYlDo8nPZr713iA/Xkz+hWsi3gPQEVyOq
	HwYyxzz30/71qdsGe4GhrQSds0DXJGN7rwD2ZVfLegYURbGUTPJDcoKNSLjdDKMMkthCfbeAvd/
	zUWxIoQ==
X-Gm-Gg: AZFdTZcZZiQXuou76YZg9pJMQJcQOToGAgFZC7ynfvh0VngRzx7BZvU6Mb4rMWgO7UO
	aLDdRsiqnXq0mAjYyHrNs5V+fYAr3p1Esals4N9XnxABeIH4IcjC6O0vs6KECOH+jN3jSLOtSie
	VGExUodd27XiDVHUE0c5uOiNh84r9IdY7DEa5XR2yzD11Eev2gtOfUMlZne73dpHckB6Ez+Sw/n
	xkhcj5DvgIwz4br0c0PrLPwTO0QUqu52ZDnz8OB0TzAN0suPeFosKTRKWJVleg98hcnBbwz+osK
	gS1AKj727b3CXpKx7I9/AtLXuSoK1GiMQID6Sa1oU9o2RMvpfaAfZNtytBHC3GAPveBuqAt+G4H
	npjyh00TSA5omJeCnhNzcv/VwvQ35XTuplKJTyNKJdwAjAy4F16AsbBDoeQluQcY29bwM4O9XE6
	keSroGelT0XI7f4ctvE03liubak2HV3JnthKljuupyqj0lM3PYY2yJiqWRa7x+1ovi6twqk+asd
	fHxqQOcw11JFmL8jn/9i0yCGiqq1+H0Krhx0JlofBNCyudsmPiy0ZQTHdr4rEBDBQDCvp46l/Uw
	lqeqLnM03fqy8vk5HsLHAM431qFEngvTDGXb0yTu3CL8xFEqICx/o8DrJhydHTUiuXt+BeCmWHD
	fTU4em5u0TEXv6xvBcZzULMufOP46lhxyPkHUkjpvRLH8O0OgQji5ckdUvHN+PEWFr7wuPbn9Zm
	g21qH8j61F9oNg
X-Received: by 2002:a05:622a:313:b0:560:2505:b12c with SMTP id d75a77b69052e-560508e272fmr67897281cf.4.1797571854375;
        Thu, 17 Dec 2026 21:30:54 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ad4sm62535061cf.8.2026.12.17.21.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:30:53 -0800 (PST)
Date: Fri, 18 Dec 2026 00:30:53 -0500
Message-ID: <ec0057a32056bd232a327a1635ef16c5@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] lsm/lsm-pr-20261217
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Linus,

Six LSM framework patches for the Linux v7.5 merge window:

- Add an LSM hook for introspective /proc/self/mem FOLL_FORCE access

On systems configured with PROC_MEM_FORCE_ALWAYS, a process writing to
/proc/self/mem bypassed security_ptrace_access_check(), allowing
FOLL_FORCE writes to overwrite read-only executable code without EXECMEM,
EXECMOD, or PTRACE permissions.  This pull request contains patches to
refactor the /proc/$pid/mem code to store additional state, add a new
LSM hook, and provide a SELinux implementation requiring process/ptrace
permission for FOLL_FORCE access.

- Initialize the security blob for statically defined initial namespaces

The statically initialized initial namespaces bypassed __ns_common_init(),
leaving their security blob pointer set to NULL.  Add an
ns_common_init_security() helper called at the end of the LSM
initialization code to allocate their security blobs and run the
namespace_init hook, ensuring it is available for LSMs which require
per-namespace state.

- Always call the namespace_free callback in security_namespace_free()

This ensures that LSMs without per-namespace state still have their
namespace_free callbacks executed when a namespace is destroyed.  While
this is a change in behavior from the initial submission, it is consistent
with the behavior of other, similar LSM hooks.

- Remove unused lockdown audit code

Drop the LSM_AUDIT_DATA_LOCKDOWN code from the common LSM audit functions,
which have been unused since the SELinux lockdown implementation was
removed.

Paul

--
The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git
    tags/lsm-pr-20261217

for you to fetch changes up to 187dd79656e22da60ca449d4c420ee23fe81e95e:

  lsm: remove unused lockdown audit data (2026-12-09 20:45:37 -0500)

----------------------------------------------------------------
lsm/stable-7.5 PR 20261217
----------------------------------------------------------------

Cai Xinchen (1):
      lsm: remove unused lockdown audit data

Christian Brauner (1):
      lsm: always call the namespace_free callback in
         security_namespace_free()

Jann Horn (3):
      proc: refactor /proc/$pid/mem to use struct as private_data
      proc: query LSMs for introspective mem access (if
         PROC_MEM_FORCE_ALWAYS)
      selinux: require PROCESS__PTRACE for FOLL_FORCE introspection

Stephen Smalley (1):
      lsm,nscommon: initialize the security blob for the initial
         namespaces

 fs/proc/base.c                |   43 ++++++++++++++++++++++++++---
 include/linux/lsm_audit.h     |    2 -
 include/linux/lsm_hook_defs.h |    1 
 include/linux/ns_common.h     |    3 ++
 include/linux/security.h      |    7 ++++
 kernel/nscommon.c             |   49 ++++++++++++++++++++++++++++++++++
 security/lsm_audit.c          |    4 --
 security/lsm_init.c           |    4 ++
 security/security.c           |   28 +++++++++++++++++--
 security/selinux/hooks.c      |   31 +++++++++++++++++++++
 10 files changed, 158 insertions(+), 14 deletions(-)

--
paul-moore.com
