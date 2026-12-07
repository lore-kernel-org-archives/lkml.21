Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604552;
	b=l6mWnaaVeLeBUEOOxw/jdV8jHLfAShvS+U5rn/Sm0gCYinPCW+9INEkvIXapeSJvX4p2
	 BbdKvaAGN5PuyovFYs5lh9pRKwXYWUL8VLf2foalyQXnTqtDkWhiwwvkwxyN8HOwjv+K7
	 JbBZQ0LT5fc3cQrCdhpbuFL+Cye3qtw2Wrl3Nv/I0Kw0ZsRoH0b767kMbfa58Gsqbue37
	 hoCRq7EfaoprTl7PfVtxgu/14WkKbTpDPM31V7hBO+PPwkYz2iU8ruGG5BWP1V/WF+TVG
	 2Cagn7ziKppywsp8cYzIlFrsoihhQ7lQ6UVI6tgoeWXOjonUUKMFThwIpIkgasmZieA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604552;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6Y8cy9c8XH2vNLGMpgkJ6nyzxoOiKwy471N1wjuq+r4=;
	b=NNHmxrUpL+kd7xAN11n+e/1Rt1kPfBGlCFxaJnchn2FMAKq8bQVPCfp8hZzy08RwA79K
	 XLtRaWTMAjxUlQa+Z4Sj8xBG4S9+J3NxaS86KU0i8NwYH8fDpddlyqQID6JkHdY+he2wD
	 aVh7KP6pQhU7n9i/IKCVKptaQXZ8JztP+eejFrEyl2tjgiq3eQW/wHgdDrCMIXKHC81Dc
	 Yu0FKF0MaLJlGv1CbYP2mj3Ve9srU41GlKAj+aPY8BkfM+nPDupur/5wkr7mzUm3MbZii
	 wMJWg7cH1fPt2I2F6vHS57tjxJTi/mBRMay1nuXrJADD8U4A30RMf6S7xro/kcjwR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d5KDExfI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65879606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d5KDExfI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BA7D1F0093B;
	Mon,  7 Dec 2026 00:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796604551;
	bh=6Y8cy9c8XH2vNLGMpgkJ6nyzxoOiKwy471N1wjuq+r4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d5KDExfIjNP9lr+QyLXUUWdBEh7JwKhzikDCfTwbG+k59wyCnqICgnlTZXGd6At3w
	 wn5ZNstfHudwddLHKLSWM+g1qdpdRsgtiA2X0br41WYhOBD70HdOcqsNo9jt4i8pf+
	 UjLVGDCFDG+8cter8KSf/YpZGzJ/xMqyitx1I220=
Date: Mon, 7 Dec 2026 09:49:09 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ian Rogers <irogers@google.com>
Cc: Alex Deucher <alexander.deucher@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Danilo Krummrich <dakr@kernel.org>, amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/amdgpu: Wait for xcp sysfs kobject release on
 fini
Message-ID: <2026120730-canning-coyness-896c@gregkh>
References: <20261206172242.3911853-1-irogers@google.com>
 <20261206172242.3911853-2-irogers@google.com>
 <2026120735-outskirts-caloric-4743@gregkh>
 <20261207003418.550350-1-irogers@google.com>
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
In-Reply-To: <20261207003418.550350-1-irogers@google.com>

On Sun, Dec 06, 2026 at 04:34:18PM -0800, Ian Rogers wrote:
> Hi Greg,

There is no context here at all, what email client are you using that
strips everything off?  Surely you aren't using a LLM to send email,
right?

Remember, some of us get 1000+ emails a day, proper context is REQUIRED.

greg k-h
