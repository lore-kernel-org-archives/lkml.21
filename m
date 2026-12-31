Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750114;
	b=GjGUgUjbxWcoTwpEx7rJfphuWWFqpfP2kNyFF9roEktASSfg3Ol4KxkT3l4imBjtqdxo
	 Uc/cSU6ThxC/q3Inr+9yq51tTB9VGavNQ204ZSIyFw26pzVW6trJWxlaOUnr3uwP/6dnN
	 kamzbzsLwz/8Py3AGfEN4TonDT+bYbbRjTN+1bpjUXpU8nk3Uo+Wfs+yQPPsEOgPOkfuV
	 l/wVoXl9OfgwwvX5OYPsfeBSBlm20p2rpvIpx5CN6nljq3N6oVvV/2SjbFYOkXaf0bQ8D
	 vFAW8tOy5qpUZSLyOYKz4t3noAHe8CZ7GRQn4YdGSgKDWcSz9sopb8/Sc9CeRyx8ZoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/4p+Hc74aFEn5NW5T3psJYMU/2sHRufLlHwsWZr9X9A=;
	b=QPjJJWjdMvFhVMEKEhcmcQCw0kLbJHwtX7gFt73W+tvK/De6JRdhUK0IS/kapevs0z4L
	 MuU6iXlpfKrrx3sjt+nnu8MWlSoY4b9oXDa4bd+gYtYdhCZH3eRE1APn+DzP9Lk3oAc+r
	 Uo8tand6iIY0ktkGhU6DxKFjD8AKYUwdkcXZO38x6SwVWqP/ad6MYLxP5HDSrKsr55d86
	 cwzufprapGINxYS9jpHsoixY6JA3fRSqVxvQXIiaBN1lL7orCzhUyN6wavoG3OFOJQG96
	 JfoZrUfdtnVWgWLtqvdYxbhgyXUDFkYNivzKrR9N9znMdQxY1GklzSbsIZk9CfSp7FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoHCLlCY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21105606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoHCLlCY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDC541F000CA;
	Thu, 31 Dec 2026 20:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798750113;
	bh=/4p+Hc74aFEn5NW5T3psJYMU/2sHRufLlHwsWZr9X9A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VoHCLlCYsDturiwS/EJKN59R+ycT4mMNEMaaoBVvPx09ywgKekXO+X9N0MdkvGakL
	 De9jiCVhRbdbwoSX7sT0ftHlOGeRmgPRlW014XfonrOivoXCbf9W+PcaO3lPzEOnp5
	 4bgcXJDp47j8e6RxaJZ07iV8l14wa+YC5Ee+8PMg/j8PHASbM8SPu+si9BS1XYpxqj
	 xVmEc65jkQ1gDiyf+hJ07EBBA5/owQDo42mNHJw64DebV2DNEmygk/AYF+jA9hy0YZ
	 rMRwk2c4QTV+JAvAAlJW38os5p+gCTMbGF02Yt9AAGq0rnztrDdrPoL7EWNhaUkJ0G
	 AgkVOKgm/unVg==
From: Danilo Krummrich <dakr@kernel.org>
To: Marek Vasut <marex@nabladev.com>
Cc: dri-devel@lists.freedesktop.org,
	Danilo Krummrich <dakr@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Li Chen <me@linux.beauty>,
	Lyude Paul <lyude@redhat.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Ole Carlsen <ole.carlsen@tutamail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
	linux-kernel@vger.kernel.org,
	nouveau@lists.freedesktop.org
Subject: Re: [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
Date: Thu, 31 Dec 2026 21:48:28 +0100
Message-ID: <20261231204828.2678085-1-dakr@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261025213027.842978-1-marex@nabladev.com>
References: <20261025213027.842978-1-marex@nabladev.com>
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

On Sun, 25 Oct 2026 22:30:06 +0100, Marek Vasut wrote:
> [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/1] Revert "nouveau: pci: quiesce GPU on shutdown"
      commit: 4d4037e1b5ea

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
