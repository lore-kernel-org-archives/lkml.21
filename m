Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403228;
	b=5ie+ZWq0y2XrMXh2Y3mQ0BxlJcEVTc6y638C/Vuls2dWuWaSqkb9tsvvThLwjCApnUTI
	 HlctO0fYHxaZwtWGEXb5xwEs5Lm8Wt40l/o/Qp+SUFzsLyyYC91BuDKMuH4Z/DPE7FGou
	 uMNmADdPzuxj5QaibSOU5k458SsKQHGe7Xgbe4HQ9bV0rwxRkVqk7ayMyEJ8yEK4rNpki
	 2jECck4Us3H5VC2DhnWhPLdHHu+b1fSP8qx2wBT/gDvnjoDMhcluk8J1pzU0sLpBaD4x6
	 3DilEnEhGp23A9yHcVulMYTtQnVZBMGvWpQCZc6/KqtB4CAy0hJ80NCli9fOPgjQWOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403228;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=2BdS4tXOUY2i1U4Eiz/xVzu7HTPceXKeb5lcfbXcs5Y=;
	b=0+XVPgFpvG7HeZoupQW4e+uZ29KYLe5KXxx9thttGU3WaRNu7v9rjRyUsvKyrp28KsYL
	 WGC34jz6Ftnty0hDrisdObZAUWDSg1cxQRn1jLv+CQK9tlCSn1glkNF66TTYo7k/agxAs
	 4zEVkrb/1Av0b3YwdaHCRildpXeJJ7BOKRsZGS/d21Dh7FOD6qe7GO2OUPGilRZshc0IK
	 iwMEtuI7oMN1pvY25KnPZFKmlVgHkifedGZtAoOb5Qlw8v+m7cfCaOnV24vpEjHsCcfib
	 GllTFKMsx44mH9KsS2BKtCM4gAxAtZKLfYHvLNoO1LJxd8aLBEwSzZZRSOZUKYF42IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Rjypql8Q;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2741606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2741606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Rjypql8Q
Received: from omf10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 693A5404A1;
	Fri,  4 Dec 2026 16:53:40 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf10.hostedemail.com (Postfix) with ESMTPA id 905B130;
	Fri,  4 Dec 2026 16:53:37 +0000 (UTC)
Date: Fri, 4 Dec 2026 11:53:36 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, Tejun
 Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Changwoo Min
 <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Linus Torvalds
 <torvalds@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin
 <sashal@kernel.org>, Zicheng Qu <quzicheng@huawei.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after
 renice under SCX
Message-ID: <20261204115331.01dcd127@gandalf.local.home>
In-Reply-To: <axLrTuS-7A1nfa3_@gpd4>
References: <20261204093507.424049cf@gandalf.local.home>
	<axLe54vTUeRzDJdk@gpd4>
	<20261204105914.51a4c499@gandalf.local.home>
	<axLrTuS-7A1nfa3_@gpd4>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 905B130
X-Stat-Signature: 4dif9soimf8owhue1cspe89yjm1sigz4
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18fC57lDDGLKXjRwVlNYxtcHId/WOm/OYk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=2BdS4tXOUY2i1U4Eiz/xVzu7HTPceXKeb5lcfbXcs5Y=; b=Rjypql8Qff1wR661DANdmQa3IyLDJFTUrAEG1SjIGEoIWQqFHKOpKypjgp/ylA6I4UvQr5WYlpLAk52aa+sTqdsyU8BBmL+0yqwXQ6hjdZr0Ut84mdoLRUkxYHKUTjram+g8g22eqs4LiX21HNHegwgQ0T94w31/FD06vExb1ro=
X-HE-Tag: 1796403217-563677
X-HE-Meta: U2FsdGVkX1/1chFIKAkseE36nMXZuuD0wnQ4iWoDCy3Wti8Se47n9B4RT99N8XcTSOKih5eiPJPcdh8v5RwuKmj1RP8d8YDkCWstz/2PAem8JDQzkhaZyalkGbHHlkGd8fOvkWuHLy0A+6jrOmJo+DN3GrYEE+8VJo7jAJCBEoSM57grMU5nqalSsqbBkBJoNmQs9gvp37g99uuwxfAFdWyXUvKLveIjCcCM0FAmqtSjc7WPb0jW3H7yntNYcuIul6HDDSyIgILHj1xLX0hk5sRtP4pDpLE4qCyoNgwSmDFJHVj4wrdYN2YJ6ae+pKOrhOQgGsBrUSr1SotrC5xQEclzgGFsdB46ehczi2/LIOZQYT6CwFI07Q==

On Fri, 4 Dec 2026 17:33:18 +0100
Andrea Righi <arighi@nvidia.com> wrote:

> Hehe, tell your junior AI engineer to check on the list for similar
> fixes. That should work. :)

It can't because lore blocks bots :-p

-- Steve
