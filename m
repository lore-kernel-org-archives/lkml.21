Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066039;
	b=KQ0au7Dpjx6qOz54f7yexspbuzLTOSiFoQhyMQuNsRukylfSt1mtqMFRJvP1jfy6ntVf
	 +/TCjf5LRH0OytMzs9PPw7KkP256NzsUiox5CyZRP8guqpG10i6niDRZ04RUr2ymEjGTD
	 Xu1jWrRW5iLgnVeWoEaG3bUT/fHDz18j3LV+6mPsXR81INkGq/dMYFUaA4TXiUmDiUq+S
	 LSflrNgEWseUXrQfUb6nOz4y5FSaxcrYq0ZCbe5xlHUlERWqLi2IttmgqRmTfiaT4cR9c
	 jPdowx4Jwem1xF9LT/M0E+JbWqS8VH997ZQ11tuiNbWmxokYiXsrkNfeqDwDo5rfvbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
	b=FJaupFgu7k+xuLfYu84zZjhvwirQkpMv6+//IoIcxKxZz/+4mgc/ziFyJ/KA9rwlB49O
	 O34LKwCqqzFSbiuc1J23PaULA0X7eqG9+Wq6EkUqQb49cF+Mt7LqbkEoor75jpWfHJPMO
	 1xGkX1oDfn/d9hcX2iJ6jNkIF4kZQQ0H1ae7bCDM9byVYfNpBpiu/nOB0JFNWHgVvie8f
	 q+8gE1c429f3r/SlPqAcj6ZHrAh8V1OdcIF55TfJwA97HMLWA+SzU4TT+8WdUMh+IrF1r
	 ki9cH5M2dQ9YrvAaINar0lguPR0oUZvObivQtV1CSYZ90FYAaVPo3kU/TbSjZT3PCzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX0SQAVR;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1621F606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1621F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX0SQAVR
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1094954a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066038; x=1797670838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
        b=JX0SQAVRecVGrGAu1E9TqxH2X6cKLaZ3ZRuuPxA6pj25tw5IYGaGRWx4RK6d/+TAxr
         BsW92cCIMxlbg+LJlJvVWu1/6ORPNLmLuzMk+jEf11U9rj0NFKUibnGRWl1vYO1a6RaN
         7C6ejyyRp03wd3bUdsUiY2aacHcVgTNjXqWSRz1jCnC/RgiSySf6XFq4FHHxOFZBSBPg
         AGRmPAQ+wHRuk2Z+4CN3hqQd0vd29BA/e65kySRwFIJC5TPgmkfP0H9jDpYMTgvygit4
         xGW6D71x73OwY0c2UAS+YV5nMTK2tTPTrDvXyegWbf6l+4zjlE/kzmGOvCSZmMDsJREL
         3kmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066038; x=1797670838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
        b=1m6zFgKDadLjXvMb3oz8hJmivmTUBSUSyxHf1BzuuxSk8D02zIHFbJT4d9XtxEMv5T
         NJgYEJu/qwgoPCUT8XJGANJWd+6FlGZbdDasJ6wIFj/PiuefN6LdgbjNejvZkWLy1XC1
         RMTXUfDvWr2PhbQbQy/lnkedffjqwc+A3VEkYdjhGvjInS7bSXr6S4rVPnBqa47h9pM8
         tEtTiLEg7ZP79OtYkifLwTddCcPbRoXnz3/SMwXSWCVo4CQ7LoyA5+VeUuqfTcgRnrIH
         ccg4w0LMJsI7zxJIhKuRcBhn5H2CRgWndk7XA2a+qNvZjM1wtLA7Epd3zNc//BH41SP7
         +RkA==
X-Forwarded-Encrypted: i=1; AL+hErFkQjZ5zjBYhzMNTxVJp6OYet1uVnSm6n6CGpvnmJHrxjYV0BZbl9LWrubrtqIEc4HXZ7o0DL8RQqUhk54=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmGcJ8cGDfhHXmiR9rB03scQjDaEFhx4S4y427bmdnXohpB7Se
	w+a2xvH+tyQJcMQ1fkgD9iPFzD4prrXgtXpy6MZaUhPDw8fvUf/nlTbL
