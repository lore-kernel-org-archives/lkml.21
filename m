Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158346;
	b=viozhXlk7hi59n877biCZUO+XQJdm/xqk+YHrC3XB9AICG4n0ZUclfGkRTllnrSvNDGt
	 hv8G82w7RIftVl0OIBLZubTIr7mjMcIodLKLPP4CXeeW9yNGTlwUBwkW3Xr2mMWUI5mxn
	 PWjkBMOBEXTETN7PZtaFqEB9T2tLNY1MJlRV7q8QkeoY1l8v77Q0WfYEjjodDCZe2DfGO
	 /G1/G6+2TUJuxIhD6598ep0Fgt8ii/0NeHHR6lKSID+Ma0feNXYX25wSi8UR8RHFQodbl
	 fKzLV5UHcA0LTQ3PDLtohPpWuQhj5X94MyVIO2IZwvmKyhilc5ZjrceMefhZ40tNiAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+1cCyQnIQIBqtI1GDwavf4QDQJugx2t3R5R5V299eP4=;
	b=F+ZPybMDu8fLx9GIKMLH+ZmhvubHbQggrUzY3qBLS3KCCwntGDcAMs37UqscNN8mg1+W
	 OcweTHr2NWiMzWh5DnNXTo03VOwa7sJZHBy4+E3E7A+jeDTzxy2mTGxb2xYStrhJL2nKA
	 BG1f1bXjiuFXdFGIjn9kRTFOoVPwEV0y7xJeJVx6tTrZapO12vEWbBbztarmX2qXUJ8mg
	 wg1jDXJw0lZ3aCS8paN0brsQFEBw7H2ldxMP86jt23r1pRJfNBFNsaBqfYU6RaDzpJNhh
	 vBe3P+yHnDebZALzHNChR1vDNZjNQQE7nPu7uYoD0vVLnhg9P0WBj/i00IR0xRsPDyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoHXVxMi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09401606A31D;
	Sun, 13 Dec 2026 10:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoHXVxMi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D202B1F00936;
	Sun, 13 Dec 2026 10:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158345;
	bh=+1cCyQnIQIBqtI1GDwavf4QDQJugx2t3R5R5V299eP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KoHXVxMiJXqx9pB+f8RrfBbZOf7DQOYLT1d6KOmc8Xcvwkilvqe4FGI4JhJ5m0kFi
	 XVMuXwgGEGB6Lqyg/o6jHF+IyYvc2yksXOk+hm5RmdYoLsKE5VOvcbBP2DvM0J7pTq
	 NCAy05GmNRYz5jixK5gmFLyFiqMW0SUJPE5sQ76jwUoAx/u4YoFVHGOnRdQyRjToZV
	 MNmYM9GkN/2qOtkEfYpdsESL1VLI/FJYaXtsuBt83onNcx3vn5KQZV5xIHvz6vJdkX
	 k/P2C6s5IlwQ8GMJ+TsHoexOfPIR8bVPucJ5/cFSmEj0Y0ZYl6CRCsHMsl9Ba6CpTG
	 ZOT1zlRIPnppA==
From: Mike Rapoport <rppt@kernel.org>
To: kexec@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
Date: Sun, 13 Dec 2026 12:38:53 +0200
Message-ID: <179715832013.737179.15516626057112553256.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
References: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Thu, 10 Dec 2026 14:13:52 +0200, Mike Rapoport (Microsoft) wrote:
> KHO can affect workloads even when no KHO kexec is performed, but the
> documentation and Kconfig help do not warn against enabling it by default
> on general-purpose systems.
> 
> Make it explicit that KHO is an expert feature for controlled environments
> where its impact on the system and workloads is understood and tested.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/1] kho: clarify that KHO is an expert feature
      commit: 65d11c668aa43cb4f0d4f336b39998ca2c365b75

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.

