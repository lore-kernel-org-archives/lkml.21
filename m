Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997179;
	b=RnDZ2vjytZDe1s94XItGrp95yj9kHuiG+F/j7MIgtzwRBJOvNEavPhKC0LAxFtSRPmAb
	 CP4olUfBzRD1eZVIHtIpbpJWO5OdTvEQDseNegzwVQGXBwSL50KPQz9CBR25PF9KeILGe
	 mxcvcS59gi2Qfj9uPv26jj+zHPyHjZtBvY0cXWktAFlGmM0m5AVa3nndew024xtPE5Pog
	 2JbaAIjNAttXAMaMS7SQ1XQrzcdR6vg1FHcFFnkyKV1UrCSrkrupfa0vG8NE2FGvZe1WQ
	 sEt3xpOwNQB7ALN0HKhrQ6sKKQePFsacnvFvpaoGjs8dqaqCzOBd6yeMoOO8BBtq8Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u2/qTk97+5LNIPUKP694nuQ3ASYxn5LSeEV6HtFTi7g=;
	b=W0wiAVmrhCPIMetZB9Ox0UMDBQWru9ZSNLqfcTwo0RSt/GHkicYTVMBm7eIEqi+oieAm
	 R6mLoZLW+hkxcw7hO5b/XKpa3WneOpopfxhsw0x8mZmiLGuOGzPJis+WdK3+DkOZjq2BE
	 hZoZ3R80jrqWV+oUneUEYBzCGt25MtpJWKLl8yQLfU/RAblER3x+UAvKbAzfFePr6goj2
	 rZC9j5J+mtv8V+IwCHC4nTlLgjEfCCVBu53IEJJ+65Cu4X95iOtWzBds3wRMFM6h+OR1l
	 Dt1gEoAPSnTq5Tk804IOfwveVfF9yaVaFZEw7c6mzQ6iOu1WrPZPLKO23ZzsWwIIWmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=W9R9oG9z;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8039C606A33D
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8039C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=W9R9oG9z
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so987930b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997178; x=1798601978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u2/qTk97+5LNIPUKP694nuQ3ASYxn5LSeEV6HtFTi7g=;
        b=W9R9oG9zdEjMoLtc15SMFdy0sh2qvluHNqU2ytxgUX9pLGBiKumZhMOGKSAUUZ2tNq
         x22U0e9LFvHIQ7XhkJKf/6202h7ocT57FVM20UPJegr5Y2pjnOpg3smbvqvrjH3Yisil
         h5EVb8ohJgZeAtUcWAV6FJ+8EaYpPhWmJENNAA+HY+av7LQdTXc4ToVxiJBysr6rTAHi
         +qO5KLu0x5E43CRhnZEMEk2l5FgtRDDRouUfV7kH8vlwjccy/8NjhCPR9xtf9+qXj1+5
         B9vaWTBGQluOmzTocGDmi3uXzFhgrCCebKlUx9nApHng7fPie6YUb68AP2Ein/u0n4ma
         navw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997178; x=1798601978;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2/qTk97+5LNIPUKP694nuQ3ASYxn5LSeEV6HtFTi7g=;
        b=aozlNeTtFu3TryZkSL7PGRBA7lVcR0rnhCVDhCRrKk4swfyHVy6I50keZtSAyEyLYK
         dY3VAWCrit+u+gkayvPQ9JFDcCzIyybRj7AEh4V6f8zP0LW7djfQBVbnE9Ny1vMfBgar
         p+TsSl1UlziZHfQU1xxx+5V5JgrcNNWzXadWEzdtt0yNVYQw5OHN2LDzXt8RnZ2vCyqa
         WUMzwpApen4CIpSEhylDuUjB8IyTCvDLJs6qjTFLWqhtpK9wSNgEeiuGSl+7kMpKAh1H
         X2t4sjBsb6mn/VAYquCjxVFMYb8OkqWHxSHFrKjI/WGB4UpE8Bgd3JEb4KZCgQM/W61K
         XvOw==
X-Forwarded-Encrypted: i=1; AL+hErG0ZcLIjnpMivMg5xIY3jV5yyx3o1WFzEzesR/vWvesNXflhhx72xDnql914S1sft3FjNiWHdCe8pcLJ40=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwjaxTg24lviqxGjWYJO2yw2y9gRq7b7QGfNNHqbLmcntkWpPP
	vITA2WfXzS2MRLuQcUYw6YyHPJDpuEnMFgyuj0APaDVXqMfj4jcXvyk+7pN/d9QyjxA=
