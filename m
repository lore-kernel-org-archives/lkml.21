Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896247;
	b=Bq47KZb5kPdXnkIr8xKQbZc0Gsnt2sXAeCvZTTgZJFD85ebVTG7FNBZb1+j6v5R6VYiD
	 IRGZAqwnLVp0VfEzFgqCRmKrwqDtVizpchxskGW6Rcw2QuSmAl/dvKq+5arpTdC+daDOO
	 pnJVzUcnGpwKsiZWRGmJNEWixb1jiXkUnUZKK1yUXi3TL9GAU7OUnCheTNlnz0XQH+INm
	 n3ClmOtppO4OrDgLnB1ysB4kuT3lnaJFouqqjniSG8WSfveJyVEMJ2NWhyAs8M6wnkkKU
	 wLDbVoilqba8Wuo8WVJrEf2mS8D59648bZ9mGoI+WV99j5bgUKlGWbSJ+IhYgtkjKkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vHxc1bSbbY46JhitdZwVhFByr/VXgKj5/t/jQtZrcgY=;
	b=cUfAbuI2TUfGsqNx1CeBU2/8d3ZtntM0CZ6oxfx9PKRwC/szHlqIcoo4eWOquALFVw2u
	 idsEEm1dKNIfTtMeprKWGB2BKEy9zzAKt078wAcmU2SFUSz4ckzmDOdrW/+T+DVwS8i41
	 7GLlimA8jeANdNNrtIGWAiybgw4YFh9/7XLsjiyrZ4TPbRA6rFO3akoEk6uY9BNc6q+LF
	 /vF8q0NRjj+9GOEr5PBktVF9o/ayUZ8onyvkTc65XXmwRC3VNJjOfPZUEvdVkCRkMafPu
	 8M6owqsfp7l8zcV2E/7O1O9kd9wIYi3sJeiCw675LJp7eMx0x+OqThnZDoXkc1RiD9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vu1l3jem;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2087606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2087606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vu1l3jem
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so3786625a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 05:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896246; x=1799501046; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vHxc1bSbbY46JhitdZwVhFByr/VXgKj5/t/jQtZrcgY=;
        b=vu1l3jemx0iiM26eWngn9BzzxXFp6FNpAVWTAap4Hcq6FgrfYSTGsn4pWJic7y/FFS
         Df/hUEvPAk4QHHWnyJbYYcpBFxbBy5YrkjKzlq4+Tu96hTpm3VGYS3mS+JEwknCRMDFc
         HQa2AYfjZn/q2bTE8t+JQuKIhGYOfvIMda07gQtXXtdBvYbR9J21RYs5+Cclm3TKeFpq
         5rx9oEcSKviQSxXiC2ZfuksXzE24MKyZhZBf6T1E0ghoTZlNp9DaTzgaWzHBs33q1zsG
         xtEkffdXojSDnk6g2SKpf21feq+BgMd07rnFYqitWdViPPknRTm6woO5rCSGZFkdglze
         VSzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896246; x=1799501046;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vHxc1bSbbY46JhitdZwVhFByr/VXgKj5/t/jQtZrcgY=;
        b=XPOcmC98VVcwQpt3fKdFCztEuE+AFeKGGP713G0FGgrCNHhfDQcqzx6Km76fI9vdim
         Ezzxv+Nj2ePpf4O+BlM4UkIaWuxqIEamyhngt3gOie0IcI1Eb9wfk+XxchSRUZRwucwu
         L1AmopqIyQ0zgfsXK9JBP5VnN4XnQjlOSt7qL8KgaOc7TQEkKW7NCO7n9yIE7iiePP8O
         2Yhnx9UPe81f1UUl/yhsZ2jb67ZbfrW+Vfq6PvVSYjZ+N70gr4O79ipJyiVJg2Ch2Raq
         7uN5olJTbnejNSX1EsyCat/Mfan0vrznstFHDLFkz46qFdDtBovwenpUDsCPMywtlFdD
         D4ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHNQmBfl+dPK8FIoBU2VwCMJYUSPz+k/3hVw472IdGEwBbxkkJUoFDKNrnKBFlCa4tVl6zz2X/K8NeT3Tc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsVcLvBqGZurT7XnrEc2ax6cTBsLxouh0K/AQFhRpj0OYtNFfH
	fpMHtJWNpYZ4VlWB+0WCtE/XSSca7bW157uMq8UJVYq7oxMkFhdA5aJd
