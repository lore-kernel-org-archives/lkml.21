Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885514;
	b=grpKwy69Dm2nGMnzLjACtSJp/38RvpVVU08+v41q34+VG+4ywOnXpykh9zr0U+tnMQw6
	 fyuMkq497EgFIMksJ7BGpC3iIvH++7gpcSmda0s6MjMp21yzyoKxpHGtWgtbgZAfnJWKZ
	 s//YlC8vt/Po7j40bapMef1CCDg55UtvcswXwn24XP8WeOrKNOq22hzQHI5KpI3dnchrx
	 nTmECouwszkVD77/YIP52gtjdJP2P12XXh1eG0VPbDfr75SwKTX4L2a4oNqjLBNDHCThc
	 ewL9zJlHraomLtBDv0PX68qQIx1YxySBl67AX4yL6w8rW9nF/AYHAB3Ut0Ehzy4bE0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885514;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:To:From:Subject:References:
	 In-Reply-To;
	bh=SthY1zb2gNfsjOOYhP86+aslSNI6DjgfaGeXUqpCgLA=;
	b=ASjE4RfCvQUxwiuYn6R9zLD0TJW7UfNtRE88z3OPTkbsZMs4j4nL0DuV14htPjtSWDsT
	 BSgOtJclh1y+axT5Qj4IYhtqT8WGKA8+y0wGUNZB7Iw8CP8tocS4gYBkImi0scqR4DVIj
	 xOp89QbuznrjHs/uPRTofEvlm7yiUGBbq3Xm4PBvQF6j84l3uJypSZOo0Brmo48ecN1RE
	 3QNAGtJnUMj8MuLXm+oN/JsTphn/1+0Zc+qSm6lFMo8tKFjOvybT+zFJpqsnPG1IEPQZt
	 77pchov2JNUWusKy4u5NxXQ9lvtlse8foeFBRx9zW+jSpAvNQ+ax5IydzrDss9YGSJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsQ3YUEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9F2606A31A;
	Mon, 21 Dec 2026 20:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsQ3YUEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E51691F000D9;
	Mon, 21 Dec 2026 20:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885514;
	bh=SthY1zb2gNfsjOOYhP86+aslSNI6DjgfaGeXUqpCgLA=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=JsQ3YUEYTtAgaVCyu3IdBIjjCcfjZYInDLoGtoa1zD7f5mXbZViyxk5Z+TX9vYGCZ
	 xORfVip4Xg7iXjQ81fMNfZloIcX+cER9+v1pCBYbDVVbqhMtYqw+MQmBDNhAJhnQo8
	 L6U3thUbVDFqQAzOQALI4kmE6yyvC4/VusbjiRtEqxu9bzfzIJvlmmJbMPI6GQzcPN
	 JXUWmv0OwKrMkhYbmldZ0T7RBuZA9HQSjM/Ac8e6aCEeZ4RX5QYFZhRW7mooOA2k/W
	 KyqFngexhaBuO/MBMU+05IcOKZMy3hYg7oEc813V+nGVQue3SN4fZyRt2GFthUzcYi
	 3E0I8dD+mVNKg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 21:38:31 +0100
Message-Id: <DNQP81U048OR.2K5KWHZM9079J@kernel.org>
Cc: "Mark Brown" <broonie@kernel.org>, "Matthew Auld"
 <matthew.auld@intel.com>, "Logatharshan Thothiralingam"
 <Logatharshan.Thothiralingam@amd.com>, "Alex Deucher"
 <alexander.deucher@amd.com>, "DRI" <dri-devel@lists.freedesktop.org>,
 "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>, "Linux Next
 Mailing List" <linux-next@vger.kernel.org>
To: "David Airlie" <airlied@redhat.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: linux-next: build failure after merge of the drm-tip tree
References: <ayk9fVtuh6G5pFE-@sirena.org.uk>
 <CAMwc25qZ+kBxVbpJFaHzDX6fFXPXo8BCast5OkBitHAa08s-EQ@mail.gmail.com>
In-Reply-To: <CAMwc25qZ+kBxVbpJFaHzDX6fFXPXo8BCast5OkBitHAa08s-EQ@mail.gmail.com>

On Mon Dec 21, 2026 at 9:34 PM CET, David Airlie wrote:
> I don't think this problem is in drm-tip, but we get a silent merge
> conflict when merging into Linus tree which has to be solved on his
> end.

I think it was, I checked when I received Mark's mail. AFAICS, it was
immidiately fixed by commit eb0220c1e994 ("drm-next merge fix: drop duplica=
te
amdgpu_vm_flush_entities definition") in drm-tip/rerere-cache.
