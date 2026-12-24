Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113213;
	b=KadPZ545gGAa/I4vKk8WEV/tmXF9nO0xe8amTaV4c1Zz0T1WeD1G4GDRQIBS7EcxetLu
	 lBirgiPBuT/t85Mvt6oX+4Teb3APyE0YkXqbArkeanHU75PzoNACfKJhhSyBFY7ES1VCz
	 5L/IJ4uHP2kmXWwk5R6OtrRdyxHL14W2Ls2uPRySEPMVkrRWHLGUZCExtwdBEYv1pVLCv
	 d0l9WWScX+2sp/sXOXKCgTN29//o3HEcIElDqsYil0gAQs4rEpI2C/kAJixyd7zY5zPIG
	 zpKhctfVR34WND6mq05ziQmTv/uLUP24h5Om9t6DdHismDlPCNJpCWkcVAs+VmJNKdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113213;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=sQwWzYKtMrdhoR8Tz7ye2U++iCOsXXi1sLmU1UgxNiU=;
	b=JUgFWnk3CNuBqP1ap/cX8iB67PbJ5UFeqkYKqHhzeVPVerALHshUFkGBDJjUWJGlSQSX
	 StRobKzktSSojwKZ9k3Cf/UWR5gsBdsgtwjcTL7rlDgYxFG+KjRCOnqH45OXdRMgvrgdG
	 65INirTsMUk5+dwwrEaXOkHuOmGM3Zx/MWwm/Yp8u3UmBYAPQ1lUDXZQTPTMYN+bpL0US
	 zrf0AtK8NawoUK7Bnbb45Ud2NQUw0AWGQeMK4j1Eja/4eKbw/n2Cts66Vrd6Nj6cAmEy1
	 KWPuusjeUPfonjVMTA7wg/W57cZqFgfYxACdqah2yn9GcRAgxaTuuoCRan1moKt0qJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mi6JgNXK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24773606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24773606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mi6JgNXK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798113210;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=sQwWzYKtMrdhoR8Tz7ye2U++iCOsXXi1sLmU1UgxNiU=;
	b=Mi6JgNXK/pObAZYQI4H58ykdsFfQ2ECiS/Cp+ZCS1sfq0Vuoj4Xhoy2vCTMX/eOP1x9bA0
	2kRTl1T0e9dGZB8f2oLmyeLDUUjiKWYGioi5IXkfi13q4mIY80U498AM5xnusQEGqXniwg
	sRgEg+HCGRxNFlTgXI7KRFs7yoqzidY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-222-H4ILb8omNPykEegxOUnKfQ-1; Thu,
 24 Dec 2026 11:53:28 +0000
X-MC-Unique: H4ILb8omNPykEegxOUnKfQ-1
X-Mimecast-MFC-AGG-ID: H4ILb8omNPykEegxOUnKfQ_1798113207
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 91536195608C;
	Thu, 24 Dec 2026 11:53:27 +0000 (UTC)
Received: from agruenba-thinkpadx1carbongen9.rmtat.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E2164300058F;
	Thu, 24 Dec 2026 11:53:25 +0000 (UTC)
From: Andreas Gruenbacher <agruenba@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] gfs2 changes for 7.5
Date: Thu, 24 Dec 2026 12:53:23 +0100
Message-ID: <20261224115324.3339783-1-agruenba@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Dear Linus,

please consider pulling the following gfs2 changes for 7.5.

(This branch has recently canged, but only to move some changes to the next
merge window and fix typos in a commit message.)

Thanks,
Andreas

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gfs2/linux-gfs2.git tags/gfs2-for-7.5

for you to fetch changes up to 8252bbf0d6b58349ed2e246cca139bf5430c1002:

  gfs2: Annotate lockless gl_state heuristic read in fast_to_acquire() (2026-12-21 19:01:47 +0100)

----------------------------------------------------------------
gfs2 changes

- Fix NULL pointer dereference in gfs2_seek_data/gfs2_seek_hole after
  glock locking failure.

- Revalidate the cached writeback mapping in gfs2_writeback_range() to
  prevent races with punch_hole().

- Fix freeze sysfs interface (missing cluster-wide locking).

- Various other minor fixes and cleanups.

----------------------------------------------------------------
Andreas Gruenbacher (5):
      gfs2: Fix freeze sysfs interface
      gfs2: gfs2_trans_remove_revoke cleanup
      gfs2: wait for bio in gfs2_write_log_header
      gfs2: free page leak on gfs2_write_log_header error path
      gfs2: minor punch_hole error path cleanup

Mark Syms (1):
      gfs2: Revalidate the cached writeback mapping after a punch

Vaibhav Agarwal (1):
      gfs2: validate lf_depth against inode depth in get_leaf()

William Chuang (1):
      gfs2: Fix NULL pointer dereference in gfs2_seek_data/gfs2_seek_hole

Yi Lu (1):
      gfs2: Annotate lockless gl_state heuristic read in fast_to_acquire()

Yifan Feng (1):
      gfs2: Fix the inverted barrier mount option

 fs/gfs2/bmap.c       | 53 +++++++++++++++++++++++++++++++++++++++++++---------
 fs/gfs2/dir.c        | 12 ++++++++++--
 fs/gfs2/incore.h     |  1 +
 fs/gfs2/inode.c      | 12 ++++++++----
 fs/gfs2/log.c        |  6 ++++--
 fs/gfs2/ops_fstype.c |  2 +-
 fs/gfs2/rgrp.c       |  4 +++-
 fs/gfs2/super.c      |  9 +++++----
 fs/gfs2/super.h      |  4 ++++
 fs/gfs2/sys.c        |  6 ++++--
 fs/gfs2/trans.c      | 11 ++++++-----
 11 files changed, 90 insertions(+), 30 deletions(-)

