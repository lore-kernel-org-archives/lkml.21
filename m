Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802880;
	b=IsHCf5gLfKagnYmZkS0KTU8yzXIHFgk2oVunYMsulNeqLbGB2pIfrh6PCalRcXh64M+x
	 fNE6+o+a0nIaGgi2cXExRx/OWnXNdF+XdH0hJA+NogFkOJPd1Ibcg8yOHbLIfg/BHl8rF
	 l6hJZ8yGIUZT7UcpD8UNjV/vGh0sSJawPUK7GU2xR8PVWXHlKEsAff88ZDdzw+hFwyivw
	 iI90B6K5jdezVas1LYfahj1N/0eGBSlNwLVVK5ghzPh3GztD7RsukP3y0ulv6i9ACC1o6
	 knWkymWcVh58+jr1Vpzn15/4tcLPFTdttzLl3dFsVepYmM9T1DvcwbzgrGsH1eiqSZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=u+SbWNKwsngrc9JC2HUHFmZ4St1hnqrDBDtH8lLcQ7U=;
	b=X0NWxCf42GCRrOBx/qgCSf34awGOgnNH5TJ+tTOlI5QK9U04l5Fcvs9WEgXZKo4CbnkL
	 a4KpyOGbUhDoSPaU7yzzQlN+wNP7ucTjMMgLMN7WpppgiMNkeI5XY09WdiXdRNwhAzKws
	 y2krrdOtW7KdZaa7FdsNiddrFHw/NjDdc/o/DIPAyEbBpZfBO/ocJ2AtHxAdnlUo2EAlj
	 ygIR6VjSRof82lMUO94L4k0pPhMyM3PZ24UvsP1TkjH4Hjerr7H3orr0tq7cQ+IqP4iwd
	 bTtIxjQ2xYFM8Q7xzpkD+CrKzggEki6wLNMmhuLdzIC0FJ8SOEFVOngVaygH6Tf2qrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=C6T6nAwJ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1EE606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB1EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=C6T6nAwJ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso671452f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802878; x=1798407678; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u+SbWNKwsngrc9JC2HUHFmZ4St1hnqrDBDtH8lLcQ7U=;
        b=C6T6nAwJnlItlHGCeqpzboloiE9n55vGGcpfG6rKFVz5Ue/CrCj9MpzZfj+1qPxrsM
         ONb0tszn855/slp+G44llfakhIu0kW2NRhazWJTCqZw5SK/EcvCDXjYrEMqOwPBiH3EQ
         qSTj8ybYXAJz4tk4ZyqE0Nsce2Z7TITF0PYpE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802878; x=1798407678;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u+SbWNKwsngrc9JC2HUHFmZ4St1hnqrDBDtH8lLcQ7U=;
        b=2bYOZ9DRDJGwdrydvgZoQ/djd6gLCRrN33l47liqZxYKjLiHWtpze0QGAnV+qyhUyB
         65AgUG49nZF6eVveicawblKd3t8N9noFlakDdQGUQbbXLuuVZ2o8/LPSLfkIM5IbCKbo
         slE5v3HQqK8zeZQHfdRfcD6nMjeLycHrepHoOWDg1BtExcepTtk7evgGA3Su0hmJtPUI
         vj/XU7Lu5J9xayzdx50SFPmZLiRCVvOLQ/5LD3h64CDCdP2VRCau2rnW0v0ySiGnEv9C
         kPiOoCznGcA7pLHF/CmP7iSpc48CUn8c3o+rAUkwuzCug9JxO5YXUGQdQwjh9Dpdy1Ii
         XXIQ==
X-Forwarded-Encrypted: i=1; AL+hErHpkwLrzenx+K1RQQhpmhmU7JlN82SnTDv+6D85vnOobC8TJoRpwfNrpg3YpdD94MczHPj9S3/hTfU0aas=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRNALuUEVP4/8Mo2scUSqD/VjKR3CQQNCU9dc+/LvbOIYWJdEa
	7ZHRHP1YhhoE1Sx0Wx0csimd37crQM0dIx1lvvjIzodbjY79shTfcpZjPGVBjNnBwLo=
X-Gm-Gg: AZFdTZeeuUTW6vgLzZCZdebqC5Vl6V7sbtjrIaFBr98bjGplr+bn769LICqc9VTcARm
	X8OU/cY/SU2HVv4mONxD098TYx4K9KOnhAlopXDVKAMryNli34aYp383OL+b2vQc1obKtACMHuv
	eHUmAPmYNAP1XQWFuEdnZjvPWNG3ZXDFDq9QMAlwXi4J4Q9zUlY36kM8LxBfa0nxZ2SMqguUKVs
	5CTwSWnWBVAGUWb0Ouqx6Ps3F6SWrY3AqmOHkf5tjKzqp7esoVzbv20TUlosorfX5ynTrimikXX
	73+7in14h2hK5GXqYKhwXnUC/iUNY23YaGBcOHz6gtCGswgGvaorkchKYVzXaeiOwA4Nmnn8A9m
	HNn7h0Pa84LYDwanARgH11vq6QB/dyDADEil6cDuMk3HJ6O3J3WDTl4gP3HrbxFWdWR5U/9RFV3
	q36JqqduLsXcUE2+AuY4XOGwQbmxuq7lTzrjvYae5/M8fgmfsLSxtxEyi0oT6ubs7oLmz3dSak5
	4mCArmtkkAYiPKKAZYZODMsEqSrJLiSrZIW0LKdSMlt1RqfqcnNQd2lwTQBNn6aFi7MKbNdSntl
	BsQMMIT3idy/hSNnPwuYKnEXrJhtNuMBqZO0jsZZi9RCgmO6/WNnZq6Xp+qFNQFjM+SZSDxV6zM
	tDy0ui0dD94FxQWyfqpMBHT0GP0Fto0G1Q50wfN8k0XHknLvVRB90lPU7OH4gizRe/AcooaieC/
	mRIGdHq2m1H1Ut/iCPH6WbjMLHLg5bDXiaxeevFwDB/aezroMOHMhQJeejA80/lqQD/XgF/SHmT
	7i8OfMkhRHJnzaX2iPcSPVitE88ANvVaEtxknwQL5I=
