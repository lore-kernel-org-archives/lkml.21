Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561227;
	b=O3QynbA5x/mcKl8Hzi/vJskjIa0nN9EkB2QgR3vX+s3gWe49vGDDKf6LtIewvLUtNmTd
	 koNIWsk1YeMFxNYhq7DvJMYIlKA4HzE5dwQsKlMKlg8L5Qv9JN5EpuqfYC4xqI7olGd3c
	 BWV8UBYKjkqhL2aqx1k3DfSpS2zeK2kuwcMzXi5XUaKO9kDaOjEk2jA6dCOBTUSlWV2uA
	 2YxuOQXPtWmkdfLd+eM9c9aADDAmkFyPC2dzLK6hvpRjpkTajTiE1DbLwdHhoofqxYxNM
	 sqaEeos5I4kItvMUYV9yC7gIJIp3tkCJifaWCWyysiGEGb/vpAqEk4uvfH5rIftrSTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
	b=Gu5I4FzYawHpXzO0QMx3UUWYtc9Oy2b8lEjyak70+yMKG8BOKH26akW5IESqZ2hGQGja
	 gxTh99JO9/LTk9f9Lv+T0N0mpzS4HtcFGC8OEGDVqa7p2sftFzIyJkty1G3ikBLWx+vsO
	 C3d4s7o61nReiOcb90WxG/XpstNx+U8gdZZEkF3/AvSxBLhD0ukWAR5n0TVxgUABZL+pu
	 /2V/GcVwz03hZSXNJ0i8QVKXeBEnWgMkpbV+qEui3j2pHCQ31Yq/tBo3R55oCo5WIqJXu
	 Ez55ctd0Hmpl8+s8HMT5wHWiU2xirMDspHFPGmHmCIbrmNmiENM+UMbaMCy8Q2EbrSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CuHBQcO9;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D405606AEA4
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D405606AEA4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CuHBQcO9
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so51638915e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561225; x=1799166025; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
        b=CuHBQcO9FiSI0kDizDzqxEUMxlCgdnQbHpSMtHIs8nr5SPxF9gk/JcumQNuAAnEeV7
         ZRxa31FOQNi/O+cjUUz3zG4Ge7aPtkFjjgAvtVMOSBvfO+ws2VRaOrlU28CT2ax4ugj/
         ibQtn4Z7TE/2s+JCKESnB0laApmDADOiwaQeY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561225; x=1799166025;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
        b=hMETluSDwjiK+NUjJW5OcrVJFUiKrCvRUtc66o3SDXiRE6uribQAEZYqwTFnUmLbSB
         toWQd3uw6a7BKv0QTU3WYSI9Lx25u8CFo2oSmjq483aQ2NtrUBR48b6YnAju+QYR8g2U
         AqGGfpW4FVqscgpdsduIBUVsvVf/kO9r8GoEbrEJjHB7qG6sGZRT1gmNNtjOmrrOSej+
         kvd8Q6wzR/GEjce0zJ7z0sPNj1Z1L/Gbf1h57yPDF4ejbtsHf1a9Y4bss8i4zMSfeavp
         cQwvEs+nNG/tC7ePdUTzstJVjtb42TPeDV1TUB7WstNil8pJNDly1dOVjrI2aet7slfk
         g1mg==
X-Forwarded-Encrypted: i=1; AL+hErFYNUHHrAWYZfw5DJ0HeqduuStt37pHCYCMgrLWHbbDwQcxbT/Mf2pcb7bhEjUgfSikCc32PfGGovuoLak=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0jaXVvyZltpCxLgdMnv6BMge5dkGib4IcIBRFzpG8tZLt56KV
	zXynYshF9pVVvW64oX+iii3mcgcT7kA70YDOnli37GrOae8YnkAFocg7TA51818LBNB3z97Pq33
	IHEYjVvIRMw==
