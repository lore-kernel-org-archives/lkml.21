Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828002;
	b=ld9+tphg6o3tltGRks9fo4ZygRWDhhaOHLVcXLUb9Ly4Xi/TdPui4tVyuFvc2tegxufk
	 Ae0HTPci4UKGUV0NCBltNHuzxr7Nilrf4AyHXwaXoryUkVLOXcotp+qu1VKvwmnfPN5XX
	 Fds4QnhsxYwXNbxA2BidXDi9bcoxGQ8QXxk7CcKa2AdpCQOT++jwJmiggfTfhhbB6z4gd
	 kvWcywtj5LZN8mGAX7rYrH5K0NY5yfWPOSs4sFWq76CNDOJc4p+5gojACyZ/tibaimMrI
	 1MjU0yoR/YlqEIHgJzulxgbtc6pHySeRx+aLmCi5vkt0Yu8K8igh1UvksBOOd45RACg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PkykBZSXXKnA9cvCw2WrCpTCRO0HX6rDFuPkc6J9a3c=;
	b=giNTRGjq5YdBwuH9jy2CwQImthIfUa3wf7CvSIoA0bt/nm5YTblUFgmN1ZbVlaFEP+a3
	 TMQvDC8rFR9BRSUCZpQXskJJBNonsPyTb2oduosdEeNVvBJ0LaJ7I1VZlaYxQF8JzRIGC
	 LtiJbhtPk4RoGNJyZV2QWIQGjfuIq5wik2B5ryPSNzUKwKFgE9DX6UGPhnFhnGyldgZ6N
	 f4DPmT+uXGitSuz8lOuTWHyY6KCs2/UlQJGyF/Ync889BbkmBeuOB+FYRPJ+LLcU5PF/Z
	 /zH2vSqWA7wrwmxEkiBt8vfhFSuDpsjgFUwMTxpYTG4jxhcLnluVBrP6zZG8eeJlLMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="c/VzUgUj";
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503A3606A692
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 503A3606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c/VzUgUj
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso1124231a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796828000; x=1797432800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PkykBZSXXKnA9cvCw2WrCpTCRO0HX6rDFuPkc6J9a3c=;
        b=c/VzUgUjo+N+fzaT34EdnMv9xLj+mAn92Gt7bKNgug8YlawypnnzgdhJfhIAfdY05A
         eDhMYrC6mKXtMUslft8SOp8xNPkRmIFASCYFmPcupPf1Dp3/yD7LEuWJkE00uNblskBI
         9PwM+zB2L5unn0TG8YZG6E9e9pPaGw5MJPj81tdamkmz5QD3Umfrq9XGLBJKjaPaPG/Y
         dgMNeY0hIxDzzKxIs0oF7QwEHbWxaxLzSIKwk2sJF66Rsfp+IMzznLbs/5VDHTp+7o63
         Ihu1Wm5Eznldb/7Sq1bE/fixT+gbtRGSDltVCGONTjO6PdgN1OHTGVTgfm7Pf2eX0C4j
         vaww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828000; x=1797432800;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PkykBZSXXKnA9cvCw2WrCpTCRO0HX6rDFuPkc6J9a3c=;
        b=Cu11BYx6srxajWWJRabbmZsF6/gU6/ZXMvOESoPt4ZGtwvZpYkeb6K95bvrcPTu0ul
         Ho7Nl/iuefzuwW9viDQTtqsAz+t3hVpavPuN/Z3P3FWuxYaCSmkqT96fS6bAtySv2W7x
         UvtZmL1EDcKra59+OtnkAfCkGpRDFV59AU1Q+yMJZvCVMewWPcWQ5dFOyje/3Z/aarZu
         eCFzV/kiCo81GDWoCo0+wJtOnCcfv0FcMDotlI/cOl1CjrDHOWY4Xa1+TBToxz8xph+k
         TwqjdDALbEZcfXPDfdpE1OOLpzaFkksLuFVE187R495T0X94iPtOyN6jAlN7KnW4icQa
         ZW3w==
X-Forwarded-Encrypted: i=1; AL+hErHUtZfCN8G3zcrNXo0aj0H6iQgLpqzP0O7iEN/fsbYKcltWNp0e4rhoeXtfpqEylzj0v7EhcmZhx+KE7E8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmxwOfd0Ymbb/Kga8/aUhgtB2KHBf5v7VuvmrbuQszM61BUmrL
	o2NMc61lLkc0RRCIxvqQrusBqzJaUdIPjptIND9T/m03rTYv5XR7Hg96uquv+cJzka1mQ2wHoJB
	v9ua2KmgY
