Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840504;
	b=y13NS5h49ZPLGWD1LBwsHO1FrLyvKwaAHGtv6zfWsIHoGLBYRAnz6bvG/2ZZY7aNBJqM
	 AEC65JlRSuNTA/k7itLDuPVXUj1G5Qn9Fjsv3C6hcXSo6yjJAK2uBh/jec3KT6XWTwItI
	 gSDcJ6g9+pynEodc4WNJ8iVqYrlLXvbzkWCPPQOoX610SSBnsi1fTv6Awu+R73dS+r+VH
	 OSU+vpgqlxzShOETvVHzXpEANXaTFbeMCk+DB6eK3sKx1/TS6ZJh92mzH1q12FWSUPPRH
	 pJXtJ8dN78tilJlLzgND+SbHUCH40HtgKkESgCNC3Ub4397fXq2pgN8437Oka1XZBkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ymJF43kUdV6rBF1gnN6/ftY36CTzTGO+7M6rSO9Sp0w=;
	b=coGxUqYO2Qzl+ECF4QCQzxdTOLo/lFDYd8GQtzUPETnOYIGXl5F3PlMQQDKZ11PKtKS2
	 asorE0rM1ZqY78tvsxDWkWzHXQUaK2trtFIoLi9IBAd6/8z5LR9i5RMXk6n8JZ9xm3H+l
	 sBWSHcukWOoRbiZPKm6J9pVwXJSUYCLKrXdoq+BhtSiifArOp6Kr6yqP/Da8GS0hF3t/T
	 olhlgZLUZHeNHE9vIrapdi7wX3bCnNWGUg+6ZOJwdOT1rOXN58McjmTBgdnEzXcZkNIc2
	 L+Ew++l7V1TxREzKc0oAxUesS8WMD1LAuYcBAybRJ7vQWu809/l1lI5wAVNduPrukcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MBxJ0rra;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602D4606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 602D4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MBxJ0rra
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a192844so564872066b.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797840502; x=1798445302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ymJF43kUdV6rBF1gnN6/ftY36CTzTGO+7M6rSO9Sp0w=;
        b=MBxJ0rrag3nPJF3FNJ1AVICdAc40aBidBPCPiTYCjW9RfNUU1bWV+VlB10+VxZnxLF
         bIjD7FvWZiwrPiFYlp+wvJ9OIc7qdJp/YAXhId5zjbclPVFa6HS7k+RRcRxOGDQKew/l
         A8rLGEheaFZzsVsphd4mpTc5jq29kTZESOPZH+Ckhh564+/H0MmJuypBg9f1nr2rqLWT
         f8rEIiMPA6xFfm+e4f3i0ZBz1x6oHZLDHbr7DVaAjd2RTHTWyScI6rzpJirgolQkFALg
         E6RVU4lmY6HwfRLis1hjRyL/jDYVg9rTIbPtfjrm/u//Y6DWdfekZ9H3NNPWrrb7mOS3
         +LPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840502; x=1798445302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ymJF43kUdV6rBF1gnN6/ftY36CTzTGO+7M6rSO9Sp0w=;
        b=RyGkPtQeWUk+ln5fCQS6UC0ReOVd0PRr8JJrH6+8YUCcyfLWafQMMYM4CzZqUiyS6x
         d8xR/H6XADt20gPlKQ0lzJGzg9/DIjgFsnEoUKoOMBBSL4tnd0Af4wrUq8zCkMPDoH+b
         qiX/N9/vETqi3kpqmkbe9mzQC33o6M2eH6nPR/BFNdr3EYalP0nP4sNbkzyxDg9DN7ey
         J7TB8VJ9MSwbT/x7AhPa7ppLTD1TI2m4djHTpvERz6SUYlseu2tzVHhCgnu+3K9MniE1
         iPUAOXZHOAwjY1AoTnhj7DqoHCT7ijpD2uyI0T3bWrHSn66u0PT4dYH+1g6tFkTqhUW8
         DkTQ==
X-Forwarded-Encrypted: i=1; AL+hErFQZX2Ho3ztGbvn+MbNG7S2EfjO85RtVojtSaD3+aOaCi8AY7xQU6M2MLaFRmwCc8Y/ksEQFmrhlTz4q+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFL0jGB4v8zspiC/hmL5XVB7xbwWBXP7M3FR7zWp7wNeRne9bdC
	6c0Fyh7xanI5O92n7TYLeDsggtflmOkhQWVmYfJjyPmvX8Pkeho4qSh16Q3EOD791vE=
X-Gm-Gg: AZFdTZdkQW1diPnd6LKvbhZg7pSpF2rbec3bnx8TPVreQXKwRFGY9bigZFMh28siwKT
	MUq4T3VBG3OugLk6+lp+KFC1rT1CUIImPcsOdiIPHHBgw8y13LEVjQFusqqr6Wyp4qbWLhpdVrB
	tWtr/YFv46cn9DzKzhcQ2W5v93WnNdAO49vfSQ/QD8MAjNkfY7FpTnXaz0RmwxDJ4OTYV6HJVUk
	27NMdMfMlmYExYy9e5BruNLbhAmNh9KjudV6OWkalthV5MzhKpj8WytPHXwx69WFuugPXZoxYoM
	KBD8/E9S0B9OKSXkti3+OepHCLVfL0lXXU+jJpus0gL0+B2+xCiPAPI/yQTYCrx7LiilBdMaY/A
	MCN0mPcENsU2EquPkBcnNpYA69qiIOq9H3YGH3a8J+fNLA0PzIt29hCaxwliSGZT96rR/9Oc6p3
	XknZAU1zwMp5jx0wy7deNc5zOjxaYs02eH/hi0HWQIb/KJTC4YP2f6n6Ns7sZ53UBlVqLRg1xIu
	bIksG5iMcS49GLz6T/4eJf7XsA5R7cwUjX6KsPs9R1SGKMIzPbojT0RXnAMHVsVlDJq4gtmuR2p
	Ljm5S3ksatDvvc+ocQ9lb8c8GtdqBYmdr+AhxPnlK8RjFncGa8rDfxQ7/9J3fXjyGqtf+kYKzuC
	OCQIf6rP8uWu8N1jVNSJmvODep16L7QtJ2OjozgQJeDGCn2oW53PWhILLLJIy/SskH7/pzIreo3
	t6chheLQHi
