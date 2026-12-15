Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338398;
	b=0TzezzGSDlAO+J1SqhM/tRspXz+nlMklmQu4B13nTk6hqIud4JiSGHhfaTtejIbGIv42
	 2wTj0TX0PSKXTUmxdHvmj9KEMpJfvQu7M39yso4b5hkFFowS+9HKx53vVILQFEXwUTOSz
	 Gvfkj5IMAwnGq4rVP5/2ErFMDUdbWh2iR6+30RzdCEYBMlNsOPNj9NzkJu4PaMPQXrGjf
	 1/H2m6xGf2W9SvGwJeMIyLLUIr+Qyt5t3DlAQfR8xtToLx4qnuxTfBM4OdQfhzaRcOyW0
	 Vx/lOqTzEhiTaTAds+YWtNfS3Q4DYW8iucDZtG56DDBtLmAQUk2RDgZPax0r1x59gVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338398;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ezQrKTt+NvXY7+ZXGwRZrrJr4psfS9VkXwpt5yKo6dM=;
	b=R5RTkpZ6bhrCib+SCO59TDDvVAh1lDm8RwyizUwL89wz4otVqlxcpfgh2dOpDnHwSzxf
	 Kp9zLPg/sbZP7+Xv1KmNZtA1WRvx8Up904K7D/DUcK1OoVxCEK8tbMrhJJ4J+j8Sx7eUW
	 H+PN0wSo0/HvVrTZwbT1x+F0ecWOQuM5L+lYzAXsDycE4NFXEakd6BUc6+LlShBD6/lEF
	 bCZO2a7we/RJ8M2CPZDwzgMBLN4+c1nz5gNGnOUljTqXhMVh3Gt1BaIgMtDmkz/hxf7VL
	 hg79PArMXol+An1Ow7ZHt52GkM+NHz9sscm9WuqSmQ4yI9MvX1rd0Hid79+U3rJt82A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MoCvsQ87;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B6F606A31D;
	Tue, 15 Dec 2026 12:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MoCvsQ87
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DC571F00936;
	Tue, 15 Dec 2026 12:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797338398;
	bh=ezQrKTt+NvXY7+ZXGwRZrrJr4psfS9VkXwpt5yKo6dM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MoCvsQ87ObUpQqaUiDoiyR8Z6kGCwcy32VNZMNKf9ZlHno0Qnz33ZP/udTVgddcCf
	 M4CZy8metcS5xobVXMhOW8RI7He5s635PMJQQHp6wQ9HFita4ApNNXdpYfywzkbpxO
	 BYRWhtFvDsy3bkFVfKtKmNzAe2LVNu1ICs834owA=
Date: Tue, 15 Dec 2026 13:29:45 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Salman Nabi <salman.nabi@arm.com>,
	Vedashree Vidwans <vvidwans@nvidia.com>,
	Trilok Soni <trilokkumar.soni@oss.qualcomm.com>,
	Nirmoy Das <nirmoyd@nvidia.com>, vsethi@nvidia.com,
	Varun Wadekar <vwadekar@nvidia.com>,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Mark Rutland <mark.rutland@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>
Subject: Re: [PATCH v6 2/6] firmware: smccc: Add support for Live Firmware
 Activation (LFA)
Message-ID: <2026121506-state-pelvis-bf9d@gregkh>
References: <20261214150734.984329-1-andre.przywara@arm.com>
 <20261214150734.984329-3-andre.przywara@arm.com>
 <dc3ee02d-b6ba-47dd-975d-bbabd0ff690f@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dc3ee02d-b6ba-47dd-975d-bbabd0ff690f@arm.com>

On Tue, Dec 15, 2026 at 01:16:07PM +0100, Andre Przywara wrote:
> Hi Greg,
> 
> can I pique your interest in this new sysfs interface I am proposing, under
> /sys/firmware? That's about an interface to trigger firmware updates without
> a reboot, described in an Arm spec called "Live Firmware Activation" [1].
> All we bascially need is a way for userland to trigger SMC calls to the
> platform firmware, which handles the magic.
> 
> I am mostly interested in a high level view whether this interface makes
> sense, or if there is a better way to address this.
> Some overview is in the commit message below here, also in the top comment
> in the actual code, just a bit more below.
> 
> Link for the whole series:
> https://lore.kernel.org/linux-arm-kernel/20261214150734.984329-1-andre.przywara@arm.com/
> [1] Spec: https://support.arm.com/documentation/den0147/latest/

Top posting?  Ick.

ANyway, no, I'm not looking at any new features until the new year, just
resend it then please.

And userspace shouldn't be triggering firmware loading, that way lies
deadlocks and other nightmares, you need to prove our existing api and
interface doesn't work properly for you today, in great detail why.

good luck!

greg k-h
