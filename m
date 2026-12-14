Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228937;
	b=p9tlplph7rw1bwOK+pyaVINme2xD87hK96DFkjM3OL5ydqkumdc8LvmnQypL229KBK+f
	 PMsBqJ6WX2nqZWgh4gReS47EdeW1SrG6o/C4jQemgt5/LS0vpnckcYxzPWshmapqquRte
	 58ETcBQodRkirFUUGvVltkXGjzRJKT4OkIcX1wZs0AptVRC5oB5Vuhy/Jb12GLYBndTJM
	 WaA8G90YNFwD9OMCQoWnMTPI2P6Y3Hl+eqMIPbwEs1EF9Ll/Q6gUrwgmrCoS2E6gWDxRg
	 3c851N0XlF+W5tl/HZF+lzirxATLGRKAJcS8nU0WLoGQnyzy6FItZEa3lAu8Pd8RG4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UmYhDR6/kNd7ee9ZwcF7A5Of9hfYuP/W9L5LBHoDh+E=;
	b=wfavdh6a1T/jAwwq6GKkLgDigiR14EQG+OXpXTsLtV3lfh6mJCC/WAv7xbup8so5WGHq
	 ZkmUBNngNj8HPAqRIlCaZF2bJ04v3lgWvk43FDN3prqaDP30sLKak3RyRsTTrRL9CKMIG
	 F/MyiRptfgHy6EjpXu2S9Gmt6oVd20hwvCereon7LRIibj6dTEofyzQyG9PrdCamEeP3K
	 vIlSQ/mIQ+VUQNHO4knUEzrfHB7PRbSCfBeG0Y1w6XbQMV6baVhLWteVS2EhpxRfnOJho
	 QYWpwv75aqtMufA7f0ckXG0/t7Vajh9HmHWWUpuQF6jMl5tkgoF6rQOaLHTAb5AXymQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0+BwgSJ;
	arc=none smtp.remote-ip=74.125.82.196
