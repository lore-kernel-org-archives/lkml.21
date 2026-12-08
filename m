Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728653;
	b=Ne2g+xRavj/ScQy9eeYFFmKe/UJcTaM+jNih+BuubmgdSvWQhaSnr3aJUfhQHxetr/YI
	 qMNnvMNr/VZrJkA387XULTXT3SYBxiSXWYZNqib+uxneMEMu9xfUtAi7oFxVWKLk2T/5Y
	 rL2pQ5G8dMwnrX87+2KP++5Zxxf6Z7XC65AtHWKFt9KZkZ9YI1Qxc75A/z5B8FoXXQbh1
	 E5X8eXyuPaL4G1nrDxrK7BYoD33+EuGHUSs/GIN63KuX7UHmg6ZGCMwv4zjHyZ0uUKH/g
	 o+FjrJ+GNQYkpqUcRjHIxkE/fosr4B4rHzo7pafx5kS3HykLVR3QZ1LcR8cQnJxuS2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JVV0kcyMMGFMcNg6BGP6Hj1fwg74l4ASwFf4dHeA+EM=;
	b=YpdHU1p3lArw05OL98HobWOXu8xLA1QJ3UtVAMl4k9dr9LdVEh0VAkZFfl/qhP0uWb8I
	 gXoqInZC7MFy9xLLXggod9VlnrR0aj8J8tXxIzHOCtah3WLR72YY7qacys/TBVx/B2aYA
	 nPUPHoSHC4GZ4Zqt0qH5gi1LXBaib50Mt053HIu9fmRkSQQPwVe/8qeQSsU1aePK0H/6H
	 3WlyuLeH7C8PR1AHTNhLDDk2XQOg/pxU+sd0aE1FqV4BoB96QPvXO8CtgIl4wHuwzmlqn
	 RDOxhyy5x19Y7duDZrdt8B9BbIaCNQQEXP2ruyzUFN14iZifY5T5Rlc+lulSeMrwlDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Syjd6aSl;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6AE606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E6AE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Syjd6aSl
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so2819406b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728653; x=1797333453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JVV0kcyMMGFMcNg6BGP6Hj1fwg74l4ASwFf4dHeA+EM=;
        b=Syjd6aSlmE//NDzOzW4aRP84OK7wLbncGuNlx0GUBenv8yy+EqG6BAa2mXhSw63SDl
         ejDRcV7JixPvrTXDWawGuo5ABRdhHArj7UuGdlVxaWUOP1F4E3w1oTo2+mi4f8bfNLac
         GHolqOBpX+FGwVTDkvGjauQtqAX7gBnEMimlYi9IlxJEgElK+w5YeZt9rkExd9vG/tia
         zMLUt/qlwG6EVpkKG3RJ4POONkugbkRRLbcNkMTRSetmLl47Z5NLFl/ZybvrFFwMo89U
         jsB7N1i6JG/4LzJ2n8zR4eE/zEBjy0Orpru8951lvw3cATg1VexPf2u/pUHDqX2kLjAq
         IGcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728653; x=1797333453;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVV0kcyMMGFMcNg6BGP6Hj1fwg74l4ASwFf4dHeA+EM=;
        b=lw1gNpqV5W5AwlY/IBb98eeAvO/c5f4ONKBNuQBhIPjJuuAnK28wNnUnEuLnGYQtY2
         JXjvfBvXtwupIHxM+4eVHjYuub7Wzb6a6qsehjaa2oD0COm3sptOs8mD6HJjnWvrHGFO
         Ji8879ETrbkPT3QeRvoGJRTaBJ5KfUEqRs7YiOBkaEOPL3yw0ZWu5e0xbdKg/d4a9QyP
         nif8tT7s5zwWra/BiilN+JHPITrGyQrwverGA1ezPaLjgvXxvHmR6IOvqUQN7gTwyPCw
         kgqO1nDnPQpT9BPqGIaUdXLEtrM3skKN6YhwMyK+OeIgr40HxWq1wsWTXd3fH5rf/C44
         oDPQ==
