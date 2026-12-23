Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004405;
	b=0yO/NaQKuqs+j5lqqd82/s3uJrDKKWnyOnZBsR79QI7rAr3yyqKc0CcZlUxvwesaYM9T
	 mDCG35cnxGvLkeIx31IN3lTgMqSWY39vrZZPPparFuJYwcz934sFxUHYb/RHEEp6eA2ol
	 8vRuEg6AtHv2OrFWwpumeSemB46jdzBgUjZU/cksJLB/mwfJmIP0+9Mjn0U7eyshl8eGF
	 TYbIcGG6xW8myzAqGgfwdfIerQEKER49t/xDcbCHGWqKWfHo68jcXX0G0cWpdgZ4SgEd9
	 s2KAJnnlsMBfDnnOWbFV+vPFnkKp5ukuYzBQZi0OwH2XD3E1ZmR9SHDtqU58lS3HACA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004405;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QFjng7uQFoelpkUkpOHm0Lg7ttgRHp/pJZFb/cEeZdQ=;
	b=pXw6AiXkDEWP2wREoF2lLuyZnxVF05imhsIJVbv+iOhQMixLiWFvT2e6LpQFrGRdqPZh
	 5D0lIqltzEM/7pAzCgsZvCTFGAnHs3DOp38MDN3YIQBzihFVRSVi/I8Q+a0grNvWuKOrW
	 5FnLQOFUKBJxfm8sdsw7H3aYVU7OI/KhGbBfIZPZumRmfDzc/U6Szo61i5vIys32qAwrn
	 U3SIMSOmsGcq78T+CQ/1RM+0hwqUyQSNHU08IyIi/LLC/b3tmd6bICCn4l5KahCIO2no3
	 auKmWRIhnsTjcGqfruEpw6zLVFST8vgFxUhUzzAtQngROQvKhrdP8Yhy3o5K0bwl6dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iUeWrry2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB88606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iUeWrry2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45B321F000DA;
	Wed, 23 Dec 2026 05:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798004404;
	bh=QFjng7uQFoelpkUkpOHm0Lg7ttgRHp/pJZFb/cEeZdQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iUeWrry2JsHugT27MJqdaXMirLQlvQwCp1KQ1ncgpl1+qqg4OKXoxc09zBG40De2w
	 m+82vJxDx1eJH0e26WdMrqQ4IGbLj+ljTQnLlo5ygu8sFyHR+IJ0HIiP186j/6Y9Vh
	 x4x8BYkNVDLteWy5v6YbVLznuPULkjhGKB18Phis=
Date: Wed, 23 Dec 2026 06:35:08 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>, maddy@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org, christophe.leroy@csgroup.eu,
	linux-kernel@vger.kernel.org, ritesh.list@gmail.com,
	npiggin@gmail.com, mpe@ellerman.id.au
Subject: Re: [PATCH 03/11] powerpc/setup: Remove stale
 ppc_do_canonicalize_irqs
Message-ID: <2026122326-dallying-thespian-20d8@gregkh>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-4-sshegde@linux.ibm.com>
 <aytK7tyzYcude9wa@linux.ibm.com>
 <a39c3161-76b7-4f12-b814-48c43db10188@linux.ibm.com>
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
In-Reply-To: <a39c3161-76b7-4f12-b814-48c43db10188@linux.ibm.com>

On Wed, Dec 23, 2026 at 10:12:34AM +0530, Shrikanth Hegde wrote:
> Hi Srikar, thanks for going through the patches.
> 
> On 12/23/26 9:45 AM, Srikar Dronamraju wrote:
> > * Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:18]:
> > 
> > > -#ifdef __DO_IRQ_CANON
> > > -/* XXX should go elsewhere eventually */
> > > -int ppc_do_canonicalize_irqs;
> > > -EXPORT_SYMBOL(ppc_do_canonicalize_irqs);
> > > -#endif
> > > -
> > 
> > If exported, they can be used by modules outside the kernel tree.
> > Now those start failing. Should we deprecate first and remove?
> > 
> 
> AFAIU, there is no stable kernel ABI for out of tree modules.
> 
> https://www.kernel.org/doc/html/latest/process/stable-api-nonsense.html
> "Kernel interfaces are cleaned up over time. If there is no one using a current interface, it is deleted. This ensures that the kernel remains as small as possible, and that all potential interfaces are tested as well as they can be (unused interfaces are pretty much impossible to test for validity.)"
> 
> 
> > I am not sure if anyone is using but need verification on whats the removal
> > process for exported symbols.
> > 
> 
> I don't know if there is any standard process.
> greg, is there one?

The process is "if there is no in-kernel user, remove the export".  As
you point out, we do not, and really can not, care about external kernel
modules.

thanks,

greg k-h