Received: from mail-dy1-f196.google.com (mail-dy1-f196.google.com [74.125.82.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBF4606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CBF4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0+BwgSJ
Received: by mail-dy1-f196.google.com with SMTP id 5a478bee46e88-386c336eab8so2895969eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797228937; x=1797833737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UmYhDR6/kNd7ee9ZwcF7A5Of9hfYuP/W9L5LBHoDh+E=;
        b=p0+BwgSJ4aApk8Rt8cqGUnPcbBFrLwQY+HFVOz2asZb6168lEV//x9koSti4PRITkN
         EEz2NNvX0MYyaILYrItRKcvikSoiK9VmdIS/ABreJxRSGtNg0Hx5ka8kUw0XX4BDA3EB
         6HOgNEJnMPqOM2+vnTBxLc7Knkmyk4iXii4e9nD2tK8Uazq2eJ6c273GxhUyNf/eVhBw
         Ike/2AXGt4uKbxlmMCG49dwDB8f7nkE80bsZYojc1nGknVNGzBlEHOAUPLGC2mfb+lA0
         b3sdzos02iCUx3Hu+JqIq0NmBg37T0QQG2HP7rV2R01u0aqgzRNO1SdMf8KlTMF7eZoJ
         VVng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228937; x=1797833737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UmYhDR6/kNd7ee9ZwcF7A5Of9hfYuP/W9L5LBHoDh+E=;
        b=X3sG9A9g3J6pBQ8+5KCghlGhkOwuzl4BRU91kUGniAqyeUZK9Mqg7VYRw8LPHwTtxX
         9afLcC13ua6tcCcaj1ASW1IGYyQnq/UkXe+oImyK5NbevntLdk+NIFSviNp16G3F5r/J
         jEIa94/H9gWGbhucLo0kBB7KqDkC0EOc/fNIVG7BEcDiWMniBnjF5j3619vd1OHVm6YD
         DlL8alJs0HXj/dK1qpmJVW0Y1zgNf9nv+iCqk5MOCXZIj7gSE/Ews6+43bc5HBvuBxE6
         C1KWGVsxFOFF4ToWL8q+BZ/d9JI5Q0cuDSLOo4eksu/iKwSywfvFB93PZBODdAomCt+j
         63lA==
X-Forwarded-Encrypted: i=1; AL+hErH8QrbDvUVSpZWWu4t04vFzKA2Li5TXbsAISeLQylHF50KPoP5zLX61ca7fmM1atG5ear6UHMNiYcwWGwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnEw2DFV95uIVHnK9q9CtY0WUBgO+wc2isbRa71l/YPFDPlX6z
	9NmeGGflPXDg3rz5C+VxTNTgISRySoSneIwYvovblJ8CjDJpumEJU+XN
X-Gm-Gg: AZFdTZcBPoYO35W1CIouq1hh5xEHduBGsJKxo+RhWgWO7V2YICBxoBelPx0LTxS+CmN
	ASSpCOSt3z++zLVeNiOgr76dZb1iSuBfhc/RqvMej1wM0GwUSXo8TBesloazxHHf53KaDzVOZ+4
	dpLJt9pn/6HYHtiVkqHSAQAE+NQTfdKfj7EcB6sIi10qF0/nTiX5tviMKy72KEAgDklCJ1ulBjw
	Wa/jdW1ibjFsdfp2HUVn/vLV5tom7nXMt/Q61f5snneCjQ2m3kLwhl3jyBQnrvyPhbNjB+seibq
	T5q9nH/Krs6RPo2KFqW2U7QgKG5tDr29K5GGdhsTOI5kTaWPrNOANnW/dsGgosJ4o6oC/VzVZW2
	U897w8ITsUdgqK1BWfMsIWptys33xhSaxj+Eij826ZbwZ/JwfwQKf+cvY2iGwAosGq/yPF93GOE
	+QMusUhM1/I+lfsy25DBfpSQ8rgnBFqOdEqnV6fxV3ub37QMCwJECxw8S269BC6tYwd14BCH61t
	Ex3j3g1qiY9UXac+xHS/gLwq/bVk6rLtBWlHM3g15quIb4xw32DMCN9ufiwQiyvzOWdBjzRsYwN
	ZFi6taQO7qf9X48I9XHT0tUnQ+Zpa5RhFh+/XWZJkHO6bwZQameRHtRaDvpQSobyMi0EeM/0fRa
	Q57N1ijFRdAfXOvct3OSzWHWkGa/oS9Nv0h4IdA==
X-Received: by 2002:a05:693c:65d6:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-389f48f7ed3mr6137162eec.15.1797228936575;
        Sun, 13 Dec 2026 22:15:36 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm29174687eec.19.2026.12.13.22.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:15:36 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Jann Horn <jannh@google.com>,
	Alexey Dobriyan <adobriyan@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Paul Moore <paul@paul-moore.com>,
	Chen Linxuan <me@black-desk.cn>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	criu@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH v2 1/2] proc: restrict access to /proc/<pid>/timers
Date: Mon, 14 Dec 2026 06:15:24 +0000
Message-ID: <20261214061525.98810-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214061525.98810-1-dennylin0707@gmail.com>
References: <20261214061525.98810-1-dennylin0707@gmail.com>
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

/proc/<pid>/timers is mode 0444. For each POSIX timer of the task it
prints the sigev_value as a raw pointer.

glibc passes a pointer to a struct it allocated with malloc() as the
sigev_value of a SIGEV_THREAD timer. So any user can read heap addresses
of tasks that belong to other users. The heap is also shown in
/proc/<pid>/maps, but that file can only be read after a ptrace access
check.

Commit ba3edf1f770e ("proc: show si_ptr in /proc/<pid>/timers without
hashing") already asked whether the file should be readable by
everybody.

Make it readable by the owner of the task only.

Fixes: 57b8015e07a7 ("posix-timers: Show sigevent info in proc file")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Tested-by: Alexander Mikhalitsyn <alex@amutable.com>
---
 fs/proc/base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index dc3c58478116..91cf64730b15 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -3555,7 +3555,7 @@ static const struct pid_entry tgid_base_stuff[] = {
 	REG("setgroups",  S_IRUGO|S_IWUSR, proc_setgroups_operations),
 #endif
 #if defined(CONFIG_CHECKPOINT_RESTORE) && defined(CONFIG_POSIX_TIMERS)
-	REG("timers",	  S_IRUGO, proc_timers_operations),
+	REG("timers",	  S_IRUSR, proc_timers_operations),
 #endif
 	REG("timerslack_ns", S_IRUGO|S_IWUGO, proc_pid_set_timerslack_ns_operations),
 #ifdef CONFIG_LIVEPATCH
-- 
2.43.0