X-Forwarded-Encrypted: i=1; AL+hErExwZDFRK62TQ5ZxMR0vQrwWH8fWnJjEsxu+XRqpooqdVWBBAQlA5baEUYLGV5x1drDdO2ULH65Ol5rsho=@vger.kernel.org
X-Gm-Message-State: APuU4Z812dTWw4iGc9xqclXPQ2k7Xn/ofUwjS6mEniOJ/OIq6HVZflvV
	5Q+AWGu/ZmUsg+wJ6Tpy1b+3pe7FjqGNNjdbhVgOkHCIp9oVupbL0kAX
X-Gm-Gg: AZFdTZfO6eKOwbbpMH8P7U95+qRLICr2C9b1r5RDSfI7dCINmPaelQK6QHKGN0GnyWF
	GvCu8OTlhRBjYk7m3vYCFEIC5LKr2ETba9yoCLPlAksxy2esqUk+BtRnVKTl5KoDfzZCtmpV10W
	5aVI0Du2jYeeSd7TjpZykyjkNYjZpvm85/25opXOYB/GV6EXcSiC2jLMT/CUeiwd8zlgI2jn0FL
	iFFXCMv0OahbhHe1PiGaPLMrvD77AT7xe+Qe+IaU/XrNKGm41R3tE3nDSlgnLU1mpbOg5SNahLJ
	4lK6vXNquc0v4M0edOtYhTu0cCZcRnHsAwSQR4KMAfro+xD2mX/WF3If2JjISiH6cpZnGPlkIif
	YFD0bvjz8bo7VF63O4gMc9Dk+lL26GfduwpyWcc7L7RZ9WayPqhQ7dxLisM4YcQ5oHNvS7QTzUy
	3YzF9OQILyY/yp5SCUrt8BfnVtrh65jnSP1aEOaiSijZbfp5ZlCU/tCAR3QBfI0hB4KIEjZMWzl
	jemUzQCJkBXqeVKBkO1pfYvtUyL3RnpuYsUs85wPvUk58eDKz3SjVoP3DwqAZYCbxm26YFKeMW1
	7dF7AaxT1vJPOKPA8Y+M8ykrYlwLmi9qbwS53SvnGBzMWts+crE5LaKSUa8NCGK7sAPX+4wEY6+
	3Ky2IEGv0aHNt1A35SrvfcnducxRNFU4KZRo8K3gsyLjE0y0uRge2OkOMQBfdCw==
X-Received: by 2002:a05:6a00:448a:b0:878:34d7:6a30 with SMTP id d2e1a72fcca58-8de2dd004f5mr13126615b3a.36.1796728652670;
        Tue, 08 Dec 2026 03:17:32 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm3495432b3a.26.2026.12.08.03.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:32 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] ASoC: Intel: Disable jack detection on exit in BYT/CHT boards
Date: Tue,  8 Dec 2026 19:17:13 +0800
Message-ID: <20261208111717.1433-1-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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

From: Suyuan Wang <stevewong@hust.edu.cn>

These machine drivers enable jack detection with
snd_soc_component_set_jack() in their dai_link init callback, but never
clear the jack on teardown. bytcht_es8316, bytcr_rt5640 and
bytcr_rt5651 only clear it on suspend. The ASoC core did this for them
until commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the codec can keep
reporting jack events to a jack that was freed with the card.

Add the missing set_jack(NULL) calls to the exit callbacks, as the avs
board drivers already do. Hans found the first three while reviewing the
same fix for bytcr_wm5102:
https://lore.kernel.org/all/04a48b59-07e3-41e5-8070-71b5e3f12acb@kernel.org/
bytcr_rt5651 has the same problem, so 4/4 fixes it too.

Based on next-20261207. Compile tested on x86_64 (W=1, no new
warnings). I don't have hardware with these codecs.

Suyuan Wang (4):
  ASoC: Intel: bytcht_cx2072x: Disable jack detection on exit
  ASoC: Intel: bytcht_es8316: Disable jack detection on exit
  ASoC: Intel: bytcr_rt5640: Disable jack detection on exit
  ASoC: Intel: bytcr_rt5651: Disable jack detection on exit

 sound/soc/intel/boards/bytcht_cx2072x.c |  8 ++++++++
 sound/soc/intel/boards/bytcht_es8316.c  |  2 ++
 sound/soc/intel/boards/bytcr_rt5640.c   |  4 ++++
 sound/soc/intel/boards/bytcr_rt5651.c   | 10 ++++++++++
 4 files changed, 24 insertions(+)

-- 
2.55.0.windows.5

