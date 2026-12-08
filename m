Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742950;
	b=uVVSD+t1uu/4jn6ebOcqTqClUedolCSOoBUr1mN/f45uCxkwvnOthW05dIYr37qsSXNB
	 5LPTN01LP2YQQtjDP5ySPiNkRpT2h5ODy4g8JYDGsnjQr4b1FVtss1IrUSefNR9I8+g79
	 q/gtmrSEYnp332tzkvmrd572kwIWsoEvJVXb7qYJhoMu0M8VRdJwqZxcyOqqTHjYHVfE+
	 BSQ/npYpcP6zTrXLjFFQXIKtspjpnokpngBY8cw+Jded2t230VH3EPG/x0s/EF9Lc+xKw
	 gJJzLZM2goyUojUrUNgUI5ffn30qFwkE4i+r2fMKCnCnCCWs6DGoMFlVoTz9TenZUfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742950;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:MIME-Version:Content-Type:Content-Disposition;
	bh=v/gN9xs6HS1mzlzSAiOGI5Kzsw8L3VhdxX5O7YMoaS8=;
	b=XSO/+e3sDbgnJ/NsrpPsfz+oXoRMziKKGxgZT5H/YlgyMOz7vVQ5ma3MmDPLEHNqR5qp
	 hKE5eIs40lfMNHEm0WFkkFEFMa9FJv3ubQb7Wsl5R0ol4RrQpxOeumVs4Hr0CP6TIzgJP
	 z04LaPK1j77Ov1RBBKkFYSf9hbHW54ep8jYLewX9yvvxYG3HgULhtODHnC1OnOHQybnPD
	 Llvrng0YZua6GNzB01jB7uAzvEbm4Ex1j6NQpBMVEQQYNksfmEfu7541hKtrSuBjWKI5S
	 YRdgezaHBnNvzzGpan5GBhwyaXMYy4LzBiUQuXktHLhPWGXJ21VrHZVjnqjNrtwcIdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUcJ9TNv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540DF606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUcJ9TNv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D99541F00A15;
	Tue,  8 Dec 2026 15:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742950;
	bh=v/gN9xs6HS1mzlzSAiOGI5Kzsw8L3VhdxX5O7YMoaS8=;
	h=Date:From:To:Cc:Subject;
	b=cUcJ9TNv29DkX1AJiXhfuwN1NexcYKcjl27359e/MX8wQnx5SL5/GraoTC8AlS3vP
	 o4BJAESPcoOTesAFJPkcZCvX5xcMFuef8I99Ti5fz38rKGUt3k20kdeeVpp1oRc+gr
	 VKB5T2IbobcxwvIXBUGSvbRzXJpGggLEMhpNNJohJsBJZ4HHvjZEFuqKtlqQzE8sYQ
	 NSo2Qq5I96EMcjY+8hHEr3Fkqx12kVILUpl7eYyNqqOeA03jphEJmC/eo0f6El5ERG
	 b15MhTKzEDZeGonKL5wSg8Y4bWEw3AMT6O+zKqAYvYqCjg4NBLuWRwhPibYS62fpB1
	 xQP5V1agfC14A==
Date: Tue, 8 Dec 2026 16:15:34 +0100
From: Gao Xiang <xiang@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-erofs@lists.ozlabs.org, LKML <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] erofs fixes for 7.4-rc7
Message-ID: <axgfFkz-mg9GV8xo@XiangdeMacBook-Pro.local>
Mail-Followup-To: Linus Torvalds <torvalds@linux-foundation.org>,
	linux-erofs@lists.ozlabs.org, LKML <linux-kernel@vger.kernel.org>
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

Hi Linus,

Could you consider these fixes for 7.4-rc7?

All of them are small random fixes. Details are shown below..

Thanks,
Gao Xiang

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git tags/erofs-for-7.4-rc7-fixes

for you to fetch changes up to c9f1f6a547f699016bbe3425ea34828b042139c7:

  erofs: validate fsoffset alignment and fix metadata reads (2026-12-07 11:04:23 +0100)

----------------------------------------------------------------
Changes since last update:

 - Fix out-of-bounds metadata accesses with certain fsoffset=
   values on block-backed mounts

 - Preserve unspecified mount options on remount

 - Disallow enabling inode_share on remount to avoid a NULL pointer
   dereference

 - Minor cleanup

----------------------------------------------------------------
Gou Hao (1):
      erofs: reject turning inode_share on during remount

Nilay Vaish (1):
      erofs: use page_private() in z_erofs_is_shortlived_page()

YanXin Li (1):
      erofs: validate fsoffset alignment and fix metadata reads

Yifan Feng (1):
      erofs: keep the current mount options on remount

Zhiguo Niu (1):
      erofs: print error code in erofs_err() of erofs_readdir

 fs/erofs/compress.h |  2 +-
 fs/erofs/dir.c      |  5 +++--
 fs/erofs/super.c    | 41 ++++++++++++++++++++++++++---------------
 fs/erofs/zdata.c    |  8 ++++----
 4 files changed, 34 insertions(+), 22 deletions(-)
