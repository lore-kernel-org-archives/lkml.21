Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627847;
	b=PhMrvZnoQh1UqW9BAA91hoHb3QdE7JzbJYr9rk4tli+hoZjjOIXbMP13qb3nwGZD6rUG
	 joEx9J08STZZkfOmpLxhQlslBP7kMMXXM36MqmGaTur5Mo+DxB5v78sNm/E8ntvkzdIny
	 z0L0gLZwgWEDUnk22QMYeYMGRqMXatg7DN0/p/vGYElbrkNgZOF5kTqhyzNpUs68Zii7v
	 wVoM4ub2iJrcvG2Hjiti8cg4wlhJrnK5dBYfEfoOo35hlwvOlcWv9jLDhb6Rz6aITWKo3
	 dxNoys0vf7TGs/N1wq1pkYFBd78v7afhN8TS6d8CtLkXzGiaPtXKARzR6m8cqM8hbMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627847;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+C8mZRQ6q2uHXLXzjy9UK2A47zwfu3UcM7yamZBZpL0=;
	b=1SO1KSs+bn59zDKbPW0+yYHtqXXjNDWw4PxnRfWYWz+F2w0JFFFvixSH0bGzXK1aUyGr
	 2hF/ePzwveKlSsJ7WhpIDOyLRtDOD+0UP3EzW9WrEXSnoUEaPWA2nyeUwR5wGI0KP9psW
	 phqCwRWVmJZfyjNOv8UlGPkj0MpsUALmGpyeI99B28spzo1kA80kjX9c/2TzABJfNJzKv
	 yjbnuwJGQWRT78l11DH6Dsrp2AghhTNG7dRAsmhztbE544hNeuR5kgHHaAkJ6J8OFpPz8
	 lSKE4x7Z47fyHW1zF6aPQd7cOltymRcIUX4t4ExQFzUsscf0thI5tX+ZErNV7B5s38A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZInN3LE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2C9606A31F;
	Mon,  7 Dec 2026 07:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZInN3LE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61091F00936;
	Mon,  7 Dec 2026 07:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627847;
	bh=+C8mZRQ6q2uHXLXzjy9UK2A47zwfu3UcM7yamZBZpL0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UZInN3LE8M7g9LrGtSttEmAIVk/QuZeyFkK7ttVa/lhNMfVU/3/qq2VXTlcTdllpp
	 mEf819evCm+WCJODLnE+hveIrTi95y5P8l/+IVycTdGQo959qoxKyU/vvMvUT95hjW
	 ok61F+e2gY7wOzw0fvvjZX3IajojVvaToB3UXeW+S3VUn5co6z3ssFOkE8EdNcAcgQ
	 UKpsR72xyQjDlpSHHi7D/7ScESs81EL2pxFDb8F2Ye2j1UeDEvHBm4PdoSUgsUANh4
	 ofppRA/lf0GthLvie+1CMbWgpm4h5Iax6WsVEvo0PDq/cEhqOv8ge+IJh4zIDHgz0S
	 dJ0Q0tey4iTOA==
Message-ID: <64f39b70-c622-4222-aefe-4c8925fd21d4@kernel.org>
Date: Mon, 7 Dec 2026 08:17:20 +0100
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
Subject: Re: [PATCH] dt-bindings: mailbox: th1520: add compatibles for other
 mboxes
To: Icenowy Zheng <uwu@icenowy.me>
Cc: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>,
 Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Michal Wilczynski <m.wilczynski@samsung.com>,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
References: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
 <179662345195.586375.8520878504877754859.b4-reply@b4>
 <e07e2e38c2a91e17a1c6ea76c6b3287f84356b98.camel@icenowy.me>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <e07e2e38c2a91e17a1c6ea76c6b3287f84356b98.camel@icenowy.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 07/12/2026 07:21, Icenowy Zheng wrote:
> 在 2026-12-07一的 07:04 +0100，Krzysztof Kozlowski写道：
>> On 2026-12-04 17:32 +0800, Icenowy Zheng wrote:
>>> The TH1520 mailbox has a weird design: for the Nth mailbox, the overall
>>> interrupt control registers is in the Nth 4K page, and the other 4K
>>> pages are 3 individual channels, so mailboxes with different ID behave
>>> differently.
>>>
>>> As the user manual assigned names for all individual mailboxes, add
>>> compatible strings for the previously unsupported mailbox with their
>>> name at the end of the compatible string. The currently supported first
>>> mailbox, called C910T, has its compatible string kept unchanged for
>>> compatibility.
>>>
>>> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
>>> ---
>>>  Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml | 6 +++++-
>>>  1 file changed, 5 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
>>> index 0971fb97896ef..2d548abe8fd6f 100644
>>> --- a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
>>> +++ b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
>>> @@ -17,7 +17,11 @@ maintainers:
>>>  
>>>  properties:
>>>    compatible:
>>> -    const: thead,th1520-mbox
>>> +    enum:
>>> +      - thead,th1520-mbox # C910T
>>> +      - thead,th1520-mbox-e902
>>> +      - thead,th1520-mbox-c906
>>> +      - thead,th1520-mbox-c910r
>>
>> Missing users, so this patch is redundant/pointless. See also
>> requirements mentioned in submitting patches in DT.
> 
> Surely the E902/C906 mailboxes currently have no consumers capable of DT
> activation, however OpenSBI would take the C910R mailbox for implementing
> secondary core power management -- currently the downstream OpenSBI meant
> to be used with mainline Linux device trees has the information of this
> mailbox hardcoded, see [1].
> 
> [1]
> https://github.com/revyos/opensbi/commit/1b8e883a7368676c2bafd6236dfd2dd5edabe067

We need upstream open source project as a user and what you link/explain
above suggests downstream or fork. Also, commit msg should mention this.

Best regards,
Krzysztof
