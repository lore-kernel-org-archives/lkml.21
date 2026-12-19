Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679797;
	b=i+9Vn3511lGAltl2kmWsAG6iKturOxLIhNJGCfT/DThTgmqIeEusgH+QbqfZDXUks0Bf
	 naIRChcYSFE/zkJITb1EzvH3MMV4HWJmIHgioRiYT8QiNSEEvBO4/RIKkXeSdhjowbgG9
	 3PsLHWMlRrNakKHWSGRzfsiEjqSwO80jDB/6aFH8i29/xqVd8xOVjMpDpQudenhjrTqwY
	 HDptOe7cATp2bvYxK9zjoxKS+MePmqyoQMGh/bbxze2MkFX5f83lRCernnLYZN+p+u9o6
	 s5f+4F7yKpGjFIK2SFe3PFFHmggPuwLW5LCLMoAV7RVY7T/xjs+jBoEQJ9mXS/SxSFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679797;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5+6CVLZ0JbP/rQvRCgiG7MJNnntOtRdCK55VHGZh5tU=;
	b=4oOLlGq/As4aNbO8YNLVNpjKmHGkQrjSaqS1o7MrMqMHHt3eZsaIsl12EezaHMz8nXE3
	 7mV7YZNQGByYMyZ9lhbpIE0/+ZNpd56bhT1sACoMWwMdudnBOc0zrAbAo+GTlO26Bac21
	 9L+Gy3EoPpIdIpPer8rHWvpVZQcqMs5UaNnDJuP9eXUaH6q4PMagIM7IQ9F9CT+PjCgs6
	 5IbpNvLa8DFBJpRDLOYMUFfvvmd6352oc9+SDWBRpb878WGff7OjZsHey9Vq2cj+TujZd
	 Q4aXf4tFxGJSsALhXIsGQYzytXoqG7HAbZjc2h8OjPTpy524yJa446ev7LScTRFmaXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUwlqjdq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C69606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUwlqjdq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 283B71F000DA;
	Sat, 19 Dec 2026 11:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797679796;
	bh=5+6CVLZ0JbP/rQvRCgiG7MJNnntOtRdCK55VHGZh5tU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NUwlqjdqkFnejSunXWp3I656zM8p7gRbafCiehvuBbRHBS073HS1ilHRqyCPRtFid
	 0fD05L2i81FcGOKjuMN8H7FwH1R1y6SkMD540RkpjCU7Ul9QAzdM45BLga2WB7KbUx
	 a6dehMxU+J/xXdqGT3qq9iQAp7O8Yt3fC4gpMB/wt2hzrsBrCTIwLXBv6Da1i27r/Y
	 psQjJ9+5D75F5dLL5nRCEgwiOLqjRpO+WJwKHa2jZ1nxep6AgeRzF4wLONZBMZX2ue
	 1Zqs/b9OiJxBW7rWqQYL0DN8F/ern0As5cFXBwm80sQTLJu+z8c7OBz81Eby3sHiZ5
	 pFPQKUCmqPhhg==
Date: Sat, 19 Dec 2026 06:29:55 -0500
From: Sasha Levin <sashal@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matt Porter <mporter@kernel.crashing.org>,
	Alexandre Bounine <alex.bou9@gmail.com>,
	linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH 1/2] rapidio/tsi721_dma: call terminate_all callbacks
 without the channel lock
Message-ID: <ayZqswDlMxUuUVCu@laps>
References: <20261218164803.3544305-1-sashal@kernel.org>
 <20261218215901.9dc6184f4a23412f59c7cce8@linux-foundation.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261218215901.9dc6184f4a23412f59c7cce8@linux-foundation.org>

On Fri, Dec 18, 2026 at 09:59:01PM -0800, Andrew Morton wrote:
>On Fri, 18 Dec 2026 11:48:02 -0500 Sasha Levin <sashal@kernel.org> wrote:
>
>> tsi721_terminate_all() calls the callback of each aborted descriptor
>> with bdma_chan->lock held. The rio_mport_cdev callback,
>> dma_xfer_callback(), calls dma_async_is_tx_complete(), which ends up in
>> tsi721_tx_status() and takes the same lock again, so unbinding the
>> device while a transfer is outstanding deadlocks.
>>
>> Collect the descriptors under the lock, run their callbacks after
>> dropping it, then put them back on the free list. Also clear active_tx
>> so a later call doesn't pick up the same descriptor again.
>>
>> Found with slockdep.
>
>New toy!
>
>We don't need it for rapidio :( Shashiko's review of this patchset
>turned up a bunch of issues with these changes but click on the Review
>Maps.  Nine additional pre-existing issues detected.
>
>Sorry, but rapidio is the most bug-infested part of the kernel which I
>have experience with, by a mile.
>
>Is anyone known to actually use it?  Can we mark it broken?  The most
>recent usage evidence slopbot could find was a thing from "CERN
>openlab" in 2016.

Not that I'm aware of. Marking it broken would be a much better solution!

-- 
Thanks,
Sasha
