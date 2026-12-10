Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886789;
	b=R1pcxR1QAoT58yvkLgynf9+oR4Y4YxnLgMCh2By4qPZI652yPa/sTd5X8IlPeoWUqyj7
	 Afhb4UQZPBIOagkWdIv8n8BzT/7ngcjftq1jqb5PWldNKWiCWEpKfr8Al7rqsOUMjqXYn
	 MMU8kDtoikSV78obHGTM7uitqHBvEOAMRknIzOZT4SHeFU72sxuAePZs1odPMALCQ4sK7
	 rK7WC+9wM4FOAYErhizs6ZocrBkZRcuSi98HKirS6QvKpgVHoX48RQjnykcrNci8yRGiO
	 xIv2RDjLAro5GfvbDrTwD+LgXZDp8zyfS84JlMmEXJoyIjMUfHtkCWCLCKMVFNJBqTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886789;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VM5UMf+EhAi3EENaXCKl1f94UBO77ECuHhLcx46ylME=;
	b=P+hlOfOsXldMjiJPHY2GtvyylmJYs6+8bi7RSE5czI/8wDVxKU/SRL9whOoVAD3nJOhS
	 TDx9AlUgZF7TCWu9riED89X/FVh7XIBgswYLNiMLO5gut5MdQ5ZBOZBIiJL+mnzs2wqDL
	 j8nQ98YpgTSpgmZ9SykvVJzx2d3LQWs9TjlIIwHpSPxKPzHLq90DjYSXHjXrKaTOjG/pA
	 e9UDftnNydnhRoJo/1lyktAdGLSORsKe8ySGPt860q+eddgXO1OoGybSrD9p8GfMFBu4P
	 8j/BgRb6GbpL9iptA4mSukPgRhTGcuLg9GlIZQ2ZqVoVavL+MLtkyACJg3C9Zo5Cu2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YnJydehA;
	arc=none smtp.remote-ip=95.215.58.45
