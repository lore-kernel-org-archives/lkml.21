Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594813;
	b=Bw1KXoz199ZjBz1OpM8mBnDEgLl/0ZtLFSR19x+z3L6/POT9aNh9FyI9mACbFaTeYoOL
	 +sr7Y30RuRrrGnETx6O93XatgbAidCzv9NTxh4/pAjIjKihezWsbx/4f6rx6tPqC+ksvb
	 NPLuy65xxsgGSvdAALB5MbXDA2M+NwfZ9Uk9SsvBjiGOTz0cQ1VWslNTMsUeMAL3dS97X
	 peMb9JeJfZPXH6oa8scCI9nLiVxVNprDTtvewLMnYZwiyBG68iGjQCNRPsO4aSCTLwZ7x
	 5hFZN4i5lZcQgUF4lmlLGpSSRNPnSBLyYQvuYdD5ez/DMq8/HlDtZlJz8vHu/huopyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594813;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5KjoMPQu4Z8yRpc7e1fSRjhcTfknfoOeN5GrD8dmKm0=;
	b=1uHN+AQESLgfxuQtSjsJN7GulGuDb3BE2z2TNYNptOfhxCyOF/zy1rNv+MyN6UE8LhMf
	 j0fba/gW7sxqSoqatJHtQp0ckXAHfnex3+YGnIPD8J0ena8J7fu2PYrLffn2mIKYmlIQr
	 8WA1dGEsCQeFGuKqzgq3WVi7kAj20XbLp6pehSBMQMCrxVOr7G6wqOjrSJDh2OXdlxbnR
	 TCUKqkA7tpfLQXluAOA+h8MQsr1kwUbIx2bcAjLsbXETUib9VYVhsvwKMD9pLPNb4f3hR
	 ilZy4vLS1SSGFdrwfmgrULszJPXKkGiu259C7SWgFKaRLBV+7Wxw4/Q5P0kjrLmzFfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BI+hQ1xJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EB9606A31F;
	Wed, 30 Dec 2026 01:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BI+hQ1xJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB6D1F000D9;
	Wed, 30 Dec 2026 01:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798594813;
	bh=5KjoMPQu4Z8yRpc7e1fSRjhcTfknfoOeN5GrD8dmKm0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BI+hQ1xJrqD40MmiwenqpssIwWWUYALNkEnUH3+O6/6HQiEngVivq0as81bHBkDMU
	 D65593r8238njVBC0rXZC58y1APwrt4nkcl4zs3cV+7sLtyR/yuL0OhX1q1gJZNLJn
	 RqHUsR/9LMC9ejwqezm8/t3qc1+y1SaDw/YzjKvvfEfl0o4d7zKlQXhMA3zEmib94D
	 hu1encx3DOgBkTUnu/53GN7whyz5cQzrE4f0LooSvuGDuQj87/AKcCJe5YlMKirmdL
	 EqJxVsv4vokKzA1SDfRRaOABNmO1iZYw+xAQfZ1UJWCEazxNuAGqlQ6fxsJaZ9d5AH
	 9Ypgg24vq7VIA==
Date: Tue, 29 Dec 2026 17:40:11 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Brian Vazquez <brianvv@google.com>
Cc: Brian Vazquez <brianvv.kernel@gmail.com>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, Madhu Chittim
 <madhu.chittim@intel.com>, Joshua Hay <joshua.a.hay@intel.com>,
 linux-kernel@vger.kernel.org, David Decotigny <decot@google.com>, Li Li
 <boolli@google.com>, Emil Tantilov <emil.s.tantilov@intel.com>
Subject: Re: [PATCH net v2] idpf: add read memory barrier when checking Tx
 completion descriptor
Message-ID: <20261229174011.615aaea5@kernel.org>
In-Reply-To: <20261221194522.946791-1-brianvv@google.com>
References: <20261221194522.946791-1-brianvv@google.com>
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

On Mon, 21 Dec 2026 19:45:22 +0000 Brian Vazquez wrote:
> In idpf_tx_clean_complq(), the driver checks the generation (GEN) bit in
> qid_comptype_gen to determine whether hardware has written back the Tx
> completion descriptor, and then reads the remaining fields (qid,
> compl_type, and q_head_compl_tag).

Let's try to address the sashiko complaint in the same patch, no?
-- 
pw-bot: cr
