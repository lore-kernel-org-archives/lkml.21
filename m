Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413352;
	b=4+UQMe7YRC6hbKxHgXAqGoKw3/6O/PKcrB5YEZ0+iltGOCBUjPtyMjkY8+9yKXxvBtf8
	 9uTZ68N5qRCxRUdWqW21jhd2EMCtc0q8QXMIuQvGR4NPjASYj7mn0MclNZfN1BrGwovmm
	 OhEDANM+7BWYC/rfxCTGAr/JAISB5eUhUTpue9gPP1r6oDeEgBp0c9GerJgRElT/ofowp
	 HrmQiUo3Lu2nKwZWwU441QHyU1WnCjySTUmom11bgbKXBwadL6UP2QhM5jujuQutA5CEk
	 iChGMI58UL+Ur05RMXUo+a+YBWMlDnhL4XUnVpO3MyBAEpu0YeoW8IBcBdI/9zvZk3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UST8+d099RiSGGiIWUunVJ34SyJ6V5Pm78iGlgnAAR4=;
	b=x/xbuV24xjXdM7vw+GtU8FU6wK4tRzuZYukeME0F1eNhU9BbYgxhg5Am0eDbNdE7Z8hP
	 qwg1VsJXwkOR3pxGusHvSP9JmfgdUXjXsbsqBBhrmLPlwpzkzQN7tpr56U83hPa9IKsqO
	 nZA1ogGJ2e+tFSJha8xGCteYY7+txxI8Nq9i6gCQ1s45QpgOs1Zhg/N0wO73jjUO0M7+a
	 r0eSQx5b0rueyJ61EIi0Mp5U+SV+CIBhWDyMAesbznMdc81oNL6VXMQH9jf1eQ7vbGjQ0
	 sMwGiaU+iJW3gjUyGPy6dRPZ2vE+n4oG2+0f4h4Ckwm0IYkQ5/dC4c9EeENuUo+q62Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RGeExY/f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A63D606A683;
	Fri,  4 Dec 2026 19:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGeExY/f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF241F00A13;
	Fri,  4 Dec 2026 19:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413352;
	bh=UST8+d099RiSGGiIWUunVJ34SyJ6V5Pm78iGlgnAAR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RGeExY/f0r9ySmgw6vMNwYN2v/DXJAMOWGJu+MTiLKxCcU6+v+6l27qpdeURwuMuR
	 J3uJ9KcVzNhfcw135OsjWX8O9/X2M1l/DOB7myh5Y8p3DuYAo8/PCJAjpculkhxjxm
	 KlJ3S5haiQaH66LXGHOe6Adat7OsYYW6bdFBCUeftuySGqX3VqJcTKK5FfrpLyqank
	 JYDuA44UJzvFPzKlxRw75ExzHHDOC409H1giCCy0Njlt5idEEZRx2sSJA3btwRwWHX
	 x7cJBSgBcs1Jw9h5JEXLCDZq5XE6zUKGlRgxxsF6wJf0QjJr9jViKO5mM7ovo5bY5q
	 S3hjYYQxbQJBg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Oleksandr Suvorov <cryosay@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2] soc: qcom: cmd-db: bound database walks to the mapped region
Date: Fri,  4 Dec 2026 13:42:07 -0600
Message-ID: <179641334351.1124094.7881771314712623096.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261014182121.3624604-1-cryosay@gmail.com>
References: <20261014182121.3624604-1-cryosay@gmail.com>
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


On Wed, 14 Oct 2026 21:21:16 +0300, Oleksandr Suvorov wrote:
> The command DB is read from a reserved memory region mapped with the
> size given in the device tree. The per-slave entry count and header
> offset, and each entry's data offset and length, are taken from the
> blob and used without checking them against the size of that mapping.
> 
> cmd_db_get_header() walks rsc_hdr->cnt entries for every slave when an
> ID is not found, and cmd_db_read_aux_data() and the debugfs dump return
> or print len bytes at a blob-supplied offset. A count or offset that
> reaches beyond the mapping makes these read outside it.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: cmd-db: bound database walks to the mapped region
      commit: 64f8b77e81c23b2f8cea10e8e71a44c87e05a929

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