X-Gm-Gg: AZFdTZcYrNGJp//FCcnJpW+vCiUfvCJycEjBRtCVeNmsZBWpfkbFMJ4feqcPK21tD0c
	2pvjZm+aenctgAgISRIGv+9GVygMnTf8GT8WSYWmmuk2KW1bPxAHi3FzE1B7ATTc2Aei55ozeyp
	XW2tYUfOcnGg5vX4VLmHXKD7T9It1hpqhuYTJJpZhi7EzyYpmg4ZTXx97EobRWng5nhOhNbj5Dm
	4P3XOjTEsL7QtbTZYyOVcZ4O2OSA2JuQTzsBjjQyuWN+ydQk1H4mdiVpZ6u8N20s/DtaiXKVBYg
	1s3FxN3ysvd+69VuNACLcWrZSUmEDzII+C42pw3S5hoe1Cf64xURKSdavhZ2mOSACbNiMhUrZ4a
	Tg6PQPmJf9Mju5S7QQDRucNT5vmigtoOnExOUr4Asmi0y25tkzDaKIM6nP/OmspZSKokt5DZykl
	McHtCW728zkJj8VDXQN+gEvgCv0yz5elRJNoGwQCgUZBYpiIU++myD0hmawaasTkYUr0A7Q5V6K
	F6ppHEipzWPtDDZhlOhN3mwlpMac9lu8sqxINlS4oCCM+34f/JjgItWnxMdiM2u/RTL/IKwZc2n
	cUjAZhIM9Y8TNyLeLf4VzL1gCYLjQ9p/s0354L2PExeT/3AZF/598Va342Lr38ShKyXy+xcudAl
	0AlgHp98p9huxEAOeTgmOwFMvCFssvs58uA==
X-Received: by 2002:a05:6a00:2190:b0:89e:37b0:d1bc with SMTP id d2e1a72fcca58-8f274e02541mr3651300b3a.28.1797997177668;
        Tue, 22 Dec 2026 19:39:37 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:39:37 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 00/25] resctrl: Introduce named allocation policies
Date: Wed, 23 Dec 2026 11:38:55 +0800
Message-Id: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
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

This series lets resctrl control groups select named allocation policies.
Multiple groups can use the same resource settings while retaining
independent task and CPU assignments and monitoring.

Motivation
----------

Resctrl normally uses the same ID to identify a control group and index
its hardware allocation settings. Consider an MPAM controller that
accepts 256 request PARTIDs and has 32 internal entries. Giving each
group its own entry limits the number of groups to 32, even when several
groups need identical settings. PARTID narrowing lets those groups
retain distinct request IDs and share an internal entry.

From RFC v1 to v2
-----------------

RFC v1 separated group IDs from hardware entries. A group could use a
private entry on a controller it configured and the default entry on
another controller. Each explicit allocation still used a private
entry on the affected controller. [1]

Ben Horgan pointed out that allocating an entry on a write to the
existing schemata file could make that write fail when entries ran out.
He proposed exposing the settings separately and letting users choose
which groups share them. V2 introduces an opt-in interface for that
choice. [2]

[1] https://lore.kernel.org/all/20261130022929.71748-1-cuiyunhui@bytedance.com/
[2] https://lore.kernel.org/all/e07e9a89-318a-4d16-9d73-6f2e29c37e54@arm.com/

Named allocation policies
-------------------------

The -o policy mount option exposes named policies under policies/ and
groups that select them under policy_groups/. A policy uses the
existing schemata format. A group can select several policies, with each
resource and domain pair specified by at most one selected policy.

    /sys/fs/resctrl (-o policy)
    |
    +-- policies/
    |   +-- cache/schemata           L3:1=f;2=f
    |   `-- bandwidth/schemata       MB:0=60
    |
    +-- policy_groups/
    |   +-- g1/policy                cache bandwidth
    |   `-- g2/policy                cache
    |
    `-- ordinary/schemata            per-group settings

Editing cache updates both groups. Editing bandwidth updates only g1.
Omitted settings use the defaults. A group can clear its selection by
writing "default" to its policy file.

Ordinary groups continue to configure their own allocations through
schemata. Selecting policies or editing a policy in use can return
ENOSPC if the operation requires a free hardware entry.

Architecture support
--------------------

On hardware with direct indexing, each group gets its effective
settings at its own CLOSID.

On Arm MPAM, an MSC shares its request-to-internal PARTID mapping table
across its narrowing RISs. A resource component can span multiple
MSCs, which must use the same internal index for that component. The
driver groups the linked components and MSCs into a policy scope.
Each scope selects its internal index independently.

The diagram follows g1's request PARTID across the two L3 domains in
the example. MSC A and MSC B use entry 7 in scope A. MSC C uses entry 5
in scope B.

                       g1 (request PARTID 32)
                                    |
                   +----------------+----------------+
                   v                                 v
    + - - - - - - - - - - - - - - +   + - - - - - - - - - - - - - - +
    : Scope A (L3 domain 1)       :   : Scope B (L3 domain 2)       :
    : MSC A   32 -> 7             :   : MSC C   32 -> 5             :
    :   +-- RIS 0                 :   :   `-- RIS 0                 :
    :   `-- RIS 1                 :   :                             :
    : MSC B   32 -> 7             :   :                             :
    :   `-- RIS 0                 :   :                             :
    + - - - - - - - - - - - - - - +   + - - - - - - - - - - - - - - +