X-Gm-Gg: AZFdTZcdBNM7XXdFplGJ1gyWQSCjr5f+yVMwgLP/4OHEV6Puv8SeAKYEALlwaxT8LJ7
	K+/ob6ovTgbR26XdnWPNo1RvQ+XHVhwt9ZGMABkpYunyE8BJZrtLzOPwy3kq0TqZgMDmOiRFQHE
	PuHzwTCEgGBx0txOo1o8G6s0BpUx2J3cezm8loWfyUdW6rRmRyeqy8jx5mj9mekqNr4k5ltAeXj
	NEPIEZmcvF9E2I1dD9ZhAYoFjAOKoeNDGwpjQ6VFQHctoieeJqkPQo34m3fyDzlfNJrnmOP/pCy
	pknlOBpK8HsTMzEUWQVSBBPQPbRJJ2j66QETtaZzw2ijLPUBFA/cFnFd4jAKDJndLXxpmCEw7Ze
	iZ/QRmHA4OywbLzzQL88fMJ3n0chUikp6V8O+OpbLvEyDhz6IrRREv6xg3mncljLzzWdtxLg84v
	/dXdW+zl8QORLhJhhL2+PRMKkXNNOlnvkMMfXhoRiFMyiRyNlNqWoknRTvPz7Abi1NmDLXeIZsA
	LnvXJ6gQ6MRUK688GDdy73phKN9Og5iCiQKSCU6z7T+ZTi6Q2oqIdJzqIeISEM1LqkaW1C4ss0A
	wCyi7k6ejIz1X1KuHHrk678uNmekgwESfTEG6qfeQ1chFx2qbvRKmKbz9AOxYpV4MJLm8Q++3Lk
	Fi+sQrhzlPL4Cx5z677WVjZiAmUdlN6grcasY3YC8mXK0H2Vc6CJzZCbw5gDYpMyHffJiOkzQOj
	LLQjBEh6F0IT4J62kxkDVX8sEV+pduNWn03aQfl0UVSj1+Z5jfFt2nnrMEMLPm+8WfrI3FdhZT+
	Cs19sSIiyK1nCIiKCZ3bo7ol9TW70iVuWs=
X-Received: by 2002:a05:600d:8:b0:4bd:cc44:b2c5 with SMTP id 5b1f17b1804b1-4bdcf8aae8cmr289135845e9.16.1798561224785;
        Tue, 29 Dec 2026 08:20:24 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm797094925e9.12.2026.12.29.08.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:24 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 0/8] kho, liveupdate: KHO/LUO observability
Message-ID: <cover.1798561164.git.chris@chrisdown.name>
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

v4:

- Count the sessions and files once at boot from the metadata handed over,
  so the counts are there before the first open (Pasha)
- Report a handover as failed when early_init_dt_check_kho() or add_kho()
  gives up on it before kho_populate() (Pasha)
- Set up the files from luo_late_startup() and kho_init() instead of
  separate initcalls, and only build them with CONFIG_SYSFS (Pasha)
- Rename struct luo_incoming_stats to struct luo_incoming (Mike)
- Count memory as preserved as soon as it is reserved (Pasha)
- Turn the states in the ABI files into lists to fix the htmldocs errors
  (Pasha, kernel test robot)
- Clarify in the ABI files what "revived" means and what the counters and
  sizes include (Pasha)
- Skip the selftest when LUO or sysfs is unavailable, and also check the
  counts before the first open, a repeated retrieve and an unknown token
  (Pasha)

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

v3: https://lore.kernel.org/r/cover.1797802756.git.chris@chrisdown.name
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

 Documentation/ABI/testing/sysfs-kernel-kho    |  31 ++
 .../ABI/testing/sysfs-kernel-liveupdate       |  57 ++++
 Documentation/admin-guide/mm/kho.rst          |  11 +
 Documentation/userspace-api/liveupdate.rst    |   9 +
 MAINTAINERS                                   |   2 +
 arch/x86/kernel/setup.c                       |   1 +
 drivers/of/fdt.c                              |   4 +-
 include/linux/kexec_handover.h                |   3 +
 kernel/liveupdate/Makefile                    |   3 +
 kernel/liveupdate/kho_core.c                  |  44 +++
 kernel/liveupdate/kho_internal.h              |  16 +
 kernel/liveupdate/kho_sysfs.c                 |  65 ++++
 kernel/liveupdate/luo_core.c                  |  16 +-
 kernel/liveupdate/luo_file.c                  |  17 +-
 kernel/liveupdate/luo_internal.h              |  49 +++
 kernel/liveupdate/luo_session.c               |  11 +
 kernel/liveupdate/luo_sysfs.c                 | 131 ++++++++
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 tools/testing/selftests/liveupdate/init.c     |   5 +
 .../selftests/liveupdate/luo_handover_stats.c | 306 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
 22 files changed, 780 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/kho_sysfs.c
 create mode 100644 kernel/liveupdate/luo_sysfs.c
 create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.98.0