X-Gm-Gg: AZFdTZdAM71Es+CcM5dFqR+O4ZSdzUjTGeoBxTip8HG4CQepQjtLsr4Bx6jGamlfpNK
	eTAnPHVYFaUrzCV1j4UyaDiRZ4WA7jGEsyy+tEg0TXi8ONgHjOGbtxyi/MrBfyvplY2oy8jWxBy
	VdCQIrkS4xvRrbaO8RqkEynT0oCAJ0D7PchO6Tsb4rrAq6c2YBb/iDcG4FpVmnqB0FYwfaWwLg/
	zKejZAxEe/OMWqy/NXJKoO8YUpvsxyA85SVM6TsChrT6LaUnnHyPPd+uD+NABJ6bfX4Qu1DPcLm
	l30iLHBsBUVOycwtJ8EoNNLT74s9CNUEZLty/VHoO9k1KVsY8yuXEO8EQmbv/qv/5GPcdYOQiNY
	Z4QcW51u3SMlQ3D7sw1sHhRV1RlGZAtChzonulaMKhmQLzYhFBdfOslEetTTQ/KLNSBisLn5lbA
	WZoV4V7NH+wSKlhj9OtPu6UO/eL0IvU4Ks1hyjS+lUkb/UMo23hyiPAHupiCBbUP20T1c9OBi5q
	e+RYb4sv6MIXwb4JilC7mRYky1no8jQPrpoIZKoE5DYogj8jZKksiME/UdEUcoicshZZB7J4aYZ
	n2Fw5NLmxLqSSWQWFgtg9K8PQtx5fVY0kTSj277/ycvLTMePqJSNZu4ZPgwJYsyWydcG
X-Received: by 2002:a17:90b:384d:b0:3b7:e55b:c579 with SMTP id 98e67ed59e1d1-3bbbbbce3d8mr25401800a91.63.1798896246117;
        Sat, 02 Jan 2027 05:24:06 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm68065061a91.5.2027.01.02.05.24.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:24:05 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 02 Jan 2027 22:23:03 +0900
Subject: [PATCH 5/5] drm/sched: Document the rules for reading entity->rq
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-drm-sched-rq-v1-5-b38c5ba4db6c@gmail.com>
References: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
In-Reply-To: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Nayan Deshmukh <nayan26deshmukh@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 amd-gfx@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

The previous patches cleaned up the places in drm-sched that read
entity->rq without the lock. The only lockless read left is the one in
drm_sched_entity_wakeup(), and rq does not change at that point.

Document when rq changes and when it can be read without the lock, and
remove the FIXME.

This series only covers drm-sched itself. amdgpu also reads entity->rq
directly, which needs a separate review, so narrow the TODO down to that
and keep it.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 Documentation/gpu/todo.rst  | 15 ++++++---------
 include/drm/gpu_scheduler.h | 15 ++++++++++-----
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/Documentation/gpu/todo.rst b/Documentation/gpu/todo.rst
index a908e7dd8c76..6701ef8d8479 100644
--- a/Documentation/gpu/todo.rst
+++ b/Documentation/gpu/todo.rst
@@ -910,15 +910,12 @@ Contact: Christian König <christian.koenig@amd.com>
 
 Level: Advanced
 
-Add locking for runqueues
--------------------------
-
-There is an old FIXME by Sima in include/drm/gpu_scheduler.h. It details that
-struct drm_sched_rq is read at many places without any locks, not even with a
-READ_ONCE. At XDC 2025 no one could really tell why that is the case, whether
-locks are needed and whether they could be added. (But for real, that should
-probably be locked!). Check whether it's possible to add locks everywhere, and
-do so if yes.
+Check whether amdgpu needs locking when reading entity->rq
+----------------------------------------------------------
+
+drm-sched itself has been cleaned up (see the description of @rq in struct
+drm_sched_entity), but amdgpu still reads entity->rq directly in some places.
+Determine whether each of them needs the lock, and clean them up accordingly.
 
 Contact: Philipp Stanner <phasta@kernel.org>
 
diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
index ce9cc5de91fd..e62adeebbabe 100644
--- a/include/drm/gpu_scheduler.h
+++ b/include/drm/gpu_scheduler.h
@@ -107,15 +107,20 @@ struct drm_sched_entity {
 	/**
 	 * @rq:
 	 *
-	 * Runqueue on which this entity is currently scheduled.
+	 * Runqueue this entity currently belongs to. Protected by @lock.
+	 *
+	 * The lock is needed because @rq can change when a new job is armed
+	 * while the entity has no jobs left, i.e. the queue is empty and the
+	 * last popped job has finished.
+	 *
+	 * Conversely, @rq can be read without the lock as long as it is
+	 * guaranteed that the queue still has a job or that the last popped
+	 * job has not finished. For example, drm_sched_entity_wakeup() reads
+	 * it while the queue still has a job.
 	 *
 	 * When handling an armed job, read the scheduler from
 	 * &drm_sched_job.sched instead of going through @rq. It does not
 	 * change after the job is armed, so no lock is needed.
-	 *
-	 * FIXME: Locking is very unclear for this. Writers are protected by
-	 * @lock, but readers are generally lockless and seem to just race with
-	 * not even a READ_ONCE.
 	 */
 	struct drm_sched_rq		*rq;
 

-- 
2.43.0

