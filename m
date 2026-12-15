Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344414;
	b=hoE0ivDKa1z9v3W+JZmDW1gqQdPDJTX1Q2fFl8SWese3isr8Jc0v7QDXRLO/9T7uXeqZ
	 v7vc2bELOBoM4s49o++KhMSQRnNe84PKhVdtmm8Inq/HqkBMKmE+Pdh6qfuON5QAo+uXF
	 RYdCNHIq+Q4j3EvluQUXsQWxH5oJVzwRzPE2Dbs3tJQsxYGEDDPmu6r6Fpy+JHluottA7
	 qqJpRhBig3QJJEceHwY673fpyWQvBwObI9vw8ye2iDcAhE++wCwUV/iBdjmdGfPryptdl
	 Fu6hTE/ZrYB8jNCjk47k+GKgGxKxrbcGl7462gyP+rGVab0M93kGli6c4IXm2Ojkt2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344414;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vh9nv2wJYzh67oVUUp4lhGq2F4F7rNfXlLbscy+943U=;
	b=4WQ86A7mEpxRPZqAtFW7YBT+dEQdiC/Jxlunzyivx/LK60g3ZstR17x07743QXvNEmfS
	 BsB1LP+lEPjdKNpEM3s7qsAXbo/6TFtbYsb/4FKAQyFASBZ8a/gdI+dJ86F5NXfpQMMnP
	 FL6lt0dtnaeOOZFFj5nFKZBAa5XutIolJUkOE5xlEepYgecOpje1gFqMiigh0W0qG9nVP
	 sVM0UQQ3x4/45VqyjcGDfdFVTlEm41h72GsKdIJDYMDl5OxiXMMpLDHykZlU5fdP6pizL
	 rvNGy/VbYBLtzqEDlo1nXS44SdVwJE80pBGUtuFJtjRFok2rOQpuEIN9MN9jPHK7RHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGKbiGZy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20583606A31D;
	Tue, 15 Dec 2026 14:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGKbiGZy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE1841F00936;
	Tue, 15 Dec 2026 14:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344413;
	bh=vh9nv2wJYzh67oVUUp4lhGq2F4F7rNfXlLbscy+943U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fGKbiGZycy8N31nSeX5bccNc5OqtifVjvGdNxnQdGeSYB5uByN0Xli7opxPj8z5Rp
	 +pdLj/wFhPfSRjUrUT8jgBMmSgQBwM0VjYPRgMuJriuXfdjl4XAMmbb6wAmFob4yML
	 eFAOsw2La4KjnHiZCPzs4+hkvTK3Q0s75Sd6FrXVZADTkteQ1j50lTBbGDm/fr41Bo
	 ubjnrGnSxCIeAu+hT9tvnq+6d5A8ZLEsT/w2W5JhihA47fWKu4DvK5zDg3jnReB9lw
	 e8dLJcI24GUQVyyralNB2Et+gw9jpIjjj4g5BL57D355M3XIWP2MlpZIfNOdfT+5sc
	 +GNA+2DI0bJkg==
Message-ID: <cb69c56e-552c-4318-8be9-ab00ad1e423d@kernel.org>
Date: Tue, 15 Dec 2026 15:20:10 +0100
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
Subject: Re: Missing signoff in the mediatek tree
To: Mark Brown <broonie@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, linux-kernel@vger.kernel.org,
 linux-next@vger.kernel.org
References: <avw2yoxCfKfHK9Hv@sirena.org.uk>
 <a7337b3d-2621-4c68-b165-904f7b88e4dd@kernel.org>
 <4388067b-a139-4893-b5b6-e4604404d66e@sirena.org.uk>
 <5cb58689-7317-4e8b-8b0f-66f10ef4ce7a@sirena.org.uk>
 <a8c2b438-e07b-43e4-a215-8ba55e887f4f@sirena.org.uk>
 <cf7b3009-34dc-479a-b959-d80488810746@sirena.org.uk>
 <042ed13e-195e-4452-87a2-04f93ad5b10b@kernel.org>
 <c6d364f5-c9da-4a48-a45b-9bb98e512b74@sirena.org.uk>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@kernel.org>
Content-Language: en-US
In-Reply-To: <c6d364f5-c9da-4a48-a45b-9bb98e512b74@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 12:22, Mark Brown wrote:
> On Tue, Dec 15, 2026 at 10:16:16AM +0100, AngeloGioacchino Del Regno wrote:
>> On 12/14/26 20:25, Mark Brown wrote:
> 
>>> Still there.
> 
>> I remember sending a new pull request as soon as I saw your message about this.
> 
>> https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git/log/?h=mtk-clk-for-v7.5-v2
> 
>> ...and Brian did pick it up: https://lore.kernel.org/all/axGV3Ed_D_VnzDbs@x1g10/
> 
>> Not sure what's going on here?
> 
> These commits are in the mediatek tree not the clock tree, have you
> updated the mediatek tree?

Wow. I just realized.

No, I didn't update the mediatek tree, so yes I'm now sure of what's going on here.

And I also just realized that my brain is short circuiting, and that I should
probably take some days off to rest a bit.

I'm extremely sorry about that; I just forcepushed the for-next branch on the
mediatek tree, that will fix it.

To gitolite.kernel.org:pub/scm/linux/kernel/git/mediatek/linux
  + 40df324735f1...50bd86fad1ac for-next -> for-next (forced update)

Thanks,
Angelo
