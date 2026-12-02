Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203242;
	b=YVfTgk1YTo8+/IEHA+QHZn+N/b0/h6hkGpQGnf8gH/jMoZlQEQEIJzleqfLWBxNlgATF
	 S/VJ57sT70lyfOInxDGJ66B34m/2H/GpzDG5+J8OpEvIKD6mvBgME8OUrsnFAaDDEnVjC
	 huby75erWQQbRpJmy0BzybJ2SCfjg4fB5L6FOUo9fTQnKAfofw2Id1rhiAs7KedB1SG7x
	 Z2P/FucpH+KT5az9OmjevWfihiEEREKkNgHuA/89X5K3dgpmcRCwopkA1ImhsGpRP8DRV
	 TIxRfkRVuBNk2eF+5QYMjn7nLDoBOGJGMAdGnWErvAa8Fj8aLPJbYEblnS8XJLnBi2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203242;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TVmYjlG97zla6k5cy4Hctc6lBD1GDv9d321oxdqFmrY=;
	b=TuzYYNlXkCmFuhMkOjhEDOsPk/4XKL+CcEJm3uXds2nx79q5aHjss70+SLCARFW8LzdG
	 HcKjxV4m+TnFS2bgamiU1ioCkHPYutW3bg76sGu8Yi+s9KPfGCJ96aAzGw8yN6ndnOzAg
	 /btFe06CehoRkp5lSlzzgNHO68C78nwsnUwPxM+DJFm+ip9RwugFvkaBDFjOPkOTVXA12
	 iZv/0I6K7ULvDQrNOVFPdadi1gCc4PYKXpjmg5y29OKTFjdJPcjkaFawY593tjIyxEeCQ
	 OqwwlxRmSTcRGMsE3GMVtnfh+TfEdR1TE/FQwOg+Ri0T2kvxC+rvRJByF8VySfpePmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTGBYaDU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10A0606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTGBYaDU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01F2A1F00929;
	Wed,  2 Dec 2026 09:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203242;
	bh=TVmYjlG97zla6k5cy4Hctc6lBD1GDv9d321oxdqFmrY=;
	h=From:Subject:Date:To:Cc;
	b=GTGBYaDUfxPTAZStJwJmJEW1+Lnl7i/ewL33XOR1YqhOskMbXxSDgZUQAbsvw1YmW
	 XCpry3+PGmB+tAD1hFlB4TJvl3PRUhkXufsW2BtwTlsJLp1UNqvQD7MPM1bbVRyt0c
	 VzLJPVoVXBX4lFptKNWUJkUc27tGLRV/DYdjv35rbIdISJN3pqX5U+luJ+UYIzs/hO
	 mJ21GtFJB0hN0fSz1Ih8hFoDAkgaLEv5B6p4Uu/ZFqsMW9iFjXMNtPkiYsjBdG1mN7
	 n7Dts1UqfihRoPkF3idbSSqsdCwHqQdeJhE52sB+I5/fCGG9x4wj1EVJTSOQY/olnO
	 AoTGHzFgiQOkw==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH 0/2] MAINTAINERS: a few fixes and updates
Date: Wed, 02 Dec 2026 10:20:22 +0100
Message-Id: <20261202-work-maintainers-namespaces-v1-0-2844db1bc43b@kernel.org>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/03MTQrCQAwF4KuUrM3gVLDFq4iLzDTaKJ2WpP5A6
 d2d0YUukvDC41vAWIUNDtUCyg8xGVMOflNB7CldGKXLGeptvfd54XPUGw4kac7DaphoYJsosmH
 bUeN51zb5QhYm5bO8Pvrx9M12D1eOcyFLI5AxBqUU+/IquPvD3Q93pQrr+gbXpEhUsgAAAA==
X-Change-ID: 20261202-work-maintainers-namespaces-8da71e387da7
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Alexander Mikhalitsyn <alexander@mihalicyn.com>
Cc: linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=533; i=brauner@kernel.org;
 h=from:subject:message-id; bh=gipAV1zk+ls1npC5Vpa7GCIgCKZ9vIxOHYIoSGW7PIE=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzP3q8f2eZ2doZiyxfGLt/ZS+vcItJnVSR0vROVWTBf
 QaVycJ+HaUsDGJcDLJiiiwO7Sbhcst5KjYbZWrAzGFlAhnCwMUpABOxbmZkOG2ulv8jnTPo5t1k
 e6fHl/gOnM/bc1xrqvuJsGPLpM6tq2P4w7ErdNas6qSZwV9nbdjq8fbXrQ2OAcKuK2TMlLkyLxX
 GMgMA
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The namespace entry was misplaced and it didn't cover everything that
goes trough our trees. Fix that up.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (2):
      MAINTAINERS: sort the namespaces entry
      MAINTAINERS: extend the namespaces entry

 MAINTAINERS | 39 ++++++++++++++++++++++++++++++---------
 1 file changed, 30 insertions(+), 9 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261202-work-maintainers-namespaces-8da71e387da7

