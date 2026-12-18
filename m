Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553677;
	b=R5N6y260ztTAnGHErhN/G5e06hgpIYdUt7l0PhycgESVlMDIv7Dy7fXK5lrCGlpz1S1Q
	 1b+mggKOTOUZeA/y7wISOhODKqBqgDONVKeZYrlIFKGNzut5FZ6eElUK4o9gnFYJCmzKO
	 Hikz9yq70ssMOK+CZMWL0c/ldP9is0DzC1L4Q6K/GzsjMLJ4aCBkSe2mS1KKJEpQSh7Z0
	 gqH003QwF7sj3K6zLi/rHZuXmm+2/6WkMf6GMKzYJmBbXlHZ5AzD8sUA78tz5yZ5jsvUW
	 JqO04ArKl1ectJU+jW65mvJ7VdE/8/YUZTdlcfnKQH7YuMnqcB2WS9Ovn1V/wQAuspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553677;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Bx9omvY3ocH1czAyAHMGgcJIJDib9Va4zsHXgUpdxKE=;
	b=4F10baa3fhmFN/22tW7efknNQzDi9eNVAUvZPPqh4a4jZtPoCtauWwXCvyB19UPOZug5
	 IQl22yCVuin9udp9lIoo1eUREzKOH7Dmjp9nUHxoiInLw2nAseWf+FhAeHrPybFSzofqr
	 J+txdLSEEASF1hUBznyjZoqJ5QIqVu7N2kOpDHpDkRQD6Cebr1PaDwWSekQdkeuFwg9wU
	 07lAlMGOxMuPnHKzl/zufMOjqZduIh3JgCDBbYEGqGuDKVGw7s8g7+fIq8pLNyhk4j1gT
	 oAYULZcY4spi/GMK6JDwL+d5t1BAjSBEmQWOTU21D4evF7Sc55StNQxT0dKL5vEVAsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=E5pO6c6k;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB90606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB90606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=E5pO6c6k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Bx9omvY3ocH1czAyAHMGgcJIJDib9Va4zsHXgUpdxKE=;
  b=E5pO6c6kx5ESoYonm5ktybv/fc0qzs+oNQOACL2nhaOe5i7bZAhL51CF
   vWkSCp5JURC5NAPlRaDBsARPkYcY6FhOp6KJuhJQuMgeJDnzl2OIL+oX0
   waT8/qSyIdFctInl8vpFLVfQy4hGdpdJSVAnxaq0nbmjIlpFVA60GVlOj
   U=;
X-CSE-ConnectionGUID: zK0gfl9wRIidYzfxV+1kcw==
X-CSE-MsgGUID: wAACxCrKRB++IDAa7p/Djg==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="166011497"
Received: from unknown (HELO [10.20.176.145]) ([193.52.24.23])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 01:27:54 +0100
Message-ID: <0ffe40c7-d1eb-4e8e-a27e-c22b20dac08d@inria.fr>
Date: Fri, 18 Dec 2026 01:27:52 +0100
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
Subject: Re: [PATCH] sched/deadline: Do not register offline runqueues in
 cpupri/cpudl
To: Juri Lelli <juri.lelli@redhat.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org
References: <20261207144641.295484-1-keisuke.nishimura@inria.fr>
 <ayPyD7TDID1MRmCA@jlelli-thinkpadt14gen4.remote.csb>
 <a7f2d47c-e255-449b-8499-4cfeac5d95ed@efficios.com>
 <ayP8AIdgdBngwTTP@jlelli-thinkpadt14gen4.remote.csb>
Content-Language: en-US
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <ayP8AIdgdBngwTTP@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Juri and Mathieu,

Thank you for the feedback! I sent v2.

Best,
Keisuke

On 2026/12/17 16:13, Juri Lelli wrote:
> On 17/12/26 09:47, Mathieu Desnoyers wrote:
>> Hi Juri, Keisuke,
>>
>>> Mathieu (Cc-ed), this one is small and does not depend on the root
>>> domain rework: would you be up for carrying it, with the cpudl test
>>> (the second commit in [2]), in the first part I proposed to split out
>>> (1-10 plus 42 and 43)? It applies on top of it. The first commit tests
>>> the rd->online fix, so it would go with that one, on top of your 16.
>>> Keisuke, would that work for you, keeping your authorship? Both patches
>>> need a v2 with the changes above first, of course.
>>>
>>> 2 - https://github.com/jlelli/linux/commits/tests/dl-offline
>>
>> Yes, I can carry it in that first part, after 1-10, 42 and 43.
>> Keisuke, if you agree, I will take your v2 unchanged. You stay its
>> author.
> 
> Thanks!
> 
>> The cpudl test does not apply on that series by itself. It uses
>> HP_STATE and the forward declaration of read_online(), from the first
>> commit of [2]. Can I move them into the cpudl test? Then it applies
>> without the first commit, and the first commit uses them from there.
> 
> Right, I've reordered the branch that way [1]: the cpudl test now comes
> first and stands alone, and the rd->online tests come second and use it.
> The resulting file is the same. On top of 1-10, 42 and 43, Keisuke's
> patch and the cpudl test apply, and the rd->online tests apply on top
> when you get to that fix. So you can take the first commit as it is.
> 
> Thanks,
> Juri

