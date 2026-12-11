Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027928;
	b=U7H39hIekVD/zP4OfukQuvm9msLzxC2wf4Hxh0ENYEIZpwhlWFHhEmO2VH0d07wBHLQY
	 AREiSzyiQBJc0n26xnf7ogn1OGSFvksYL4307qb1UHJMclO18cc8r7WDXeNlTbx26uRQs
	 UoIUfyG9qi8YXAFYNRIPsWzwGNr0PzQW7yYYI55jmVnR/CJC0dEuKuTI4ewQHqXhUdbkw
	 mABR/+oPUo9wHvj2UEqidR+jDZ6Jxfqa9zO+yrTkh5UC4EPismvJU67aLeljPCEMvv5M9
	 Y4cYgeQje6cGDuSk4+WCZqjuI096Yf5g171wU6cHF7/mSPYFZ7i0oluRh1gOjc9x+KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject;
	bh=GWcBCgFP6Z+R6tjpqHrwWqG30SP0GwOJKZP8svAKZkE=;
	b=hfZ1yITPgEwTQ5C05V8P4lHQ8a7r+Zc1MshOWEZmQ4etomTasfN6+7jHki7FxMqnY1Jb
	 q/M6htNFevDWHWpoMmw+gN0ugWalGlK/XAvjkVhWf/yim/oXz0DzEB/TOLnvYzvFPOnEC
	 5VPRp9JB1g/xMH4aOUKc8ZXDh7k4PiC73a6OyEkW4JV3o+l7jI8OqEwn228haSlUFKhtp
	 g1hDq8BiaG2/IMGIOhxYehIe8sVQmQI1EEhgWw1Zw/2HXnM6cpw5izSUSUzlRGMZalncw
	 NJvwJ46vialeyeso9eXJTJOglVFqbZ1FMKJbwvrkEgGf/djf78hqzPr6m5E62DPSFJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=bdk9Ffqq;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03A4606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03A4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=bdk9Ffqq
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55e5a699464so17193641cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797027927; x=1797632727; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GWcBCgFP6Z+R6tjpqHrwWqG30SP0GwOJKZP8svAKZkE=;
        b=bdk9FfqqZnBtj65FO2BLx9Roe1NICMIwxGcdkmn3sNls2cwOikMv0XvICmy8yYv63e
         XTt3K6tgXc50RWclI57k61bWsFSmrKhycdn2Ziwue7SBtuneG3Fjbd2gYkgSYHQWyyqC
         rt2gQGlQu9LofpWRLYDKBSyCvB+4FmBrr2OWvuu+eyiuJZ/lXdu4ogNo7+19XyvdCXAz
         75qEBRhd2Iy+OxU63ikJc0PSCq+T64JnFDEUBovOM18ZHmDZRw2mAxCeD7UKWA9reN7O
         lV1MQ0xFUFrlZkqxonDsnxeE4uYEJnGbXE1+t8y81QIQuGNhgvGSovlVBTIPne77X/A6
         fIjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027927; x=1797632727;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GWcBCgFP6Z+R6tjpqHrwWqG30SP0GwOJKZP8svAKZkE=;
        b=paxq15OmLsGg4RJn+IdR8OrWmgl5rYVTr1fXZ+k5w535uj9CZqi29MffNBd8Mfz5Io
         uP1JRnbKo0c8Xg1QUH2raC0DEyvyp+N0nHzNiSAN+K/S2vCC9Jf8VtvHR8q+cdMBBdYx
         g/TR/iMkqaBqanG1wfqoG1Gbsvr/eP6fwxo/SBsKL/Rcxb/IBuq63rLx4X0w/JXUZZnb
         aYbMhJYAmiLelnAMCu/8+GKgI7OO2QSZ77hYVewNEe2gpLvFoZhYIu/x4E8SLa4xeiJ8
         d2xKBNS73V9NStrPQuyZEGFCL7rVSUpI65P9iCCz7539+lCXBKN2LV3Pjak3XaLEeoLI
         aN8Q==
X-Forwarded-Encrypted: i=1; AL+hErGivfLo1gsZVBykfXgk27bghvX3Cl0JJwG1RB+OkG0hoyIqm/Mb1NOARUwHp0B5PE8CTDsIrLk9t6ekv5A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+B186RDE5Ob/YBZapXK+Rn3L00UjYBI1RZWU3OiG7MQ10vZe74
	y4+zB/ZIuX6UInxHZg7XV9xBEOy6yZnGaomT2cctUKrCVeZOJR1m1p+D19vTdHkZkw==
X-Gm-Gg: AZFdTZdhZ7VHc/wIVzYqdpe8HcwQQs+eV8GX1gP7sjhcZ2tJqYe46LwHmLeumIhUhox
	xaSeq4qBYwKei0ZIIWL+6fseCQA6ISEd8c7VFEgM0PUjSvY/F9Mge3gMUtJvDrmoDCSj6Qaf2FP
	L3/33PqKVJvZg15DAL1ok3k3RJg6yLSrYwyJ7kSN5e4LCJoB6/JJ1eBwvED4hcSTwW57MqCZEon
	nlb16Dij8rc5Mhu3AsplWGFdyw0ruTx+Hi8tw5kiHkdE4zGX9dAqDv+YK+sNvwIB5M4Rl70PSsv
	OTjPo9yOYfPzTZ/U9oszYRG2DES/j0ykJvvqFrIEqDyVHQCiiW31XRy2nwlnYgvDqKDtJWgrYrw
	plweDSTS18WWp8sxdBvjsYG4TRbCr1/rdpA2sTKZ9J0TeOozZgC4XTzch5jl1TFsQq5hgeklSFv
	Nw0eRuwUR1oeDuXykftsEhzCZcoR5vxFaxv8tpBq4WN4cAQr/9C+3c74EtBnv3PeG03YJ8FuBEY
	QhWbaRKJdP2ovjutc5yeTgF1kzZk7n76yfegO36zpS7c1rGXG72CbKBW/oRw7B/J8wqWcL0bt7T
	jFW/PWpZaa5cpZesZ3NcpVvx0/XAFM91ELfsEkMs8hQGcu7TUhSFHbMnVm4s8OAOcHxf7xILJGV
	1uawuAa6eUbiomJW8c59EHHRT52jaBg==
