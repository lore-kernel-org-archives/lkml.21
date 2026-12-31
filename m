Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798757397;
	b=h3po7kUGD6Xo23H2QJgWI2YVGNc2izX1mfGr4XjiAxkhM9hdt/amiXnH1sxUya4X6BmC
	 FkhJ5sczA/IT9pl7JzllrFtdC4vJFhJ+2E7AvRY0GzQHWLswhiRA4eMzc4G+4B5o+Lzjg
	 TLtS/BbwG4E/Vh8nSp1515xDwnQ9UZbWaB3tAGzQ9YdLeE2+pVxkYunsEfbgjwAPPvchp
	 Wn9fMkf7ch4gCBvPTBzEkcWdQ+kqQAchySqnlAGqJSBjuPmTVuoxKIyPE9LGfi0BPUzpS
	 u2Mf/JisR+q159/zy7eB93fxidIFegulO71LC+1TU1f9lIIbpWcOoLorHXvkV6nuv+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798757397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NFA6OXp+8wP/KatNUfAmdENwc9GuFRWufGB2mFIRpDI=;
	b=CN28FGI/DLnfTt40dQjerumghnao5LCs0XmC+phYGQGo6VsWUWbflqgZuLaQOK2zuroY
	 bZX+lZ3WBx9hSXyW5VXXBqmgoDHABR4ZbuQF3FzCud602vEvRbhCkAHLzJ3tv8TFyS3iZ
	 81ZWhKVO4tb8AgVdotNav9awhwP0jgQ9eoJCaxvvaYthL18snLoU9FGBMjjufXVD0vX6R
	 R4uQBxfWy0+58wOPs3KGBFRDTeumS1/8q7OIb3OwW6yQR0nNAgaAusNQMP7/kKbs21kKf
	 kmAHPhsga2giR9zwzKOUdIR5ARiEWXd0RcHT9kPjqml6DwTfbkjWNOapC1oOdB9r3rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAVpC9M4;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C35606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 22:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C35606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAVpC9M4
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso32646825e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798757396; x=1799362196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NFA6OXp+8wP/KatNUfAmdENwc9GuFRWufGB2mFIRpDI=;
        b=DAVpC9M4n8Z6ddOuCclP7R3/79a2RibqQwE3cAZiezje7HiUURSX1z/X0/Ctvfj+tw
         EzYXohx15J+NFHnnNR6pyaepP9H88QWjCbsoyuXMkONyWJT4rnkpQi827nZ9ZKHAi24J
         qefluPc2YMX9ZCBTcvIzbho1bvQQMVnYEp/S8bwk9T8FmmkO8hHhmK+eiGuzptEY78SJ
         jDZ9j6g8C4mFrR/MWkQ19+r4sXcS1LtnnrU4EK+eE6sTQCGp1jZWoJ2W47rp2M6MtwDy
         2yAKxus1QnWCwYa9i8hadxDpSLKCyfGCMzr9dLduq4xXxjNLHR1DgSG1LCI+M+//SYDu
         joCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798757396; x=1799362196;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NFA6OXp+8wP/KatNUfAmdENwc9GuFRWufGB2mFIRpDI=;
        b=s1rJyQJ/FnGWtlkvr9zOWtEgn+xyXrdgWzisfNgrESar78FM5L4Lk+MfPSeLtw3o2k
         0mbXHGjmCiyV2ypTMlyrU0IBAvAAXbGhMOCRVhWIbSL7+kVSPJa44JGbL9RCVZpGYDM2
         8jHfaSkq+wn8MXwdq1jnKQOQx2UzP/rJd+neUQs+kRtq3xfgir6qDJdzLmB+CU/WO9aC
         ZzxUGIiD1Tvt3HtFSMS26Vk1WBka8YSL2conVBPosICB8VqUQZaNyRrQEWpmVuODLNIO
         pPTcNVUY0w0eGYsUDBQdFLxcEXzn3s+OSOsgO0FKWMufSwVTjjeXyeNVQgBoRg2h7J3Z
         Hu4g==
X-Forwarded-Encrypted: i=1; AL+hErHootedLMRjhZC0KNqLAcUAiyZUIWB+1HxLALVxuIo01fgGKjHzT1K6i6g5VYYCp73So/xprL/qoWqiqgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV2w77K6qWyrOlNeJdl+G3iscdkdW0xyR/bCl7iKrosWSR9wwC
	ifCnpWRhLdEVZXSD8Emyfn513doGM7Q3cTkluRzqjjftFUyAw9HyCzaG
