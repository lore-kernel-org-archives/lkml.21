Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797616782;
	b=UVQO33FFD0iTFkzTTWwNBAII8F9uGD7k6o3C9yRzdmRIfE3//SiCuBvUuy1f5d7Rze7t
	 Fa3JQTfouSVyRSx+pd2SFeyGrsb1HoAtHP7JQWmjc5IykedpSsoE237lXgP7vtXQ7/rSb
	 UrAGe8dNMZyc4vAZPOSqpmcvDxF5WAY5yCQTNbT+mPDeYO3NTYOc7dbmpAGtVWCFS3Bzt
	 mMQsFdfr400O5rkdp6a2vmX89OEBqA4A0aKlMwl9frONvOM4s0lmSHFs4bCDd3Kk1khKH
	 AM4FLuftaH67A8qWcGZyOCObRXAg6mNWIvvKMkKuxhlAy5QyXnP05uZ6Y1HP6IUIsFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=KMI2P4pPzM8qKvixSDPtoClNxEKv01Ykpy3JkBswKbs=;
	b=uMkvb2xeZUFcQEA3Zg7CQoLseQVoJHz8TY8m1m0glYttR7ePST1AHxNIFbM7BBN3X6pC
	 3p2vFF7kyCQ8h7qauVSlKcX80eZtCjX1xGYNlQRXcI9DaV4241CMt0O2qcjVneeLYS38S
	 c66DLvmQep2KW6RXpAzP1BSZhJdFsfz5OqkVoJS5+1dsCKG40TvF6yNtIEYpQ+oWSAlXi
	 QHQXkknwuycVUZm8jVdc9R1ZQ6ebSjD3y4hUY9UVYub4a6ZG86KYQGuw6LCqTd0qJ56Ck
	 qz7nvoddMamPyMDBkCpNEnIecuprvgLvstzhic4YCla9/mXNzAMParFYdy0W2ltwBbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=MlGOmapj;
	arc=fail smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055F0606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 055F0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=MlGOmapj
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94f7bb4890dso222400685a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:59:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797616781; cv=none;
        d=google.com; s=arc-20260327;
        b=Cw+j4wdwQeoS7/SUWETpIusgUQWo8Qf0UWe2kS3u9r7Q75EqtAlHm7YbVRXYJDCjqB
         AlseNgKbompdcmYgTn1vTBK396HqHvy4Moc9TMD1FxCV9xQ5rOfbUjeJrqd7ENBlxKpH
         OSDOgoTAJQ7WuCtZU3rh/dBrk2aO3d7Dkvb18nLKXc1w4tgTk1wVdpSEweo+Z5qaSNxQ
         +Y21ZcvgB7HdRfxE/qDEaTWBsaz9BXaaC51RTuoDWvyekYUcK1m2P193VktCKZiTEQoU
         0Vl6ITGcQ2GmDVP9RvhMYfF+Uf2JTuRa45NpGFSub8Dine7w2jVCQ/jUL/BryabE2jrr
         S8sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KMI2P4pPzM8qKvixSDPtoClNxEKv01Ykpy3JkBswKbs=;
        fh=/d40PzhRlqGU3QvsLofm0HZE40d1uYPPv4FN/U/NyW8=;
        b=lBZbJRQLjugYnNxpwdnlY6G6WwJePiS7fPAJtDdCOvHZmoq0+a1YrmLvcUMgx34May
         3DTfiDj4DzgK5pHztfM8mRMXIQIjLtcyZI7pkfh+ojQgQRij9fOBLIaStFUs+ECqKO8U
         eT7KxD2gR34qAZJwwW2+7FEF45QnqWfSM2uvS1jv0Z0xinQownFkzyDWiYAbt6z2YhP1
         mutz2fMjRbeAFFjYAq8XDXAfA16aUHkWU9mMApHqrbueyVspg9B0hBa6iWCi0R5m4YjJ
         EECM9Plw45cui+BUgbV7SmbFMHj94pkPbtYAy3p0rvdzPtIxgYoCpRn5DbUrL+WwsnZE
         V1og==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1797616781; x=1798221581; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KMI2P4pPzM8qKvixSDPtoClNxEKv01Ykpy3JkBswKbs=;
        b=MlGOmapjaTn2GJr6ztpPKlS++FSkuR0zuUqvEpCvrNmWDLKhTFcAWVzc72Lp2X4yDH
         eP3HOBtuBAYbTFUJERGhIBnF1CiX8OD0cPEgngAeXpXRYFU2Jn2Vs+bAI7DnXGmZUDrz
         Cwqjyvhgv8OQPI9ZYfpkEbMRAQgIXQBMAzQ9E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616781; x=1798221581;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KMI2P4pPzM8qKvixSDPtoClNxEKv01Ykpy3JkBswKbs=;
        b=TZfGB8ovNsSamSsgo2HGtwZRuY3jg2P1nakK0GOjzXVdT2XVn/WFEy8cPhHECXC+oA
         FfZRFhEBfwEP6u4F8qlN17aL2tg5xSt7oxsHJ6m6pyixq4DMciUxXNejandymHajuZRj
         8jwRF63y83YsYbrzrvCLa53FFA2r2McMpa0sNLpSiTtHSA7wjrOs+r5uD4a+cZiDdHNx
         IFwPvAi++4+M2HySgTBto8MrnYziV97rO6x/tWoLibq64JxEdYsArjGORQWmrEX1Z8O1
         ZTBOwQkGGpQjyZFcWyfAIV/N5JSpCigs+Hk+//TgW0UYc0byCuKZUjmKbx05fMc14vDQ
         C4VA==