Where g1 and g2 have identical effective settings within a scope,
their request PARTIDs can select the same entry. Editing their shared
cache policy can update both groups' mappings. The driver prepares
the entries and saves the affected mappings before changing them.
It verifies the writes before publishing the new bindings and attempts
to restore the previous mappings if a write fails.

RISC-V CBQRI controllers with RCID mapping could use the same resctrl
interface in a follow-up.

Reviews and feedback are welcome.

Yunhui Cui (25):
  resctrl: Prepare CLOSID selection for policy groups
  resctrl: Introduce named allocation policies
  resctrl: Extend the CLOSID range for policy groups
  resctrl: Allow groups to select multiple named policies
  resctrl: Support named policies on direct-indexed hardware
  resctrl: Enable named policies with -o policy
  resctrl: Report errors when group allocation reads fail
  arm_mpam: Record MSC request PARTID limits and RIS entry counts
  arm_mpam: Build policy scopes for shared PARTID mapping tables
  arm_mpam: Use the smallest internal PARTID count in each scope
  arm_mpam: Set the request PARTID limit for policy groups
  arm_mpam: Add a per-scope allocator for policy entries
  arm_mpam: Bind a request PARTID to a policy entry
  arm_mpam: Write policy settings to internal PARTID entries
  arm_mpam: Unbind a request PARTID from a policy entry
  arm_mpam: Reset and restore policy state on MSC hotplug
  arm_mpam: Map one request PARTID across multiple policy scopes
  arm_mpam: Read and write allocation settings using the mapped PARTID
  arm_mpam: Reuse entries with matching policy settings
  arm_mpam: Map multiple request PARTIDs in one update
  arm_mpam: Wire up named resctrl allocation policies
  Documentation: resctrl: Document named allocation policies
  selftests: resctrl: Add a test for combining named policies
  resctrl: Add KUnit tests for named policies
  arm_mpam: Add KUnit tests for policy entries and PARTID mappings

 Documentation/filesystems/resctrl.rst         |   58 +
 drivers/resctrl/mpam_devices.c                | 1422 +++++++++++++++--
 drivers/resctrl/mpam_internal.h               |   65 +
 drivers/resctrl/mpam_resctrl.c                |  478 +++++-
 drivers/resctrl/test_mpam_devices.c           |  898 +++++++++++
 fs/resctrl/.kunitconfig                       |    7 +
 fs/resctrl/Kconfig                            |   12 +
 fs/resctrl/Makefile                           |    2 +-
 fs/resctrl/ctrlmondata.c                      |   45 +-
 fs/resctrl/internal.h                         |   32 +-
 fs/resctrl/monitor.c                          |   28 +-
 fs/resctrl/policy.c                           |  976 +++++++++++
 fs/resctrl/policy_test.c                      |  865 ++++++++++
 fs/resctrl/rdtgroup.c                         |  172 +-
 include/linux/resctrl.h                       |   42 +
 tools/testing/selftests/resctrl/policy_test.c |  301 ++++
 tools/testing/selftests/resctrl/resctrl.h     |    6 +-
 .../testing/selftests/resctrl/resctrl_tests.c |   16 +-
 tools/testing/selftests/resctrl/resctrlfs.c   |   49 +-
 19 files changed, 5171 insertions(+), 303 deletions(-)
 create mode 100644 fs/resctrl/.kunitconfig
 create mode 100644 fs/resctrl/policy.c
 create mode 100644 fs/resctrl/policy_test.c
 create mode 100644 tools/testing/selftests/resctrl/policy_test.c

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.39.2 (Apple Git-143)

