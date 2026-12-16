Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464629;
	b=cjCr7ycpH/rh4PZADP67QDEXCCUFXzwInaMwsUoP/h/+IKILkhw1TsOpCQGdHnZyHgFy
	 TeMGcgkF63srwZBr9YNkL75WAJtIyMGcgeoPTQJwkkO8Nk6z6pENoNyiEsyH/TCyWVr2W
	 xgmug3zfn5FkKZqaUHUynQi6QLwhJCd502CMNOkNyp/wMiiy1cKbTpqK9cVNrqrGxQ0vB
	 U1JlJUJ2G0GIC6/5ck+i5XSfY/yz3KLUZ0nj1E70PJ2JEuTZ2FdXH/eQj4MrRe1xu65Z/
	 4rA27J4tSmRmuxdfjYkhtxbbjpL8FV3T+2+1xIvtlPm9er5oDSopMjYx4lgcvh/v9XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464629;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BSSKqp85kdCm71wrEG/kVPaYTwEWxWFRr21skOESfIU=;
	b=JME6ifT2IPpV+OlIj+HkE5bbgZUCiz5WMSOW03omvvqXeQcBrVSFFjD5oyH0wpCHx8lq
	 tO/4vTxPFrwpWxoomc7kX+n7YCSr62ISvz10sqddcNzfvJHzailhgFMvct/ImYXcXYxwF
	 cCPugRuiX5M10fyjRTQv4h7RjC67FwUGENdJ5Av8lPZcadqIrFCm6UozfBSp9dQQllssO
	 OwXN3XmEsy3QjsVrvm/qyzZFkitd4u3IqtaQmbRhKwxRjiGRXkqWxMsxLjtlWMFLtTrcE
	 TRZa8uPxOO7qF0yEaevmYftUHAVpReePVIvMq7B6UmbLMesAtQytR45EXxYzKyiKUYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhDuRi2X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98DE606A31D;
	Wed, 16 Dec 2026 23:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhDuRi2X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628011F00936;
	Wed, 16 Dec 2026 23:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797464629;
	bh=BSSKqp85kdCm71wrEG/kVPaYTwEWxWFRr21skOESfIU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mhDuRi2XjOj+5aQumIrUFDnrmCbfd1Ozi4EYIrNc1zddXhurgKJV2bl4ftNDhL8jv
	 AaD7/KIblhiz7GmZL7IcVJPr6EimjIorvFLAQsMSr8ctB6R/SAxyLd6brDdIddlHGX
	 G35czrRLlJi4fFXbksDcB9prNpaBbwjdUtxtfHJUatbLsv5n+HdLg3VFaQjheDZeKF
	 JihD+2jSrDgcLktlCNdXuLHZerj53UFWdFOvKQ+dp95se7hYkSY0W1WTICwYmr+3dL
	 bFrr4p5SgqzSRfkqAoIIGG6OGS8uiH0/1b1hxa1ISwVWkbn76mQgY6fz18CfExRDfr
	 VmSTWM8O99Lgw==
Date: Wed, 16 Dec 2026 15:43:48 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Chris Babroski <cbabroski@nvidia.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <pabeni@redhat.com>, <davthompson@nvidia.com>
Subject: Re: [PATCH net-next v1 0/2] mlxbf_gige: disable MAC after panic
Message-ID: <20261216154348.7dad8b55@kernel.org>
In-Reply-To: <cover.1795206150.git.cbabroski@nvidia.com>
References: <cover.1795206150.git.cbabroski@nvidia.com>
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

On Fri, 20 Nov 2026 15:24:01 -0500 Chris Babroski wrote:
> On BlueField 2 and BlueField 3 the MAC HW is designed to repeatedly send
> pause frames to its link partner when the RX FIFO is full. The internal
> Ethernet switch on BlueField that is connected to this port is also
> designed to stop traffic on all ports when it receives a high number of
> continuous pause frames from one of the ports.

These patches fell between the cracks.
If none of the AI complaints are legit please update the commit
messages and repost.
