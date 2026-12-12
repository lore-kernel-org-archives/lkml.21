Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069976;
	b=zTJQ3hl5wwrOkh0eipc9Nngk6lPOKRDFrVhVhfpmspXy/dCek2eegXw0x2GaKkgh7yxv
	 R8G9MueVUih+nBOp9Kej44TkkTD4xMIq/Mu2Oh8zSHDaz7Az39Gcd/ePnX3VFycwG7AHr
	 3jiJiXqy+oEHlcjD6r2GxuPRrR8JLnXpfxOC5TblpiXWxrf8yEg/WWReTotk2+NVQ3Sg4
	 6h5vRMd2u9t2aFgtSa/+YyIzo9Q8UgKcbEq6uB7zeV+ZrJF+LLCSptTwnWX4AF04qRSNf
	 ICFRMmypBEiMX3MpNTUJrM1BL852arI8EpSEviUz5IKzOF9wgXbAY9VzMUeWwUaCmBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069976;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=4gkJ7MxeyT41tVhjKqQf087YT78CYXADA8icWusvc9A=;
	b=HD+5IOjvEwhkjj1tEFhq5H7p5z7ZaiLj6GfjfMpD2Hd6a6iNlSWAE1bNeVHcQT6KLmW5
	 UocJzWDgCC1kD9n+akMb1+1kQ4o+RGToj5Q06kbezIdyImdjDFfFbDVaZnpgN9NDV2GzM
	 r+yJt1BG6SRbhLuTNwOCAXReRQS4/FEKx9T9Z3xKO+riWR7Akhs++guIcjbCvuEJbaAPw
	 9MU6sc+X+TKiM4Tiztd27Hm20BqYsOjiReCaG6WiKWXpixsKCUuUxO/7TxLbS7S24Pt+I
	 gRbA0W1sDzQL70ZLXH8IbGs+gFDznP4vnqYHrz64oqn5cDlnX2PFaVFQ/trAwb5XgUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpgDXNIV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D68606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpgDXNIV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B5021F00936;
	Sat, 12 Dec 2026 10:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069975;
	bh=4gkJ7MxeyT41tVhjKqQf087YT78CYXADA8icWusvc9A=;
	h=Date:From:To:Cc:Subject;
	b=EpgDXNIVWqBbUAYTZ68yA5LvWc1I88wwNtNjWPpY56WJmDMmEd6YugtBq2IqxveIi
	 mtjehZT5EHUuNYMAzyIrrDpPIr274CvOsnuTItaXiX5HJ0Id7nw81EMx8W5uMK3eYn
	 HW/L5lIJ4vCAT+YaKoqTM9QuIJe8OLV7GgfFgDJw69b/0glnQUWsz9dzO2+KsL4SYD
	 yF6agROE7s5ahBj9MxLDZq3m+GGLpo+tD6iKNFEBPFpm3QCXCsDz0Fnxv25gouldbA
	 TR82H87u9mpeS+q8rIL46aoWzrXInxjVUxy2Ua6PKkbdERUfc0Tb7IJKp4kNIB6ktR
	 SBJpkk6UoO2MA==
Date: Sat, 12 Dec 2026 11:06:10 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>, Will Deacon <will@kernel.org>,
	Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>
Subject: [GIT PULL] locking fixes
Message-ID: <ax0ckvKRWTmasM5k@gmail.com>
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

Linus,

Please pull the latest locking/urgent Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-urgent-2026-12-12

for you to fetch changes up to ba420d5fc5d3d43d62272b3075fee3ac5d89193f:

Locking fixes:

 - Fix rwlock macro definitions (Bart Van Assche)

 - Fix rwlock context analysis in the !CONFIG_DEBUG_SPINLOCK
   case (Bart Van Assche)

 Thanks,

	Ingo

------------------>
Bart Van Assche (2):
      locking/rwlock: Pass rwlock to __acquire*() and __release*()
      locking/rwlock: Report lock acquisition in non-debug do_raw_*_trylock()


 include/linux/rwlock.h | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)