X-Gm-Gg: AZFdTZcaxeXx2seFqDiLQa/plnAyBQpPL2ClNCAY6s2WAcV+Xfsfmv9jEZyRKgKuaGa
	BwKu1or//8jLi+RFQ5IMsc2dCGwCSPM+iGCdE+HcrZo+RsqQvXg68Zb2ToK6Bo4VKsOJfn5Zja7
	pKULjewl84nYXK1ggyYr0C+Ma+twxCzIpDB1QhbSA01cSVItXIDdm7vLVLoIISl+m2r2+g0pQhZ
	zPkoTSrnvRBr9gzBmihFSgzdk2RyeICioNlg6ZFas6MiJrBL2kX7NenVE5x9R0qMDRyKxQRrFUg
	OojMnZZ8JaNsYrtBKN6pVtQ85Gq9GSgErFTONhqzST5b85oXhNEIjW07MnAVzgbPdq1ZQkqlAPF
	mVuh8tDsTW8iZ8Zo4u2ibF6SoKUjt4jqvh3TvwAdMU/eGPKxzF4g02wWYD4byePD0eUlEfm6TrY
	n99bRGPRCo48hIMhWo5NG6kK1pnJrAbp9uE8sqgRQORDy3G9QEH3gWUV6ZuLgfqj55yW60zgVfP
	kIoM3em+ja4vMswm6h7KAJZ6oJc/0U6PfCkCc//SIlMyusqag9+SSxOKcgdbgtaRLB1T+Kn4s4Y
	oltkRGd/CJGqyruSecHZL6dQ71GGvIF5vHL83BscZHw/mhnWELLnvT6bIg==
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr422016345e9.30.1798757395536;
        Thu, 31 Dec 2026 14:49:55 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:1e3b:27be:62ed:3fed])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm629475055e9.2.2026.12.31.14.49.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:49:55 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+c623550646f9be657bbb@syzkaller.appspotmail.com
Subject: Re: [PATCH] block: keep bio slab caches after their last bio_set exits
Date: Thu, 31 Dec 2026 23:47:47 +0100
Message-ID: <20261231224931.23482-1-linuxsatellite@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-feat-bio-slab-keep-v1-1-5d257a3c8753@linux.dev>
References: <20261214-feat-bio-slab-keep-v1-1-5d257a3c8753@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Qiliang,

besides the speed-up, this patch also fixes a lockdep report from syzbot:

  possible deadlock in mpol_rebind_mm
  https://syzkaller.appspot.com/bug?extid=c623550646f9be657bbb

bio_put_slab() calls kmem_cache_destroy(), which takes cpu_hotplug_lock,
with bio_slab_lock held. blk_crypto_fallback_init() takes bio_slab_lock
below the ext4 and fscrypt locks, and cpuset closes the cycle:

  cpuset_mutex -> mmap_lock -> vm_lock -> mapping.invalidate_lock ->
  s_writepages_rwsem -> mk_sem -> tfms_init_lock -> bio_slab_lock ->
  cpu_hotplug_lock -> cpuset_mutex

I tested on f69035c81d74 with syzbot's config (built with gcc) in QEMU:

  without the patch: splat in 3 of 3 runs
  with the patch:    no splat in 3 of 3 runs

In /proc/lockdep, the bio_slab_lock -> cpu_hotplug_lock dependency is gone
with the patch, while the other eight are still recorded.

syzbot's C reproducer did not trigger the report in my VM as is. I had to
add an fsync() before the posix_fadvise() and madvise(MADV_RANDOM) before
the read from the mapping. Without readahead, the fault takes
invalidate_lock while still holding the VMA lock.

One path is left: create_bio_slab() still calls kmem_cache_destroy() under
bio_slab_lock when xa_store() fails. That needs an allocation failure, and
I only found it by reading the code.

If you send a v2, it may be worth mentioning the deadlock and adding:

Reported-by: syzbot+c623550646f9be657bbb@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c623550646f9be657bbb

Tested-by: Björn Bärtschi <linuxsatellite@gmail.com>

I used an AI assistant (Claude) for the analysis and the test setup.

Thanks,
Björn