X-Gm-Gg: AZFdTZddWWmpvcPWUFpPkOFbUWkQXybyw9KdIopBHxtwA23HFOEh89o6I/KOWbfmyzQ
	SmaNmGZC9gO4JSmmyoHDVfM7s/gZIkxPZZ6KxPL0epY4dvzeNOEagvW3vW1dqWGG5mmDtYfcKlE
	xKUON0BtjX7empvCZS46GVcyGiucLZ95niS7nfloNG/RgKW4PzUEOdK59rLgkIBvzjrtwV1g1iE
	kL03kvJm6xg6i8RyLdCzrOklJJlm8lhxwA4YJcH+0ua+6Mmg6wlLSl4bvnmSa4zx55r5ZVtAJUU
	Qw5mWPW/CR7M0x+tNWelUJCuViNNgbZwCk37mPkbD0Y9utyN64PC9ETPFEEqdYqk8BvSzdC8wai
	v6QoChljhVabaCER6UR4FPqp1nx2lOjN9X3qAiFedzBPsgVZtYFgpoPG9LF/J/CnmBOIFzU5UW4
	5kO8Ep39TjdxeqF82kLKt4cP35n4tzoAtW8+lQi/PtioWTF+OuFp/bY9gFyUBSoXyEUKLhNUjPt
	L9X3j1aRiN2tmmthj/5TP3MvyVESnY+F8cVUNo1LVLUBIP5Eia4KfPise+dZIbokZiLC8n8b9aT
	4ydMoQ8tCWLK0OfjuOL+V4puFtKja4t96+Zm6IaBiSHQcAEFQC1WhIdusPU0Hqn6UmLzXESwj1y
	2AMU=
X-Received: by 2002:a05:6402:234c:b0:6b7:182c:5d4e with SMTP id 4fb4d7f45d1cf-6be5d678f62mr1841086a12.5.1796827999622;
        Wed, 09 Dec 2026 06:53:19 -0800 (PST)
Received: from alex-t14g7.localdomain (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e25416sm780299a12.1.2026.12.09.06.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:18 -0800 (PST)
From: Alexander Mikhalitsyn <alex@amutable.com>
To: brauner@kernel.org
Cc: josef@toxicpanda.com,
	stgraber@stgraber.org,
	linux-fsdevel@vger.kernel.org,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Seth Forshee <sforshee@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Shuah Khan <shuah@kernel.org>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	Serge Hallyn <serge@hallyn.com>,
	Natasha Klaus <natalie.klaus@runtimeverification.com>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 0/3] A few user namespace/idmapping fixes
Date: Wed,  9 Dec 2026 15:52:00 +0100
Message-ID: <20261209145227.114323-1-alex@amutable.com>
X-Mailer: git-send-email 2.47.3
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

Dear friends,

In this small patchset I suggest 2 sanity fixes to make sure that we
prevent objects belonging to the user namespace from being owned by
foreign IDs (i.e UID/GID which are not mapped to the user namespace).

Examples of this principle include:
- user namespaces themselves (when user namespace is created we do
                              k{u,g}id_has_mapping() against ns->parent),
- all filesystems (in generic VFS code we have sanity checks failing
		   with EOVERFLOW if uid/gid is not representable in
		   sb->s_user_ns).

Kind regards,
Alex

Alexander Mikhalitsyn (3):
  ipc: refuse ids unmapped in the IPC namespace's user namespace
  fs: refuse IDs unmapped in the filesystem's user namespace on setattr
  selftests/namespaces: add tests for IDs unmapped in the owning user
    namespace

 include/linux/mnt_idmapping.h                 |  16 +-
 ipc/msg.c                                     |   2 +-
 ipc/sem.c                                     |   2 +-
 ipc/shm.c                                     |   2 +-
 ipc/util.c                                    |  35 +-
 ipc/util.h                                    |   3 +-
 tools/testing/selftests/namespaces/.gitignore |   1 +
 tools/testing/selftests/namespaces/Makefile   |   3 +-
 .../selftests/namespaces/unmapped_ids_test.c  | 332 ++++++++++++++++++
 9 files changed, 382 insertions(+), 14 deletions(-)
 create mode 100644 tools/testing/selftests/namespaces/unmapped_ids_test.c

-- 
2.47.3

