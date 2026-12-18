Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616035;
	b=CDfSXZs3/DtTj/7uW+QqHfQK9X0bGOzwwkZYhAdgn0B9JYKrlW54KzCm69rg2qqQKZ5E
	 hXJn5MOOoMZG5PZ4UyZgWTa2Z8vB6aLmKNyzxCGC8BYzO0lLNVS6yR/J2crzWiPja69k3
	 3iY9c0hWNXjkDPM6qWM8vJFOSO19zmuUt/wXrA83Vt8b+iMU2ONk8J1Z1jqYcdC96p2/D
	 PfkNcQXRrSJ6AQnwJQDOlb191VeQcUWahkV2wP3f7MnezG9O9GkU9Iu+A4HVIh3wK4sAQ
	 L4JqjPpbDLRlRjr8nncocAgm+E5mWFPs1UxSnOMeCkuktiV3l1gGttdcj9bBLUKzhDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616035;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=d1D7OGo3+XGrnJkwYtNAtGABQJ/3P6LkyBGGh0cJqKY=;
	b=m7DilayaAkZF1xdesvUD2MzV4p02P0jX359MeNnLv+ZdDbYcZ1JIir5ThmPduuNS6Waf
	 VMNRDjviqxGbzV9BUkWe0fY6KjnrhykOs8kKiZm3Y+LMV9eBqLOFo/itkMSgxelLflcSr
	 OJ4ljP3g/XevmANm2MsfbZ7F7ncnyiyyi1Igc9IBUf5qF/juijHfyaUNIyrAjSccsnrlW
	 HrSW2vRbvy6neddZcgg2r6zZjFO8qCMrgykp0EmRqb6aN9x0ppBA9mjjQihGijCOE9Zmd
	 LJ6pS8B/6t4L3V6q0bifyxryNX+hVtVdA5DT1cn9oKpgoMDRrUmtK77PQHfJTIVquPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diII+DAh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85004606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diII+DAh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 403B91F000D9;
	Fri, 18 Dec 2026 17:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616035;
	bh=d1D7OGo3+XGrnJkwYtNAtGABQJ/3P6LkyBGGh0cJqKY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=diII+DAhOBU/WrYnUZX2oedqfwYGqVMyuOZky4aU69EOTB318OCarXSQoUoPwZQLv
	 pBvjohZv2RCzoFJcSXncP9jO6RhWMI6oN6j7J1haUecyhEiTzhMNBapBmEGaM0Q8Hz
	 Cu148eAtzxFD6j4UvWXcAZuri2ew32/OJJ0AK6LsP2yY5ulu1Pp6fROQYMXiIdccHC
	 jVW+oyl5xomlQVGF8rvHAP/Dp3rF4OiiCxNsefXEeQlDTTXR5SSNVqAyBOA2v5HAZa
	 zsDY8ZqwRLIEjiTkMpWGw7gMCpvlhiSA9UbKuaDehXSiiKa2iNUXnDN3ucNBYS3dK4
	 WYio1wBLa+DsQ==
Date: Fri, 18 Dec 2026 09:47:15 -0800
From: Kees Cook <kees@kernel.org>
To: charjenkins@tesla.com
Cc: Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pstore: Avoid self-deadlock on nested dump
Message-ID: <1797607051.dbc06b35752e6deb@kernel.org>
References: <20261217-pstore_lock-v1-1-856c4cf926f1@tesla.com>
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
In-Reply-To: <20261217-pstore_lock-v1-1-856c4cf926f1@tesla.com>

On Thu, Dec 17, 2026 at 10:06:11PM -0800, Charlie Jenkins wrote:
> If the dump itself faults, die() is re-entered on the same CPU which in
> turn lands at the pstore_dump() buf_lock with irqs disabled. Abort the
> pstore dump if the same CPU is already holding buf_lock to avoid this
> nested psotre_dump() deadlock.

Nice find! With your reproducer, x86 under QEMU hangs just like that for
me, and with your patch the CPU gets out of it.

Without panic_on_oops, there's a second half, though: the nested oops kills
the task in the middle of the first dump, so nobody ever drops buf_lock.
With your patch, the next oops on another CPU then spins on it for good,
with interrupts off:

  watchdog: CPU0: Watchdog detected hard LOCKUP on cpu 1
  RIP: 0010:queued_spin_lock_slowpath+0x130/0x2b0
   pstore_dump+0x9e/0x3d0

Could we just never wait for the lock? That is, use the trylock for
every reason, and drop pstore_cannot_block_path(). In the same test,
both CPUs then get through, and say "dump skipped in Oops path because
of concurrent dump". It would mean we don't get the second dump if two
CPUs oops at the same time, but that seems better than hanging a CPU.

-Kees

-- 
Kees Cook
