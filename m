Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.242.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004811;
	b=aDgfclkCWfBKnnz+qsLiTkYJbMI83KSdUPt0KFIrl2uJDTXh/aZuCcSpnzTWxzlE/h+B
	 zohEnwTGqTU07sgRvulTLDrMclzpvPSsCLfR3XP6sqx+Ev4V83WTNlbofgjEauIeq5kIG
	 eam3gcV+KRGDjjYwca4LNfiQSlmT9FbJccjOoadgRM2bMefMGM7FMQGAKAfNEAodi+ODu
	 azkdujezK5LhOS5n5Gu8rnmYLncsbo2xD89v2XqeOEXJwz+0RhzLnqtDKch4sHdLiXnns
	 pwmhtgMvBnY5pLpeBl4yvSMfkpPL8ci5MmG+PI6yT9FNLmugRjmQhliYjx6xCFxtHwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004811;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=b8c8tybzxWMZXFyg3hQmCvfbHM1DjKYrt0dt4BA0i/w=;
	b=AFbu5wdSTe7qD6zzBOd7VuRDG+SoHvp7cjWX4pVxvGH7SIZGH3I+HLDMkeahnqav4VMb
	 77yQdFQM1NH8iy576I7zj9IC7bfnxkCG/yc1VXVpye+n0gXdfFWCAku0GXHLOLxvU7wuz
	 tMqZ1sDR2cE+2al6DwjPqnZRmtsSEMYsn6MiEYaJ4m9kz2LKXWeZGidTM5pJWaiqZFvp0
	 nSmOkce25l7A8b3Vu0wxQFJSr6LHE5r/9bQN43B56DgV0Ccwqrup4JNuCOdTe3tldoSkI
	 1ipdMFelBJSX2RCEwTwIf4pP6ZOx2BzleeGi2P+VxUPX9kwb0+OrzZ7t4LwuwJ4X8eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=davidgow.net;
	spf=pass smtp.mailfrom=davidgow.net;
	dkim=pass header.d=davidgow.net header.i=@davidgow.net header.a=rsa-sha256 header.s=201606 header.b=RS83sxXK;
	dkim=pass header.d=davidgow.net header.i=@davidgow.net header.a=rsa-sha256 header.s=201606 header.b=g9G1GyLr;
	arc=none smtp.remote-ip=203.29.242.92