X-Gm-Gg: AZFdTZff459QCR9N+wuuRwFz+cPu3pGIDI8ZJtQ4+MR381LdkJgEgXrWHHnzfBMQqH1
	PIw81QZ4DgQUIGmc2efEe7E8lVVgIhcfKLfFov6sS9btzPBtFUiW0hyJW7aY4R9qzRQjI1BSKz8
	LgohBEUWZbOt6haxw3LVGOfjbMJxRIWd/bpxNGt0yRKjtQAsxiVMQYMj9b1BAQfFy/8iH6oXxHw
	NGWUT76c0cZkReNqAw2Nb8AuchrwjIVLuwSEhVhXj/BFhPcZSDALES4ufj4OvBI69Pnkdkuwkl5
	2v/oMQZdUH9SXYAwugmY+NGsmU25u9HJBdrE+jf+mUA2feGvmCvS6A3JhFwLbCgZoJaZpW2i4iI
	An9RRZAOsK01DDZC9YsZEdMQIS3zAjQKf7VlyiGD0nCnzZaxokv2pwRZyj5vl/gZhzaHSuJtnsm
	r3fpfDVgaQKUDKolu4heTTn4cTu7E16fNMYrtSYP19RDBA3y3MfFTA2Ergt0D9R5P2wABFa28+S
	JjI9gaIjg/ICkdRb+LcNrgGwFKrgEqGtetD+rLfqalpt/IiYVeOazNgiCGOiM5Cv0W/1jauQyix
	fyxtLqpzH1Bsn9SVEzTHn9UnWx00y2hBqZyptD04dujMXG+sAMxiMAbup9SakEeZXgM=
X-Received: by 2002:a17:90b:5247:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b8ea001e14mr206847a91.24.1797066038335;
        Sat, 12 Dec 2026 01:00:38 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm4495919a91.0.2026.12.12.01.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:00:37 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: tj@kernel.org
Cc: hannes@cmpxchg.org,
	mkoutny@suse.com,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	oleg@redhat.com,
	zhanxusheng@xiaomi.com
Subject: Re: [PATCHSET cgroup/for-7.5] cgroup: Give processes their own cgroup membership
Date: Sat, 12 Dec 2026 17:00:33 +0800
Message-ID: <20261212090033.2034608-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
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

Hi Tejun,

I ran my tests from [1] and a few new ones on f7169534fa0c and on its
base 18bafb4ca447, in a 2-CPU guest with KASAN and lockdep.  The
process has an exited leader and two live threads, and one thread ID
is written to dst/cgroup.procs:

                                      base           series
  dst/cgroup.procs                    empty          lists it
  /proc/PID/cgroup                    src            dst
  OOM in dst                          no victim      killed
  OOM in dst, oom.group, another      only the       both
  process in dst                      other killed   killed
  OOM in src                          picks it       leaves it
  test_cgkill_exited_leader_migrated  fails 5/5      passes 5/5

Also with the series:

- When a non-leader thread execs after the move, the process is in
  dst before and after the exec.  Base has it there only after.
- In a threaded subtree, /proc/PID/cgroup shows the thread root and
  /proc/PID/task/TID/cgroup each thread's cgroup, as documented.
- With del/ delegated to uid 1000, uid 1000 can move such a process
  from del/x to del/y.  Base fails with EACCES.

test_core, test_freezer, test_pids and test_memcontrol match base.  A
150 second stress run of migrations, controller toggles, exec from
non-leader threads, cgroup.kill and reads of cgroup.procs and
/proc/*/cgroup gave no reports.

Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

[1] https://lore.kernel.org/all/20261124033547.2373352-1-zhanxusheng1024@gmail.com/

Thanks,
Zhan Xusheng
