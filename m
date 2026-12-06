Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578664;
	b=cbxadWFSxgR83VlB1R5L+5Dj6iYeOJP5qpR2ZBqzXdzCWA6wqbTry2SNk8i3LzVKs4Na
	 TlFoEP+ayXNqyHo+zdFA699VLbHyuNw2DfifOEteS4QszaWs4GQhiTuqjwkcuSdCvorsB
	 5qHMv0POz9ZjV/SloxyBnBHxBmCLXkXv+roU1ItDXIjD2Egm6JsTz23Abbv/ydP2QZBLL
	 ZvTc2U1SbLUfENzbAfbMY7ew5LNXXk4H+BGBKA+qIMW8lGD1n5HMyXrC//HA2bDEXYLa8
	 BCvA2dwYPzXl3L3ssVgXyxEMwk5bWhCaqfBojO4FGtp8JmglFifHJjWHd2BjjYwGfLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578664;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=WWoai8aw5nOJIX3vXiu+b4yuJBo2LOS6CmW7aSt3ZBQ=;
	b=wdvamMq5qtd+tH8Cs0tw6OqIW1PjPMwg1KvQZIwYJt6Us/lDXhkAcFFl+Goohjf6E2zh
	 +QKaRx3+Isg6/9o2vWbm8vSuiv7HXkhIEiYc8rVCY+R0BRjhxH27oGPQScxlDUepSeNWy
	 2y+Y7QMox0eLX4zMK+jhrSE4J2cqCp/yPYikjxtfNL3KFGyT1PV+AJvlEDxmWl+YhLL5Z
	 h1yy7HcswIJjzYEi0Bydb+iMjgwm/dEaJ/xHZ4tEEkq+X2WYRCx4Kj8EKlXSmcJY/2VF7
	 8KtVxtfdIZPuGGGzk7WX2kl4RYZExEJKILGzuCH2GLkTZDU8dlBlgDcmW32OWkd+1tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcSonQWV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A23606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcSonQWV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C7A1F0092B;
	Sun,  6 Dec 2026 17:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578664;
	bh=WWoai8aw5nOJIX3vXiu+b4yuJBo2LOS6CmW7aSt3ZBQ=;
	h=Date:From:To:Cc:Subject;
	b=jcSonQWVL5EfBwBU89MfyNSdw+CljFTROZPKGHy6V6q9xKDuBGYxrjnuBB6MICQBH
	 Fp9praR0et8suGegCeflYPNmYstx+B5Ul8tI6Pgb2rSM48R3q1ULnT+a01Bi1f4XUd
	 sxNnD2ol3EPzlsEx/JaLQIQ/1pFs0xljz10fb96CTopYA8HvL21YeRUoNfAci131y1
	 +7jAuGEhGQruhJRwS3Wsym9dJI6Z339excKD3M5q3mYPiZOZhAMI4qRv8K7vKBMhaR
	 W8y68zJyI6iGRmKncgF6IMywl+GHJBm0f4MRyRd5QQ3Hvt/KgA8T1ZJnRhGkxSjsLL
	 z0rD+hM/44p7Q==
Date: Sun, 6 Dec 2026 18:37:39 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>, Will Deacon <will@kernel.org>,
	Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>
Subject: [GIT PULL] locking fix
Message-ID: <axWdY4EFzoGvr4Uy@gmail.com>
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

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-urgent-2026-12-06

for you to fetch changes up to 8c85b034ff02a8fa6ec0111c68a049e992ca29ef:

Locking fix:

 - Don't check PI-futex lock_ptr of an unqueued requeue-PI waiter
   (Jiwoo Kim)

 Thanks,

	Ingo

------------------>
Jiwoo Kim (1):
      futex: Don't check lock_ptr of an unqueued requeue-PI waiter


 kernel/futex/requeue.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)
