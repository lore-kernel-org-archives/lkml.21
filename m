Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442513;
	b=2IBxSki8e9JwnSW1GY34Cfhh9CqRgDFPwvOCb6iqhy8th2rRYzVqs9xhguwDpruNVd1B
	 RgpiPG4n+cToDm4plKeztx+81NLYGXKASyQeukpDzQtxPXoSflLpsgT8yCVe2hqd8frEf
	 enqYMsov/5H9DYx3zcLoMSv+YQzt5gts31k+hgcFiGzJa0QZV80xdPOJWkU1TDGGt8RWJ
	 IUP7WQxTBJWpnx1ItsbsaV8FHRzfNyUrLzXdzaqdXVaI/go1NYvtsXyaCedDugZUU9IlG
	 mbX+BT4YTjWPSHiBI04+tJkipkJF+S4Q2wC+HETGGr1ALGmJ8OYpOPYWL0giAmNvmBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442513;
	h=DMARC-Filter:Received:Received:Received:Received:Received:From:To:CC:
	 Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SM3La9JpYXoBlyh0rIrlHAwzBrLSlMWCEQeiApbAIEI=;
	b=AA6298aieo2KQv/ZPAD832d7Q5ylulQ2hiQxb5wtLre7yWGsg4ysNVO0MAmPolyl4sQH
	 WwMgytOnrjfsTcCA1nCiXUfU+4/P5YMzAk3P+E1w6H4kpdIeDTRiqoigrD3KP7k7DsdWo
	 +Nq0MQwWuhVzz47AwkvO+ZsGOd5osAbr0sU33+TNoflEo61fxTj+ys/jv0+Kh6vAz81IQ
	 8+88zcE/qPVH0brVl+d+LgXIBKR2lqoHlXBZI+lDGu515Q/zeluRMqglV6S3Z9z8IcvXc
	 fLG0Iq9snvU4kdUCdu8sd+hEWgUGhkY5YzTFl5rw58ch/fXthTjzKLy2uXJXrnBcVCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1CD9E606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD9E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jySST1jyzzg1cl;
	Mon, 28 Dec 2026 15:21:29 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jySSQ5N9Bzg1cl;
	Mon, 28 Dec 2026 15:21:26 +0800 (CST)
Received: from cncheex05.Hygon.cn (unknown [172.23.18.115])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 17BB77755;
	Mon, 28 Dec 2026 15:21:24 +0800 (CST)
Received: from cncheex04.Hygon.cn (172.23.18.114) by cncheex05.Hygon.cn
 (172.23.18.115) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Mon, 28 Dec
 2026 15:21:27 +0800
Received: from cncheex04.Hygon.cn ([fe80::1b6f:6c58:58a4:430d]) by
 cncheex04.Hygon.cn ([fe80::1b6f:6c58:58a4:430d%10]) with mapi id
 15.02.1544.036; Mon, 28 Dec 2026 15:21:27 +0800
From: Jianyong Wu <wujianyong@hygon.cn>
To: Chen Yu <yu.c.chen@intel.com>
CC: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Tim Chen <tim.c.chen@linux.intel.com>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>, Phil Auld <pauld@redhat.com>,
	"Andrew Morton" <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, "maddy@linux.ibm.com" <maddy@linux.ibm.com>, Michael
 Ellerman <mpe@ellerman.id.au>, "ljs@kernel.org" <ljs@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "jianyong.wu@outlook.com"
	<jianyong.wu@outlook.com>, Yuan Zhong <zhongyuan@hygon.cn>, Huangsj
	<huangsj@hygon.cn>, Fengyu Wang <wangfengyu@hygon.cn>, Zhiwei Ying
	<yingzhiwei@hygon.cn>
Subject: RE: [RFC PATCH v3 00/17] sched: Scale cache-aware aggregation at LLC
 granularity
Thread-Topic: [RFC PATCH v3 00/17] sched: Scale cache-aware aggregation at LLC
 granularity
