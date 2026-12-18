Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557981;
	b=1ht3kXdbcJ/CKf9UzNKsR6XUo6RQQ+iEY05Na2y8H7AhxhMzq01l196iHkc/xDH6zEf4
	 H6/g9X9BChXO7vS4KTk1bZVrAbUpp9vXLJKhBWmeoFaC8nZrHSIIh7AQ6TtkK2AemMlVa
	 tAvbMfH7kXYEv9B/xBOLQEPUxGCWbXOKCHTN3dzTbr3T56NNttFPi4JnpFCxAHJi+vrt6
	 x9tA8eDFo4xogkSaro9FD09oLw1t4VSJvTzQ/oHuDpT29bJd7k/x+3J4N+wPMMsKglNVI
	 yxdLfQczPWe9i51cLcDUwWCToUxFwtqx3ZLDw3cya4ttiJblZD6IJU2FLQq1qqCqCUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UUdKTf/h0iBFs+B0Gtgv+leTeIAZNeFJHz8QXkdh5q0=;
	b=WLsr5DClw3cUwoVxfaAe5UK63hX6a/Jp3Hgx+EV7sF+oEm1kTjmWoUWVsXpxIUcyprHr
	 LD8E6GJq5qEA5XNCdy0Wouhe5ztdc/c9mdwegkHSgWbWUMyvqxwvw3SbZCb9z5SuYfUWu
	 amxpiLn77T8rSjknWCoYv+blwgMeCzccCXZ0vXYtFAUAh3+Ze1Bevv/hv9ob8ZLChHwLE
	 LmpCmrRNo+CNZbguHY7RE0bWW8mFTpGKX+1NzqRDkuHvQAErWt0V33AVEysyyQj49jNrZ
	 UKghGxETYaaxfbF5Ri1BSyIOv58VlV9Y2EXF8+0HGAxRXatOr+JTQw59jV8I6ghd39g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXhLeYTn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A90C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXhLeYTn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C137D1F000D9;
	Fri, 18 Dec 2026 01:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557981;
	bh=UUdKTf/h0iBFs+B0Gtgv+leTeIAZNeFJHz8QXkdh5q0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dXhLeYTnGpvq9O15we0kO8KXSq3wFbe/0fcytn3CLwXNsZyuxFYLwdVa/QDECxm1I
	 kCFH1B+bUGWv21F68i+Xr2dzZ9JmOkTOhwr1M22mDtOubjtw/xi/RVRcSR/YdH44+d
	 rutgwf/L2lPizYYEeGRhikTuyMSTXs2BfBJNaPRa7IXQs53oXW2USaYG5XOQuiyGKm
	 C3HQ6cWeNFxh4Cjp1rfxjMGy/yJd4yLsFYzLTIy3+uJjl4S+HWVN9RuJcAsSLSaXCS
	 yVjLcmyIWws7LoMVbgOKswLKAlFKs7AGPRPkWsva8Z200hKIyCMTbcoa1ge4Aimd1s
	 3qAQZXwPWvyJQ==
From: SJ Park <sj@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	david@kernel.org,
	hao.ge@linux.dev,
	dennis@kernel.org,
	abhishekbapat@google.com,
	souravpanda@google.com,
	tatashin@google.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/percpu: move need_pcpuobj_ext() and clean up obj_exts ifdefs
Date: Thu, 17 Dec 2026 17:39:32 -0800
Message-ID: <20261218013933.181643-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217164853.3671152-2-surenb@google.com>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 17 Dec 2026 08:48:52 -0800 Suren Baghdasaryan <surenb@google.com> wrote:

> need_pcpuobj_ext() has no users outside of mm/percpu.c, so move it
> there from mm/percpu-internal.h.
> 
> While at it, wrap obj_exts initialization, allocation and freeing into
> helpers with stubs for !NEED_PCPUOBJ_EXT, to remove the ifdefs from
> pcpu_alloc_first_chunk(), pcpu_alloc_chunk() and pcpu_free_chunk().
> 
> No functional change intended.

Looks good to me.

> 
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
