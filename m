Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232445;
	b=4HVR5x35h0WBIisy7hwv6Vqx+OpmWLp0cXf4PUSrf5jzACT5ZyUO3dXl1JivnClQYP80
	 KSJkDFuAZsFA2MCP00jQWpT7tSYLLQZnYuPw0xF16h8Ls3x/DHz4ukAM+IPNyV0VHFYZT
	 GNTsVOEq6qoVX8Ls9NMNJxeHSa5WU6mlRByuACN7faw0U6MUvGtUUGqoqpFQbp5k1dHD+
	 CNDg0JgpP1mxok9AaQIlohA89YLU7rdPP79/DYYWuKmaxut+Z2Q/A8ODuoNOOweFBwoNN
	 leNpyjkBY/emCnOQgl9YC8yisj/RMOKnp9IA3rGps2JFyPmwbafBPez4DWNZkk3gdQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232445;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XlC7pWX2IuGdbxApgdjhWgVkMAEoAjdb0EdWAJ+JSas=;
	b=3QrK7LZN2tdbK77uaJ9Q7+VZy70WqeVcAcu2NxZN/Zk7hVct0QelKjatMHQ4/UNkupvi
	 ab11N3T+lYe1ktTl49uJUkjeFTShpX15jD5MKNiwAJOrpxagWBvr14BKS8vUMLHwsE9LY
	 4qWoVpVPjwMr0SK5QeB9XCrHFoDprcnxac+Zjrh/CV9dNEb/ICGhiQF4+Y7Ctvx0RkmQS
	 rPn8NxNplJ8L0JbZv9Ry9NgMubjgM/tIcBGtOO+AMsmuzboLf+Gw6a7paegNgTXFSHIwB
	 814el7Z7lKFnoAsBTeY2f862BuJvyrc1at76kP7qDSvaRq6eE13khI9T3bMc/eXOWuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p5iksDYg;
	arc=none smtp.remote-ip=95.215.58.128
Received: from mta1.migadu.com (out-128.mta1.migadu.com [95.215.58.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA38606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA38606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p5iksDYg
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DyNfKC05ktNzBndVnb71YBYuBqCPJbrg8tblnIjVmSA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797232441; v=1; x=1797837241;
 b=p5iksDYg6x+nVQwoXXfs6owWDud7tpOWpJ3C2USNBLj6ctU1xpofTNVOdooUBNbuR9PSLYPG
 Vz5/zZIg74IxGN+KkAXJniKX1KVyXiAg31U40Sw2nNkHnIjKwad3sxXijpGyYs3aoZl0So/FHcK
 Yuq2pAfiS79FMNsoVbf8jZ3g=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id ef08620fd16d9d7f;
	Mon, 14 Dec 2026 07:14:01 +0000
X-Mizu-Trace-ID: ef08620fd16d9d7f
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 15:13:53 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Dave Young <ruirui.yang@linux.dev>, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, vschneid@redhat.com,
	sourabhjain@linux.ibm.com, srikar@linux.ibm.com,
	kernel-team@meta.com
Subject: Re: [PATCH] kexec: avoid losing kdump when panicking during a kexec
 reboot
Message-ID: <ax-XMbd-_PapAX4f@fedora>
References: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
 <axpkSs_EJASEZmI6@fedora>
 <axt1VfnyAg5a-4x-@chrisdown.name>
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
In-Reply-To: <axt1VfnyAg5a-4x-@chrisdown.name>

On 12/10/26 at 11:00pm, Chris Down wrote:
> Hi Baoquan,
> 
> Baoquan He writes:
> >I understand this can be reproduced with some steps. BUT I don't think
> >dumping vmcore during kexec reboot is an expected functionality, I never
> >heard people use it, never heard people complain about it. I am happy
> >with one lock to only allow one to do the loading, jumping at one time.
> >I am not fan of being for a rarely used case while introducing a new lock
> >to make it perfect. If this blocks your work, or you did see a crash during
> >kexec reboot and try to debug it with vmcore dumping, please let us know.
> 
> I should be more explicit that yes, we've seen this in practice, and it is
> relatively problematic for future debugging :-)
> 
> Just as one example, since 8bd2fa086a04 ("virtio: break and reset virtio
> devices on device_shutdown()") in v6.15, virtio_balloon's free page
> reporting can run after device_shutdown() has broken its virtqueues, and
> can then hit the WARN_ON_ONCE() in virtballoon_free_page_report().

I know the .shudown() thing. Several years ago, I opened a bugzilla
ticket to request redhat qemu/kvm expert to add .shutdown() methor for
virtio devices. W/o .shutdown(), devices will be on flight during kexec
reboot and could corrupt 2nd kernel before that device's init is done.

In Redhat, I met several this kind of lacking .shutdown() issues, finally
formal declaration of kexec reboot support was withdrawn. KHO should suffer
with it too. But the corruption usually happened in 2nd kernel bootup, and
fixing it is adding .shutdown(), but not fixing kdump. I am very conservative
about this because I doubt how much we can really benefit from adding lock
or whatsoever to support vmcore dumping during kexec reboot. Adding a lot of
code and complexity to make it is not worth.

I will not add comment on this issue, while leave it to other reviewers to
decide. Thanks for your effort.

Thanks
Baoquan
> 
> Now, that was fixed in v7.3 [0]. But you can see the general class of issue
> that we lose kdump support for. This is not the only kind where we have
> trouble on shutdown, driver shutdown ops are also a common cause of issues,
> given we run so many types of hardware in the fleet, and this loses us a
> lot of debugging visibility for that.
> 
> Re: the lock, I think this can be done without a second one. kernel_kexec()
> doesn't touch the crash image, so it can hold kexec_lock in a state that a
> panic is allowed to take it from, up until machine_shutdown(). Loading,
> unloading and hotplug could then be left as they are today.
> 
> Would that be more acceptable to you?
> 
> Thanks again for your thoughts!
> 
> Chris
> 
> [0]: https://lore.kernel.org/r/20260624140846.2616797-1-den@openvz.org