Thread-Index: AQHdZ0yyCjqzwFh+iEKAQhuogD8IPbdvAz+AgANOdpA=
Date: Mon, 28 Dec 2026 07:21:27 +0000
Message-ID: <6d101177a8cd44e6942a8240387a6db5@hygon.cn>
References: <20261029022036.4002331-1-wujianyong@hygon.cn>
 <ay+kcQBVsl3OgO/R@chenyu-dev>
In-Reply-To: <ay+kcQBVsl3OgO/R@chenyu-dev>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Chenyu,

> I agree with this direction for generating offset sequence and leverage t=
he
> inverse array to figure out if we are moving closer to preferred LLC or n=
ot.
>=20
> One thought below:
> Would it make sense to split this series and start with the in-node
> part only? That is, keep the LLC affinity order within the preferred
> node, and leave out the NUMA distance based node ordering for now
> (patches 2 and 3, and the NUMA parts of patches 8 and 9).
>=20

Makes sense to me. I agree that starting with the in-node part would make
the series easier to review and evaluate.

> The policy within the preferred node(this is the NUMA balancing's
> preferred node)
> would be generally the same as your current strategy:
>=20

One question here. Why do we want to restrict aggregation to the task's
preferred NUMA node?

AFAICS, the current implementation selects a preferred LLC for the entire
sched_cache_group independently of each task's preferred NUMA node.
Therefore, the group's preferred LLC may reside outside a task's preferred
NUMA node.

If we restrict aggregation to each task's preferred NUMA node, we would
need a way to select a preferred LLC within that node as the starting point
of the LLC affinity sequence.

More importantly, cache-aware scheduling selects a single preferred LLC
for the entire sched_cache_group, whereas NUMA balancing maintains a
preferred node for each task. Tasks within the same group may have
different preferred NUMA nodes. Even if we could select a preferred LLC
for each of these nodes, we might end up aggregating threads of the same
group separately across multiple nodes, which would undermine the original
goal of thread aggregation.

How about restricting aggregation to the node containing the group's
preferred LLC instead, while keeping the existing NUMA balancing
constraints unchanged? This way, we could reuse the current preferred
LLC selection mechanism and address further interactions with NUMA
balancing in a follow-up series.

> - Moving closer to the preferred LLC: allow it if the destination LLC
>   has room, or if the source LLC is noticeably busier and the move does
>   not reverse the imbalance.
>=20
> - Moving further away from the preferred LLC: forbid it if the source
>   LLC would drop below the aggregation threshold. Otherwise the source
>   is full enough, so leave the decision to the generic load balancer.
>=20
> Cross-node migration would keep its current behavior.
>=20
> This would make the core idea easier to review and to evaluate on its
> own. Once we get endorsement from the community, the NUMA distance
> ordering
> can be added on top as a follow-up series.
>=20
> BTW, I think the per-node offset[] and inverse[] arrays need a better
> description in plain language, in addition to the formula. Otherwise it
> takes the reader some time and has to use AI :( to understand why the
> code
> looks like this. A simple example of why they are introduced would help,
> something like:
>=20
> offset[] lists, in priority order, how many steps to move forward from
> the preferred LLC. inverse[] is the reverse lookup: given the number
> of steps from the preferred LLC to another LLC, it returns the
> priority of that LLC (0 is the highest, the preferred LLC itself).
>=20
> Example, 8 LLCs in the node:
>=20
> offset[]  =3D 0 1 3 6 2 7 5 4
> inverse[] =3D 0 1 4 2 7 6 3 5
>=20
> With LLC2 preferred, LLC0 is (0 - 2 + 8) % 8 =3D 6 steps away, and
> inverse[6] =3D 3, so LLC0 has priority 3 for LLC2. In the other
> direction, offset[3] =3D 6, so priority 3 is LLC (2 + 6) % 8 =3D 0.
>
> Both arrays store steps relative to the preferred LLC rather than LLC
> IDs, so one copy is shared by all the LLCs in a node.
>=20

Thanks for the example. This makes it much easier to understand.
I'll incorporate it into the next version.

Thanks
Jianyong

