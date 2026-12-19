Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692785;
	b=o6FE2Wyi+kLQVV+uUU3jZROTmS8Zg59uvd1OGuDIyJAzBnXrk9HN3KhBgZ8AT02boLTq
	 0AIPLR3VFRzm0C7fWExOUarn5RA+4jlpEcPHDJS2JHzi7+5T+GgICO0QRJY3x8Nmr0kF7
	 P5Ln3tMrjEe7GWbVJ4vLa38ej7Y7ogc9f6uioVmTEA96ckvBdXmqSUGsEuvIsXzfiWvzw
	 LD+3b/3P6aGxQnnYeNSFxRvX2JJ3+CDKUyQxmwUQu2js97olsYN28g0UGldJMIny91DI4
	 CkjbYMtMuimI8uFG7NcWQac61+DAn8R/FJ1OBTgpP8KtzltwIylQ/OQbpLse691aqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=SGWunzKUTUOJtGajaxXaleA+GgKe2ChRpFWsxcUhBO8=;
	b=RehdiubLVIwUNhTMw81d5LmIGPQubKxmeX9IIFBoRWr14j9HjX9Rm4n5S7z7Rqw58WvI
	 w7xReKLYJpQXFKUokWAcxuZH0PaRmsDxcCRp5VFtj0DCV3dOxHLre7fniAqNC5Uj8k0Es
	 YpTe03S5E7Q+EY4mdyUb45iRTcLjbt8YkSY0+P/ccYtazMRg9o1BU3FpQEiaj5rVPAtTp
	 6qNfXc7M9KrHsHBtlWyHHF+yzAT/vPHN+tYC/8ES9cAHx4X5Ohs1GZ6o4zyJ86wvTjN7I
	 G4YmQnO+ddmoIEm2jICCK5nCpJzj1ZlNXcN01+ByMHAM4VID8PgZbWDZXfteUxKmftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxkjKV0w;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30307606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30307606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxkjKV0w
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so25118935e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797692783; x=1798297583; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SGWunzKUTUOJtGajaxXaleA+GgKe2ChRpFWsxcUhBO8=;
        b=mxkjKV0wV8xdLtw6ajW9Q12nRrZOfl8Y7L6UPL94qz8IUCmdLcjIrAL9aRQAfPThk6
         4Anu+RdccvzYZTq4tafQrjthxdqcZ9p76IBjPkh4qQYYRkjauJk7lsnUiT7r8F1e89oq
         dOJqrH7O1cz0hbBTB61TRszqz3qHXgM1QYUFlx3FrBOVwX8whBGqO77OopLQtn3NHjo+
         wVbbDDErC8jdHSFvXgTkN+UlUCquvo+lPj+6rb2v1FCC0rAJphhy2CBSbov6knqiclnJ
         hKPlUA3CUOf+OOgpcAe6xTwMoTLcf3HPgct7zbI1o/V9hBbI7dgb54FViq/xN6EJSngv
         BlMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797692783; x=1798297583;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SGWunzKUTUOJtGajaxXaleA+GgKe2ChRpFWsxcUhBO8=;
        b=yAn5mxhMJPrjYnzm1RxYNcf4HRmyvHykyPRpW+TmNsN+xix5E10bdy7nKz1eIdFfms
         rRQCAMWFYzJb2kTTUYScLXNeTXGvR5yVXJBcBoh6g1mjuT01Py4dBPzaJSDP7i3zSZTJ
         /HR7KkdN4C0LJQK636CcYzhXBP8Ar+56B4GatcinE4pGo1D1DddI7kVSYnFqz263Cvth
         XZ/rHhxIGHeps4ctZPkZLN2MKz+UkvMd1ozRYarA263kRswy1q7AKjd8Vvrz31tusJTY
         mrKypWYo1VknZKQzte4J7Rs1W9xsMMeFuiIl4FT/0xLZvCIC668YfO6kzKhvQf9PUFsE
         5q/g==
X-Forwarded-Encrypted: i=1; AL+hErH4EP3OdFv8PBjWzfGFtDHuMJ6nGVsbgIysWyllwR/SF+M+ngeVGDkTvcXn4TBpGKb1Jqrq0edNXIs4Yx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCLPWpp6RJJC9B2NGcWtfCEoRUjCCEcW1juoPXnwmHc0NhVBQj
	AI45vpdO9C6FlyKszq/M18FCCA91IgypyVo6AbVlRDOhmXGcyDec01zd
