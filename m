Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167671;
	b=omAvvPUmlOnWUgHmO8bp7xvlxCQGoTMphMssJx9f7/d+J3NNDhL8rxCClxm4WFOOAXQA
	 kZDvDne9bUcxDHWggetNap59e+Xms7+tRnTQiABEbZO9hSuF4Notaj+/Jqqk2YgOA+31f
	 yw5KcOv08ERbOws4Je3U4uv05uJmQ1Khr3cogtBqOWMtFZl7ScYw431O2STw/eDZwri9v
	 rEn+K5LCrQB9pWsAq5Inaf67PG+M3t/7gMqmB+d52qODH4wkhJbW/hrbjLRBralH44gk7
	 EPsT04NUQnqwOAaFCtrcgOShbRS8sPUAgTKG1JDVbKj2UctC+N07WJ/OJHaF18/nnmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XyuGUm8teQmF9F2+D9lHVKrYXIVueE3FJUj7mYRXhFo=;
	b=fkX6rYtkqS/V5NlZstRBC4Wl2eMoBfLOvVkpDcBAU7BUJGGpd4Bg2lTRz2g93GEZVX3S
	 6IAMJdlTFZJLrOhQA75KhfGaApZ2dSDqjbwVODW8V2FyQ0ekt6i8QN41jb2e4TdYIQ8Os
	 TU5W/gCRHnCsbF/wd/ztzJY8jdbS2P0of4aPZ1OuFMZoEPeTd6126hZEVFhF4W4LxvFMG
	 N7T5ftvBZ+SJjN3YnW/y8riZPizIZQwFOvO9wQF2jGvUJQBbuyJe5RvHd85mo/DZue91d
	 ZauNHZDJigpkOYL8Kc9VVWODOsHKAg9HUVO2x+Fj2SVhf2TGY5vkgRFi4CB1DT4k4DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzsGJeu5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FF1606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzsGJeu5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C751D1F00893;
	Tue,  1 Dec 2026 23:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167671;
	bh=XyuGUm8teQmF9F2+D9lHVKrYXIVueE3FJUj7mYRXhFo=;
	h=From:To:Cc:Subject:Date;
	b=bzsGJeu5ul5sQ6iy+CGBriuHgHWtM3nWBozPZc9kcV+bEUaYn+949GFv5fQZA8165
	 +dfLcQMa2A0+MrkCkvrioXPlPucJxS6uQ/2CI9+7Bq54yGNpO7zEcty4dfBdanNTDs
	 ALFHF9FO8iZxwKq4+/DQJF0sJp7vJ37efn0wqgoLPPtjGczrZP+q7PVOfNq3cjtPoM
	 3IOv3VVCsYz7ajRhC23d0rTed5kutUyrmKItLollyM+5I0IHBBy8W/zMm8L+5MXMQd
	 P4JeUJxebdnpEPQA0Cm7VFoBczfQtnTF6f9FXtKHR7pWVmZa+tpqise27AnzwmHr96
	 Gn8HoCJyTs+sA==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 0/8] nvmem: patches for v7.5
Date: Tue,  1 Dec 2026 23:27:28 +0000
Message-ID: <20261201232736.537847-1-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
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

From: Srinivas Kandagatla <srini@kernel.org>

Hi Greg,

Here are few nvmem patches for v7.5, Could you please queue these for v7.5.
The branch is based on char-misc-linus as these patches build on top of the
nvmem fixes series already queued there.

Patches include
	- new DT bindings and support for MSM8952, SM8350 qfprom
	  (with keepout regions) and the Allwinner A733 SID controller.
	- st,stm32-romem patternProperties regex alignment with
	  nvmem-deprecated-cells.yaml.
	- subsystem cleanups: drop devres usage in subsystem code,
	  switch legacy sysfs attributes to the const APIs and drop
	  i2c_match_id() from the m24lr driver.

Note: merging this on top of the nvmem fixes series will produce a
trivial conflict in drivers/nvmem/core.c::nvmem_unregister() between
the new nvmem_sysfs_remove_cells()/kfree(ops) calls from the fixes and
the devres removal here — keep both.

Thanks,
Srini

Andrew Davis (1):
  nvmem: m24lr: Remove use of i2c_match_id()

Bartosz Golaszewski (2):
  nvmem: don't use devres in subsystem code
  nvmem: use const APIs for legacy sysfs attributes

Demeter Barna (2):
  dt-bindings: nvmem: qfprom: Add SM8350 compatible
  nvmem: qfprom: Add the SM8350 keepout regions

Fabrice Gasnier (1):
  dt-bindings: nvmem: st,stm32-romem: align patternProperties regex on
    nvmem-deprecated-cells.yaml

Muzaffer Kadir (1):
  dt-bindings: nvmem: Add compatible for MSM8952

Nguyen Minh Tien (1):
  dt-bindings: nvmem: SID: Add binding for A733 SID controller

 .../nvmem/allwinner,sun4i-a10-sid.yaml        |  1 +
 .../bindings/nvmem/qcom,qfprom.yaml           |  2 +
 .../bindings/nvmem/st,stm32-romem.yaml        |  2 +-
 drivers/nvmem/core.c                          | 81 +++++++++++++------
 drivers/nvmem/internals.h                     |  6 ++
 drivers/nvmem/m24lr.c                         | 19 +----
 drivers/nvmem/qfprom.c                        | 13 +++
 7 files changed, 79 insertions(+), 45 deletions(-)


base-commit: 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
-- 
2.53.0