X-Forwarded-Encrypted: i=1; AL+hErGOA/vfvDJnh2oSPlEth2bKEGnxskwwr35KV2jZH8Nz2xW/+jOsrFSxh8FomATaThdg9rn1dezTlOiDxfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu1LnUQgz1+3Etwjtj31gunsjo5SsATkTFZ5+wfGzteCv+QLhj
	bLxvdkLVxyCa/u18TwZW2NT6zA8RWp4moOGE/yGpdSKd4zIJREbOLmPFGXTdzaB6PDgnGyEwvIg
	M8cIPt77DuRZHSoYKf+77/fw4txxiPn/eCRM1M0qT9Q==
X-Gm-Gg: AZFdTZcg5HUheWuoofxMGRE/hugCdkwwwFzj4suEIICIq764x8BXRMcQd70ph+FhLmV
	CuO9p4guV5mZ80TtiwfRhrkxxoDhLwbNDG4olpjPXwqtsqVxKEy5bEO3Xu2mruoITBCKr/gH3mc
	ORteY9wSIV2mHrMAw7+9MvRMHAbJ2RW5oHisaesE0/vZbaH3ms/i+eyu91FkrdB6de7Sd915QQ2
	C/TSQDyxtWJYa12/6bYa3T8hGDLB1ekXEvsGdMdNcysJATB1EYV4dZjjlpL8STTPZAzbIoqz2MV
	zF2lNqDWxYgJSJFjovN+BqyFBAlSruAcWhOxH7XIvq4X9yOaQSRW/HRVsCmphAxWi1JdUWGUVNc
	SQZVH1FY3BGFcLn/ys8cfNBOJ/7xf4KyURqBLOcu1Jd/AArku7cx5Zs/CBvqU5wuAhJFtejifbZ
	mm8rID5jJBo2VdrhKQoVUe/DTeuMf/o4e02Q==
X-Received: by 2002:a05:620a:a194:20b0:94c:919f:7867 with SMTP id
 af79cd13be357-94f0f3281a5mr895877685a.1.1797616780948; Fri, 18 Dec 2026
 09:59:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Fri, 18 Dec 2026 18:59:30 +0100
X-Gm-Features: Aa3M54rFgX3nueUNn8EyOTZn9A2qq_5NkwHzSnJWsveZywgoLcmJIK9P5ejjKF4
Message-ID: <CAJfpeguZbREWgTae6-ALKJ5vY+qC7umH-Mij_fbVidWXP=gWDw@mail.gmail.com>
Subject: [GIT PULL] fuse update for 7.5
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

Please pull from:

git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git
tags/fuse-update-7.5

- Add a combined LOOKUP + OPEN/CREATE operation, which allows
improving performance for network filesystems (Jimmy Zuber)

- Cache "no ioctl's supported by server" (Stanislav Kinsburskii)

- Fix bugs found by Sashiko

- Fix categorization of a fuse source file in MAINTAINERS

There are trivial conflicts against the vfs tree in
tools/testing/selftests/filesystems/fuse/Makefile.

Thanks,
Miklos

---
Jimmy Zuber (4):
      fuse: move fuse_statx_to_attr() up
      fuse: add FUSE_OPEN_ATOMIC
      selftests/fuse: add test for FUSE_OPEN_ATOMIC
      selftests/fuse: answer unhandled requests with -ENOSYS

Luis Henriques (1):
      fuse: fix async readahead check during congestion

Miklos Szeredi (5):
      fuse: report short FUSE_WRITE replies from the writeback path
      selftests/fuse: test short FUSE_WRITE replies on the writeback path
      fuse: torn read of i_size in __fuse_copy_file_range()
      fuse: check for bad inode in fuse_page_mkwrite()
      MAINTAINERS: add fs/fuse/dax.c to VIRTIO FILE SYSTEM

Sang-Heon Jeon (2):
      fuse: defer dentry_tree_work until fuse_dentry_tree_init()
      fuse: do not schedule dentry_tree_work after fuse_dentry_tree_cleanup()

Stanislav Kinsburskii (1):
      fuse: cache unsupported ioctl requests

---
 MAINTAINERS                                        |   1 +
 fs/fuse/dir.c                                      | 344 +++++++-
 fs/fuse/file.c                                     |  32 +-
 fs/fuse/fuse_i.h                                   |   6 +
 fs/fuse/fuse_trace.h                               |   1 +
 fs/fuse/ioctl.c                                    |  12 +-
 include/uapi/linux/fuse.h                          |  75 +-
 .../testing/selftests/filesystems/fuse/.gitignore  |   2 +
 tools/testing/selftests/filesystems/fuse/Makefile  |   4 +
 .../selftests/filesystems/fuse/atomic_open_test.c  | 920 +++++++++++++++++++++
 .../filesystems/fuse/write_extend_eof_test.c       |   2 +-
 .../filesystems/fuse/writeback_short_write_test.c  | 443 ++++++++++
 12 files changed, 1816 insertions(+), 26 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/fuse/atomic_open_test.c
 create mode 100644
tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c
