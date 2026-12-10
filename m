Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914850;
	b=YgkVckGKHND4/WNd8xVwA8YCjbc+J/icoj2SVaeXPkq6TgSZnyhfTnB/FRcM64r497wH
	 hZxWrHLuFBchuNcnlZdgIZ7t3mdMUm7Xq8/MlyyNnsVpkEGcPKifH3U9S9IHMZQzH6KjZ
	 4WuW/4/fXBmojxUCv0mRFSZoxDK+EVE8h/1UkOHxmG7UDETP46lT9vp9WAkdzKMX7+fQE
	 ylj/IFR+hUgE2zOHvrnB+5QacAfYjwjfLPoKyGyxI3/1GtNrcLuBHOaIo4Eda6Fj6qIG/
	 9ZlWb43Cm4TQ59Vyy5jQvX3oX3v1nqdrHg+aSlU8sSAGB7zSPqzqr7befGL4DEJmW8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4M57WpNRfJfDBErB5rIV/73ZUO59DbVdzKrwcxTTMHk=;
	b=um2E/jMEHPlpV29bliNvh2TyWMwwGS7z0fOyIuJrK12SgAKFnZG6Eg6693MuWaGPhOUK
	 oIjtlhtI9q4lT5T1NpeqjUxQfPa/qVxwUhLXDfHRPZqOqc8k4fK2AZBVEFViYjfSvgRNu
	 7sJzo3y3O0CikyQFaH1/lwoF4j4Y57hmjgParbswEr+vdjkdrcHhhDpzg/shiMDcV50C+
	 qEvvqv3Y7udhDCZY8IPNJi5AQsDbfQb9PIqm++cIB7O68vdl/D2OvjXoE1+ZQhxhR1jFH
	 AV8e/xjykamTRbzZyfmnxX8ovKifBTKidVGMCJzb8EGsdaKsWsIYW+Pdy/tZOfO715w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtJiAmEz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D472606A6AF
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtJiAmEz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF431F00A12;
	Thu, 10 Dec 2026 15:00:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914849;
	bh=4M57WpNRfJfDBErB5rIV/73ZUO59DbVdzKrwcxTTMHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NtJiAmEzS81Nn2KdVmA1NiNHzPxwnTkZ+abznwG7RdQXCKYnDH9CV0BFfNackTANM
	 zaOvhQha53mB/UzGbw+1Pgks7NxkipQx0uHbnqvZ8uLiYtg/SlE268iT8+StM75gO8
	 FkSr2dHj5xuIG0hBE0pR721kvZAoj0jtdqvjeS7biO9+nGVfA7DDPylWVXAx6rfd3u
	 +uvE5AaoQ3RgPKrk4pGy+KM8paaH+Fq0sr4obkmb0yyGaK8OMznS9t3AGbpu2ZAiOw
	 FWuwNvNRzTZ/6b2IP1tJxAPMN6kwQB+pNUj8dGfzRKUpQVz3nP9tHGyXv7/EWTg7HN
	 l5Tz+uDWibTYQ==
From: SJ Park <sj@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: SJ Park <sj@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] mm, memcg: memcg is tracking changes through a dedictated git tree
Date: Thu, 10 Dec 2026 07:00:31 -0800
Message-ID: <20261210150032.98656-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axqmiapQMdRk-zYn@tiehlicka>
References: 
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

On Thu, 10 Dec 2026 14:18:01 +0100 Michal Hocko <mhocko@suse.com> wrote:

> On Mon 07-12-26 17:39:52, SJ Park wrote:
> > On Mon,  7 Dec 2026 15:07:55 +0100 Michal Hocko <mhocko@kernel.org> wrote:
> > 
> > > From: Michal Hocko <mhocko@suse.com>
> > > 
> > > memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
> > > RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through
> > > a dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
> > > tree. PRs will then be routed through David's mm tree.
> > > 
> > > This is effective since 7.4 release cycle concludes.
> > > 
> > > Signed-off-by: Michal Hocko <mhocko@suse.com>
> > > ---
> > >  MAINTAINERS | 1 +
> > >  1 file changed, 1 insertion(+)
> > > 
> > > diff --git a/MAINTAINERS b/MAINTAINERS
> > > index 9b112419e48b..87fd8c40cad4 100644
> > > --- a/MAINTAINERS
> > > +++ b/MAINTAINERS
> > > @@ -6870,6 +6870,7 @@ R:	Muchun Song <muchun.song@linux.dev>
> > >  R:	Harry Yoo <harry@kernel.org>
> > >  L:	cgroups@vger.kernel.org
> > >  L:	linux-mm@kvack.org
> > > +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
> > 
> > FWIW, I found most other mm component sections have branch names, too.  Would
> > it makes sense to add the suggested patch baseline branch here?
> 
> Thos are mostly auto-generated branches for linux next. They can be
> rebased so I do not see a particular need to mention them. Most of the
> development should be either based on the last upstream release or
> on top of other changes if there are dependencies.

Ack, thank you for clarifying.


Thanks,
SJ

[...]
