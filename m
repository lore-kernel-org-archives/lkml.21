Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796498012;
	b=G4IMcjUL+P/+4PeDIndC3TOBQU6gVQNLMX9QX8ukFUZhgm85pTrxK7/iaX7Z/UW4XM3b
	 qZN9L/8X0r/cM/uMGzUBZIakv5NdlGKfxZCQAz/s+IMyDKfo6PH8s8rQ3vkd6DXmPaWsD
	 5guF7AJnCRPJjNKEa1PqjjLnhOUUPOTywf0B2ev+laPHgg9fN40Hyi+ltHlBRCGLrZQPR
	 tODs/YBnutb40kEQSbaVKC89roYtpeUjsBf+U5mSpx0hK0bUvIWrSy0RNbJOik2CT7aAW
	 LkZGm97fObx6oKD3ECEe9VS6hi+sP0pPuhSLwY1Eop5sfSwwgoCj77HNXBJMK4Vrqgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796498012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TahFpoHQQ8/2JgO7m4i8dnMuwf2g5ZQ1CIjnMb98zYc=;
	b=WsHPFr4jQdwdRR3f8LG20iBh4ToiYtcsCc3O6IuOHWSnWnP1CXT5A0LiHT6+hE6Se+Uo
	 pcCMMdZPYEzF3M7HnWgcr9iPIyOoaZofLtAZ8HkjmTa2YAh5DrxqIKvGj07s2sG1MyaAZ
	 PETXhL01iTOqANTwvWDzYBJ6PDpEavvJP3cpEyPjnQi2huxI/cfu3HPqfAbPj2AlHFWPy
	 SWIJmYSPIaScB4AE+eND7Y4lpEuBhCguTatpql4J76k4s2VAE+TJS2AxDQvtF2gEWL0Wr
	 rnr+KVPsaVMjh+3dDbaCv+5O4ISDp7h351ld+18qwWIRH9cTCd0zwqOGFr3KOo/yYiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEKy5k8V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB16A606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 19:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEKy5k8V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C956D1F0092B;
	Sat,  5 Dec 2026 19:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796498012;
	bh=TahFpoHQQ8/2JgO7m4i8dnMuwf2g5ZQ1CIjnMb98zYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EEKy5k8VpAQ3i8BlT6c8PnwNMn3t45Sliq4OPJy8yH/L4t5yZl6uxUcCPmZTd793f
	 irifzKFML7r/a6NhcuvH2WMG6NmTibR5+Pn1/7s/6ZkFlS6Y8ABx1clsXZ5jaXy26i
	 KS4VNG9pngMB4PS9lPgwGHWAwRrj3VvZwwQa+drLp4JrJpQpKJ49reGnJdTTCmRPzw
	 52RIf+WKsYSfafGaOMCbCLT95fYIzylp2vnslxext6nhQmHLM5ntjr4U7V4hEH/HYR
	 ULq3s2BeX7MzaRIDC5g8WBdgnER3Y+46RGqpvjMFYnaN8A2vwTUunacCSHATD1fnli
	 pwPfrS0LXd0MA==
From: Danilo Krummrich <dakr@kernel.org>
To: Risto Pajula <or.pajula@gmail.com>
Cc: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/2] drm/nouveau: fix GK107 VDPAU regressions
Date: Sat,  5 Dec 2026 20:13:25 +0100
Message-ID: <20261205191325.8062-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260913201225.5975-1-or.pajula@gmail.com>
References: <20260913201225.5975-1-or.pajula@gmail.com>
X-Patch-Reply: applied
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, 13 Sep 2026 23:12:23 +0300, Risto Pajula wrote:
> [PATCH 0/2] drm/nouveau: fix GK107 VDPAU regressions

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[2/2] drm/nouveau/fifo: use global nonstall event on legacy FIFO
      commit: 45eaf328e2e7

      [ Fix code indentation. - Danilo ]

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