Received: from mta1.migadu.com (out-45.mta1.migadu.com [95.215.58.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311A3606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 311A3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YnJydehA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=X6yfAcNn2vx/Fykl1J3Gd5sutJOJA/Jju8AHauRVXzk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796886786; v=1; x=1797491586;
 b=YnJydehAFNovLw7Ao36UoA807kE4aqFezW6DOgE90LaPq9FzgECrDHIIIoESxmsp6oTkg8qB
 qlFcawVHvSItamn9jDvIednZg6o8AwMc9IlJglQ4Iym8nHHoKt/rPxL09AipTZROD+xjYR1F4Jv
 rv9AlqxEIvaRvOqdW+xm/TZg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 004828d0b2695a51;
	Thu, 10 Dec 2026 07:13:06 +0000
X-Mizu-Trace-ID: 004828d0b2695a51
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 07:13:03 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Balbir Singh <balbirs@nvidia.com>, akpm@linux-foundation.org
CC: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, bsingharora@gmail.com, oleg@redhat.com,
 cyyzero16@gmail.com, thomas.orgis@uni-hamburg.de, shuah@kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BRFC_PATCH_0/3=5D_taskstats=3A_complete_TGID?=
 =?US-ASCII?Q?_accounting_and_a_lifetime_task_counter=2C_v18?=
In-Reply-To: <8214d1c2-7127-42fa-8c0b-4bb1a9e24b51@nvidia.com>
References: <20261209162423.843454-1-bradley.morgan@linux.dev> <8214d1c2-7127-42fa-8c0b-4bb1a9e24b51@nvidia.com>
Message-ID: <ABEB1750-2222-418C-B5C4-2F6ECA1774CC@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 10 December 2026 02:37:07 GMT, Balbir Singh <balbirs@nvidia.com> wrote:
>On 12/10/26 3:24 AM, Bradley Morgan wrote:
>> Hi all,
>> 
>> So this is a RFC, not a PATCH series yet. Dont apply it as is.
>> The semantics are the bit I need shooting down first, before
>> this becomes a real series.
>> 
>> It picks up the March thread from Thomas Orgis and Yiyang Chen.
>> Thomas wants a counter for total tasks over the group lifetime,
>> plus the missing fields filled, so he can get per process CPU,
>> memory and IO from TGID exit datasets alone instead of counting
>> every thread himself. Yiyang said in March that his retention
>> patch only covered ac_etime, ac_utime, ac_stime, nvcsw, nivcsw
>> and delay accounting, and adding the other fields makes sense as
>> a follow up, with a minor refactor to reuse the PID accounting
>> code.
>> 
>> Link: https://lkml.indiana.edu/2603.3/10973.html
>> Link: https://lkml.indiana.edu/2603.3/13249.html
>> 
>> You would be wondering why the TGID record is still thin. Right
>> now, in torvalds HEAD at b83b037f934ea2bca81cc159e11e6814bb435ac7,
>> tgid_stats_add_task() only accumulates delay accounting plus
>> ac_etime, ac_utime, ac_stime, nvcsw and nivcsw. The PID path fills
>> a lot more through bacct_add_tsk() and xacct_add_tsk() and
>> exe_add_tsk(), and none of that reaches the TGID record. So a TGID
>> query or exit notification still has zero in ac_minflt, ac_majflt,
>> coremem, virtmem, the highwater marks, the read and write stats,
>> and ac_exe_dev and ac_exe_inode. TASKSTATS_VERSION is 17, and
>> there is no lifetime counter field anywhere in struct taskstats.
>> Thats the gap, or something.
>> 
>
>We intended tgid to be accumulative for time/ctxsw stats. The core idea
>documented in taskstats documentation was
>
>"When a user queries to get per-tgid data, the sum of all other live
>threads in
>the group is added up and added to the accumulated total for previously
>exited
>threads of the same thread group."
>
>
>
>
>> Patch 1 adds __u64 ac_tgid_tasks at the end of struct taskstats
>> and bumps TASKSTATS_VERSION to 18, in include/uapi/linux/taskstats.h
>> and in the tools copy, which is identical to it. Patch 2 fills
>> the missing fields in tgid_stats_add_task(). Patch 3 extends the
>> selftest in tools/testing/selftests/acct/ to pin the new fields
>> down, version, counter, and group walltime, on top of the existing
>> CPU non regression check.
>> 
>> The semantics, so you can shoot them down now. Counter counts
>> threads ever created in the group, not threads exited. That is
>> what Thomas asked for, and it is the number that lets him get
>> tasks per process from a TGID exit dataset alone. Highwater is a
>> max across the group, a sum would be nonsense here, and it
>> matches how the 2007 code treated it. Coremem, virtmem and the
>> IO stats are sums, same as the PID path does per task. Exe dev
>> and inode come from the group leader, that is the process binary,
>> and it is the only exe a thread group has. Group walltime in
>> ac_tgetime is set from the group leader, not summed, every thread
>> in the group shares the same leader so the value is the same
>> whichever thread sets it.
>> 
>> One thing I cant work out, and id rather ask than guess. The exe
>> and highwater reads use get_task_mm() and get_task_exe_file()
>> under the siglock in fill_tgid_exit() and under the sighand lock
>> in fill_stats_for_tgid(). The mm is still alive at both points,
>> taskstats runs before exit_mm() in do_exit(), and the exe file
>> ref is held by the mm, so neither put should be the last one.
>> But is that safe enough under those locks, or does the capture
>> need a different point? If it needs to move, say so and I will
>> move it.
>> 
>> I left the identity fields out on purpose, so the series stays
>> small. ac_uid, ac_gid, ac_pid, ac_ppid, ac_comm, ac_btime and the
>> scaled delay max and min handling are not touched here. The delay
>> max and min assignment in delayacct_add_tsk() is already being
>> looked at separately. If you want any of the identity fields in
>> the TGID record too, tell me and I will add them.
>> 
>> If this shape is ok I will send it as a PATCH series with the
>> selftest first. If the counter should count something else, or
>> the highwater should work differently, say so now and I will
>> rework it before any code goes out as a PATCH.
>> 
>Let me review the patches, how do we account for threads that exited the
>group
>in the _tgid stats for the remaining bits?



 Same stuff as time and ctxsw. Dead threads are counted once at exit into
 signal->stats, live threads are added on each query into a copy that is
 never written back. Exe is leader only, highwater is a max..


>
>Balbir
>

--- Thanks!
