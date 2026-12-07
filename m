Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656449;
	b=O6EOuLwND1/D1hLICe4L2f40NLDSzSZKiJLdny4AtEENJPVSQtf0bQWwWWmXDIzdvToz
	 36UE63G5WnNnDFBu4OFdrvxJR/amJohjnN8UeJVfpbw+SCg3nEccRlnYjxhyatH9HWz4g
	 HAuDyMyqfbE9N1mXj1DhkHdc74f+We5dKGJPdOvg2CSxkkiD63Cq5xk4BIkrre0j2WebV
	 72MiPYKn0emlUhgj7Wugsf7OlhLr/w/kAO+79djmAP4g9s8lyv09a05bQtgcj8IFozY9E
	 6zzQmj0wpEANnUpKV6rJd+XkI+OI3ICpSZG0f7aC4uxx9z7owVchdYlFlbDJoPJHTCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OdFY541Hbqycq7tPizkWQhSMLJLnbo0EUWCVk5Q8ahM=;
	b=dGowylQ9MurNKJp16SN1HhxnYkFM26v5Be51DN2e+Pg1cOwJjLMa7IFEd5vSSNzWMGy9
	 0qc/ld4tK9q48YLLLQQeaz0DUmBzHxrLjCnBDRcBMwVjp2+vLRGyTT3Sh+8NtkwQVMYcJ
	 KsZXZ5nGal+lGbBWwT/hEd36yN4ZIplPMVCL68494jX7MNzR9LJ4r1JSPro8KepKL0mHL
	 YHEIHrGCgn/51BO3FXAdInd9CfI2AxaLVB7l007ZuYX2mnK+VUDK7F+mk5JyS2bt+HppS
	 HfeY+lbOr/VdR6XAXvD2xNxCA/2XRtT6bAKMI5Lkmh61IT2fg4LJXaywd532jaQCdxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNIqUwvh;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7E9606A68E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD7E9606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNIqUwvh
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so6238626eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656447; x=1797261247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OdFY541Hbqycq7tPizkWQhSMLJLnbo0EUWCVk5Q8ahM=;
        b=BNIqUwvhILQPiAnxI52OW6eecBaIGvLuxgAM5QhV2cl9bC+VKEWGbcQ7KPWLp40mbD
         zjLvdkliVMnyIAJcrX239UZ4q0kXojbhPJNHuEYVjigbgIf+Gvuc5Rf4+Uj/XtEXGM+7
         LtrTMw8i+hnYKB4YdPfM45QPIfTlKsERaWBS25HtWckkymk50dHaPR3DiU2VcY+3qO6n
         ZvaXoPF1XlSW9klQUbl3tRTgkE1qGgumNJ/q/JCFFuQKk/rpoRXp2akyDpOKJIM9bXxn
         p2vYAP38/obarjuHUflpbrw5G7VvGfTkP7cILVbelcN+jj920Yey2XVhJn83qblu+faD
         nDEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656447; x=1797261247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OdFY541Hbqycq7tPizkWQhSMLJLnbo0EUWCVk5Q8ahM=;
        b=kBzLmVu70K79665cnpFhjsN1DoYnBd4x9q3yfvRpNhVuKLZOJ70XXABdsE9C5pCMw+
         iAd5ITpi6T9efQJuTV+lMY21vj83uVQhuS0ajsL/ZDMln5d2j5ehwBOTcwZwMbFwjsy4
         wK2Q/yX9CoYRYuFqw06a4HUmnUBrnDMra/OxuvXmvJDgDSDDVTjmB9S5WVsolDAn3Irv
         Gn9K5ptrkDiX0nu/0ARlEVZPMIjCaQSqPsL6k3lwbwXwH2Cz00E9O+JsnlGgaqw4Biy2
         8bA67wz5tY2eCF20meT64UpKBa2l+jDzZ72yteYlGOqJK/r4Un1cIkS9YGduIUoOzyf9
         a3uQ==
X-Gm-Message-State: AB4q+uHNWKupw9URCvMQOKthZrDcLeb/zBbNhYg59eFPUvE6lCIr7k02
	/PPWOl3+qbY5LiEM1upnVyyyQJUd3dOZlcSIENiEvPNCAM5TFWExG8PCBTFkpw==
X-Gm-Gg: AZFdTZfUuH3L5CHZjz7r7hEaoid0Bm6EQbciWjIDyAUzi4cQ9A9GDEbSvRPFmUugWOH
	W0efYxdeelsaGtYI8gogp44mWEkyyjCEUJzc39m6B5MRM2FofNMagi0OzJMG9bX2BNa+/De3bKb
	760RbgXR4bEVzsHYhlIJbU5bTsYFRHOa+OVnatIp08GRD/xRNzpA9ZzkJ85NwMZQoQ9xpE3F9GB
	pUloKAZlgloxfCZbEf39sq4FyXbwJ9kvEvYqICvY0u8mQkybqY1fWXdVd9EnPCfTQojEFMTYudW
	1fJlBSMzxAADoJgpDgEYrduoyrbjz/0g+J2gitkqbK9VlNP6KVCunoNtsjERXD2iSx5HdHs35Op
	zah/4Lv3Alo50kVfHHEv+7jaPxU1/FI2B2UoC+Qwp+SZeDz5dWHXZ0onsKxVYv8Jhqqi3U1yzQL
	wvuCLMUpTQ9SY3tjdOpcQnVWwp0B8IvKq/Bb4Dg92SBOP9wsvesOgV6MS7uiZCkfTzAG323WGQv
	a4wUGY1OgWAKEYkDRe8wmv5J/qTE+4l9AUPQL51R/a3fXQybFtzT1FSeMT+F7ubz6A1YSMJrnbM
	n0pOi2LuZgbeUt4buAjtAZcJBU7t4xxHTnVhmrqfHoVjf/ukPsLI6GwU3LYDBSRpQHV/m2jLS7U
	Xqa2sf+ZXiAhM
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-387520d057dmr16328822eec.13.1796656446764;
        Mon, 07 Dec 2026 07:14:06 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm45372297eec.23.2026.12.07.07.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:14:06 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Lai Jiangshan <jiangshan.ljs@antgroup.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Peter Xu <peterx@redhat.com>
Subject: [PATCH 0/2] userfaultfd: use one wait queue for faulting tasks
Date: Mon,  7 Dec 2026 23:13:58 +0800
Message-Id: <20261207151400.91251-1-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

Reading a page-fault message moves its wait entry from the unread queue
to a second wait queue. If it is the only waiter, a concurrent waker
can see both queues empty during the move. The wake path uses a sequence
counter to detect this and retry.

The first patch removes the waken flag. Its last reader went away in
f9bf352224d7 ("userfaultfd: simplify fault handling").

The second patch keeps each fault on one wait queue until it is woken
or withdrawn. A separate list tracks unread messages under the same
lock. A reader takes the oldest message off that list and leaves the
wait entry in place. This preserves FIFO delivery and lets the wake path
check a single queue without refile_seq.

Lai Jiangshan (2):
  userfaultfd: remove the unused waken flag
  userfaultfd: keep unread faults on a separate list

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>

 Documentation/admin-guide/mm/userfaultfd.rst |   2 +-
 include/linux/userfaultfd_k.h                |  14 +-
 mm/userfaultfd.c                             | 250 ++++---------------
 3 files changed, 52 insertions(+), 214 deletions(-)

-- 
2.39.5 (Apple Git-154)