X-Gm-Gg: AZFdTZc1XeLb/hA/4yG8gx6PArteyTuYRUrn02QFnKHmJKGqTEDOeRishRAZd8ATWVg
	8wwj6NCZLYFomyVlDRzn5E74nlJlNE8ETEh2FJb+Z6RgRz9Qy9efk9K+dJrLe8BDasC7Vpsdz8R
	Z2Sb91GWdN8UY/fUVx5vHbghyagHWH76N7tPthbqwmeijpwaERBcYUxaJBOMJdK7LLgoiPHAnNg
	X2SOypTiATJdxbnlhcWsx4Yg747aknz6MfHuH9/ZktxYqVetqzJ2ynDj5vD6kxQgeb32VnKbAVn
	jOoAvzkN9vFAzmYUlyRyT/rY5/CR6839j0A6KCgKufntH0rF+MEJRXsypgLlLN+8iqw/8/nBY2X
	mdZfJUkGm0i5JYPZuL9Gv/NDLEgr5BxBlb89BxPFeFPxYcUrjFoXz3URXTRCNO4BTbU7cI4Bwre
	hXVCjaMAq2+Tg8MHbXYk/36mBT9Ao1rC//6pVGDb5g2y3DwDAu5OlJtW0/l6XBsRh0VXQB5xjqI
	sxED7Qmk/U0FNLu6NJ+yXCtBgW3/pjZmIuvewvpntR8ivQFBMtUtXEJwjL18Zr5rf2ryJCn1oMI
	xHYgF2qk6yCTPKxvDIBorwYtSsk5W9KNInIVv4h8pfCMI487Vr6Hf0DnYA0Y3y4RabkpfcNBhTl
	sjmHQzfBKJZeFdWomnjmrQaTzBb5saQd59qA0RogS5ebFO7pdAqcbxEKQizmKjX1PVkLrE4TTW/
	N26Av5F0Xu3KS1Lw==
X-Received: by 2002:a05:600c:8b47:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdb28e34admr31623785e9.35.1797692783230;
        Sat, 19 Dec 2026 07:06:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm15047015e9.5.2026.12.19.07.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:06:22 -0800 (PST)
Date: Sat, 19 Dec 2026 18:06:18 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Weiming Shi <bestswngs@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	co+bba0c6b49150bef3@bugs.sh, Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>
Subject: Re: [PATCH v7] ftrace: Finish removing subops after a hash update
 failure
Message-ID: <20261219154204.BLuWZhdD-lkp@intel.com>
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
In-Reply-To: <20261218191904.1532531-2-bestswngs@gmail.com>

Hi Weiming,

kernel test robot noticed the following build warnings:

https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Weiming-Shi/ftrace-Finish-removing-subops-after-a-hash-update-failure/20261218-111905
base:   https://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace for-next
patch link:    https://lore.kernel.org/r/20261218191904.1532531-2-bestswngs%40gmail.com
patch subject: [PATCH v7] ftrace: Finish removing subops after a hash update failure
config: loongarch-randconfig-2200-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219154204.BLuWZhdD-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261219154204.BLuWZhdD-lkp@intel.com/

smatch warnings:
kernel/trace/fprobe.c:1031 register_fprobe_ips() error: we previously assumed 'fp' could be null (see line 1021)

vim +/fp +1031 kernel/trace/fprobe.c

cad9931f64dc7f Masami Hiramatsu          2022-03-15  1013  int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1014  {
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1015) 	struct fprobe_hlist *hlist_array;
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1016) 	int ret, i;
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1017  
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1018) 	guard(mutex)(&fprobe_mutex);
944240317711bc Weiming Shi               2026-12-18  1019  
944240317711bc Weiming Shi               2026-12-18  1020  	/* fprobe_graph_wait_cleanup() may release fprobe_mutex. */
944240317711bc Weiming Shi               2026-12-18 @1021  	if (fp && !fprobe_is_ftrace(fp) && !fprobe_registered(fp))

I don't think "fp" can be NULL.  Delete this check.

944240317711bc Weiming Shi               2026-12-18  1022  		fprobe_graph_wait_cleanup();
944240317711bc Weiming Shi               2026-12-18  1023  
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1024) 	if (fprobe_registered(fp))
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1025) 		return -EEXIST;
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1026) 
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1027) 	ret = fprobe_init(fp, addrs, num);
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1028  	if (ret)
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1029  		return ret;
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1030  
2c67dc457bc673 Menglong Dong             2025-10-15 @1031  	if (fprobe_is_ftrace(fp))

If it is NULL, we're in trouble.

2c67dc457bc673 Menglong Dong             2025-10-15  1032  		ret = fprobe_ftrace_add_ips(addrs, num);
2c67dc457bc673 Menglong Dong             2025-10-15  1033  	else
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1034) 		ret = fprobe_graph_add_ips(addrs, num);
0de4c70d04a46a Menglong Dong             2025-09-25  1035  	if (ret) {
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1036) 		fprobe_fail_cleanup(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1037) 		return ret;
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1038) 	}
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1039  
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1040) 	hlist_array = fp->hlist_array;
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1041) 	ret = add_fprobe_hash(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1042) 	for (i = 0; i < hlist_array->size && !ret; i++)
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1043) 		ret = insert_fprobe_node(&hlist_array->array[i], fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1044) 
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1045) 	if (ret) {
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1046) 		unregister_fprobe_nolock(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1047) 		/* In error case, wait for clean up safely. */
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1048) 		synchronize_rcu();
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1049) 	}
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1050) 
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1051  	return ret;
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1052  }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