X-Received: by 2002:ac8:5e0c:0:b0:55e:e89:9d79 with SMTP id d75a77b69052e-55e9912ebfdmr77296101cf.52.1797027926461;
        Fri, 11 Dec 2026 14:25:26 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a5636c9sm25922261cf.8.2026.12.11.14.25.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:25:25 -0800 (PST)
Date: Fri, 11 Dec 2026 17:25:24 -0500
Message-ID: <dbbda2dc395444b9d61ce9743eac7dc4@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] selinux/selinux-pr-20261211
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Linus,

Ten SELinux fixes for Linux v7.4-rcX:

- Fix potential concurrency problems with inode labels

KCSAN flagged a data race due to multiple inode label reads during a
single access control check.  Fix this by reading the label once and
passing the read value throughout the access control check while also
making use of READ_ONCE() and WRITE_ONCE().

- Fix overlayfs/backing-file issues with remap_file_pages()

We've recently been fixing a number of issues related to backing files
and memory mappings, this pull request adds the remap_file_pages()
syscall to the list of fixes.  We missed remap_file_pages() during
the signficant mmap()/mprotect() rework for overlayfs/backing-files
and this pull request includes two patches that apply the same basic
approach we used previously to the SELinux remap_file_pages() code path.

- Ensure AVC grants are correct across enforcing changes

It was possible for an Access Vector Cache (AVC) update to race with
a change to enforcing mode causing a bogus value to remain in the
cache after the mode change.  This fix ensures this doesn't happen
by checking the enforcing state when synchronization with a mode change
is assured.

- Ensure stale AVC updates are not cached

A change to the SELinux policy flushes the Access Vector Cache (AVC),
but in some cases it was possible for an in-flight AVC addition from
the old policy to be added to the new policy's AVC.  This pull request
includes a patch which fixes this race and ensures that all pending AVC
additions take place before the AVC is flushed for the new policy.

- Validate sockaddr lengths on connect operations

Prior to this pull request we were only verifying the sockaddr length
for TCP and SCTP operations, notably leaving UDP and RAW sockaddrs
unchecked.  We now check the sockaddr length for all socket types.

- Skip checking the creator label when comparing superblocks

The creator label check was added as part of the BPF token support,
but it proves to both be unnecessary and problematic for cases where
the same superblock is mounted under different security domains, as
can happen with NFS submounts.  The fix is to simply remove the
creator label check when comparing superblocks to avoid a "mismatch"
verdict.

- Don't lose boolean changes across policy loads

Due to the two step nature of changing SELinux policy booleans under
/sys/fs/selinux/booleans, it was possible that a policy load could upset
a boolean change and restore the previous value.  This pull request
ensures that pending boolean changes are preserved across policy loads.

- Fix interrupted string to sid label conversions during policy loads

A policy reload can interrupt converting a SELinux string label to an
internal integer/sid representation; while the code has provisions for
handling this, the code ends up mangling the string label during the
retry attempt, effectively invalidating the label.  Fix this by
restoring the string label to its original value before attempting to
retry the conversion.

- Zero initialize permission names in the dumped access vector list

Ensures that the reported access vector list properly displays undefined
slots.

Paul

--
The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/selinux.git
    tags/selinux-pr-20261211

for you to fetch changes up to 8dfe78633ca298f3917c927019fbdd0d6381d431:

  selinux: read the inode SID once in selinux_inode_permission()
    (2026-12-08 20:12:01 -0500)

----------------------------------------------------------------
selinux/stable-7.4 PR 20261211
----------------------------------------------------------------

Christian Göttsche (5):
      selinux: zero-initialize permission name array in masked av dump
      selinux: restore the context string on -ESTALE retry
      selinux: prevent stale AVC insertions after policy changes
      selinux: keep pending boolean values across policy loads
      selinux: do not cache permissive grants after enabling enforcing
         mode

Jiayi Zhang (1):
      selinux: read the inode SID once in selinux_inode_permission()

Petr Vaganov (1):
      selinux: fix uninit-value in selinux_socket_connect_helper()

Stephen Smalley (2):
      selinux: check FILE__MAP when rechecking remapped backing files
      selinux: do not include the creator sid as part of the superblock
         context comparison

Ziyang Guo (1):
      selinux: recheck backing files on remap_file_pages()

 security/selinux/avc.c                 |   20 ++
 security/selinux/hooks.c               |  167 +++++++++++++++++--------
 security/selinux/include/conditional.h |    2 
 security/selinux/selinuxfs.c           |   23 +++
 security/selinux/ss/services.c         |   29 +++-
 5 files changed, 186 insertions(+), 55 deletions(-)

--
paul-moore.com