X-Received: by 2002:a17:907:72c7:b0:c52:5165:9f15 with SMTP id a640c23a62f3a-c599c71f82dmr334263366b.33.1797840501664;
        Mon, 21 Dec 2026 00:08:21 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm9300467a91.1.2026.12.21.00.08.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:08:20 -0800 (PST)
Message-ID: <ec05d994-83d7-4cd2-8d9f-16d1aef76882@clyso.com>
Date: Mon, 21 Dec 2026 09:08:16 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/4] ceph: don't block the monitor dispatch on s_mutex
 in check_new_map()
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
 <20261218194641.4056932-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218194641.4056932-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, Dec 18, 2026 at 07:46:41PM +0000, Alex Markuze wrote:
 > The -ENOSPC change also disables the next map-driven retry.
 > send_mds_reconnect() clears NEED_RECONNECT before encoding, and
 > fail_restore sets was_needed to false on -ENOSPC. That leaves the
 > session in RESTARTING, but check_new_map() now tests NEED_RECONNECT
 > instead. If the rank goes active at the same address, we won't retry
 > even if the payload now fits. Requests can stay on s_waiting.
 >
 > Please keep NEED_RECONNECT set after that failure and suppress the
 > periodic retry separately, so a rank state change can still trigger
 > the reconnect.

Hi Alex,

You are right, thanks.  I reproduced it on a vstart cluster (one
active MDS, two standbys, mds_reconnect_timeout 20) with a test-only
hook that fails the reconnect build once with -ENOSPC after a failover
of rank 0.  With v3 the client did not retry on the up:rejoin map; it
only came back because the MDS evicted it and the reset of the
connection reconnected (denied).  The tree before the series retries
on that map.

v4 keeps NEED_RECONNECT set after a failed build and suppresses the
same-state retries with a separate bit, as you suggest.  With the same
hook it retries on the up:rejoin map, like the tree before the series.

Testing that turned up more, which v4 also changes:

- The periodic retry from delayed_work() wasn't limited to -ENOMEM.
   Every attempt resends the unsafe requests and cap flushes before it
   fails, and the MDS extends up:reconnect while it hears from a client
   (Server::reconnect_tick()).  With an unacked cap flush and a build
   that always fails with -EIO, v3 retried every 5 s (17 attempts in
   75 s) and the MDS stayed in up:reconnect until the hook was turned
   off.  In v4 only -ENOMEM is retried in the same state, and in
   up:reconnect at most three times; any other failure waits for the
   rank to move on, as before.  With -ENOMEM on every build v4 makes 3
   attempts in up:reconnect and the MDS leaves it after 27 s; once the
   rank is past it, the attempts go on until the build works.

- A build that fails the same way again once the rank is past
   up:reconnect (-EIO, -ENOSPC on every build) left the session
   RESTARTING for good, before the series as well: nothing goes out,
   so the CLOSE that ends a denied reconnect never comes, and requests
   for the rank and a umount wait until the rank restarts.  A new patch
   closes the session there, as that CLOSE would.  The -EIO run now
   makes 2 attempts (the tree before the series made 4), the MDS leaves
   up:reconnect after 23.5 s (27 s before the series), and a mkdir after
   it opens a new session and returns at once, where it hung before.
   (It returns ESTALE when the creates just before the failover were
   still unsafe: no reconnect replays them, and the new daemon hands
   their inode numbers out again.  A reconnect the MDS denies does the
   same, also before the series.)

- A reconnect that fails once the rank is already past up:reconnect
   (the client learned of the restart late) was never retried, before
   the series as well.  I made the client drop the mdsmaps until the new
   daemon was up:active and failed that reconnect once with -ENOMEM: the
   session stayed RESTARTING and a mkdir hung.  A new patch lets
   delayed_work() retry it there; the MDS then answers with a CLOSE and
   the mkdir completes.

- A REQUEST_OPEN that can't be built (-ENOMEM) left the session in
   OPENING with nothing on its way, and every later request for the
   rank waited on it (also before the series).  A new patch builds the
   message before it changes the state.

- Two more ways a session waited for good, before the series as well.
   A forced close (recover_session=clean) while a reconnect was owed and
   the new daemon still in up:replay left the session CLOSING, then
   OPENING, on the connection the move had closed; a new patch drops the
   session there.  A reconnect after a peer reset that couldn't be built
   was never retried; a new patch handles it like one after a move.  In
   both a mkdir hung before and returns now.

- Patch 3 of v3 sent a kicked async create again on a new session once
   its session was closed.  The MDS purges and then frees the inode
   numbers a closed session was delegated; when another client got that
   number meanwhile, a tentacle MDS asserted in
   InoTable::project_alloc_id(), and so did the daemon that took over
   the rank; main since df466e8568d creates the inode under another
   number.  v4 fails such a create with -EIO.

A single -ENOMEM in up:reconnect is still retried before the timeout
(the client reconnects; before the series it was evicted), and after
the -ENOSPC a second failover during up:reconnect reconnects to the
new daemon.  All runs are on a KASAN + lockdep kernel, with no KASAN
or lockdep reports.

I will send v4 with these changes.

Thanks,
Xiubo
