Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241965;
	b=xeC+sNbnb4EW1SeWzI4nrEBDtaJQHcmBUx8Wc9KuGEr0a9kv4uIskj7Ye0aWRwpDsE0a
	 /X/qrdo2z+bhv1s/QcpkMgg1Cdk6SdtBOQC+lndr0lyALS/fMILB/dAjtxP9Ppkdo/h30
	 qsL8JwOHW51D/DheP02xutaaj0C5hVxH8CFtiwDKfaWFvsPKhQMc/jg//Og1BY6Vm5dJP
	 iM4wBYuxrly+EPB7n95EMjwHrFi0sE3i2DWPzKFtDZcRy1dNsbl9Tez0EdADNaXMpwr9V
	 hr4WvKUBTGIS5uiko6vfU60/fv2n56fW3P53+RrKXJ2Hl3WXiF3kJwOVn5rie7YviJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241965;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mDVBzrKCFQa4ki77PkhzOL11+WoSKVLwu8J1fKD96LE=;
	b=ihVBtJz3BMPPIw9PqeFt25JJElAlYeNfw0uI/jIMGep7fm5AzYBc+Qv80oBOfMgJhKSl
	 JnzDl4u10GMmX9OJl+3rJNtxnox07fMeRpXSs6EEbzFKl8g1cvoiWQYDJx+nN3f2Gd0+2
	 V2JbgeoSI7vhJSYaLZOsA46v+fFhPiudLI8q4QsCRJCu+Ka1bbivDYxruRDwAQ2ltrqfM
	 vWi3GruHppvBz06yXLpQT+iZrzbiR3YWjhgL+YgXB0okoh3gYFs+XJfAwFTstZzbeg1vG
	 565R0h9oY5PdJ5Eq5NKsdk3Do1BF6zVEScmBk4dSZHY3yoPeiSqvi6Bss67YkBiQGzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=q3a9m2Bn;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FCA606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=q3a9m2Bn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=mDVBzrKCFQa4ki77PkhzOL11+WoSKVLwu8J1fKD96LE=; t=1796241964; x=1797451564; 
	b=q3a9m2BnhEzjFRQTYZEvB/du6ComptGAXTS0hzTzcBD8C96VaRtP59+Pw3tTAvGdZQYrK6zYdzY
	6my9H4HWbkPTgPTIASMAEwxA9RRXkBVY8ouIKVo98o3mHyt6qHVCho+VzpmD/+Jybk0v6YrKNBmW9
	s5mw3lhrXgRwzHWA2iSsJnVjA6j5UHJhPgrlMrba4brf/oO/7ZS5Cw1jyxpnuv4YGWPF9vE4Eh7Ee
	0y0XvuwoH8vmlj/Wa1GcgBmyIyvMw+0l3oSA9+uX3tmFkRCi4vOztNDD7uBLuuftqAsLUI+DFdp8D
	ndbZevB2/PVhuSf7SS4ttjLRt/nK9aixFrHQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xYqaP-0000000Emdi-2PJM;
	Wed, 02 Dec 2026 21:05:54 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	linux-um@lists.infradead.org,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>
Subject: [GIT PULL] uml-fixes-7.4-rc6
Date: Wed,  2 Dec 2026 12:04:01 -0800
Message-ID: <20261202200544.152873-3-johannes@sipsolutions.net>
X-Mailer: git-send-email 2.56.1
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

Hi Linus,

Just a couple of fixes for UML that I'd been dragging my
heels on with everything else that's going on.

Please pull and let us know if there's any problem.

Thanks,
johannes



The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/uml/linux.git tags/uml-fixes-7.4-rc6

for you to fetch changes up to 5223181839096ad60d55b98d98497e939247bd0c:

  um: time-travel: don't use uninitialized fds from START ACK (2026-12-02 11:54:41 -0800)

----------------------------------------------------------------
A couple of fixes:

 - vector network driver (NAPI, hardening)

 - rust module loading

 - FD initialization in time-travel messages

----------------------------------------------------------------
Anton Ivanov (1):
      um: vector: Possible underflow and races fixes

Brad Fitzpatrick (1):
      um: time-travel: don't use uninitialized fds from START ACK

FUJITA Tomonori (1):
      rust: arch/um: Fix loading Rust modules

Suyuan Wang (1):
      um: vector: Don't clean up NAPI that was never set up

 arch/um/Makefile                    |  2 --
 arch/um/drivers/vector_kern.c       | 56 ++++++++++++++++++++++++-------------
 arch/um/drivers/vector_kern.h       |  3 +-
 arch/um/drivers/vector_transports.c |  3 --
 arch/um/kernel/time.c               | 16 ++++++++---
 5 files changed, 49 insertions(+), 31 deletions(-)