X-Received: by 2002:a05:6000:41dd:b0:4a6:67e2:5c6d with SMTP id ffacd0b85a97d-4eef68d0712mr8061585f8f.13.1797802877387;
        Sun, 20 Dec 2026 13:41:17 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm12905420f8f.53.2026.12.20.13.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:14 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:12 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 0/8] kho, liveupdate: KHO/LUO observability
Message-ID: <cover.1797802756.git.chris@chrisdown.name>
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
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

At Meta, we are moving towards using live update on hypervisors whose
VMs can't be migrated away first. We also want to preserve service fd
stores across systemctl kexec.

Our kernel rollout is driven by health checks from each host. For
example, an increase in rejected handovers or retrieval failures may be
a reason to stop a rollout, and the sequence number helps us understand
what is happening on which hosts. The series exposes:

- whether the new kernel accepted the incoming handover
- how much of the preserved memory has been restored
- whether LUO could give back the state that userspace handed over

We expose these in sysfs so the collector can read them without opening
/dev/liveupdate, which starts deserialisation, or depending on debugfs
or the kernel log.

I also noticed that the incoming kexec metadata page stays reserved
after boot, so free it once its contents have been copied.

v3:

- Move the LUO files from the misc device to
  /sys/kernel/liveupdate/incoming/, set up in luo_sysfs.c (Pasha, Mike)
- Split the LUO sysfs patch into the sysfs plumbing with incoming/state and
  the session and file counters (Mike)
- Give sessions and files a directory each inside incoming/ (Mike)
- Mention sysfs in the subjects, use the imperative and take the
  liveupdate.rst wording (Mike)
- Start the KHO state as "none", set it to "failed" in kho_populate() and
  only to "revived" in kho_memory_init() (Mike)
- Keep preserved_size when the preserved memory walk fails, and drop the
  casts in the size helpers (Mike)
- Say in the ABI that memory used in place, such as a reserve_mem region,
  never counts as restored
- Use liveupdate@lists.linux.dev as the contact in the ABI files (Pasha)

v2:

- Rebase onto the current liveupdate next
- Free the metadata page without reordering kho_init(), now that
  kho/in/sub_fdts is gone (Pasha)
- Drop the Fixes tag from the metadata page patch (Pasha)
- Drop the bootmem size patch and its selftest (Pratyush)
- Move the KHO files to /sys/kernel/kho/incoming/, set up by KHO in
  kho_sysfs.c, so kexec_core.c is no longer touched (Mike)

v2: https://lore.kernel.org/r/cover.1795857773.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1794383544.git.chris@chrisdown.name

Chris Down (8):
  kho: reclaim the metadata page left reserved after kexec
  liveupdate: expose incoming session state in sysfs
  liveupdate: add sysfs counters for incoming sessions and files
  selftests/liveupdate: catch incorrect file accounting across kexec
  kho: expose handover status in sysfs
  kho: report how much handover memory is preserved and restored
  liveupdate: expose the sequence number for consecutive live updates
  selftests/liveupdate: check handover revival, sequence and memory
    stats

 Documentation/ABI/testing/sysfs-kernel-kho    |  27 ++
 .../ABI/testing/sysfs-kernel-liveupdate       |  56 ++++
 Documentation/admin-guide/mm/kho.rst          |  11 +
 Documentation/userspace-api/liveupdate.rst    |   9 +
 MAINTAINERS                                   |   2 +
 kernel/liveupdate/Makefile                    |   6 +-
 kernel/liveupdate/kho_core.c                  |  34 +++
 kernel/liveupdate/kho_internal.h              |  10 +
 kernel/liveupdate/kho_sysfs.c                 |  70 +++++
 kernel/liveupdate/luo_core.c                  |   7 +
 kernel/liveupdate/luo_file.c                  |  16 +-
 kernel/liveupdate/luo_internal.h              |  42 +++
 kernel/liveupdate/luo_session.c               |   7 +
 kernel/liveupdate/luo_sysfs.c                 | 122 +++++++++
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 tools/testing/selftests/liveupdate/init.c     |   5 +
 .../selftests/liveupdate/luo_handover_stats.c | 258 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
 19 files changed, 682 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/kho_sysfs.c
 create mode 100644 kernel/liveupdate/luo_sysfs.c
 create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.56.1

