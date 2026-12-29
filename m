Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582574;
	b=p0tuQBL9lzoUQHxa021AuMqs1tK7kffwaQzpKghewkhIh/B1EBy9uN+W617Vrk4o3BPS
	 P1/KwKfHdD0bEdIKXuZ9CZDhpjp63BkT8zeJKT7XIvOOCc5/9jS8fqIbm2whf55jrGtSG
	 w1HsipNiWCcT/np1FIJxt6jkkH3zuR1SI1ppv4tpKPohDlmbun9EvEBYRsvwTwkh6xHYp
	 0XPlIdGtfw+LZVMLJJu7HgtjBbHRhk0l3JkCKrJLtctLoyLI8BcOYeBH0mGgvqIu4gS2r
	 ULysDBlEcc/Znfcd8mof9OtO1XQzL033AMQOQT8Wz2uO3OSKzEobfXAT+o7vTDeNdjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582574;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LkUOyfVFZwnwpJZXeb/h9DoPe/nLlaerACEyoh0axtQ=;
	b=vSP4EJw9SkTpeD4mo+h936SzOfJZBErUf25WC2cSFfPvrKhK8fP1fE9kqsJi51KqYsSM
	 TwfuE053PYVsQ/F9R+nZlyrYkAzNFspJyMqlvueB+r22ahCENggtYKHlmw3M8lW9dvaL1
	 Ccs90TQLsF5dQXaHBY2OMRsLiWJeHkl1iFC//uDAe+gq2yXMBbedYt7h+/T9of2NW96YC
	 2DgfgpdBcQ0E7X3Dny56pKGObFrBhYrjlHj8TsUZ9RqCG/SN8KIJ6JDMwRhg7e2itsCBC
	 lcQLmbOlS/rF2v75TEvmp4QYCPNHseQDP5TGDnUGZpu4H/yE24hrNKgL9XXtNYd2ZDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yn1yKoWb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70402606A31F;
	Tue, 29 Dec 2026 22:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yn1yKoWb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00381F000DA;
	Tue, 29 Dec 2026 22:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798582574;
	bh=LkUOyfVFZwnwpJZXeb/h9DoPe/nLlaerACEyoh0axtQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Yn1yKoWbaNwvVmSvH3nvw0CaF1ojsLY+NfsxKG0ryJp846CyFCiO38kZKr4YRKkbl
	 383LifnLwQ9NeLbnLw3BWkBj20nc5L7tKw++FEsjUhowL4JhqwAvhkdEQ1MUyaHTM2
	 gLF2Nkla0oxT5PqcRqNgeEEmA5bXOD3cyhoJ2UjQZJfY99soiGc+Usvs3KGEe7lloO
	 duiTQ/KfWzOBFbzkbJwGaTQlvWepN6FIbhowMnbVEPYCljXdXrF8jWvGrUW4Rk7KH7
	 GvVGvkXknUQ82dFWJcYxcjUzl6NqQoOXTwVpSclezbaN+dokA1xsmUXQrZHmSIyOf4
	 5449BUm5qyxrA==
Date: Tue, 29 Dec 2026 14:16:12 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
Cc: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Jiri Pirko <jiri@resnulli.us>, Moshe Shemesh
 <moshe@nvidia.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] mlxsw: avoid devl_lock deadlock with port mapping
 and health works
Message-ID: <20261229141612.40029b41@kernel.org>
In-Reply-To: <20261229213339.9986-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261229213339.9986-1-wang-p23@mails.tsinghua.edu.cn>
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

On Wed, 30 Dec 2026 05:33:39 +0800 Pei Wang wrote:
> mlxsw_core_bus_device_unregister() and the error rollback path of
> __mlxsw_core_bus_device_register() hold devl_lock(devlink) while
> synchronously waiting on work items executing on the ordered workqueue
> mlxsw_owq:

Please do not submit more patches than you already have gotten accepted
upstream + 1. please tell your colleagues this.