Received: from sphereful.davidgow.net (sphereful.davidgow.net [203.29.242.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38563606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38563606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=davidgow.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=davidgow.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=davidgow.net header.i=@davidgow.net header.a=rsa-sha256 header.s=201606 header.b=RS83sxXK;
	dkim=pass (4096-bit key) header.d=davidgow.net header.i=@davidgow.net header.a=rsa-sha256 header.s=201606 header.b=g9G1GyLr
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=davidgow.net;
	s=201606; t=1796004808;
	bh=jz8FCW1WlgLiFdVtW+zLJHOXCsaxw7H+mqB2qtLM8jk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:From;
	b=RS83sxXKoA/88cCbxnH5sWquMu4oHpaY7XR1kPjL8XKtFbKq/OGVzPKbxCz5ZflV8
	 e9nEUVz8RoaaTUhAbo3CHIb3BlCmAyGdKBAaR6orE6Q0bDHh4mPBThJP+tlJMiendc
	 1em3ZjDqO/2LcyiKIi1hFzDwc0zI1+pOIQG4BgYDGl+wH5G2taoqEf3G6LUzwz8GtZ
	 lEME7fDRYMBM9cnIthKhDT/54QgOiqly4zAME/NOz8IM4QgKRPPBnoe3jXBHm0Mqz7
	 A6aSnyvkoOQNHbmNkg6M34FXKIxtqBJLAJbCvGWPddV0P95EKZJw/n/f8QORmVwqYd
	 /9j+7v3vNMulMskF9i7MQoZKgyZcEp+FACdUtx94YknqhA963lp/O+wK4AiPjhi59G
	 lftW+eDiif31Fzr9jwbdS2cTQk+tRdp5iPssCIhqDwKE6mpaW0tRd/JmCAXxZS1v/t
	 mEfpT4Hl69bscOvLu4CfxEvzfY1OzvWuDWcGYlAmbBcOfVICC689mwHr0pLdYb+6SM
	 VxoAg9A1cStgtcW7eL8cy+60WKyBGYhpXIPlonkM5XUVzzYW57J9vA5Ox5a8CU2gBt
	 q0ex3lr2PX52s9qyYxQT3tqIx0+n7wZBOQ5f/S9pp25O743XZ8jClK2SqY3l5eH9Oy
	 Ek+YHsf9DNGYr8NbNkU1nyRU=
Received: by sphereful.davidgow.net (Postfix, from userid 119)
	id F0039200D36; Mon, 30 Nov 2026 10:13:28 +0800 (AWST)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=davidgow.net;
	s=201606; t=1796004806;
	bh=jz8FCW1WlgLiFdVtW+zLJHOXCsaxw7H+mqB2qtLM8jk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:From;
	b=g9G1GyLrNTL77+0KMdBjdi7R3AgK4NHTk3P6LEpciddDgzI/k+7csbd88cbJgUth7
	 rZhfQ5smgqNVEDKhNtJkTkyw3ffDOsl3m/LIT0cMJQwKi19ARjC9cN2YjrmfVKe1nV
	 LcZo7UAl9/6TOkFy2NF8d0/vTxkL/sOsl9XMi+mdJKn4FBQaxg0PPI6fly/FeuYBIz
	 O0G2IzE91A2NBMfX2vUMpCPJnzwE+kKbUTLVyw3Ny/eXRcjCT3RKPx6vUfr5TbXjIY
	 q1N8bED57EcBkOcPURmRsc3iKgL0QI1X3XmN28MnkJpnGhLtaXx17sOGzUoj3O8MXN
	 8w7gWeA/bGtFiCiq1mxHJNEw7/mL8mB3SKGh6Mtv0G/BZmpVUuZoE6NGhqVwPgkCbK
	 oj97DTfpy9B6iPcDQDkI0MfdBNUe7twK8oSThB+mIrxgqs/G4tCXD8yZoLJRrxee3J
	 iyqiBtfM9maCIomYdiWps6YXvfOmDGiECZvOPu/GX8/GMUsA9lRRot1XU3ouKymRbP
	 YthmCfMEgabPqscYY9ZsTTc8a0ozXaFOWs5/FN5pCiisxDrbAMWC4nbKD4ZOuziwHG
	 pyPdQci6ABTKy36CwKLavgyaEf+8374cFImwWH4aaLYJOgG3y5XP3f6b9HZY7SB5cl
	 gMfLQSPApb4gz/7tQwholiWE=
Received: from shelley.lan (unknown [IPv6:2001:8003:8802:7000::41b])
	by sphereful.davidgow.net (Postfix) with ESMTPSA id C5A3D200D2F;
	Mon, 30 Nov 2026 10:13:26 +0800 (AWST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/2] list: add KUnit test for list_cut_before()
 empty list case
From: David Gow <david@davidgow.net>
To: Ziran Zhang <zhangcoder@yeah.net>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 "Paul E . McKenney" <paulmck@kernel.org>, 
 David Howells <dhowells@redhat.com>, Jonathan Corbet <corbet@lwn.net>, 
 Jordan R Abrahams-Whitehead <ajordanr@google.com>, 
 Marco Elver <elver@google.com>, Nilay Shroff <nilay@linux.ibm.com>, 
 Edward Cree <ecree@solarflare.com>, Simona Vetter <simona.vetter@ffwll.ch>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20260918081026.8050-3-zhangcoder@yeah.net>
References: <20260918081026.8050-1-zhangcoder@yeah.net>
 <20260918081026.8050-3-zhangcoder@yeah.net>
Date: Mon, 30 Nov 2026 10:13:11 +0800
Message-Id: <179600479137.2769493.6644856306954867914.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=331; i=david@davidgow.net;
 h=from:subject:message-id; bh=jz8FCW1WlgLiFdVtW+zLJHOXCsaxw7H+mqB2qtLM8jk=;
 b=owEBiQJ2/ZANAwAIAcYipzoZDNtCAcsmYgBrDNvDGLBW6H5mrty4EL+sdfrK+8VR4B16ssD1i
 JJOM47Pn0+JAk8EAAEIADkWIQSmmTCaqhqZOsxDGC7GIqc6GQzbQgUCawzbwxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQxiKnOhkM20KmBxAAmj59kt76r2Fl5OT84wIlrvSGs6+AUSL
 wkWH4LEtDYNc2I/8qVtQSxUyjBDM7wwEOQz8L840sfpowWQ7B8ELCI2vEWPbE1mJBXGpGw2kFAJ
 K7OcZ2lpA0HkRzmf6gfZu6DUl2kcxXhobZ2UuLhPA/Y+zfpPtEmVjzRAEZb0Ez8agyH/CYzCmx0
 IC4cXl1AkfxLhMof96HsV/2o2++1FRfZGCFlQXybps2MxV5jnal9lG6ufX+OXKkOeBfhphET0rj
 6diUTLY26CPgKpp0waVDrbGS0TTvdGAlhhnn8Dyvo5UjtyMv7Tys476xcCwC7BUsJXMjOz6kVId
 Xifnwst5amUVkdesEmIAeDoTCIIABq9AM1mkrFQUw8KXklJ/Yf/gj6HtHc/OpnXZ0Z7MzpIzWAr
 UYwc3ln3yIaL+OxvUsri8UaoTYjyfreDVqkXsGUVR0YLP/6iFRtVcffFxc/D5c/WuRAk0xjfsfI
 HPcXyQli1vzVBvgHA2ec63PsZU0wryFBUuVXgErYJY8q2RFM7T99fS+rZqygQjrstovqJD7ZK4Z
 1aqw/VSPZsL/kA0nh8aY36ek4R5llQlzK+fOs80zS9CMc78glP2P0bLlFrEllRHn4Ap/recbCGI
 B0o9GiLibq1c2GR1vcz0a6N5qkpyjZqMhUngOcEcv34uVRkkh7Lc=
X-Developer-Key: i=david@davidgow.net; a=openpgp;
 fpr=3B0A53B1D9DF6AAC59C230322A821C5AD66AB03F

On Fri, 18 Sep 2026 16:10:26 +0800, Ziran Zhang <zhangcoder@yeah.net> wrote:
> Add a test case covering list_cut_before() with an empty head
> and an entry not on the list.  Without the empty list guard,
> the call would corrupt the head list.

Acked-by: David Gow <david@davidgow.net>

-- 
David Gow <david@davidgow.net>
